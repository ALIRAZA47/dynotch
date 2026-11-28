# Dynotch

Dynotch turns the MacBook notch into a Dynamic Island–style hub, in the spirit of
[NotchNook](https://lo.cafe/notchnook) and [MacNotch](https://setapp.com/apps/macnotch).
Rest the pointer on the notch and it opens onto **Live**, everything going on right now, most
urgent first, with nine more sections a click away: Music, Tray, Focus, Agents, Control,
Clipboard, Notes, Calendar and Widgets. ⌃⌥K opens a command field for timers, notes, reminders,
toggles and sums. When it's closed, status dots beside the camera show what's live.

It's a native SwiftUI + AppKit app, about 44,800 lines of Swift, with no third-party
dependencies.

**[Read the documentation](https://dynotch.alirazakhan.me/)**, with screenshots of everything below.

## Features

| | |
|---|---|
| **Notch shell** | Hover to open onto Live, or set **Settings → General → Hover shows** to **A glance** for a smaller look first; click, trackpad swipe or ⌃⌥N to open; swipe up, Esc or move away to close; swipe sideways over the open notch to move between its sections. Haptics on the trackpad. The section's title and buttons sit beside the camera, and the command field is always at the foot of the panel. A virtual notch on Macs and displays without one, or just a faint line along the top edge that covers nothing and grows into the notch while something's showing, when you hover and when it opens (**Settings → Appearance → Virtual notch**). Choose the built-in display, the main display or all displays. |
| **Appearance** | Flat panels in **Settings → Appearance**: **Theme** is Light, Dark or Follow macOS; **Accent** is cobalt to start, or one of nine others, and marks what needs you and what's selected; **Button roundness** goes from square to round for buttons, switches, rows and fields. The buttons that need you, like Join or Review, get a light wash, a thin border and a block of the accent. **Section buttons** sit outside the panel, each with a live figure like the time left or what's waiting: under the panel, down both sides, on the left or right, beside the camera, on a floating arc, or hidden, when typing a section's name gets there. **Row actions** puts a row's buttons on hover, always, the main one only, in an action bar, beside the camera or behind a ··· menu. **Motion** is Springy, Smooth or Minimal. The open notch's width and height, its shadow and **Artwork tint** for the player are here too. The closed notch stays black, so it blends with the camera housing. |
| **Closed notch** | **Settings → Appearance → Closed notch shows** picks what sits beside the camera. **Status dots**, the default, puts a dot for each thing that's live: green while it plays, white while it runs, the accent while it waits on you, red for a recording or a failure. While Apple Music or Spotify plays, the album art sits on the left and moving bars on the right. Notices, the volume and brightness meter, notification peeks and the song title on a track change still show in full. **Icon and figure** brings back the activities from before 2.0, the glyphs at the end of the right ear below included, and **Nothing** leaves only the camera housing, apart from notices. |
| **Live activities** | What the closed notch can show: album art and an equalizer while music plays; the song title when the track changes; focus-timer countdown; volume and brightness HUD; charging; low battery (Mac and Bluetooth devices); upcoming events five minutes ahead; Bluetooth devices connecting; a recording's red dot and time; Shortcuts finishing; a screenshot landing in the Tray; rain about to start; notifications from Messages, Mail, Slack and other apps (see [Notification peeks](#notification-peeks)). |
| **Live** | Where the notch opens: everything going on, as rows, most urgent first. A tool call waiting for you and a meeting about to start come first, then a recording, the music, timers by when they end, runs, downloads and scripts, Claude Code sessions, the next event, and switches left on like Keep Awake, a muted mic or a Focus. Up to five show, with a count for the rest, and the panel grows to fit them. Each row has its buttons, shown as **Row actions** says: Join on a meeting, Stop on a recording, previous, play and next on the music, Pause on a timer, Unmute on the mic, and Review on a waiting tool call, which opens the approval glance. A click on a row opens its section. **Recent**, with a count of what you haven't seen, lists the last few notices. |
| **Notices** | A notice can have buttons, which show in the glance: **Open** on a message, **Copy Code** on a login code, **Open** and **Show** on a download (and its icon drags out to any app), **Show** and **Open** on a screenshot, **Install** on an update, **Join** on a meeting. A click on a notice with buttons brings up the glance, so a stray click never joins a call. Notices take turns: a second one waits a moment, one of the same kind updates in place, and a volume meter sits on top of a message and gives it its time back. |
| **Quiet** | While the mic or a camera is in use, or something fills the screen, like a slideshow or a film, peeks, script notices and song titles keep out of the way, with a count at the end of the right ear. One or two show when it's over, and more come as one notice. What would be out of date by then, like the weather or a Focus changing, goes unshown; what answers something you did, a timer ending and low battery still show, and a meeting about to start shows without its name. **Settings → Live Activities → Options** turns off **Quiet on calls** and **Quiet in full screen**. |
| **Two at once** | A second activity keeps a small glyph at the end of the right ear while another takes the notch: a recording's red dot, how many tool calls are waiting, the mute badge, a script's, a timer's or a download's ring, the Focus that's on, or the album art. The main activity keeps the order above: notices, a recording, the song title, a script's progress, the timer that ends soonest, a CI run, a download, then music. |
| **Microphone** | ⌃⌥M, or **Mute Microphone** in the menu bar menu, mutes the mic in every app (by its mute control, or by turning its input level down when it has none). A red badge stays in the closed notch while it's muted. An on-air ring outlines the closed notch while a camera (green) or the mic (orange) is in use. Like macOS's own indicator, it leaves out Siri listening for its name. |
| **Downloads** | A ring in the closed notch while files arrive in ~/Downloads: a real percentage for Safari, which records its progress, and the size so far for Chrome, Firefox and Opera, whose partial files only grow. A notice names the file when it's done, and an option puts finished downloads in the Tray. |
| **Focus modes** | The symbol of the Focus that's on, in its color, at the end of the right ear, and a notice when a Focus turns on or off, whether by hand or on a schedule. macOS only tells apps whether a Focus is on, so Dynotch reads which one from the Focus settings, which takes Full Disk Access. Without it, nothing shows. |
| **Agents** | Every Claude Code session in the notch, in the terminal and in the desktop app: what's working, what's waiting and what's done, in an Agents section that's there while there are sessions, alongside the CI run and the reviews waiting on you, with Claude's two limits along the foot. A session with a tool call waiting is the one card ringed in the accent, with **Review** and the way back to its terminal; Review turns the notch to the glance, where the tool call can be allowed or denied with the whole command on show. Allow is never offered anywhere else. Claude Code's own prompt stays up the whole time, whichever answers first wins, and nothing ever allows by itself. |
| **Scripts** | `dynotch progress deploy 40` draws a thin line along the foot of the closed notch, with the percentage in the glance, and `dynotch status --json` reads the notch back. Each script has its own name, and one that goes quiet is taken down and says so. |
| **Claude usage** | How much of your 5-hour and 7-day limits you've used and when they reset, as a ring in the glance, with a heads-up at 80%. The numbers come from Claude Code's status line, through `dynotch statusline`, and the glance says how old they are. |
| **CI** | `dynotch ci`, or a `git push` with the long-command hook on, follows GitHub Actions on your branch: the workflow in the closed notch while it runs, then **Passed** or **Failed** with **Open Run**. The glance counts pull requests waiting for your review. It uses your own `gh` login, and polls only while a run is active. |
| **Back to the terminal** | A long command's notice has a button back to where it ran: the exact tab in iTerm2, Terminal and Ghostty, and any other terminal comes to the front. |
| **Glance** | With **Hover shows** set to **A glance**, resting the pointer on the closed notch grows it into a glance at what's live, with a control or two: the track with play, pause and skip; the Pomodoro or a named timer with pause and +1 min; a meeting about to start with Join; a download; the last notice. With nothing live, it shows the date, the battery, the weather, the next event and the Tray, each a click from its section. A click anywhere else on it, or a swipe down, opens the whole notch; a swipe up or moving away closes it. Whichever you choose, a notice has its buttons in the glance, and the notice stays while the pointer is on it; Review on a waiting tool call brings it up too. **Recent** keeps the last few notices worth keeping, in memory only; for a notification, that's the app's name and nothing it said. |
| **Command field** | ⌃⌥K from anywhere, or **Type a command** at the foot of the open notch. Type `tea 4m` for a timer, `note Buy coffee` for a note, `remind Call Sam 5pm` for a reminder (the time comes out of the title, and a time that's passed means tomorrow), `cal dentist fri 3pm` for a calendar event (an hour long unless you type a length; the row shows what it read, and says so and adds nothing if it can't be sure of it), `dark`, `awake`, `mute`, `screenshot` or `sleep` for a toggle, `awake 2h` or `awake until 5pm` to keep the Mac awake for a while, `next`, `previous` or `pause` for the music, `vol 30` or `bright 60` for a level, `output AirPods` to switch outputs, `connect` or `disconnect` and a device's name, `join` for the next meeting with a link, `clear tray`, `clip` and some words to find what you've copied (Return copies it back), `settings tray` for a Settings page, a profile's name to switch to it, `run` and a shortcut's name to run it, `18% of 240`, `5 km to mi` or `1.5 gb to mb` for a sum or a conversion, `5pm pst in lahore` or `time in tokyo` for the time somewhere else, `2026-10-31` or `days until 25 dec` for a date, `#a894ff to rgb` for a color (Return copies the answer), `tr hola to english` to translate on the Mac. It also finds notes and Tray files by what's in their names and text, and opens a section by its name. With nothing typed, it lists what you use most, then one of each; it counts the command, never what you type. ↑ and ↓ pick a row, Return runs it, Escape clears what's typed and then leaves. |
| **Music** | The player for Apple Music and Spotify, on the album art blurred and dimmed behind it (or a plain card with **Artwork tint** off): the cover, PLAYING or PAUSED after bars that move with the music, the title, the artist and album, a scrubber, previous, play and next, shuffle, repeat, favorite (Apple Music; Spotify doesn't let other apps like songs) and the output picker. Scroll over the cover to change the volume. **Show synced lyrics** puts the line being sung under the controls, and on the closed notch's second row if you want it there; it's off until you turn it on, as it sends each song's title, artist, album and length to [LRCLIB](https://lrclib.net). |
| **Widgets** | Up to two widgets side by side, each a card with the panel's whole height: Calendar, Mirror, Shortcuts, Focus timer, Batteries, Quick toggles, Notes, Weather or World clock (up to four cities). Pick them in **Settings → Sections**; with none picked, the section is left out. |
| **Weather** | Current conditions and today's high and low from [Open-Meteo](https://open-meteo.com) (no account or key), for a city you search for in Settings or, if you allow it, where your Mac is. Temperatures follow the system's unit unless you pick Celsius or Fahrenheit. When rain is about to start, a heads-up appears in the closed notch, from Open-Meteo's 15-minute forecast where there is one. |
| **Tray** | Drag files toward the notch and it opens with drop zones: **Keep in Tray**, **AirDrop**, **Compress** and **Copy to…**. Tray items have Quick Look thumbnails and their sizes, drag back out to any app, and survive relaunches. Click one and press Space to preview it in Quick Look, as in Finder; the arrow keys move between items. The right-click menu offers Quick Look, Open, Open With, Show in Finder, Copy, AirDrop, Share, Compress, Extract, Convert Image (PNG/JPEG/HEIC), Make Smaller, Copy to…, Move to… and Remove. Dropped images, links and text become files, and the strip under the tiles adds files from an Open panel or takes a drop. The buttons beside the camera AirDrop, share, compress or clear everything. New screenshots and screen recordings land in the Tray as macOS saves them, from whichever folder the Screenshot app uses. Those, and downloads sent here, leave after a week unless you **Pin** them from the right-click menu; **Settings → Tray → Tidying** makes that a day, or never. Their files stay where they are, anything you put in the Tray yourself stays until you remove it, and Clear leaves what's pinned. |
| **Clipboard** | A section of its own, off until you click **Turn On** there or in **Settings → Tray → Clipboard**. It lists the last 50 things you copied as text, pinned first, then newest, under a search field: code shows in monospace, a lone hex color as its swatch and a lone link by its host. Copy, Pin and Remove are each row's buttons, shown as **Row actions** says, and the right-click menu adds Open Link for a link. Copies stay in memory until Dynotch quits, and only pins are saved, in a file only you can read. Files, images, anything an app marks as a password or as temporary, copies made in a password manager and Universal Clipboard are left out, and nothing leaves your Mac. If macOS is set to ask before every read or not to allow it, Dynotch stops reading and says so, with a button to Privacy & Security. On macOS 26 and later, the right-click menu has Translate To, and Summarize for a long clip, which run on the Mac and copy the answer. |
| **Capture** | ⌃⌥S, **Capture Screen** in the menu bar menu, the Control section's Capture action or `dynotch capture` freezes every display under a dimmed overlay, like Flameshot. Move the pointer over a window to light it up, and click to select it; whatever covers it stays in the picture, as the screen is frozen. ⌥-click, or click the bare desktop, for the whole display, or drag out a region of your own. Drag inside the selection to move it, or its eight handles to resize it, with its size shown beside it. A toolbar appears under the selection: Pencil, Line, Arrow, Rectangle, Ellipse, Marker (a wide highlighter stroke), Text (click to place, type in place, Return commits), Blur (pixelates what's under it) and Counter (numbered badges), picked by P, L, A, R, C, M, T, B and N, or S to go back to moving the selection; eight colors and a width from 1 to 16 points, which the text's size follows; ⌘Z and ⇧⌘Z undo and redo. Then **Copy** (⌘C) puts a PNG on the clipboard, **Save** (⌘S) writes a PNG into the folder the Screenshot app saves to, named as macOS names its own, so it lands in the Tray too, **Add to Tray** does that and opens the Tray, and **Pin** floats the capture above every window until Esc, ⌘W or its close glyph. Return does what **Settings → Tray** says: copy, save, or both. Esc cancels. The result is drawn at the display's scale, pixel for pixel what was on screen. **Record** (V) records the region instead, as an MP4 or, from the toolbar or **Settings → Tray**, a GIF, with no sound and without the marks. A thin line shows what's being recorded and the closed notch shows a red dot and the time. A click on the notch only brings up the glance, whose **Stop** ignores clicks for its first moment; ⌃⌥S and everything else that opens Capture stop it too, as does `stop` in the command field. The file lands in the Screenshot app's folder and the Tray, and if its display goes away, the Mac sleeps, macOS stops it, Dynotch quits or the disk fills, what was recorded is finished and kept. Needs Screen Recording, asked for the first time. |
| **Reading images** | **Copy Text** puts the text in an image on the clipboard: press O in Capture, where what a Blur mark hides stays out of it, or right-click an image in the Tray, or drop one on the zone that appears while a drag holds an image. QR, Micro QR, Aztec and Data Matrix codes are copied too. A web link in one also gets a notice saying where it goes, with an **Open** button in the glance; a code never opens by itself, and only a plain `http` or `https` link with no name or password in it gets the button. **Cut Out**, from the same menu or its own zone, saves just the subject of a photo as `<name> (cut out).png` beside the original and puts it in the Tray. It never replaces a file, and the original stays as it was. Both run on the Mac with Apple's Vision framework, and nothing is sent anywhere. |
| **Focus** | The Pomodoro as one large figure (focus, short and long breaks, sound, auto-start), with this week's focus as a small bar strip beside it when there's room, and today's sessions and minutes. Beside that, the named timers, the stopwatch and your open reminders as rows: tick one off from its row, or add one from the command field. A Pomodoro can run a Shortcut as a session starts and ends, which is how it can turn a Focus on, and the Focus that's on shows beside the section's buttons. |
| **Notes** | Your notes listed on the left, newest first, with how far each checklist has got, and the one picked open on the right, its first line as its title. Markdown checklists (click a box to tick it; Return continues the list), saved as `.md` files as you type. Pick a folder in iCloud Drive in Settings and they sync to your other Macs; changes made on disk show up right away. |
| **Timers** | Beside the Pomodoro, type "tea 4m", "eggs 90s", "nap 1h30" or "laundry 45" (a number on its own is minutes) to start a named timer; pause, resume or cancel it, and run a stopwatch. The closed notch shows the timer that ends soonest, the Pomodoro included, with the next one as a glyph beside it. At zero, a notice and a sound. |
| **Control** | Laid out like Control Center. Four toggle tiles: Dark Mode, Keep Awake (right-click it for 30 minutes to 4 hours), Mute Mic and a Focus session. Thick sliders for the built-in display's brightness (where DisplayServices can set it) and the volume, with the output beside it. One-tap actions: Color Picker (copies the hex code), Capture (Dynotch's own, above), an AirPlay speaker and Sleep Display. At the foot, a chip for the Mac and each connected device with its battery level, AirPods' buds and case included, then paired devices that aren't connected, each a tap from connecting; right-click a connected one to disconnect it. CPU, memory and the download speed sit across from the batteries' heading, with disk space and the upload speed in their tooltip, and the Mac's battery is beside the camera. In a short notch the batteries and then the actions give way; the command field still reaches every action. Links and scripts call it `stats`. |
| **Audio and keys** | **Live equalizer** (opt-in, macOS 14.2 or later) makes the equalizer bars follow the music: a Core Audio process tap listens to Music or Spotify, only while it plays and some bars are on screen, and splits the sound into four bands. **Replace system HUD** (opt-in) takes over the volume, mute and brightness keys so only Dynotch's meter shows, in steps of a sixteenth (a sixty-fourth with ⇧⌥), even at either end of the range. Keys Dynotch can't handle, like an output without a volume control or an external display, go to macOS as usual. Swipe two fingers sideways over the closed notch, or over the open notch's header, to skip tracks (left for next, right for previous); over the rest of the open notch the same swipe moves between sections. Scroll over the cover in Music to change the volume. The output button in Music lists the Mac's outputs (speakers, headphones, displays, Bluetooth) and switches the default output; AirPlay speakers and TVs come from AVKit's AirPlay picker in the same list. |
| **Calendar** | The next event as one card: "Up next · in 12 min" or "Now · until 10:45", its title, its times and where, with Open in Calendar and a Join button for Zoom, Meet, Teams, Webex and FaceTime links (https only). The rest of the day as rows underneath, each with its calendar's color. After the day's last event, tomorrow's first. |
| **Profiles** | Saved setups such as Work, Home and Presenting. A profile keeps what the notch shows and how it opens: sections, widgets, live activities (and which apps' notifications peek), size, appearance and displays. Switch from the menu bar's **Profiles** menu, **Settings → General → Profiles**, or `dynotch profile Work`. The profile that's on keeps the changes you make. A profile can switch on by itself when a Focus turns on (a particular one, or any) or when an external display connects; when that Focus ends or the display goes, the notch goes back to how it was, unless you switched profiles by hand in between. Focus rules need Full Disk Access, like the Focus activity. |
| **App** | Menu bar icon, Settings window (General, Appearance, Live Activities, Sections, Tray, Focus Timer, Permissions, About), launch at login, and a check for updates against the latest GitHub release that installs the new version in place and reopens Dynotch. Runs as an agent app with no Dock icon. |
| **Welcome tour** | On first launch, four short steps: how to open the notch and what shows beside the camera, what's new, the permissions worth allowing (each with its status and an Allow or Open System Settings button), and where things are. **Settings → About** and **Welcome Tour…** in the menu bar menu bring it back. |

## Install

Dynotch needs macOS 14 or later. It's made for MacBooks with a notch, and draws a virtual
one on displays without.

1. Download `Dynotch-<version>.dmg` from
   [Releases](https://github.com/ALIRAZA47/dynotch/releases/latest), or use the
   [GitHub CLI](https://cli.github.com):

   ```bash
   gh release download --repo ALIRAZA47/dynotch --pattern '*.dmg'
   ```

2. Open the DMG and drag **Dynotch** onto **Applications**.
3. Open Dynotch from Applications. It isn't notarized by Apple, so the first time, macOS
   says it can't check it for malicious software. Click **Done**, open **System Settings →
   Privacy & Security**, and under **Security** click **Open Anyway** next to the message
   about Dynotch. Or remove the download mark in Terminal instead:

   ```bash
   xattr -dr com.apple.quarantine /Applications/Dynotch.app
   ```

   A DMG fetched with `gh` doesn't carry that mark, so macOS doesn't ask.
4. Dynotch lives in the notch and the menu bar, with no Dock icon. On first launch the
   welcome tour walks through the permissions worth allowing; **Settings → Permissions**
   lists them all.

To use the `dynotch` command from Terminal, see [Scripting](#scripting).

**Updating.** **Check for Updates…** in the menu bar menu, or the **Updates** card in
**Settings → About**, asks GitHub for the newest release and says whether you have it. With
**Check automatically** on (it is, unless you turn it off), Dynotch asks once a day, a little
after launch, and a new version is announced in the notch. The check is one request to
`api.github.com` that carries nothing but the app's version. **Install and Relaunch** downloads the
release's zip, checks that the app inside is Dynotch, the version announced and newer, and
signed with a certificate your copy trusts, puts it in place and reopens Dynotch, which says
so in the notch. Only Dynotch's own release keys can make an app that passes, so a tampered
download is refused. Settings, notes and Tray files stay, and so do the permissions you gave
it, unless a release says otherwise in its notes. A copy that can't replace itself, like one run
straight from the disk image, offers **Download** instead: it opens the new disk image in your
browser; then quit Dynotch from its menu bar icon and replace the app in Applications.

**Uninstalling.**

1. If **Launch at login** is on, turn it off in **Settings → General** first.
2. Quit Dynotch and move it from Applications to the Trash.
3. To remove what it saved as well (this deletes the notes and Tray files kept there):

   ```bash
   rm -rf ~/Library/Application\ Support/Dynotch
   defaults delete app.dynotch.Dynotch
   ```

   Notes you moved to iCloud Drive stay in its **Dynotch Notes** folder.
4. The permissions you gave it stay listed in **System Settings → Privacy & Security**
   until you remove them there.

## Build and run

Building needs the macOS 26 SDK, which Translate and Summarize compile against, and its Swift toolchain:
Xcode 26 or later, or its Command Line Tools. What it builds runs on macOS 14 or later.

```bash
./scripts/build.sh
open build/Dynotch.app
```

`scripts/build.sh` builds a release binary, generates the app icon, assembles
`build/Dynotch.app` and signs it. Move the app to `/Applications` before
turning on **Launch at login**.

Run `./scripts/make-signing-identity.sh` once first. It creates a self-signed
"Dynotch Local Signing" certificate in a keychain of its own,
`~/Library/Keychains/dynotch-signing.keychain-db`, with a password you choose, and
`build.sh` signs with it, so macOS keeps Dynotch's permissions across rebuilds. That
keychain stays out of the keychain search list and locks when the Mac sleeps or an hour
after it was last used, so nothing else on the Mac can sign with the identity unnoticed;
`build.sh` asks for the password when it's locked. An identity an older version of the
script put in the login keychain is moved across, permissions intact. Without an identity,
the app is signed ad hoc, which looks like a new app to macOS after every build.

The app is signed with the hardened runtime, which keeps other processes from loading code
into it. `Support/Dynotch.entitlements` lists what it may still reach: the camera, location,
calendars and Apple events.

`./scripts/package.sh` builds and signs a release and puts `Dynotch-<version>.dmg` and a
`.zip` of the app in `dist/`, with their SHA-256 checksums. The version comes from
`Support/Info.plist`.

For development, `swift build` and `.build/debug/Dynotch` also work, and `./scripts/test.sh` runs
the tests.
In a debug build, `Dynotch --snapshot <folder>` renders every notch state with sample data to PNGs,
which is handy for reviewing UI changes. `Dynotch --energy-probe` counts how often the polls
would run and wake the Mac in an hour, in each of the conditions under [Energy](#energy).
`Dynotch --capture-test` opens the capture editor over a made-up picture of each display, so
its tools can be tried without Screen Recording access, and in a debug build
`Dynotch --capture-self-test <folder>` drives them with synthesized events off screen, prints a line
per check and leaves the result there.

## Scripting

Dynotch answers `dynotch://` links, and `scripts/dynotch` wraps them for the shell.
The app carries a copy in `Dynotch.app/Contents/Resources/dynotch`.
**Settings → General → Terminal setup** links it onto your `PATH`, adds the long-command hook to
`~/.zshrc`, and merges the Claude Code hooks and status line into `~/.claude/settings.json`. It
shows each change first, leaves everything else in those files as it is, and can undo what it did.
To link the command by hand:

```bash
mkdir -p ~/.local/bin
ln -s /Applications/Dynotch.app/Contents/Resources/dynotch ~/.local/bin/dynotch
```

| Command | What it does |
|---|---|
| `dynotch notify "Deploy done" --detail "api · 2m 14s" --symbol checkmark.circle.fill --tint green` | Shows a notice in the closed notch. Long text moves to the row underneath. `--seconds` sets how long it stays (4 by default). The notice carries a small terminal badge, so it can't pass for one of Dynotch's own. |
| `dynotch notify "Deployed" --button Open --url https://example.com` | Adds a button to the notice, in the glance. Links only, and https only. |
| `dynotch open tray` | Opens the notch on a section: `live`, `music`, `tray`, `focus`, `agents`, `stats` (Control), `clipboard`, `notes`, `calendar` or `home` (Widgets). |
| `dynotch close` | Closes the notch. |
| `dynotch timer start` | Controls the focus timer: `start`, `pause`, `toggle`, `reset` or `skip`. |
| `dynotch tray --show report.pdf` | Adds files to the Tray, and opens it with `--show`. The items point at the files where they are, never copies; nothing under `~/Library` is taken; and the notch says what a script added. |
| `dynotch profile Work` | Switches to a saved profile by name. The notch says which, or that there's no such profile. |
| `dynotch capture` | Freezes the screen to capture a region, like ⌃⌥S. While a recording runs, it stops that instead. |
| `dynotch progress deploy 40 --detail Uploading` | Draws a thin line along the foot of the closed notch, with the percentage in the glance. Each name is its own, so two scripts don't overwrite each other. `done` and `fail` end it with a notice, `clear` ends it quietly, and a script that goes quiet for two minutes (`--quiet-after` changes that) is taken down and says so. |
| `dynotch status --json` | Reads back what the notch is showing, and each script's progress. Only ever the kind of notice, never what it says. |

`progress` and `status` go over a Unix domain socket, since a link can't answer back. It sits in a
folder only your user can open, never on a network port, and Dynotch checks who's on the other end
of each connection. The socket can tell the notch something or ask what it's showing. It can't run
anything. If Dynotch isn't running, these two say so and exit with 1. They run in
`Contents/Helpers/DynotchCommand`, a small binary signed apart from the app, so nothing the command
starts can use the permissions you've given Dynotch.

Other apps can open the same links, for example
`dynotch://notify?text=Hello&tint=orange`, `dynotch://timer/start`, `dynotch://profile?name=Work` or
`dynotch://capture`.

**When a long command finishes.** Terminal setup does this, or source
`notify-long-commands.zsh` (it sits next to `dynotch` in the app) from `~/.zshrc`. Any command that runs for 30 seconds or more
then ends with a "Done" or "Failed" notice. `DYNOTCH_LONG_COMMAND` changes the threshold.
The notice names the command alone, `make` say, since its arguments can hold tokens;
`DYNOTCH_LONG_COMMAND_DETAIL=full` includes them.

**When Claude Code needs you.** Terminal setup adds the hooks behind the Agents section, or see
[Agents](https://dynotch.alirazakhan.me/agents/) to add them by hand. If all you want is a word when
Claude needs you, hooks can call the same command. Add this to `~/.claude/settings.json`:

```json
{
  "hooks": {
    "Notification": [{ "hooks": [{ "type": "command", "command": "dynotch notify 'Claude needs you' --symbol bubble.left.fill --tint orange" }] }],
    "Stop": [{ "hooks": [{ "type": "command", "command": "dynotch notify 'Claude is done' --symbol checkmark.circle.fill --tint green" }] }]
  }
}
```

## Notification peeks

When a notification arrives, it slides out of the closed notch: the app's own icon, who it's
from, and a line of text. When the app can't be found, Messages, Mail, Slack, Microsoft Teams,
Outlook, WhatsApp, Telegram, Signal, Discord, FaceTime, Zoom, Calendar and Reminders have symbols
of their own; other apps get a bell, and the line starts with the app's name. **Open** follows the
link the app put in its notification, so it lands on the conversation when the app gives one.

**Settings → Live Activities → Notifications** chooses which apps peek. Peeks stay hidden
while a Focus is on and while a display is mirrored, as macOS's own banners do, and they wait
out a call or a full-screen app. When a Focus ends, one line says what came in, by app. A peek
opens its app from the glance, and one with a login code in it gets **Copy Code**, which shows
even on a call, as just *Login code*. **Copy login codes** and **Sum up after a Focus** are in the
same place. Dynotch can't
tell when the screen is shared, so **Hide message text**, which shows only the app and the
sender, is worth turning on if you share it.

**Turning it on.** macOS has no public API for other apps' notifications, so Dynotch reads
them from Notification Center's own database
(`~/Library/Group Containers/group.com.apple.usernoted/db2/db`), which only apps with Full
Disk Access can open. In System Settings → Privacy & Security → Full Disk Access, turn on
Dynotch (add it with **+** if it isn't listed). macOS may ask you to quit and reopen Dynotch.

**System banners still appear.** Dynotch only reads notifications, so macOS keeps showing its
own banner for each one. To see only the peek for an app, open System Settings →
Notifications, choose the app and set its alert style to **None**. Leave **Show in
Notification Center** on, because that's where Dynotch reads them from.

**A few seconds behind.** macOS saves a notification to that database about five seconds after
it arrives, and holds off longer while the same app keeps sending, so a peek comes that much
after the system banner. Dynotch picks it up about 50 ms after macOS saves it.

**Trying it.** `osascript -e 'display notification "Hello" with title "Test"'` posts a
notification as Script Editor, which peeks with a bell while **Other apps** is on.

**Privacy.** The database is opened read-only. Dynotch shows a notification and forgets it:
nothing a notification says is logged or saved. While it runs it remembers the time of the
newest notification it has seen, how many came from each app during a Focus, and the name of
the app for the Recent list. A peek waiting out a call stays in memory until it shows. A login
code is only on its notice, and isn't kept for Recent.

## Energy

Dynotch runs all day, so it keeps quiet when nobody's looking. While the displays sleep, the
screen is locked, the screen saver runs or another user has the Mac, nothing polls, and the notch
closes and takes its views off the screen, which stops their animations, the Control section's sampling, the
Mirror's camera and the live equalizer's audio tap. Timers still end on time, with their sound.
When you're back, whatever came due meanwhile runs once.

On battery and in Low Power Mode, the polls run less often. Everything else (music, volume,
the microphone, notifications, files arriving) is driven by events, so it costs nothing until
something happens.

| Poll | On power | On battery | Low Power Mode |
|---|---|---|---|
| Control section's readings, only while it's open | 1.5 s | 3 s | 5 s |
| Focus schedules | 30 s | 1 min | 2 min |
| Event alerts | 30 s | 45 s | 45 s |
| Bluetooth batteries (`system_profiler`) | 2 min | 5 min | 10 min |
| Weather | 10 min | 15 min | 20 min |
| The Screenshot app's save folder | 1 min | 2 min | 5 min |
| A download: moving, stalled, still for half an hour | 1 s, 10 s, 30 s | 2 s, 20 s, 1 min | 3 s, 30 s, 2 min |
| A running timer's countdown | 0.5 s | 0.5 s | 1 s |
| Update check, with **Check automatically** on | 24 h | 24 h | 24 h |
| Keep Awake with an end, only while it's on | 30 s | 30 s | 1 min |
| Tidying the Tray | 1 h | 1 h | 1 h |
| The clipboard's change count, only with **Keep clipboard history** on | 5 s | 10 s | 20 s |
| The clock in the notch, only while a recording runs | 1 s | 1 s | 1 s |

`Dynotch --energy-probe` measures this. With Focus, events, weather, Bluetooth and screenshots on,
the polls run 336 times an hour before these changes and about 310 on power (timers now get
leeway, so macOS runs them alongside other wakeups), 170 on battery, 120 in Low Power Mode, and
none while the displays sleep. That's with **Keep clipboard history** off, as it starts. Turning it
on adds about 680 polls an hour on power, 340 on battery and 165 in Low Power Mode, each comparing
a single number unless something was copied. The equalizer's bars bounce in Core Animation, which the window
server runs without waking the app, so the closed notch with music playing wakes it about once
every three seconds, the same as with nothing playing. Animated from SwiftUI, they woke it on
every frame of the display, 120 times a second. `Dynotch --energy-probe notch` measures just this.
A recording is the exception for as long as it runs: it wakes the app for its frames, up to 60
times a second, and none of that is left running once it stops.

## Permissions

Each permission is requested the first time you use the feature that needs it.
**Settings → Permissions** shows the status of each one.

| Permission | Used for |
|---|---|
| Automation: Music, Spotify | Track info, artwork and playback controls |
| Automation: System Events | The Dark Mode toggle |
| Automation: iTerm2, Terminal, Ghostty | Going back to the right tab from a notice. Asked for the first time you click the button |
| Calendar, Reminders | The Calendar section and widget, the reminders in Focus, and adding events and reminders from the command field |
| Camera | The Mirror widget (it's only on while you're looking at it) |
| Accessibility | Replace system HUD: handling the volume and brightness keys. Asked for when you turn it on |
| System audio recording | Live equalizer: hearing what Music or Spotify plays. Nothing is recorded. Asked for when you turn it on |
| Bluetooth | Battery levels of connected devices, and connecting or disconnecting paired ones |
| Screen Recording | Capture: freezing the screen to select a region, and recording one. Asked for the first time you capture; after a refusal, **Settings → Permissions** opens its pane in System Settings |
| Downloads folder | Download progress in the closed notch, and finished downloads in the Tray |
| Full Disk Access | Notification peeks, and which Focus is on. There's no prompt for this one; **Settings → Permissions** opens its pane in System Settings. |
| Location (optional) | Weather where your Mac is, if you turn on Use My Location instead of picking a city |
| Desktop, Documents or Downloads folder | Adding new screenshots to the Tray (macOS asks for the folder screenshots are saved to), and notes kept in a folder you chose there |
| Paste from Other Apps (optional) | Clipboard history, if you turn it on. macOS may ask with your first copy after that. If it refuses, the Clipboard section and **Settings → Tray** say so, rather than **Settings → Permissions** |

Grants survive rebuilds as long as the app is signed with the local identity (see
above). An ad hoc build may lose them.

## Limitations

- **Now Playing covers Apple Music and Spotify.** Since macOS 15.4, other players
  (browsers, Podcasts and so on) only report to the private MediaRemote framework, which
  macOS reserves for Apple-signed processes. Apps that show every player work around this
  by loading code into an Apple-signed binary. Dynotch doesn't do that.
- The volume and brightness HUD appears alongside the system one unless **Replace system HUD**
  is on (Settings → Live Activities), which needs Accessibility access.
- The equalizer bars are decorative unless **Live equalizer** is on (Settings → Live
  Activities). That needs macOS 14.2 or later and the System Audio Recording permission, and
  follows Music and Spotify only. macOS has no public API to check that permission, so Dynotch
  asks the private TCC framework, as other audio tools do.
- The brightness HUD and the Control section's brightness slider reach the built-in display through
  the private DisplayServices framework. If that's unavailable, the HUD stays quiet and the slider
  isn't shown.
- The Claude usage ring only hears from terminal sessions, since Claude Code doesn't run its status
  line in sessions started in the desktop app. While you work there, the ring stays at whatever a
  terminal session last reported, and says how old that is.
- Not included from MacNotch: Night Shift / True Tone toggles (they have no public API).
- Translate and Summarize need macOS 26. Translate only uses languages already installed in
  System Settings, and Summarize needs Apple Intelligence turned on. Dynotch says so when either
  can't run, and neither sends anything off the Mac.
- Which Focus is on comes from Focus settings files that Apple doesn't document. A scheduled
  Focus switched off by hand is recognized by the record macOS keeps of what was switched off,
  using the key names in macOS's own Focus code, but that hasn't been checked against a real
  switch-off yet. If the notch shows a Focus that's off, **Settings → About → Diagnostics**
  saves a report of what the files hold, with names and places left out.
- Notification peeks read a database that Apple doesn't document. Its location and layout
  have changed between macOS versions before; if they change again, Settings says
  notifications can't be read on that Mac. They were last checked on macOS 27.0.1.

## Layout

```
Sources/Dynotch/
  App/        entry point, settings model, hot key, energy coordinator, helpers
  Notch/      panel, geometry, shape, pointer handling, live activities, open/closed views
  Orbit/      the sections' rows and strip, Live, Music, Focus, Notes, Calendar, Control, Agents, Widgets
  Media/      Now Playing service (distributed notifications + AppleScript), player UI
  Lyrics/     timed lyrics from LRCLIB and the line being sung
  Calendar/   EventKit service, calendar and reminders widgets, events as typed
  Command/    the command field and what it understands
  OnDevice/   translating and summarizing on the Mac
  Tray/       tray store, file actions, tray UI and drop zones, screenshot watcher, Quick Look, clipboard history
  Capture/    the screenshot tool: freezing the displays, the overlay and editor, Core Graphics rendering, pinned captures, recording a region
  Widgets/    mirror, focus timer, notes, system stats, batteries, quick toggles, shortcuts, weather
  HUD/        volume (CoreAudio) and brightness monitors, media-key tap
  Notifications/  notification peeks: Notification Center reader, settings
  Activities/ microphone and camera, downloads, Focus
  Socket/     the local socket and what scripts report
  Agents/     Claude Code's sessions and usage, CI, and going back to a terminal
  Profiles/   saved setups and the rules that switch them
  Settings/   settings window and permissions page
  Welcome/    the first-run welcome tour
  Debug/      snapshot renderer, energy probe, capture self-test
Sources/DynotchCommand/  the dynotch command's own binary, which the app never links
Sources/DynotchShared/   what the app and the command both need, with nothing that runs a command
Tests/        the tests, run with scripts/test.sh
Support/      Info.plist, entitlements, app icon
scripts/      build and signing scripts, icon generator, the dynotch command and the zsh hook
```

The notch panel is as large as the open notch but only accepts the mouse while the
pointer is over the visible shape. Everywhere else, clicks pass through to the apps
underneath. A global and a local event monitor track the pointer for hover, swipes and
file drags.

## License

Copyright (C) 2026 Ali Raza Khan

Dynotch is free software, under the [GNU General Public License, version 3](LICENSE). You
can use, change and share it. Anyone who passes on a copy, changed or not, sold or free,
has to give people its source under the same license. It comes with no warranty.

Versions up to 1.4.1 were released under the MIT License.
