import SwiftUI

/// Where Dynotch keeps what it saves between launches: its own defaults, or a scratch domain
/// with sample values while `--snapshot` renders, so a snapshot run never reads or writes the real ones.
extension UserDefaults {
    nonisolated(unsafe) static var dynotch: UserDefaults = .standard
}

/// The clipboard, or a pasteboard of its own while a snapshot, a self-test, the energy probe or a test
/// runs. Everything in Dynotch goes through this rather than `.general`, so none of those can read
/// what the user copied or overwrite it, whatever they click.
extension NSPasteboard {
    nonisolated(unsafe) static var dynotch: NSPasteboard = .general
}

enum DisplayMode: String, CaseIterable, Identifiable {
    case notched, main, all

    var id: String { rawValue }

    var title: String {
        switch self {
        case .notched: "Built-in display"
        case .main: "Main display"
        case .all: "All displays"
        }
    }
}

/// Where Dynotch keeps what isn't a setting, or a folder of its own while a snapshot, a self-test, the
/// energy probe or a test runs. New files go through this, so none of those can write to the real ones.
extension URL {
    nonisolated(unsafe) static var dynotchSupport = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
        .appendingPathComponent("Dynotch", isDirectory: true)
}

/// How the closed notch looks on a display without a camera notch.
enum VirtualNotchStyle: String, CaseIterable, Identifiable {
    /// A black notch hangs from the menu bar, as on a MacBook.
    case notch
    /// A faint line along the top edge, so nothing is covered. It grows into the notch while
    /// something's on, under the pointer, and when it opens.
    case line

    var id: String { rawValue }

    var title: String {
        switch self {
        case .notch: "Notch"
        case .line: "Line"
        }
    }

    var detail: String {
        switch self {
        case .notch: "Hangs from the menu bar"
        case .line: "A faint line at the top edge"
        }
    }
}

enum NotchTab: String, CaseIterable, Identifiable {
    // The order is the section strip's, left to right. `stats` is Control and `home` is Widgets;
    // their raw values stay so saved settings and links keep working.
    /// Whatever is live now, most urgent first. Where the notch opens.
    case live
    case music, tray, focus
    /// Claude Code's sessions. Only there while there are some.
    case agents
    case stats, clipboard, notes, calendar
    /// The widgets picked in Settings: weather, clocks, shortcuts and the like.
    case home

    var id: String { rawValue }

    var title: String {
        switch self {
        case .live: "Live"
        case .music: "Music"
        case .home: "Widgets"
        case .tray: "Tray"
        case .clipboard: "Clipboard"
        case .focus: "Focus"
        case .notes: "Notes"
        case .calendar: "Calendar"
        case .stats: "Control"
        case .agents: "Agents"
        }
    }

    var symbol: String {
        switch self {
        case .live: "waveform.path.ecg"
        case .music: "music.note"
        case .home: "square.grid.2x2"
        case .tray: "tray"
        case .clipboard: "list.clipboard"
        case .focus: "timer"
        case .notes: "note.text"
        case .calendar: "calendar"
        case .stats: "slider.horizontal.3"
        case .agents: "sparkle"
        }
    }
}

/// What resting the pointer on the closed notch brings up.
enum HoverShows: String, CaseIterable, Identifiable {
    /// A small glance at what's live, with a control or two. A click or a swipe down opens the rest.
    case glance
    /// The whole notch, as before.
    case notch

    var id: String { rawValue }

    var title: String {
        switch self {
        case .glance: "A glance"
        case .notch: "The full notch"
        }
    }

    var symbol: String {
        switch self {
        case .glance: "eye"
        case .notch: "rectangle.expand.vertical"
        }
    }
}

/// Widgets for the Widgets section. The calendar is a section of its own since 2.0, so it's no
/// longer one of them, and the camera mirror is gone. A setting or profile that names either
/// reads as unknown and falls back to the defaults, or is skipped.
enum HomeWidget: String, CaseIterable, Identifiable {
    case weather, clock, shortcuts, timer, devices, toggles, notes, none

    var id: String { rawValue }

    var title: String {
        switch self {
        case .shortcuts: "Shortcuts"
        case .timer: "Focus timer"
        case .devices: "Batteries"
        case .toggles: "Quick toggles"
        case .notes: "Notes"
        case .weather: "Weather"
        case .clock: "World clock"
        case .none: "Nothing"
        }
    }

    var symbol: String {
        switch self {
        case .shortcuts: "square.stack.3d.up.fill"
        case .timer: "timer"
        case .devices: "battery.75percent"
        case .toggles: "switch.2"
        case .notes: "note.text"
        case .weather: "cloud.sun.fill"
        case .clock: "globe"
        case .none: "minus.circle"
        }
    }
}

/// How the Weather widget shows temperatures.
enum TemperatureUnits: String, CaseIterable, Identifiable {
    case system, celsius, fahrenheit

    var id: String { rawValue }

    var title: String {
        switch self {
        case .system: "System"
        case .celsius: "Celsius"
        case .fahrenheit: "Fahrenheit"
        }
    }
}

/// What a recording of a region comes out as.
enum RecordFormat: String, CaseIterable, Identifiable {
    case mp4, gif

    var id: String { rawValue }
    var title: String { rawValue.uppercased() }

    /// A GIF is made from a slower recording: it couldn't keep more frames than this anyway.
    var frameRate: Int { self == .mp4 ? 60 : 15 }

    var symbol: String {
        switch self {
        case .mp4: "film"
        case .gif: "photo.stack"
        }
    }
}

/// What Return does in the capture editor once a region is selected.
enum CaptureAction: String, CaseIterable, Identifiable {
    case copy, save, copyAndSave

    var id: String { rawValue }

    var title: String {
        switch self {
        case .copy: "Copy"
        case .save: "Save"
        case .copyAndSave: "Copy and save"
        }
    }

    var symbol: String {
        switch self {
        case .copy: "doc.on.clipboard"
        case .save: "square.and.arrow.down"
        case .copyAndSave: "doc.on.doc"
        }
    }
}

/// How long screenshots and downloads stay in the Tray before it tidies them away.
enum TrayRetention: String, CaseIterable, Identifiable {
    case day, week, forever

    var id: String { rawValue }

    var title: String {
        switch self {
        case .day: "A day"
        case .week: "A week"
        case .forever: "Until removed"
        }
    }

    var symbol: String {
        switch self {
        case .day: "sun.max"
        case .week: "calendar"
        case .forever: "infinity"
        }
    }

    var seconds: TimeInterval? {
        switch self {
        case .day: 24 * 3600
        case .week: 7 * 24 * 3600
        case .forever: nil
        }
    }
}

/// User preferences, persisted in UserDefaults as they change.
@MainActor
final class AppSettings: ObservableObject {
    static let shared = AppSettings()

    // MARK: General

    @Published var openOnHover: Bool = AppSettings.value("openOnHover", true) {
        didSet { save("openOnHover", openOnHover) }
    }
    @Published var hoverDelay: Double = AppSettings.value("hoverDelay", 0.15) {
        didSet { save("hoverDelay", hoverDelay) }
    }
    @Published var hoverShows: HoverShows = AppSettings.value("orbitHoverShows", HoverShows.notch) {
        didSet { save("orbitHoverShows", hoverShows.rawValue) }
    }
    /// ⌃⌥K opens the command field from anywhere.
    @Published var commandShortcut: Bool = AppSettings.value("commandShortcut", true) {
        didSet { save("commandShortcut", commandShortcut) }
    }
    /// An empty command field lists what's used most. Turning this off forgets what it's counted.
    @Published var learnsCommands: Bool = AppSettings.value("learnsCommands", true) {
        didSet {
            save("learnsCommands", learnsCommands)
            if !learnsCommands { CommandHistory.forget() }
        }
    }
    @Published var swipeGestures: Bool = AppSettings.value("swipeGestures", true) {
        didSet { save("swipeGestures", swipeGestures) }
    }
    @Published var haptics: Bool = AppSettings.value("haptics", true) {
        didSet { save("haptics", haptics) }
    }
    @Published var displayMode: DisplayMode = AppSettings.value("displayMode", DisplayMode.notched) {
        didSet { save("displayMode", displayMode.rawValue) }
    }
    @Published var showMenuBarIcon: Bool = AppSettings.value("showMenuBarIcon", true) {
        didSet { save("showMenuBarIcon", showMenuBarIcon) }
    }
    @Published var globalShortcut: Bool = AppSettings.value("globalShortcut", true) {
        didSet { save("globalShortcut", globalShortcut) }
    }
    @Published var hasLaunchedBefore: Bool = AppSettings.value("hasLaunchedBefore", false) {
        didSet { save("hasLaunchedBefore", hasLaunchedBefore) }
    }

    // MARK: Appearance

    /// Orbit's panel is taller than the notch before it, so its sizes have keys of their own.
    @Published var openWidth: Double = AppSettings.value("orbitOpenWidth", 720) {
        didSet { save("orbitOpenWidth", openWidth) }
    }
    @Published var openHeight: Double = AppSettings.value("orbitOpenHeight", 360) {
        didSet { save("orbitOpenHeight", openHeight) }
    }
    static let openWidthRange: ClosedRange<Double> = 640...880
    static let openHeightRange: ClosedRange<Double> = 300...460
    @Published var virtualNotchWidth: Double = AppSettings.value("virtualNotchWidth", 190) {
        didSet { save("virtualNotchWidth", virtualNotchWidth) }
    }
    /// On a display without a camera notch: a black notch, or a line that only becomes one when needed.
    @Published var virtualNotchStyle: VirtualNotchStyle = AppSettings.value("virtualNotchStyle", VirtualNotchStyle.notch) {
        didSet { save("virtualNotchStyle", virtualNotchStyle.rawValue) }
    }
    @Published var artworkTint: Bool = AppSettings.value("artworkTint", true) {
        didSet { save("artworkTint", artworkTint) }
    }
    @Published var showOpenShadow: Bool = AppSettings.value("showOpenShadow", true) {
        didSet { save("showOpenShadow", showOpenShadow) }
    }

    // MARK: Theme

    /// Black or glass. Only the open notch changes: the closed one stays black, like the camera housing.
    @Published var notchMaterial: NotchMaterial = AppSettings.value("notchMaterial", NotchMaterial.black) {
        didSet { save("notchMaterial", notchMaterial.rawValue) }
    }
    /// Orbit starts everyone on cobalt; the accent picked before it is kept under its old key.
    @Published var notchAccent: NotchAccent = AppSettings.value("orbitAccent", NotchAccent.cobalt) {
        didSet { save("orbitAccent", notchAccent.rawValue) }
    }
    /// Light, dark, or whatever macOS is using.
    @Published var notchAppearance: NotchAppearance = AppSettings.value("notchAppearance", NotchAppearance.system) {
        didSet { save("notchAppearance", notchAppearance.rawValue) }
    }
    /// Button roundness, in points: buttons, switches, rows and fields. 0 is square.
    @Published var buttonRadius: Double = AppSettings.value("buttonRadius", 3.0) {
        didSet { save("buttonRadius", buttonRadius) }
    }
    /// Where the section buttons sit around the open notch.
    @Published var sectionPlacement: SectionPlacement = AppSettings.value("sectionPlacement", SectionPlacement.under) {
        didSet { save("sectionPlacement", sectionPlacement.rawValue) }
    }
    /// Where a row's buttons appear.
    @Published var rowActionMode: RowActionMode = AppSettings.value("rowActionMode", RowActionMode.hover) {
        didSet { save("rowActionMode", rowActionMode.rawValue) }
    }
    /// How the panel opens and the strip slides out.
    @Published var notchMotion: NotchMotion = AppSettings.value("notchMotion", NotchMotion.springy) {
        didSet { save("notchMotion", notchMotion.rawValue) }
    }
    /// What sits beside the camera while the notch is closed.
    @Published var closedNotchShows: ClosedNotchShows = AppSettings.value("closedNotchShows", ClosedNotchShows.dots) {
        didSet { save("closedNotchShows", closedNotchShows.rawValue) }
    }
    /// Where the open notch meets the top of the screen, in points.
    @Published var notchTopRadius: Double = AppSettings.value("notchTopRadius", 12.0) {
        didSet { save("notchTopRadius", notchTopRadius) }
    }
    /// The open notch's bottom corners, in points. The cards inside follow them.
    @Published var notchBottomRadius: Double = AppSettings.value("notchBottomRadius", 30.0) {
        didSet { save("notchBottomRadius", notchBottomRadius) }
    }

    /// The open notch's look. `isDark` is the system's appearance, for Follow macOS.
    func theme(systemIsDark: Bool) -> NotchTheme {
        let isDark = switch notchAppearance {
        case .light: false
        case .dark: true
        case .system: systemIsDark
        }
        return NotchTheme(accent: notchAccent, isDark: isDark, radius: buttonRadius)
    }

    /// The look with the system's appearance as it is now.
    var theme: NotchTheme {
        theme(systemIsDark: NSApp?.effectiveAppearance.bestMatch(from: [.darkAqua, .aqua]) != .aqua)
    }

    // MARK: Equalizer and keys

    @Published var replaceSystemHUD: Bool = AppSettings.value("replaceSystemHUD", false) {
        didSet { save("replaceSystemHUD", replaceSystemHUD) }
    }
    @Published var liveEqualizer: Bool = AppSettings.value("liveEqualizer", false) {
        didSet { save("liveEqualizer", liveEqualizer) }
    }

    // MARK: Live activities

    @Published var liveMusic: Bool = AppSettings.value("liveMusic", true) {
        didSet { save("liveMusic", liveMusic) }
    }
    @Published var trackPeek: Bool = AppSettings.value("trackPeek", true) {
        didSet { save("trackPeek", trackPeek) }
    }
    @Published var liveTimer: Bool = AppSettings.value("liveTimer", true) {
        didSet { save("liveTimer", liveTimer) }
    }
    @Published var liveCharging: Bool = AppSettings.value("liveCharging", true) {
        didSet { save("liveCharging", liveCharging) }
    }
    @Published var lowBatteryAlerts: Bool = AppSettings.value("lowBatteryAlerts", true) {
        didSet { save("lowBatteryAlerts", lowBatteryAlerts) }
    }
    @Published var liveHUD: Bool = AppSettings.value("liveHUD", true) {
        didSet { save("liveHUD", liveHUD) }
    }
    @Published var liveEvents: Bool = AppSettings.value("liveEvents", true) {
        didSet { save("liveEvents", liveEvents) }
    }
    @Published var liveDevices: Bool = AppSettings.value("liveDevices", true) {
        didSet { save("liveDevices", liveDevices) }
    }

    // MARK: Live activities: two at once, microphone, timers, downloads, Focus

    /// A second activity as a glyph in the right ear.
    @Published var liveSecondary: Bool = AppSettings.value("liveSecondary", true) {
        didSet { save("liveSecondary", liveSecondary) }
    }
    /// A red badge while the microphone is muted.
    @Published var liveMicMuted: Bool = AppSettings.value("liveMicMuted", true) {
        didSet { save("liveMicMuted", liveMicMuted) }
    }
    /// ⌃⌥M mutes and unmutes the microphone.
    @Published var micShortcut: Bool = AppSettings.value("micShortcut", true) {
        didSet { save("micShortcut", micShortcut) }
    }
    /// An outline around the closed notch while a camera or the microphone is in use.
    @Published var onAirRing: Bool = AppSettings.value("onAirRing", true) {
        didSet { save("onAirRing", onAirRing) }
    }
    /// Named timers and the stopwatch from the Focus tab.
    @Published var liveCountdowns: Bool = AppSettings.value("liveCountdowns", true) {
        didSet { save("liveCountdowns", liveCountdowns) }
    }
    /// Progress while files arrive in ~/Downloads, and a notice when one is done.
    @Published var liveDownloads: Bool = AppSettings.value("liveDownloads", true) {
        didSet { save("liveDownloads", liveDownloads) }
    }
    /// Finished downloads go into the Tray.
    @Published var downloadsToTray: Bool = AppSettings.value("downloadsToTray", false) {
        didSet { save("downloadsToTray", downloadsToTray) }
    }
    /// The Focus that's on, by its symbol, and a notice when it changes.
    @Published var liveFocus: Bool = AppSettings.value("liveFocus", true) {
        didSet { save("liveFocus", liveFocus) }
    }
    /// A cup at the end of the right ear while Keep Awake is on.
    @Published var liveKeepAwake: Bool = AppSettings.value("liveKeepAwake", true) {
        didSet { save("liveKeepAwake", liveKeepAwake) }
    }
    /// Notices wait while the mic or a camera is in use.
    @Published var quietOnCalls: Bool = AppSettings.value("quietOnCalls", true) {
        didSet { save("quietOnCalls", quietOnCalls) }
    }
    /// Notices wait while something fills the screen, like a presentation or a film.
    @Published var quietInFullScreen: Bool = AppSettings.value("quietInFullScreen", true) {
        didSet { save("quietInFullScreen", quietInFullScreen) }
    }

    /// A line under the notch while a script reports progress with `dynotch progress`.
    @Published var liveScripts: Bool = AppSettings.value("liveScripts", true) {
        didSet { save("liveScripts", liveScripts) }
    }
    /// Claude Code's sessions, and the tool calls waiting for an answer.
    @Published var liveAgents: Bool = AppSettings.value("liveAgents", true) {
        didSet { save("liveAgents", liveAgents) }
    }
    /// How much of Claude's limits are used, and a heads-up at 80%.
    @Published var liveUsage: Bool = AppSettings.value("liveUsage", true) {
        didSet { save("liveUsage", liveUsage) }
    }
    /// GitHub Actions runs on your branch.
    @Published var liveCI: Bool = AppSettings.value("liveCI", true) {
        didSet { save("liveCI", liveCI) }
    }
    /// CI has been asked for at least once. Until then, Dynotch doesn't call `gh` by itself.
    @Published var hasAskedForCI: Bool = AppSettings.value("hasAskedForCI", false) {
        didSet { save("hasAskedForCI", hasAskedForCI) }
    }

    // MARK: Nook

    @Published var homeWidgetA: HomeWidget = AppSettings.value("homeWidgetA", HomeWidget.weather) {
        didSet { save("homeWidgetA", homeWidgetA.rawValue) }
    }
    @Published var homeWidgetB: HomeWidget = AppSettings.value("homeWidgetB", HomeWidget.clock) {
        didSet { save("homeWidgetB", homeWidgetB.rawValue) }
    }
    @Published var showTrayTab: Bool = AppSettings.value("showTrayTab", true) {
        didSet { save("showTrayTab", showTrayTab) }
    }
    @Published var showFocusTab: Bool = AppSettings.value("showFocusTab", true) {
        didSet { save("showFocusTab", showFocusTab) }
    }
    @Published var showStatsTab: Bool = AppSettings.value("showStatsTab", true) {
        didSet { save("showStatsTab", showStatsTab) }
    }
    @Published var showMusicTab: Bool = AppSettings.value("showMusicTab", true) {
        didSet { save("showMusicTab", showMusicTab) }
    }
    @Published var showClipboardTab: Bool = AppSettings.value("showClipboardTab", true) {
        didSet { save("showClipboardTab", showClipboardTab) }
    }
    @Published var showNotesTab: Bool = AppSettings.value("showNotesTab", true) {
        didSet { save("showNotesTab", showNotesTab) }
    }
    @Published var showCalendarTab: Bool = AppSettings.value("showCalendarTab", true) {
        didSet { save("showCalendarTab", showCalendarTab) }
    }
    @Published var showWidgetsTab: Bool = AppSettings.value("showWidgetsTab", true) {
        didSet { save("showWidgetsTab", showWidgetsTab) }
    }
    @Published var pinnedShortcuts: [String] = AppSettings.value("pinnedShortcuts", [String]()) {
        didSet { save("pinnedShortcuts", pinnedShortcuts) }
    }
    /// The line being sung, under the player's controls. Off until asked for, as it sends the song's name
    /// to LRCLIB.
    @Published var showsLyrics: Bool = AppSettings.value("showsLyrics", false) {
        didSet { save("showsLyrics", showsLyrics) }
    }
    /// That line on the closed notch's second row too.
    @Published var lyricsInClosedNotch: Bool = AppSettings.value("lyricsInClosedNotch", false) {
        didSet { save("lyricsInClosedNotch", lyricsInClosedNotch) }
    }
    /// The World clock widget's cities, as `WorldTime.place` knows them.
    @Published var worldClockCities: [String] = AppSettings.value("worldClockCities", ["London", "New York", "Tokyo"]) {
        didSet { save("worldClockCities", worldClockCities) }
    }
    @Published var showAllDayEvents: Bool = AppSettings.value("showAllDayEvents", true) {
        didSet { save("showAllDayEvents", showAllDayEvents) }
    }
    /// The Focus tab's second card shows the notes rather than the reminders.
    @Published var focusShowsNotes: Bool = AppSettings.value("focusShowsNotes", false) {
        didSet { save("focusShowsNotes", focusShowsNotes) }
    }
    /// Where notes are kept as Markdown files. Empty for Dynotch's own folder.
    @Published var notesFolderPath: String = AppSettings.value("notesFolderPath", "") {
        didSet { save("notesFolderPath", notesFolderPath) }
    }

    // MARK: Weather

    /// The city picked in Settings, as shown: "Lisbon, Portugal". Empty until one is picked.
    @Published var weatherPlace: String = AppSettings.value("weatherPlace", "") {
        didSet { save("weatherPlace", weatherPlace) }
    }
    @Published var weatherLatitude: Double = AppSettings.value("weatherLatitude", 0.0) {
        didSet { save("weatherLatitude", weatherLatitude) }
    }
    @Published var weatherLongitude: Double = AppSettings.value("weatherLongitude", 0.0) {
        didSet { save("weatherLongitude", weatherLongitude) }
    }
    /// Use where the Mac is, from Location Services, instead of the city.
    @Published var weatherUsesLocation: Bool = AppSettings.value("weatherUsesLocation", false) {
        didSet { save("weatherUsesLocation", weatherUsesLocation) }
    }
    @Published var weatherUnits: TemperatureUnits = AppSettings.value("weatherUnits", TemperatureUnits.system) {
        didSet { save("weatherUnits", weatherUnits.rawValue) }
    }
    @Published var rainAlerts: Bool = AppSettings.value("rainAlerts", true) {
        didSet { save("rainAlerts", rainAlerts) }
    }

    // MARK: Tray

    @Published var trayCopiesFiles: Bool = AppSettings.value("trayCopiesFiles", false) {
        didSet { save("trayCopiesFiles", trayCopiesFiles) }
    }
    @Published var trayOpensOnDrag: Bool = AppSettings.value("trayOpensOnDrag", true) {
        didSet { save("trayOpensOnDrag", trayOpensOnDrag) }
    }
    @Published var screenshotsToTray: Bool = AppSettings.value("screenshotsToTray", true) {
        didSet { save("screenshotsToTray", screenshotsToTray) }
    }
    /// How long what arrives by itself stays. Anything you put in the Tray stays until you remove it.
    @Published var trayKeeps: TrayRetention = AppSettings.value("trayKeeps", TrayRetention.week) {
        didSet { save("trayKeeps", trayKeeps.rawValue) }
    }
    /// Keeps the last 50 copies for the Tray's Clipboard side. Off until asked for: until then nothing
    /// looks at the clipboard at all.
    @Published var clipboardHistory: Bool = AppSettings.value("clipboardHistory", false) {
        didSet { save("clipboardHistory", clipboardHistory) }
    }

    // MARK: Capture

    /// ⌃⌥S freezes the screen to capture a region.
    @Published var captureShortcut: Bool = AppSettings.value("captureShortcut", true) {
        didSet { save("captureShortcut", captureShortcut) }
    }
    /// What Return does in the capture editor.
    @Published var captureAction: CaptureAction = AppSettings.value("captureAction", CaptureAction.copy) {
        didSet { save("captureAction", captureAction.rawValue) }
    }
    /// The Screenshot app's click when a capture is taken.
    @Published var shutterSound: Bool = AppSettings.value("shutterSound", true) {
        didSet { save("shutterSound", shutterSound) }
    }
    /// What Record makes.
    @Published var recordFormat: RecordFormat = AppSettings.value("recordFormat", RecordFormat.mp4) {
        didSet { save("recordFormat", recordFormat.rawValue) }
    }

    // MARK: Focus timer

    @Published var focusMinutes: Int = AppSettings.value("focusMinutes", 25) {
        didSet { save("focusMinutes", focusMinutes) }
    }
    @Published var shortBreakMinutes: Int = AppSettings.value("shortBreakMinutes", 5) {
        didSet { save("shortBreakMinutes", shortBreakMinutes) }
    }
    @Published var longBreakMinutes: Int = AppSettings.value("longBreakMinutes", 15) {
        didSet { save("longBreakMinutes", longBreakMinutes) }
    }
    @Published var sessionsPerRound: Int = AppSettings.value("sessionsPerRound", 4) {
        didSet { save("sessionsPerRound", sessionsPerRound) }
    }
    @Published var autoStartNextPhase: Bool = AppSettings.value("autoStartNextPhase", false) {
        didSet { save("autoStartNextPhase", autoStartNextPhase) }
    }
    @Published var timerSound: Bool = AppSettings.value("timerSound", true) {
        didSet { save("timerSound", timerSound) }
    }
    /// The Shortcut to run as a focus session starts, by name. Empty for none. Apple has no way for an
    /// app to turn a Focus on, so this is how a Pomodoro does it.
    @Published var focusStartShortcut: String = AppSettings.value("focusStartShortcut", "") {
        didSet { save("focusStartShortcut", focusStartShortcut) }
    }
    /// The Shortcut to run as one ends, however it ends.
    @Published var focusEndShortcut: String = AppSettings.value("focusEndShortcut", "") {
        didSet { save("focusEndShortcut", focusEndShortcut) }
    }

    // MARK: Updates

    /// Ask GitHub for the newest release once a day, and say in the notch when there is one.
    @Published var checksForUpdates: Bool = AppSettings.value("checksForUpdates", true) {
        didSet { save("checksForUpdates", checksForUpdates) }
    }

    // MARK: Notification peeks

    @Published var liveNotifications: Bool = AppSettings.value("liveNotifications", true) {
        didSet { save("liveNotifications", liveNotifications) }
    }
    /// Peeks show only the app and the sender.
    @Published var notificationHideText: Bool = AppSettings.value("notificationHideText", false) {
        didSet { save("notificationHideText", notificationHideText) }
    }
    /// Apps from `NotificationPeek.sources` that don't peek, by their `id`.
    @Published var notificationMutedApps: [String] = AppSettings.value("notificationMutedApps", [String]()) {
        didSet { save("notificationMutedApps", notificationMutedApps) }
    }
    /// A peek with a login code in it gets a Copy button.
    @Published var notificationCodes: Bool = AppSettings.value("notificationCodes", true) {
        didSet { save("notificationCodes", notificationCodes) }
    }
    /// One line when a Focus ends, saying what came in during it.
    @Published var notificationDigest: Bool = AppSettings.value("notificationDigest", true) {
        didSet { save("notificationDigest", notificationDigest) }
    }
    /// Whether apps that aren't in `NotificationPeek.sources` peek.
    @Published var notificationOtherApps: Bool = AppSettings.value("notificationOtherApps", true) {
        didSet { save("notificationOtherApps", notificationOtherApps) }
    }

    var enabledTabs: [NotchTab] {
        NotchTab.allCases.filter { tab in
            switch tab {
            case .live: true
            case .music: showMusicTab
            case .home: showWidgetsTab && !homeWidgets.isEmpty
            case .tray: showTrayTab
            case .clipboard: showClipboardTab
            case .focus: showFocusTab
            case .notes: showNotesTab
            case .calendar: showCalendarTab
            case .stats: showStatsTab
            case .agents: liveAgents && AgentDeck.shared.hasSessions
            }
        }
    }

    var homeWidgets: [HomeWidget] {
        [homeWidgetA, homeWidgetB].filter { $0 != .none }
    }

    private init() {}

    private func save(_ key: String, _ value: Any) {
        UserDefaults.dynotch.set(value, forKey: key)
    }

    nonisolated private static func value<T>(_ key: String, _ fallback: T) -> T {
        UserDefaults.dynotch.object(forKey: key) as? T ?? fallback
    }

    nonisolated private static func value<T: RawRepresentable>(_ key: String, _ fallback: T) -> T where T.RawValue == String {
        UserDefaults.dynotch.string(forKey: key).flatMap(T.init(rawValue:)) ?? fallback
    }
}
