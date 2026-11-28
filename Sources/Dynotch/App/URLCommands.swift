import AppKit
import DynotchShared
import SwiftUI

/// Handles `dynotch://` links, so scripts and other apps can drive the notch.
/// `scripts/dynotch` wraps them for the shell.
///
///     dynotch://notify?text=Deploy%20done&detail=…&symbol=checkmark.circle.fill&tint=green&seconds=4
///                      &button=Open&url=https://…   a button in the glance, for an https link
///                      &key=deploy                  its own notice, so another script's doesn't replace it
///                      &terminal=iTerm.app&session=…&tty=/dev/ttys003&folder=/a&bundle=…
///                                                   where a command ran, for a button back to it
///     dynotch://open?tab=tray          a section by name (stats is Control, home is Widgets);
///                                      Live without one
///     dynotch://close
///     dynotch://timer/start            start, pause, toggle, reset or skip
///     dynotch://tray/add?path=/a/file&path=/another/file&show=1
///     dynotch://profile?name=Work      switches to a saved profile
///     dynotch://capture                freezes the screen to capture a region, like ⌃⌥S
///
/// Anything on the Mac can open these links, so they only do what the user could see and undo:
/// notices carry a terminal badge, Tray adds point at files without copying them and skip
/// ~/Library, and nothing reads a protected database on a link's behalf. A capture link only
/// opens the editor over the screen: nothing is copied or saved until the user acts, and Esc
/// closes it. A button back to a terminal does nothing until it's clicked, can only bring forward
/// an app from `KnownTerminal`'s list, and at most selects a tab in it.
@MainActor
enum URLCommands {
    static func handle(_ url: URL) {
        guard url.scheme?.lowercased() == "dynotch",
              let components = URLComponents(url: url, resolvingAgainstBaseURL: false) else { return }
        // dynotch://timer/start puts "timer" in the host; dynotch:timer/start puts it in the path.
        var path = components.path.split(separator: "/").map { $0.lowercased() }
        if let host = components.host, !host.isEmpty { path.insert(host.lowercased(), at: 0) }
        let items = components.queryItems ?? []
        let value = { (name: String) in items.first { $0.name == name }?.value }

        switch path.first {
        case "notify":
            // A script's own button stays the main one. Without one, the way back is.
            let origin = TerminalOrigin(program: value("terminal"), bundleID: value("bundle"), sessionID: value("session"),
                                        tty: value("tty"), folder: value("folder"))
            notify(text: value("text") ?? "", detail: value("detail"), symbol: value("symbol"),
                   tint: value("tint"), seconds: value("seconds").flatMap(Double.init),
                   actions: [button(title: value("button"), url: value("url")), origin.action].compactMap { $0 },
                   key: value("key"))
        case "open":
            NotchManager.shared.open(tab: value("tab").flatMap(tab(named:)))
        case "close":
            NotchManager.shared.close()
        case "timer":
            timer(path.count > 1 ? path[1] : "toggle")
        case "tray":
            let urls = items.filter { $0.name == "path" }.compactMap(\.value)
                .map { URL(fileURLWithPath: ($0 as NSString).expandingTildeInPath) }
            TrayStore.shared.addFromScript(urls)
            if value("show") == "1" { NotchManager.shared.open(tab: .tray) }
        case "profile":
            ProfileStore.shared.switchTo(named: value("name") ?? "")
        case "capture":
            CaptureController.shared.begin(fromScript: true)
        default:
            // Only the command, since the query may carry text that shouldn't end up in a log.
            NSLog("Dynotch: ignoring dynotch://%@", path.joined(separator: "/"))
        }
    }

    /// A button a script asked for. Links only: anything on the Mac can send one of these, and a
    /// click shouldn't run or open whatever it names.
    static func button(title: String?, url: String?) -> NoticeAction? {
        guard let title, !title.isEmpty, let url = url.flatMap(URL.init(string:)), url.scheme?.lowercased() == "https" else {
            return nil
        }
        return NoticeAction(title: String(title.prefix(16)), kind: .openURL(url))
    }

    private static func notify(text: String, detail: String?, symbol: String?, tint: String?, seconds: Double?,
                               actions: [NoticeAction], key: String?) {
        var text = String(text.prefix(100))
        var detail = detail.map { String($0.prefix(140)) }.flatMap { $0.isEmpty ? nil : $0 }
        // The ear beside the camera fits a couple of words; longer text goes on the row underneath.
        if text.count > 18 {
            if detail == nil {
                detail = text
                text = ""
            } else {
                text = String(text.prefix(17)) + "…"
            }
        }
        let symbol = symbol.flatMap { NSImage(systemSymbolName: $0, accessibilityDescription: nil) == nil ? nil : $0 } ?? "bell.fill"
        let key = ScriptActivityStore.cleaned(key, limit: ScriptActivityStore.longestKey).map { "script.\($0)" } ?? "command"
        LiveActivityCenter.shared.post(LiveNotice(key: key, symbol: symbol, tint: color(named: tint) ?? .white,
                                                  text: text, detail: detail, fromScript: true,
                                                  actions: actions, timing: .waits, recall: .whole),
                                       for: min(max(seconds.flatMap { $0.isFinite ? $0 : nil } ?? 4, 1), 30))
    }

    /// When a link last worked the timer. A session's start and end can each run one of the user's
    /// Shortcuts, so links don't get to flip it faster than a person would.
    private static var lastTimerLink = Date.distantPast

    private static func timer(_ action: String) {
        guard Date.now.timeIntervalSince(lastTimerLink) >= 2 else { return }
        lastTimerLink = .now
        let timer = PomodoroTimer.shared
        switch action {
        case "start": timer.start()
        case "pause", "stop": timer.pause()
        case "reset": timer.reset()
        case "skip": timer.skip()
        default: timer.toggle()
        }
    }

    private static func tab(named name: String) -> NotchTab? {
        name.lowercased() == "nook" ? .home : NotchTab(rawValue: name.lowercased())
    }

    /// A color name such as `green`, or a hex value such as `#FF6B5C`.
    static func color(named name: String?) -> Color? {
        guard let name = name?.trimmingCharacters(in: .whitespaces).lowercased(), !name.isEmpty else { return nil }
        let named: [String: Color] = ["white": .white, "gray": .gray, "grey": .gray, "red": .red, "orange": .orange,
                                      "yellow": .yellow, "green": .green, "mint": .mint, "teal": .teal, "cyan": .cyan,
                                      "blue": .blue, "indigo": .indigo, "purple": .purple, "pink": .pink]
        if let color = named[name] { return color }
        let hex = name.hasPrefix("#") ? String(name.dropFirst()) : name
        guard hex.count == 6, let value = UInt32(hex, radix: 16) else { return nil }
        return Color(red: Double((value >> 16) & 0xFF) / 255,
                     green: Double((value >> 8) & 0xFF) / 255,
                     blue: Double(value & 0xFF) / 255)
    }
}
