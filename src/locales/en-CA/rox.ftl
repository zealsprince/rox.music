# rox.music, source locale.
#
# en-CA because the app's is: the spelling is already Canadian ("favourite"),
# and every other locale falls back here, so this file is the one that has to
# carry every key. crates/rox-i18n/locales/en-CA/rox.ftl is its opposite number
# in the app; a string that exists in both should carry the same key.
#
# Keys are surface-prefixed kebab-case, one prefix per page or component. A
# label's supporting line rides it as an attribute rather than taking a key of
# its own, so the pair moves together.
#
# Messages may carry [links](/paths), [aliases](@repo), `code`, **bold** and
# _italic_. See renderRich in src/lib/i18n. A bare URL is fine; an alias is
# better for anything linked more than once, because a URL written here is a URL
# written four times.

## Chrome

skip-to-content = Skip to content

nav-home = rox home
nav-main = Main
nav-download = Download
nav-workspaces = Workspaces
nav-addons = Add-ons
nav-more = More
nav-github = rox on GitHub
    .stars = rox on GitHub, { $stars } stars

language-picker = Language
# The last row of the language menu, and the only one that leaves the site. It
# goes to the Weblate project, where a missing language is something the reader
# can start rather than request.
language-missing = Can't find your language?
theme-toggle = Toggle theme
    .label = Toggle light and dark theme

# The bar fixed to the foot of the window. It picks the workspace that colours
# the page, and light or dark.
bar-group = Page appearance
bar-workspace = Workspace
bar-previous = Previous workspace
bar-next = Next workspace
bar-shuffle = Shuffle workspaces
# Read by a screen reader after the workspace's name on the button in the bar
# that opens the large view of all nine.
bar-browse = Browse the workspaces
# The button in the large view that puts the site in the workspace on show.
bar-apply = Use this workspace
# Shown in place of bar-apply, and on the hover card, when the workspace on
# show is the one the site is already in.
bar-applied = In use
bar-close = Close

# One line each on the card that appears over a workspace's colour chip in the
# bar. Short enough to sit under the name in a narrow card.
bar-line-default = rox out of the box: translucent surfaces, art tinting off.
bar-line-foobar = The classic foobar2000 layout. Opaque, dense, menubar where it always was.
bar-line-catrox = The CaTRoX foobar2000 skin, recreated.
bar-line-llama = Winamp the way you remember it. Tahoma, dark, no chrome.
bar-line-metro = Flat panels with art theming on, so the palette follows the cover.
bar-line-phosphor = Monospace everything, a terminal that happens to play music.
bar-line-critters = The whole app as a 1-bit print, dithered over every surface.
bar-line-diffuse = Just the playing album, over a soft wash of its own cover.
bar-line-evergreen = A home page for your library, with Now Playing on the right.

footer-credit = rox is built by [Andrew Lake (zealsprince)](@author) in Rust on [gpui](@gpui), the UI framework behind [Zed](@zed). Free and open source under the [AGPL-3.0](@license).
footer-nav = Footer
footer-source = Source
footer-irc = IRC
footer-irc-direct = Direct
footer-irc-web = Webchat
footer-discord = Discord
footer-bug = Report a bug
footer-translate = Help translate

## The site itself

# The search-facing title, not the voice line. "The music player you want to
# use" is the h1 and the social card's headline, where a human reads it.
#
# It names rox and what it is. "foobar2000 alternative" belongs to
# /foobar2000-alternative, which has it in its own title, so this one leaves
# it out. 56 characters in English, so it survives Google's display width
# intact; a translation has the same budget, and losing a platform name is the
# cheapest way to make room.
site-tagline = rox - a native music player for Linux, macOS and Windows

# Under 160 characters, so Google shows the whole thing instead of cutting it
# mid-clause. The platforms are already in the title, which buys the room for
# what the title can't say.
site-description = A native music player for large, carefully tagged local libraries. Compose your own panels, share themes as files, and stay fast at 60,000 tracks.

social-image-alt = The rox logo above the words: the music player you want to use. Below them, the rox player with album art and a playlist

# The count of shipped workspaces, spelled out. A numeral under ten reads as a
# spec sheet in the middle of a sentence, and which numerals get spelled out is
# a per-language call, so it happens here. Every sentence that mentions the
# count says { workspace-count } and passes $count along.
workspace-count = { $count ->
    [1] one
    [2] two
    [3] three
    [4] four
    [5] five
    [6] six
    [7] seven
    [8] eight
    [9] nine
   *[other] { $count }
}

## Claims in the structured data graph

app-feature-panels = Composable panel UI with pop-out windows
app-feature-workspaces = Shareable workspaces carrying layout, palette and appearance
app-feature-tagging = Deep tag editing with atomic writes and batch edits
app-feature-gapless = Gapless playback
app-feature-dsp = Equalizer, crossfade and ReplayGain
app-feature-exclusive = Exclusive bit-perfect output
app-feature-lyrics = Synced lyrics
app-feature-scrobbling = Last.fm, ListenBrainz and Libre.fm scrobbling
app-feature-radio = Internet radio with a rewindable live buffer
app-feature-subsonic = Subsonic and OpenSubsonic library sync

## Home

# _..._ marks the phrase set in the look's colour. Keep it short: it sits on
# one line at a very large size.
home-hero = The music player you _want to use._
    .lede = rox is a free, open source music player for large local libraries: foobar2000, if it were made this year. Build the window out of panels, then share the whole setup as one file.

# The headline and lede above, rewritten for each workspace the bar at the
# foot of the page switches the site to, and for the people that workspace is
# for. Same rules: the _..._ phrase is coloured and sits on the headline's
# last line, so keep it short. Keep each lede about as long as the one above,
# since it shares the space beside the screenshot.

# Foobar recreates the classic foobar2000 layout. For people coming from foobar2000.
home-hero-foobar = The music player _that feels like home._
    .lede = The classic foobar2000 layout, rebuilt in rox: artist and album filter columns, a dense track table, and the menubar where it always was. It runs natively on Linux, macOS and Windows, and the source is open.
# CaTRoX recreates a foobar2000 skin, ready to use as it comes.
home-hero-catrox = The music player _with the skin built in._
    .lede = CaTRoX was the foobar2000 skin you unzipped to get a finished player. rox ships that layout rebuilt: the cover drawn as a CD, the tag fields down the left, albums grouped with rating dots. There's nothing else to install.
# Llama is shaped like Winamp. For people who miss it.
home-hero-llama = The music player _you grew up with._
    .lede = Llama is rox's Winamp: a pixel-drawn deck with an equalizer strip and the playlist docked under it. It opens as small as it used to be, and one key doubles it. Your Milkdrop presets run too.
# Metro: flat panels whose palette follows the cover that's playing.
home-hero-metro = The music player _in the album's colours._
    .lede = Metro is flat panels and comfortable rows with rox's art theming on, so the whole palette follows whichever cover is playing. Albums are a wall of covers, with the playing artist's biography beside it.
# Phosphor is a green terminal. Keep "20XX" as it is, a placeholder year.
home-hero-phosphor = The music player _built for 20XX._
    .lede = Phosphor sets everything in monospace, green on black: a terminal that happens to play music. Under it, rox is a native Rust app you can drive from a script or a status bar over a local socket.
# Evergreen looks like the streaming app people already use, and plays your own library.
home-hero-evergreen = The music player _without the subscription._
    .lede = In Evergreen, rox gives your own library a home page, laid out like a streaming app: shelves of what you've been playing and what just arrived, with Now Playing on the right. The green takes its tint from each cover.
# Critters runs shaders driven by the music over the whole window.
home-hero-critters = The music player _with a pulse._
    .lede = Critters prints the whole player in 1-bit: an ordered dither over every surface that crushes with the sub-bass, and a noise wall that moves with the song. It's built from rox's own shaders and audio signals, so you can write one like it.
# Diffuse shows only the playing album.
home-hero-diffuse = The music player _that stays in focus._
    .lede = Diffuse strips rox down to the album that's playing, over a soft wash of its own cover. The library, queue and lyrics are in a drawer on the right edge, and the buttons fade out while the pointer rests.

# The screenshot beside the pitch splits into its panels, and the round
# buttons on the seams trade two neighbours.
home-stage = A rox workspace you can pull apart
home-stage-edit = Move panels
home-stage-reset = Reset panels
home-stage-swap =
    .x = Swap left and right
    .y = Swap top and bottom

home-library = Fast at any size.
    .lede = Measured on one machine, next to the players you'd pick instead.

home-queue = One queue for all your music.
    .body = Start with a FLAC on your drive. Queue an album from your Subsonic server. Or use a plugin to play from everywhere else. They play back to back in rox.
    .next = When the queue runs out, Keep Playing picks something you've neglected. Set the play order to Similar and each song is followed by one that sounds like it. The analysis runs on your machine.
home-queue-plugins = How plugins work
home-queue-addons = Find add-ons

# Five tabs, each pairing a short story with a real file, command or settings
# dialog from rox. The value of home-int names the section for screen readers.
# Names in code (plugin.json, rox-mcp, rox ctl, file paths) stay as they are.
home-int = Integration
    .tabs = Ways to connect rox

home-int-plugins = Plugins
    .title = Bring in a source of your own.
    .body = A plugin is a small program that adds one outside source to rox, like a service's catalogue and its radio. It talks JSON over standard input and output, so any language will do.
    .trust = Every plugin installs switched off and runs in a sandbox. This one can reach the hosts it names and nothing else.
    .more = How plugins work
    .file = The Internet Archive example, from rox's repository
# The lettered notes beside the manifest. Play Similar, Open in Browser, Copy
# Link and Download Original are labels in rox's own menus.
home-int-plugins-note =
    .entry = rox starts it with python3 and talks over its standard input and output
    .network = The only hosts the sandbox lets it reach
    .radio = Adds Play Similar to its tracks, albums and artists
    .links = Adds Open in Browser and Copy Link
    .action = Adds Download Original to the menus on its tracks
    .pack = Packed with its script as one .roxp file

home-int-radio = Radio
    .title = Hear the song from the top.
    .body = Paste a stream URL into Settings > Radio or pick a station from the directory. rox keeps what the station plays in memory, so you can pause, scrub back to where the song started and jump to live when you're ready.
    .capture = Switch on capture and every song the station plays through is saved to a folder, tagged.
    .more = Stations and the live buffer
    .alt = A station's fifteen-minute live buffer drawn as a tape of songs, with the station arriving at the live edge on the right. The playhead sits at the start of the song before the one on air, four minutes fifty-eight behind live, and the songs that played through are saved as files below.

# Labels inside the Radio figure, each the app's own word: Live Buffer in
# Settings > Playback, LIVE and Jump to live on the seek bar, Play and Pause
# on the transport, the Song Capture switch with its On and Off. head names
# the draggable playhead for screen readers.
home-radio-fig =
    .buffer = Live Buffer
    .live = LIVE
    .jump = Jump to live
    .play = Play
    .pause = Pause
    .capture = Song Capture
    .on = On
    .off = Off
    .head = Playhead

# Notes under the Radio figure. Live Buffer is rox's own label.
home-int-radio-note =
    .buffer = Live Buffer holds 15 minutes by default. Set it from 30 seconds to 12 hours in Settings > Playback
    .marks = Song marks come from the title the station announces, so one can sit a few seconds off
    .capture = Capture keeps the station's own bytes, so an MP3 stream saves MP3 files. The song you tuned in on is skipped

home-int-subsonic = Subsonic
    .title = Your server, next to your files.
    .body = Add Navidrome, Gonic or any other Subsonic server under Settings > Library. Its albums join your library, hearts and ratings sync back to it, and rox plays the original file, never a transcode.
    .more = Servers in your library
# rox's own Add a Subsonic Server dialog, redrawn. Every label and placeholder
# is the one rox shows, so match rox's translation where it has one.
home-int-dialog = Add a Subsonic Server
    .note = Works with any server that speaks the Subsonic API
    .name = Name
    .name-hint = Home
    .server = Server
    .login = Login
    .user = Username
    .password = Password
    .connect = Connect
    .cancel = Cancel
    .add = Add
home-int-dialog-note =
    .where = Settings > Library, Add under Sources
    .rest = The server's address, with no /rest on the end
    .vault = The password is kept in accounts.json, never in settings.json

home-int-mcp = MCP
    .title = Let an assistant work the player.
    .body = `rox-mcp` ships beside the app and gives Claude or any MCP client the player as tools: search the library, read and fill the queue, work the transport. It stays off until you turn on Enable AI Features in Settings > Application, then Enable MCP Server.
    .more = MCP and the control socket
    .config = Settings > MCP > Client Config
    .path = The path for rox in Applications on macOS. The settings page fills in the one for your install.
    .tools = Tools
    .plugins = These four need Let MCP Clients Use Plugins

home-int-ipc = IPC
    .title = Drive the player from a shell.
    .body = rox listens on a local socket, a named pipe on Windows, and takes JSON-RPC from anything running as you. No port is opened. `rox ctl` is the developer command line for it. It stays off until you turn on Enable rox ctl in Settings > Application. Then each call is a command, and `--json` hands a script the raw reply.
    .more = Control and automation
    .file = rox ctl, with the Tones example plugin synced to the library
    .method = Socket method

# Notes under the IPC session. Enable rox ctl and Control Socket are rox's own
# labels.
home-int-ipc-note =
    .gate = Off by default. Enable rox ctl is under Control Socket in Settings > Application
    .check = rox checks the switch on every command, so turning it off refuses the next one
    .socket = The socket serves rox-mcp and any other JSON-RPC client either way

# Six tabs, each with a drawing the reader can move. None of them makes a
# sound. The value of home-sound is also set large down the side of the section.
# Each tab's .title (or .heading) is set very large beside the drawing and
# should wrap to two lines like the others, so keep them about as short.
# Capitalized names such as Fade Inside Albums, Level By, Preamp, Crossfeed,
# Width, Exclusive Mode and Sample Rate are setting names in the rox app: use
# the app's own translation for them.
home-sound = Audio
    .tabs = Audio features
# Link under the ReplayGain and Output tabs to the page about ReplayGain.
home-sound-page = ReplayGain and bit-perfect output

home-eq = Equalizer
    .title = Dial in your headphones.
    .body = Find your pair in AutoEq and start with a correction measured for that model. Pull back a sharp high end or give the kick a little more weight. Save the result as a preset.
    .bands = Ten bands, each up to 12 dB either way. Drag one to any frequency from 20 Hz to 20 kHz, and scroll over it to make it wider or narrower.
home-eq-presets = Example EQ curves
home-eq-preset =
    .loudness = Loudness
    .vocals = Vocals
    .flat = Flat
home-eq-plot = Combined frequency response of the ten bands
home-eq-hint = Drag a band to see the response. Gains in dB, frequencies in Hz.

# Crossfeed and stereo width, from the Spatial part of the equalizer window.
home-space = Spatial
    .title = Hear the stage in front.
    .body = Headphones put a hard-panned guitar in one ear and nothing in the other. Crossfeed passes each side a little of the other, 0.26 ms late and low-passed at 700 Hz, so the stage moves out in front of you. Width narrows the mix toward mono or spreads it past where it was.
    .surround = For virtual surround, pick one of the eight HeSuVi profiles built into the equalizer window, or load an impulse response of your own from a WAV file.
# A phase scope (goniometer) plots left against right. It heads the drawing.
home-space-scope = Phase scope
home-space-correlation = Correlation
home-space-crossfeed = Crossfeed
home-space-width = Width
home-space-plot = Phase scope of the example mix after crossfeed and width
home-space-hint = An example mix with one part hard left, one hard right and one in the centre. Mono stands upright, and a correlation of +1 means both sides carry the same signal.

home-fade = Crossfade
    .title = Fade between albums.
    .curve = The next song comes in while the last one fades out, for up to 12 seconds. It's an equal-power fade, so the join holds its loudness: both songs sit at -3 dB where the curves cross.
    .album = When you play consecutive tracks on the same album, rox leaves the join alone. A concert plays straight through.
home-fade-tracks =
    .out = Outgoing track
    .in = Incoming track
home-fade-plot = Two tracks overlapping in a crossfade
# Two buttons: where the next track in the queue comes from.
home-fade-next = Next track
    .other = From another album
    .same = Same album
# A switch named after the rox setting, showing its state.
home-fade-inside = Fade Inside Albums
    .on = On
    .off = Off
# Under the drawing, followed by a number of seconds.
home-fade-overlap = Overlap
home-fade-gapless = Gapless join, no overlap

home-gain = ReplayGain
    .heading = Set the volume once.
    .body = Track ReplayGain keeps a shuffled queue at a consistent listening level. Album mode preserves the difference between a quiet intro and the loud track after it.
    .measured = rox reads the gain tags, Opus R128 gains included, and measures untagged files itself against -18 LUFS. Preamp lifts the whole library back up, and each track's tagged peak caps the boost so it never clips.
home-gain-levels = Example track levels
# The rox setting and its three choices.
home-gain-mode = Level By
    .off = Off
    .track = Track
    .album = Album
home-gain-preamp = Preamp
# Small tag beside the first two example tracks.
home-gain-album = Album
home-gain-hint = Four example tracks, the first two from an album measured at { $album } LUFS. Solid bars are what plays, the dashed line is the { $reference } LUFS reference plus Preamp, and a tick marks each peak. A dotted value is held back by its peak.

# Output device settings: Exclusive Mode and Sample Rate.
home-out = Output
    .title = Skip the system mixer.
    .body = Exclusive Mode claims the output device for rox alone on ALSA, WASAPI and CoreAudio, and runs it at the file's own rate where the hardware takes one. On Windows it's still marked experimental. Shared plays through the desktop's mixer with everything else.
    .status = The output status says what the device accepted and whether anything resampled the file. When a rate does have to change, rox converts it with a 128-tap windowed sinc filter.
home-out-path = Signal path
home-out-file = File
home-out-mode = Mode
    .shared = Shared
    .exclusive = Exclusive
home-out-rate = Sample Rate
    .follow = Follow the file
# The four boxes of the signal path, after File.
home-out-node =
    .resampler = Resampler
    .mixer = System mixer
    .device = Device
# Shown in the resampler box when the rates match.
home-out-pass = Passthrough
home-out-mixer =
    .in = In the path
    .out = Bypassed
# Over a copy of the status line rox shows in its audio settings.
home-out-example = Example status
home-out-native = The playing file is { $rate } Hz, so nothing is resampling it
home-out-resampled = The playing file is { $rate } Hz, resampled to reach the device
home-out-plot = Signal path from the file to the device

# L is the default keyboard shortcut and stays as it is.
home-ab = A-B Repeat
    .title = Loop the hard part.
    .body = Press L where a passage starts and again where it ends. rox loops it with no gap at the splice for as long as you need. A third press clears the marks and the track plays on.
    .keys = The loop can be as short as a quarter of a second, and L rebinds like every other shortcut in rox.
# Followed by the example track's length.
home-ab-track = Example track
home-ab-start = Start (A)
home-ab-end = End (B)
home-ab-loop = Loop length
home-ab-plot = An example track's waveform with the looped passage marked

# Five tabs, each with a looping capture from rox beside it. The value of
# home-composition is also set large down the side of the section. Each tab's
# .title is set very large and should wrap to two lines like the others, so
# keep them about as short. Ember is a renderer and Rings, Mandala and Jets
# are its scenes; Critters is a workspace; Cream of the Crop is a preset pack.
# These names stay as they are. Renderer panel, Canvas panel, Shader panel,
# Rescan, Album Color and Song Theming are names in the rox app: use the app's
# own translation for them.
home-composition = Composition
    .tabs = Kinds of visuals
# Link under the Canvas, Milkdrop and Shaders tabs to the visualizer page.
home-visuals-more = Explore visuals and signals

home-renderers = Renderers
    .title = Hand the beat to a renderer.
    .body = Use an external program to draw visuals that respond to the music. Show its output in a panel, on a canvas or behind the player.
    .alt = Ember's Rings scene responding to Kosmonaut by Meganeko
    .more = How renderers install and run

home-canvas = Canvas
    .title = Build a stage for the song.
    .body = Place panels, images, text and shaders at different depths in a Canvas. Animate them over time or in response to the music.
    .alt = Five Canvas items at different depths under one camera over a receding floor: a grid of panels, an image, a shader, a render target and the text %title%. A time route turns the image.

# Labels inside the Canvas figure. Each is the app's own name for the thing.
home-canvas-fig =
    .grid = Grid
    .image = Image
    .text = Text
    .shader = Shader
    .target = Render Target
    .camera = Camera
    .fov = Field of View
    .stage = Stage
    .time = Time
    .sine = Sine
    .rotation-y = Rotation Y

home-milkdrop = Milkdrop
    .title = Classic presets, docked.
    .body = A Milkdrop panel renders presets through libprojectM, and it docks, tabs and pops out like any other panel. The same engine runs as a backdrop behind every window, over the blurred cover art.
    .packs = rox ships eighteen presets of its own. Drop a pack such as Cream of the Crop into the presets folder and hit Rescan. Album Color shifts a preset's hues toward the cover.
    .alt = A Milkdrop preset drawing curls of gold light over a dark ground, in colours that follow the workspace the page is wearing

# The Milkdrop figure's controls. rox's own words, from milkdrop-random and milkdrop-presets.
home-milkdrop-fig =
    .random = Random Preset
    .presets = Presets

home-shaders = Shaders
    .title = Put a shader on any panel.
    .body = Use WGSL to change how a panel or the whole window is drawn. A shader can sample the pixels of a panel to add effects like glow or glass.
    .alt = A movable lens distorts a close-up of the selected workspace

# { workspace-count } renders the number of shipped workspaces as a word.
home-theming = Theming
    .title = Wear a look, or make one.
    .body = A workspace is a whole look in one file: layouts, palette and appearance, with the shaders and signals it uses. rox ships with { workspace-count }, each in dark and light, and Song Theming can tint the palette toward the playing cover.
    .share = Change one, then export it from the Workspace settings page as a `.roxw` file for someone else to apply.
    .grid = The workspaces that ship with rox
    .more = Six ways to set rox up

# The four files rox makes and takes, one record jacket each. _..._ is set
# slanted.
home-exchange = Make it. _Pass it on._
    .body = Share a file directly or browse the in-app Add-ons window. Plugins and renderers start switched off so you can review their access first.
home-exchange-workspace = Workspace
    .body = Export the whole player layout from Settings. Its palette, fonts, images and shaders travel with it.
    .link = Explore workspaces
home-exchange-object = Object
    .body = Select a canvas group and choose Export Object. A friend can drop your lyric overlay into their own scene.
    .link = Build a canvas
home-exchange-plugin = Plugin
    .body = Bring a catalogue into the library. Start with the Internet Archive example and adapt its shelves and search.
    .link = Open the example
home-exchange-renderer = Renderer
    .body = Turn signals from the music into a moving picture. Use it in a panel, behind the library or on a canvas.
    .link = Write a renderer
home-exchange-browse = Browse add-ons

# Eight tasks as questions. The value is the task, `.body` how rox does it and
# `.link` the page that goes further.
home-guides = Beyond the play button.
home-guides-more = More about rox
# The four headings the eight tasks are paired under, set small in capitals.
home-guides-group =
    .library = Your library
    .albums = Whole albums
    .sources = Other sources
    .programs = Other programs
home-guide-tags = Fix the tags on a box set
    .body = Open Library Health to find the discs with no year or a gap in their track numbers. Select the whole set, preview a find and replace, then write the changes back to the files. If you're starting from bare filenames, guess the tags from the filename pattern or look the release up on MusicBrainz.
    .link = Batch editing and ratings
home-guide-cue = Play a whole-disc FLAC one track at a time
    .body = Put a cue sheet beside the rip. Each song gets a row in your library so you can queue just the encore or play the whole show gaplessly. The original file stays intact.
    .link = How cue sheets work
home-guide-gapless = Keep a live album gapless
    .body = Switch on crossfade for your shuffled queue. rox leaves consecutive tracks on the same album alone. Use album ReplayGain to keep the dynamics of the show intact, or switch to exclusive output and check the format your DAC accepted.
    .link = ReplayGain, EQ and bit-perfect output
home-guide-ear = Build a queue by ear
    .body = Ask rox to analyse the audio in your collection. It measures tempo and other qualities on your machine, then sorts tracks by how similar they sound. For a recurring mix, write the search as a smart playlist. New matches turn up as you add music.
    .link = More library tools
home-guide-server = Play music from your server
    .body = Connect a Subsonic or OpenSubsonic server and browse its catalogue alongside your files. For other sources, install a plugin from Add-ons. Review the folders and hosts it requests before switching it on. Its tracks go into the same queue.
    .link = Servers, stations and plugins
home-guide-radio = Rewind a radio station
    .body = Paste a stream URL or pick a station from the directory. Pause the broadcast, rewind the live buffer, or turn on capture to save whole songs in the station's format with tags and cover art.
    .link = Stations and the live buffer
home-guide-stream = Send lyrics to a stream
    .body = Keep the queue and library on your desktop. Send just the synced lyrics, cover or spectrum on a transparent background through Spout on Windows or Syphon on macOS. For an audio-only broadcast, rox can feed an Icecast mount.
    .link = Six ways to set rox up
home-guide-script = Control rox from a script
    .body = Use the local JSON-RPC socket to search the library, add songs to the queue or update your status bar when a track changes. An optional MCP proxy exposes the same controls to an AI client. It starts off disabled.
    .link = Control and automation

## The benchmarks: the home page's panel, the tables on other pages and /benchmarks

benchmark-system = System
benchmark-size = Library size
benchmark-drive = Drive
benchmark-figure = Figure
# $tracks is the library's size, already formatted. SSD and HDD stay as they are.
benchmark-size-tracks = { $tracks } tracks
benchmark-ssd = SSD
benchmark-hdd = HDD
# A library and the drive it was on, as a phrase that goes into the sentences below as $library.
benchmark-on-ssd = { $tracks } tracks on an SSD
benchmark-on-hdd = { $tracks } tracks on a hard drive
# $library is one of the two above and $system is Linux or Windows.
benchmark-where = { $library }, { $system }.
benchmark-caption = Music players on { $system } with { $library }
benchmark-player = Player
# The label of the small arrow beside a player's name, which opens that player's own site.
benchmark-site = { $player } website
benchmark-window-up = Window up
    .sub = Launch to the first window.
benchmark-loaded = Fully loaded
    .sub = Launch until the player stops working.
benchmark-memory = Memory
    .sub = Half a minute after launch, nothing playing.
benchmark-idle-cpu = Idle CPU
    .sub = Share of one core, window open, nothing playing.
benchmark-import = First import
    .sub = A folder it has never seen, until it goes quiet.
benchmark-all = Every figure
    .sub = Lower is better. Pick any figure to rank the players by it.
    .back = All figures
# Where rox stands among the players for one figure: "2nd of 5".
benchmark-rank = { $place ->
        [1] 1st
        [2] 2nd
        [3] 3rd
       *[other] { $place }th
    } of { $count }
# Followed by each launch's figure.
benchmark-launches = { $player }, { $count } launches
benchmark-cpu-time = CPU time
benchmark-read = Read
benchmark-tracks = Tracks
benchmark-note-m4a = Left out part of the library. The missing files are m4a.
benchmark-note-partial = Left out part of the library.
benchmark-note-entries = Lists some files as several entries, so its track count isn't comparable.
benchmark-note-restart = Showed an empty library after the import until it was restarted.
benchmark-note-busy = The PC was doing other work during this import.
benchmark-note-rescan = Scans the library again at every start.
# A figure in the table that beats rox's. .key is the line under the table.
benchmark-ahead = Ahead of rox
    .key = Figures in bold are ahead of rox.
benchmark-how = How these were measured
benchmark-more = All benchmarks and the data

# $system is Linux or Windows. $library is benchmark-on-ssd or benchmark-on-hdd.
benchmark-method = I measured all of these myself, on one machine (Ryzen 9 5950X) running { $system }, with the same { $library }. Every player went through the same harness. Window up, fully loaded and memory are the median of five launches with the library already imported. "Fully loaded" is when CPU use settles after launch.
    .linux = Memory is PSS across the full process tree. Idle CPU is a player with its window visible and nothing playing, over the half minute after it loads.
    .windows = Memory is the private working set of all the player's processes.
    .import = The first import is one run, from an empty profile until the player goes quiet.
    .left-out = These players left out part of the library.
# The same notes on the home page, behind the info button: the setup, then what each
# figure's one-line description leaves out. $system and $library as in benchmark-method.
benchmark-sheet = One machine (Ryzen 9 5950X) running { $system }, with { $library }. I ran every player through the same harness myself.
    .launches = Median of five launches.
    .memory-linux = PSS across the full process tree.
    .memory-windows = The private working set of all the player's processes.
    .idle = Measured over the half minute after it loads.
    .import = One run, from an empty profile.

## The download button, wherever it appears

download-cta = Download rox
# %s is where enhance.js puts the detected platform name. Keep it: the script
# has no locale and can only substitute, so the word order has to be here.
download-cta-detected = Download for %s
download-all = All downloads
download-packaged = On Arch or NixOS? [Install it from the AUR or the Nix flake](/download#packages) instead.
download-meta = [all downloads](/download)
    .platforms = Linux, macOS, Windows

## Download counts

# Counts come off the GitHub releases API, so they cover the release assets and
# nothing packaged elsewhere, which is what the note says out loud.
stats-all-time = All time downloads: { $count }
stats-title = Downloads by release
stats-title-week = Downloads by week
stats-view-week = Week
stats-view-release = Release
# The native tooltips on one segment of a platform's strip.
stats-tip = v{ $version }, { $date }, { $count } downloads
stats-tip-week = week of { $date }, { $count } downloads
stats-note = Counted from the release files on GitHub, oldest on the left. That includes installs of rox-player-bin from the AUR, which downloads the Linux tarball. Copies built from source, through the AUR or the Nix flake, aren't in the total.
stats-note-week = Weeks run Monday to Sunday. The one in progress isn't shown.

## Download

download-title = Download rox for Linux, macOS or Windows
    .description = Download rox free for Linux, macOS or Windows. Pick your platform and format, no account. Open source under the AGPL.
    .image-alt = The rox logo above the words: download rox for Linux, macOS or Windows. Below them, the rox player with album art and a playlist

download-h1 = Download rox
    .lede = Pick your platform and format. No account, nothing running in the background when it's closed.

download-released = released { $date }
download-notes = release notes
download-missing = No { $platform } build in this release. [Check the releases page](@releases).
download-channel-stable = Latest
download-channel-candidate = Pre-release
    .body = A preview of the next release, published ahead of it so the last bugs get found before it ships. Take it if you'd like to help test, and rox updates you to the release when it lands.

install-linux-tarball = Unpack it anywhere and run `./rox`.
install-linux-deb = Install it with `apt install ./rox_*.deb`.
install-linux-appimage = `chmod +x` it and run it. The first launch offers a menu entry.
install-linux-flatpak = Install the bundle with `flatpak install --user`. Its runtime comes from Flathub.
install-linux-note = On Arch or Nix? Install it from [your package manager](/download#packages).
install-macos-1 = Open the DMG.
install-macos-2 = Drag rox into Applications.
install-windows-installer = Run the setup. rox lands in your Start menu.
install-windows-portable = Unzip it anywhere and run `rox.exe`.

download-btn-tarball = Download Tarball
    .short = Tarball
download-btn-deb = Download .deb
    .short = .deb
download-btn-appimage = Download AppImage
    .short = AppImage
download-btn-flatpak = Download Flatpak
    .short = Flatpak
download-btn-dmg = Download DMG
download-btn-portable = Download Portable
    .short = Portable
download-btn-installer = Download Installer
    .short = Installer
# Under the cards while ARM64 is picked.
download-arm = The Linux and Windows builds for ARM64 haven't been tested on ARM hardware, so please [report what you find](@issues).

download-packages = Package managers
    .body = Two routes that keep rox updated alongside the rest of your system.

package-aur =
    .scope = AUR, from source or prebuilt
    .body = Three packages, all co-maintained by the rox author: `rox-player` builds the latest release from source, `rox-player-bin` installs that release prebuilt, and `rox-player-git` builds the tip of main. Any AUR helper works, or clone the package and run `makepkg -si` yourself.
    .link = rox-player on the AUR

package-nix =
    .scope = straight from the flake
    .body = The repo is a flake. The first command runs rox without installing anything, the second puts it in your profile. On NixOS, add the flake as an input and pull in `packages.default`, or use the overlay it exports.
    .link = flake.nix

download-cli = Running it from a terminal
    .body = Pass rox files or folders and it plays them now, replacing what's loaded. Folders expand to the audio files directly inside them.
    .files = Pass it one of its own files and rox opens that instead: a `.roxw` workspace, a `.roxo` canvas object, a `.roxp` plugin or a `.roxr` renderer. Double-clicking the file or dropping it on the window does the same. Opening one never applies, places or runs anything: a workspace joins your saved ones and asks before it replaces the look, an object is offered to the canvas in front, and a plugin or renderer lists on its settings page switched off.
    .flags = `--enqueue` (or `-e`) appends to the up-next queue instead of playing. `--portable` keeps the library, settings and caches in a `rox-data` folder beside the executable for that run. To stay portable across launches, drop an empty file named `portable` next to the executable, or turn on Portable Mode under Settings > Application.

download-build = Building it yourself
    .body = With Nix, `nix develop` then `cargo run` gets you a dev shell carrying the Rust toolchain and the libraries gpui loads at runtime. Without Nix you need stable Rust, cmake and gpui's system libraries from your distro, plus one run of the two vendor scripts. The [development section of the README](@readme-dev) has the full list.

## Workspaces

workspace-default = What rox looks like out of the box: translucent surfaces, art tinting off. Its Cinema button swaps the panels for Milkdrop on a canvas under one line of synced lyrics.
    .alt = The Default rox workspace: a cover art grid beside a playlist with star ratings, an amber waveform seek bar along the bottom and tabs for biography, lyrics and metadata.

workspace-foobar = The layout this whole project is an argument with. Opaque, dense, OS decorations on, menubar where it always was.
    .alt = The Foobar rox workspace: a classic foobar2000 layout with a menubar, artist and album filter columns, a dense track table with play counts and ratings, and cover art bottom left.

workspace-catrox = The CaTRoX foobar2000 skin you know and love that started it all.
    .alt = The CaTRoX rox workspace: the foobar2000 skin recreated, with a circular CD render of the cover, a metadata field list down the left and album-grouped tracks with rating dots.

workspace-llama = WinAmp, in the way you remember it rather than the way it was. Tahoma, dark, no chrome.
    .alt = The Llama rox workspace: a Winamp-style dotted spectrum analyzer across the top, green transport controls and a dense track list below, with no window chrome.

workspace-metro = Flat panels and comfortable rows with art theming on, so the palette follows whatever cover is playing.
    .alt = The Metro rox workspace: a full-width grid of album covers with titles beneath, and an artist biography panel on the right carrying a photo, genre tags and listener counts.

workspace-phosphor = Monospace everything. Consolas, no cover in Search, a terminal that happens to play music.
    .alt = The Phosphor rox workspace: green-on-black monospace throughout, a folder tree beside a track table and a green waveform across the bottom, like a terminal that plays music.

workspace-critters = The whole app as a 1-bit print. An ordered dither over every surface, tones crushing with the sub-bass, and a noise wall behind the panels that moves with the song.
    .alt = The Critters rox workspace: the entire window rendered in black-and-white ordered dither, with a curved shelf of album covers over a seek bar, transport row, waveform strip and track table, all sitting on a shifting field of noise.

workspace-diffuse = Just the album that's playing, over a soft wash of its own cover. Monochrome on purpose, so the art carries the colour, and the library waits in a drawer on the right edge. The buttons and the volume fade out while the pointer rests.
    .alt = The Diffuse rox workspace: one large album cover filling the left of the window against a blurred gradient of the same art, with the track title, artist and album beside it over a thin seek line, a row of transport buttons and a volume slider.

workspace-evergreen = A home page for your own library: a navigation rail on the left, shelves of what you've been playing and what just arrived, and Now Playing on the right. The green accent takes on the colour of each cover.
    .alt = The Evergreen rox workspace: a dark green navigation rail listing songs, albums, artists and playlists, a home page with a greeting, listening stats and rows of album covers, and on the right the playing track's cover above Next up.

## More

more-title = More about rox
    .description = Pages off the main nav: the foobar2000 comparison, what to look for in a player for a local library, and how rox runs on Linux, macOS and Windows.

more-lede = The pages that don't belong in the nav, kept somewhere findable instead of deleted.

more-why = Why these are here
    .p1 = These exist to be found. Someone searching for a foobar2000 alternative on Linux in { $year }, or working out which player survives a library this size, should land somewhere that answers them rather than on a homepage written for people who already know what rox is.
    .p2 = They're off the nav on purpose. The main site is three pages: what rox is, how to get it, what it looks like. Stacking the rest into the header would make the thing you came for harder to find, which is a bad trade for everyone who arrived already knowing.
    .p3 = You might know all of this about rox and foobar2000 already. Plenty of people landing here won't, and they're who these are for. Each one says where rox loses as well as where it wins, and repeats nothing you'd get from the [homepage](/).

more-pages = The pages
more-closer = If you'd rather skip all of it, the [download page](/download) is two clicks from a running player, and the [source](@repo) is the most honest documentation here.

## The pages off the nav, as the hub and the sitemap list them

page-foobar2000-alternative = The foobar2000 alternative
    .blurb = What foobar2000 got right, where it leaves you, and what rox does about it. Includes where foobar2000 is still ahead.

page-catrox = CaTRoX, rebuilt native
    .blurb = The foobar2000 theme that started this, who made it, and what it took to get the look running without Windows underneath.

page-nekorox = NekoRoX, and where it went
    .blurb = The CaTRoX fork I maintained for a decade, why it stopped, and which of its panels exist in rox today. Includes AlphaRoX, the light one.

page-music-visualizer = The visualizer, and the layer under it
    .blurb = Spectrum and waveform panels, Milkdrop presets through projectM, WGSL shaders, a canvas that moves with the music, renderers, and the named signals off the audio that drive them.

page-cue-sheets = FLAC and CUE rips
    .blurb = A whole-disc image and its sheet, indexed as real tracks that seek, sort, scrobble and run gaplessly into each other.

page-mp3tag-alternative = An Mp3tag alternative for Linux
    .blurb = Batch edits, a per-file grid, and a write path that copies, verifies and renames rather than editing your files in place.

page-musicbee-alternative = A MusicBee alternative
    .blurb = What MusicBee does that rox does not, what rox does that MusicBee cannot, and why the honest answer depends on your OS.

page-replaygain = ReplayGain, and what it costs
    .blurb = What ReplayGain actually does, track versus album gain, measuring the files nobody tagged, and why turning it on means giving up bit-perfect.

page-control = A player you can build on
    .blurb = The JSON-RPC control socket, the events it pushes, the MCP proxy, and the Icecast stream out, and how the pieces add up to your own front end.

page-plugins = Plugins, and what they bring in
    .blurb = How plugins bring outside music into rox and renderers draw pictures in it: installing a package, the sandbox, what switching one on approves, the Add-ons window, and how to write your own.

page-best-music-player = The best music player for a local library
    .blurb = What actually separates players once your library is real, and how the field measures up on a 60,000-track collection.

page-linux = rox on Linux
    .blurb = AUR and Nix, Wayland and X11, ALSA exclusive output, MPRIS media keys, and benchmarks against six other Linux players.

page-windows = rox on Windows
    .blurb = A setup or a portable zip, WASAPI exclusive output, and an honest read on competing with foobar2000 on its home turf.

page-macos = rox on macOS
    .blurb = Apple Silicon, signed and notarized, menus in the system bar, CoreAudio exclusive output.

page-stream = Music that isn't on your disk
    .blurb = A Subsonic server mirrored into the library, radio stations with a rewind buffer and song capture, scrobbling, and the Icecast stream out.

page-setups = Six ways to set it up
    .blurb = A tagging desk, a listening room, a mini player, a visuals rig, a remote-controlled player and a portable copy, each with the panels, windows and settings it takes.

page-benchmarks = Benchmarks
    .blurb = Launch, memory, idle CPU and first import for rox and ten other players on Linux and Windows, with every run as a CSV file.

page-made = How rox is made
    .blurb = What rox is written in, how it's tested, measured and released, what it sends over the network, and who writes it.

## Not found

notfound-title = Page not found
    .description = That page does not exist on rox.music.
notfound-h1 = Nothing here
notfound-nav = Recovery

## The three platform pages, shared frame

platform-breadcrumb = rox on { $platform }
platform-limits = What it can't do on { $platform }
platform-closer = Point it at your library
    .body = Free and open source under the AGPL. No account, and nothing running in the background when it's closed.
platform-more = More on [what it looks like](/#looks), the [full foobar2000 comparison](/foobar2000-alternative), or what the exclusive output above is actually doing, under [ReplayGain and bit-perfect](/replaygain).

## Linux

linux = rox - a native music player for Linux
    .description = A native Linux music player for large local libraries. On the AUR and as a Nix flake, Wayland and X11, ALSA exclusive output and MPRIS media keys.
    .image-alt = The rox logo above the words: a music player for Linux that was built for Linux. Below them, the rox player in its Phosphor look, green monospace text with a track list above a seek bar and a waveform
    .h1 = A music player for Linux that was built for Linux
    .lede = Not a port, not an Electron wrapper, and not foobar2000 under Wine. One native binary that treats Linux as a first-class target rather than the third one.
    .aside = Exclusive output that reports back what the sound card actually agreed to rather than what you asked it for, and a look you can build here and hand to someone running Windows. If that's the sort of thing Linux has had you going without, this is where it lives.
    .siblings = Same player on [Windows](/windows) and [macOS](/macos).

linux-why = The problem it was written for
linux-why-1 = The good Linux players each give up something. Tauon's tagging is shallow. Strawberry isn't composable. Quod Libet isn't something anyone would theme. The stack that does panels, deep tagging and a theming story all at once has been stuck on Windows for twenty years.
linux-why-2 = Running that stack through Wine works until it doesn't. A skin like CaTRoX is held together by stacked workarounds and, in places, Internet Explorer rendering inside panels. Through a translation layer it becomes obvious how much is luck, and every OS update is a chance to find out.
linux-why-3 = rox is that shape written natively: around fifty panel types you arrange yourself, tag editing you can trust with a real collection, and themes that travel as a single file.

linux-install = Installing it
linux-install-1 = On Arch, the AUR has `rox-player`, which builds the latest release from source, `rox-player-bin`, which installs it prebuilt, and `rox-player-git`, which builds the tip of main. The author co-maintains all three. Any helper works, or clone and run `makepkg -si` yourself.
linux-install-2 = The repo is also a flake, so Nix and NixOS get it without a package step. The first command runs rox without installing anything, the second puts it in your profile.
linux-install-3 = Everywhere else, unpack the tarball and run `./rox`. One binary, no installer, nothing left behind when you delete it.

linux-display = Wayland and X11
linux-display-1 = Both, natively, through gpui. Window decorations are a per-workspace setting rather than a compile-time decision, so you can run server-side decorations on one layout and a borderless one on the next without restarting into a different build.

linux-alsa = Exclusive output through ALSA
linux-alsa-1 = Exclusive mode opens the sound card directly as `hw:CARD=x,DEV=n`. That is the one ALSA name with no dmix, no plug and no sound server anywhere in the path, which is what makes it the only route that will refuse a rate it can't do rather than quietly resampling to something else.
linux-alsa-2 = The trade is the honest one: while rox holds the card in exclusive mode, it holds it. Nothing else on the system plays through that device until you stop. rox tells you what the hardware actually agreed to rather than what you asked for, so a mismatch shows up as a number instead of as a suspicion.
linux-alsa-3 = Shared mode is the default and behaves like every other application on your desktop.

linux-desktop = Desktop integration
linux-desktop-1 = Media keys and now-playing come through a real MPRIS service, so playerctl, the GNOME and KDE media widgets, and anything else speaking `org.mpris.MediaPlayer2` all see it without configuration.
linux-desktop-2 = The tray icon goes on the bus through StatusNotifierItem, which is what makes quit-to-tray safe: if no SNI host is running to receive it, closing the last window quits instead of stranding a headless process you can't get back to.

linux-benchmarks = Benchmarked against Linux players
linux-benchmarks-1 = Six of the players in the [benchmarks](/benchmarks) are Linux software: Elisa, fooyin, Quod Libet, Strawberry, Museeks and Tauon. They all ran on one machine with the same two libraries. With 60,000 tracks on a hard drive, rox is the first to a window, the first to finish loading and uses the least memory.

linux-limit-arch = x86_64 only. There is no aarch64 Linux build, so ARM boards and Asahi need a source build.
# Stands in for linux-limit-arch when the release carries ARM builds.
linux-limit-arm = The ARM64 builds haven't been tested on ARM hardware.
linux-limit-plugins = [Plugins](/plugins) add music sources, lyrics, tag lookups, artist info and menu actions, and renderers draw pictures in a panel, on a canvas or behind the window. On Linux both run in a sandbox that holds them to what their card lists. Neither can process audio or add a new kind of panel, so nothing here replaces a foobar2000 component that does either.

## Windows

windows = rox - a music player for Windows, installed or portable
    .description = A native Windows music player for large local libraries. A setup or a portable zip, WASAPI exclusive output, deep tag editing, and panels you compose yourself.
    .image-alt = The rox logo above the words: a music player for Windows, from someone who left Windows. Below them, the rox player in its Llama look, with a Winamp-style spectrum analyzer above a green track list
    .h1 = A music player for Windows, from someone who left Windows
    .lede = Windows is foobar2000's home and it is very good there. This page is honest about that, and about the specific reasons you might still want rox.
    .aside = Whatever you build here is one file, and it opens the same on the Linux or Mac machine sitting next to it. If a setup you spent a weekend on has ever been stranded on one operating system, that's the part worth an afternoon.
    .siblings = Same player on [Linux](/linux) and [macOS](/macos).

windows-awkward = Start with the awkward part
windows-awkward-1 = If you run Windows, your foobar2000 setup is configured the way you like, and it has been stable for years, rox is not an upgrade. foobar2000 has two decades of components, a smaller footprint, and no surprises left in it. Pretending otherwise on a page like this would be an easy way to waste your afternoon.
windows-awkward-2 = The reasons to look anyway are narrow and real. You want the same player and the same layout on the Linux or Mac machine you also use. You want the source to be readable and the licence to be AGPL rather than closed freeware. Or you want a theming story where a whole look is one file you can send to someone, instead of a folder of components, configs and scripts that only reassembles on your machine.

windows-install = Installing it
windows-install-1 = Run the setup and rox lands in your Start menu, and each new version upgrades it in place. Or unzip the portable build anywhere and run `rox.exe`, which leaves no uninstaller entry at all. Either way there's no service, and nothing keeps running in the background once it's closed.
windows-install-2 = Portable mode keeps the library, settings and caches in a `rox-data` folder next to the executable, so the whole thing lives on a stick. Pass `--portable` for one run, or drop an empty file named `portable` beside the executable to make it permanent.
windows-install-3 = The setup is code-signed, and so are `rox.exe` and `rox-mcp.exe` in both the setup and the portable build.

windows-wasapi = Exclusive output through WASAPI
windows-wasapi-1 = Exclusive mode takes the endpoint in WASAPI exclusive, which puts the file's own rate and bit depth in front of the converter with nothing in between. rox reports back what the device actually accepted, so if the hardware quietly refused your 192 kHz you find out from a readout rather than from a forum argument.
windows-wasapi-2 = While it holds the endpoint, nothing else on the machine plays through that device. That is what exclusive means and it is the reason it isn't the default.

windows-integration = The rest of the Windows integration
windows-integration-1 = Media keys and the now-playing overlay come through SMTC, the same system surface built-in apps use, so the volume-key panel shows the track and the transport buttons work.
windows-integration-2 = There is a tray icon with quit-to-tray, so closing the last window leaves the music playing rather than ending it, and the icon is the way back in. A workspace can also take the window frame off, or keep the frame and drop only the resize border, which leaves the shadow, the snap layouts and Win+arrow intact and gives up the edge drag alone.

windows-renderers = Renderers, after Spout
windows-renderers-1 = Spout is how VJ software on Windows hands live frames from one program to another, and rox's renderers take that idea: one program draws, rox shows. A renderer draws a Renderer panel, a target on a [canvas](/music-visualizer) or the window's backdrop, fed the music's signals, so a picture rox's own shaders can't make, like a 3D scene, can come from a program built for it. The frames travel over rox's own channel, a block of shared memory it lends the renderer, and rox can also lend it a Direct3D 11 texture to draw into. A renderer runs in an AppContainer of its own, and the card you switch it on with lists what it asks for. rox also speaks Spout itself. A panel like the lyrics, the cover or the spectrum can go out as a Spout sender with a transparent background for OBS or Resolume to pick up, and a Renderer panel, a canvas target or the backdrop can show any Spout sender on the same computer. [How renderers work](/plugins#renderers).

windows-limit-arch = x86_64 only. There is no ARM64 Windows build.
windows-limit-arm = The ARM64 builds haven't been tested on ARM hardware.
windows-limit-plugins = [Plugins](/plugins) add music sources, lyrics, tag lookups, artist info and menu actions, and renderers draw pictures in a panel, on a canvas or behind the window. Neither can process audio or add a new kind of panel, so a foobar2000 component that does either has no equivalent here. Both run in a sandbox, an AppContainer of their own, which can't stop them reading the registry or anything on a FAT or exFAT drive. The card names both. With rox's data folder on a FAT, exFAT or network drive, rox can't sandbox at all, and the card says the plugin or renderer runs with your permissions.

## macOS

macos = rox - a native music player for macOS
    .description = A native macOS music player for large local libraries. Apple Silicon, signed and notarized, CoreAudio exclusive output and deep tag editing.
    .image-alt = The rox logo above the words: a native music player for macOS. Below them, the rox player in its Evergreen look, with a home page of album covers and the playing track's art on the right
    .h1 = A native music player for macOS
    .lede = foobar2000 has a real Mac build now. What it doesn't have on the Mac is the reason people configured it on Windows.
    .aside = Menus where macOS puts them, around fifty panel types to arrange however you like, and { workspace-count } complete looks a click away on the welcome window. If configuring the player is the part you actually enjoy, that's what's here.
    .siblings = Same player on [Linux](/linux) and [Windows](/windows).

macos-gap = The gap on the Mac specifically
macos-gap-1 = foobar2000 v2 ships an official macOS version, and this page isn't going to pretend it doesn't. The catch is that the component and skin ecosystem, the thing that made a Windows install worth a weekend of configuring, is Windows-side. On a Mac you get the player without the ecosystem that justified choosing it.
macos-gap-2 = rox puts the composition and theming back: around fifty panel types arranged how you want, duplicated with their own configs, popped out into real windows, and a whole look stored as one shareable file. One of the { workspace-count } shipped workspaces is a CaTRoX recreation, which is a fair statement of what it's aiming at.

macos-install = Installing it
macos-install-1 = Open the DMG and drag rox into Applications. Releases are code-signed with an Apple Developer ID and notarized, so Gatekeeper lets it open without a right-click-open dance or a trip to the security pane.

macos-native = It behaves like a Mac application
macos-native-1 = The menus live in the system menu bar where macOS expects them, not in a bar drawn inside the window. The green button does native fullscreen, and holding Option gets you zoom instead.
macos-native-2 = Closing the last window leaves rox in the dock rather than quitting, which is the platform convention and the macOS half of the quit-to-tray behaviour.

macos-coreaudio = Exclusive output through CoreAudio
macos-coreaudio-1 = Exclusive mode drives the device through CoreAudio at the file's own rate, and reports what the hardware agreed to rather than what was requested. Useful mostly if you have a DAC worth the trouble, and off by default because taking a device away from the rest of the system should be a decision you made on purpose.

macos-renderers = Renderers, after Syphon
macos-renderers-1 = Syphon gave Mac VJ software a way to pass live frames from one program to another, and renderers bring that split into rox. A renderer is a separate program that draws a Renderer panel, a target on a [canvas](/music-visualizer) or the backdrop behind every panel, with the music's signals as its input. Its frames reach rox through shared memory rox lends it, a channel of rox's own. It runs under a Seatbelt profile that keeps your files, the clipboard and your other apps out of its reach, and its card lists what it asks for. rox also speaks Syphon itself. A panel like the lyrics, the cover or the spectrum can go out as a Syphon server with a transparent background for OBS or Resolume to pick up, and a Renderer panel, a canvas target or the backdrop can show any Syphon server on the same Mac. [How renderers work](/plugins#renderers).

macos-limit-silicon = Apple Silicon only. There is no Intel build, so an Intel Mac needs a source build.
macos-limit-xcode = Building from source needs Xcode, nix or not: gpui compiles Metal shaders at build time and nix cannot ship Apple's Metal toolchain.
macos-limit-plugins = [Plugins](/plugins) add music sources, lyrics, tag lookups, artist info and menu actions, and renderers draw pictures in a panel, on a canvas or behind the window. Neither can process audio or add a new kind of panel, so a foobar2000 component that does either has no equivalent here. Both run in a sandbox, a Seatbelt profile that holds them to what their card lists, as on Linux.

## Best music player for a local library

best-breadcrumb = Best music player
best-title = The best music player for a local library in { $year }
    .description = Library players are judged differently from streaming apps. Five criteria that separate desktop music players, each measured on a 60,000-track library.

best-lede = Not the best music app. Those are streaming clients and they're judged on catalog and price. This is about the smaller question: which desktop player holds up when the music is already on your disk and there's a lot of it.

disclosure = Disclosure
best-disclosure = rox is one of the players in this comparison and this is its own site, so read the criteria first and the numbers second. All five hold whether or not you end up downloading anything.

best-criteria = Five things that actually separate them

best-criterion-size = It has to survive the size of your library
    .body = Most players are demoed on a few hundred albums. The interesting failures start in the tens of thousands, where scanning takes an evening, scrolling stutters, and memory climbs until something gives. This is the one criterion you cannot evaluate from a screenshot, and it is the one that decides whether you are still using the thing in a year.

best-criterion-read = It has to read your tags properly
    .body = A header skim gets you a track name and a wrong duration. Reading deep means full tags, true durations, and each file's own codec, sample rate and bit depth. It also means files with broken tags get indexed rather than silently dropped, because a library that quietly loses 300 files is worse than one that admits it.

best-criterion-write = It has to let you write tags back
    .body = A collection that has been curated is a collection that gets edited. Batch edits, atomic writes so a crash does not truncate a file, and ratings stored in the files themselves rather than in a database you cannot take with you.

best-criterion-layout = The layout has to be yours
    .body = Preference here is genuinely personal, which is the argument for composition over a good default. Panels you arrange, duplicate with their own configs, and pop out into real windows beat any single layout somebody else picked.

best-criterion-yours = It has to be yours to keep
    .body = Local libraries are what people fall back to when a service removes an album or changes its terms. A player that answers that with an account, telemetry or a subscription has missed the point of the thing it is playing.

best-measured = What the first one looks like measured
    .body = Eleven players across Linux and Windows, two libraries, one machine, one harness. Startup and idle cost are the parts you feel every single day.

best-shortlist = The honest shortlist
    .p1 = If you're on Windows and already run [foobar2000](/foobar2000-alternative), you have the answer and have had it for twenty years. Nothing on this page beats a working foobar2000 setup on its own platform.
    .p2 = If you want something with a large plugin ecosystem and a long track record on Linux, Quod Libet and Strawberry are both real answers, and both are slower to load a library this size than they are pleasant to use once loaded. If the tagging criterion is the one you actually care about, that's written up on its own as an [Mp3tag alternative](/mp3tag-alternative), and the loudness side of criterion one is covered under [ReplayGain](/replaygain).
    .p3 = rox is the answer if you want the foobar2000 shape natively on Linux or macOS: panels you compose, deep tagging, themes as single shareable files, and a player that gets a window up in under a second against a library this size. It's new, and its [plugins](/plugins) stop at sources, lyrics, tag lookups and artist info, with renderers for visuals and nothing for DSP. Both of those are real costs.
    .aside = The five criteria above are the floor, not the ceiling. Ratings go into the files themselves through FMPS and POPM rather than a database you can't take with you, and multi-value genres merge as a library opinion instead of a rewrite of your tags. If that's the kind of thing you've been wanting out of a library, this is the one to point at your disk.

best-closer = Measure it against your own collection
    .body = The benchmark that matters is the one on your disk. Free and open source, no account, and it runs from a folder if you'd rather not install it.

## MusicBee

musicbee-breadcrumb = MusicBee alternative
musicbee-title = A MusicBee alternative for Linux and macOS in { $year }
    .description = MusicBee is Windows-only. rox is a native player for large local libraries on Linux, macOS and Windows. Includes what MusicBee still does better.
    .image-alt = The rox logo above the words: a MusicBee alternative that isn't Windows-only. Below them, the rox player in its Metro look, with a grid of album covers and the playing album's art on the right

musicbee-h1 = A MusicBee alternative that isn't Windows-only
    .lede = MusicBee's problem, from a Linux or Mac machine, is that it's excellent and it isn't there. This page is about what actually transfers and what doesn't.

musicbee-good = What MusicBee is good at
    .p1 = Breadth. It manages a large library properly, handles auto-playlists and queue automation, syncs to portable devices, does podcasts and internet radio, converts formats, and skins into something you like looking at. It's free, it's polished, and for a lot of people it's the last music player they ever needed to install.
    .p2 = It also runs on Windows and nowhere else. Wine gets you a version of it, with the usual caveat that it works until an update decides otherwise.

musicbee-gaps = What rox doesn't do
    .body = Taking this first, because it's the part that decides the question for a lot of people and burying it would waste your time.
    .close = Four real things and the list isn't padded to look honest. If two of them are part of how you use a player, stop here.

musicbee-gap-sync = **No device sync.** If you move music onto a phone or a DAP through your player, rox has no answer at all.
musicbee-gap-radio = **No podcasts.** Radio stations play and can be saved as they go, but a podcast feed isn't something rox subscribes to.
musicbee-gap-plugins = **Plugins don't change the player.** A [plugin](/plugins) adds a source to browse and play, or lyrics, tag lookups and artist info for the whole library, and a renderer draws pictures. An add-on that changed how the player itself works has to already exist in rox.
musicbee-gap-ffmpeg = **Conversion needs ffmpeg.** rox converts between formats, but it drives an ffmpeg you installed rather than carrying an encoder of its own, and it won't re-encode on the way to a device because there's no sync to re-encode for.

musicbee-transfers = What transfers, and what's better
    .p1 = The library holds up at the size MusicBee users tend to have. A parallel scanner reads full tags, true durations and each file's own codec, sample rate and bit depth rather than skimming headers, and files with unreadable tags get indexed by filename instead of silently disappearing. Tag editing is a real editor with batch edits, a per-file grid, and a [write path that copies and verifies](/mp3tag-alternative) rather than modifying originals in place.
    .p2 = The interface is the bigger difference. MusicBee gives you a good layout and some skinning; rox gives you around fifty panel types you arrange yourself, duplicate with their own configs, and pop out into real OS windows. A whole look is one file carrying layout, palette and appearance, which means the arrangement you settle on is something you can hand to someone else, or move to your other machine, rather than something that lives on one install.
    .p3 = Auto-playlists transfer. A smart playlist in rox is a saved query written in the same syntax the search box uses, with an optional sort and cap, and it re-runs every time the panel refreshes rather than holding a stale snapshot. The editor takes the query as text or as rows of rules and previews what it matches as you go, so you find out you wrote the wrong rule before you save it under a name.
    .p4 = Queue automation is here too: rox refills the queue when it runs dry, from your browse order, from the tracks you keep never getting to, or from what the current track sounds like. That last one comes from analyzing your files on your own machine, so it works on a library nothing on the internet has heard of.

musicbee-size = The size question
    .body = MusicBee is in the Windows table, run on the same machine with the same two libraries as every other player here. Switch between 10,000 and 60,000 tracks to see what your library size costs in each one.

musicbee-split = The honest split
    .p1 = Staying on Windows with a MusicBee setup that syncs your phone and feeds it podcasts? Nothing here replaces that, and switching would cost you two features rox has no version of.
    .p2 = Moving to Linux or a Mac, or already there and looking at the gap MusicBee left? That's the whole reason this exists, and the trade is specific: you give up sync and podcasts, and you get a native player with deeper tagging, a layout you build yourself, and a library that stays quick at sixty thousand tracks.
    .aside = Popping a panel into its own OS window, or handing your entire layout to someone as a single file, aren't rows in a feature comparison because there's nothing on the other side to compare them to. If that's what you've been after, rox is where it is.

musicbee-closer = Try it against your own library
    .body = Free and open source under the AGPL, no account, and it runs from a folder if you'd rather not install it. There's a [foobar2000 comparison](/foobar2000-alternative) too, if that's the setup you're actually leaving.

## CaTRoX

catrox-title = CaTRoX, rebuilt as a native player
    .description = The CaTRoX foobar2000 theme, who built it, and what it took to get that look running natively on Linux and macOS without Windows or Wine underneath it.
    .image-alt = The rox logo above the words: CaTRoX, without Windows underneath it. Below them, the rox player in its CaTRoX look, with a disc-shaped album cover beside a track list grouped by album

catrox-h1 = CaTRoX, without Windows underneath it
    .lede = rox ships a CaTRoX workspace in the box. This is the page about why, and about the people whose work it's standing on.

catrox-credit = Credit where it belongs
    .body = CaTRoX is a foobar2000 theme. The original design and colour scheme are eXtremeHunter1972's, and the edition most people have actually run is [CaTRoX_QWR](https://theqwertiest.github.io/CaTRoX_QWR/), rebuilt and maintained by TheQwertiest. rox is not affiliated with either, and nothing here is their code. The workspace below is a recreation of a look they made.

catrox-was = What CaTRoX was
    .p1 = A dense, dark, information-first layout for foobar2000: cover art rendered as a CD, a metadata field list down one side, album-grouped tracks with rating dots, and a menubar exactly where a menubar goes. It's the thing people mean when they say foobar2000 can look good, and it's most of the reason anyone put up with configuring foobar2000 in the first place.
    .p2 = It was never a skin in the sense a music player usually means. CaTRoX is a stack of components, panel scripts and configuration, assembled. That's what made it powerful, and it's also what makes it hard to move, hard to share, and easy to break.

catrox-nekorox = Where NekoRoX came in
    .p1 = rox's author ran a fork of it for years. [NekoRoX](/nekorox) was CaTRoX with a pile of custom panels, plugins and quality-of-life modules on top: tree and filter navigation, mini and micro player modes, a synced lyric panel, a cover flow, Discord presence, Last.fm tools. It has a note at the top of its README now saying it's no longer maintained, and pointing here.
    .p2 = The reason for that note is the honest content of this page. Moving to Linux full time meant running the whole assembly through Wine, and a stack held together by stacked workarounds, in places rendering Internet Explorer inside panels, does not take kindly to a translation layer. It ran. It also felt one update away from stopping, permanently, with a decade of configuration inside it.

catrox-recreation = The recreation
    .body = The CaTRoX workspace in rox is that layout rebuilt out of native panels: the circular cover render, the metadata field list, the album-grouped track list with its rating dots, the menubar. It's a look, reproduced, not a port of anything. None of CaTRoX's code exists in rox and none of it could, since rox is Rust on [gpui](@gpui) and CaTRoX is panel scripts running inside foobar2000. The wider argument with foobar2000, including the rows where it's still ahead, is on [its own page](/foobar2000-alternative).
    .after = The part that changed is what it takes to have it. In rox a whole look is a single file holding layout, palette and appearance together, so the CaTRoX workspace is one click on the welcome window, and the thing you build from it is one file you can hand to someone else. No component list, no install order, no configuration that only reassembles on the machine it was built on.

catrox-shot-alt = The CaTRoX workspace in rox: a circular CD render of the cover art, a metadata field list down the left with title, artist, album, codec and bitrate, and album-grouped tracks with rating dots on the right.

catrox-limits = What you don't get back
    .aside = What you get instead is a layout that opens on Linux and macOS without Wine anywhere near it, survives an OS update, and travels as one file. After a decade of maintaining the original, that trade is the entire reason rox exists.

catrox-limit-panels = Not every CaTRoX panel has an equivalent. rox has around fifty panel types of its own and they aren't the same fifty.
catrox-limit-youtube = No YouTube playback. CaTRoX and NekoRoX both had it through components; rox plays what's on your disk.
catrox-limit-plugins = Plugins add sources, lyrics, tag lookups and artist info, and renderers draw pictures, but neither can process audio or add a new kind of panel. Anything you'd have solved with that kind of foobar2000 component has to already exist in rox or not exist at all.
catrox-limit-fidelity = It's a recreation working from the outside. Details differ, and a pixel-exact match was never the goal.

# $others is the shipped workspace count minus this one. It used to be the
# literal "Five", which stopped being true two workspaces ago.
catrox-closer = Try it
    .body = The CaTRoX workspace ships in the box, one click away on the welcome window. { $others } others do too, including a [Foobar layout and a WinAmp-shaped one](/#looks).

## Cue sheets

cue-breadcrumb = Cue sheets
cue-title = Playing FLAC and CUE rips, one track at a time
    .description = A whole-disc image beside a cue sheet, indexed as real tracks. Each one seeks, sorts, scrobbles and plays gaplessly into the next.

cue-h1 = Cue sheets, and rips that behave like albums
    .lede = If you ripped CDs before splitting was the default, a chunk of your library is one FLAC per disc with a text file beside it. Most players either ignore the sheet or treat what it describes as second-class. Here's what rox does with it.

cue-what = What a cue rip actually is
    .p1 = One audio file holding an entire disc, and a `.cue` sheet listing where each track starts. It's the accurate way to preserve a CD, because the gaps between tracks are part of the disc and splitting throws them away. It's also the format that breaks the assumption every music library is built on, which is that one file is one track.
    .p2 = Players resolve that in one of three ways. Ignore the sheet and show a seventy-minute track. Show the sheet's tracks but keep them apart from the real library, so search, sort and playlists behave differently for them. Or make the break real and absorb it once.

cue-rows = Real rows, not fragments
    .p1 = rox indexes each span in the sheet as an ordinary row in the library, identified by its file plus its track number. Everything downstream reads it as a track, because to everything downstream it is one. Playlists snapshot it, listens attach to it, search finds it, the sort columns sort it, and none of them know that eleven rows point at the same FLAC.
    .p2 = The alternative most implementations pick is a synthetic path, `album.flac#3`, which keeps the database tidy and moves the problem onto every piece of code that later opens that path. A missed strip there is a silent bug that reads tag bytes out of nothing. A library that owns no cue sheets pays nothing for any of this: the spans live in a side table, and nothing on the hot paths reads them.

cue-playing = Playing a span like a file
    .p1 = The engine takes a span as the whole world for that track: an accurate seek to its start, a sample-accurate trim at both edges, and an end boundary that takes the same path a real end-of-file does. Gapless, crossfade, stop-after-current and loop all work without knowing spans exist.
    .p2 = The head trim is the detail that matters. An accurate seek lands on a packet boundary rather than the exact sample, so without dropping the frames between the landing and the span start, every track opens on the tail of the one before it. That's the sound of a cue implementation nobody finished.
    .p3 = Consecutive tracks of one rip share an album group, which is what keeps crossfade from fading across a disc's own gapless splices. A rip plays like the record it was cut from.

cue-scanning = Scanning, and changing your mind
    .p1 = The sheet claims its image. While a cue lists a file, that file gets no row of its own, so you don't end up with eleven tracks plus a seventy-minute duplicate. Freshness keys off whichever of the two was modified later, so editing either the sheet or the audio re-cuts the rip on the next scan. Delete the sheet and the image folds back into one plain row.
    .p2 = Metadata prefers the sheet and falls back to the image's own tags. Sheets written before UTF-8 discipline was a thing get a cp1252 fallback, because old rips are exactly the population this feature is for.

cue-ratings = Ratings that don't stamp the whole disc
    .p1 = rox normally writes ratings into the files themselves, which is the right call when a file is a track. On a cue rip it isn't: the image belongs to all eleven tracks, so a per-track write would stamp every one of them with the same stars.
    .p2 = The writer refuses the file half for these rows and the database keeps the value. Tag edits go into the sheet itself: title, artist and composer on the track's own lines, the album fields for the whole sheet. You get per-track ratings on a rip, and your image comes out of it byte-identical.

cue-outstanding = Out, for now
    .body = Waveform peaks and the acoustic analysis pass still read the whole image rather than the span. Lyrics are per file, so a rip shares one sheet. Per-span ReplayGain measurement and embedded FLAC CUESHEET blocks are both unhandled. Each is additive on top of how spans are identified, and none of them changes it.

cue-later = The parts you'd only notice later
    .aside = The measure of this isn't whether a rip plays. It's whether, a month later, anything in the library still behaves differently because it came out of an image.

cue-later-m3u = m3u export writes spans as `path#N`, and import prefers an exact path match, so a list round-trips through other software without collapsing to the image.
cue-later-scrobble = Scrobbling and now-playing dedup on the pair, so a disc's eleven tracks scrobble as eleven tracks rather than one very long one.
cue-later-listens = Listens reattach per span after a rescan, so a disc keeps its play history per track even when every span carries identical tags.
cue-later-replaygain = Only the album pair of ReplayGain values carries over. Track values written against a whole-disc image describe the disc, so they're ignored rather than trusted.

cue-closer = Point it at the shelf you never split
    .body = The scanner picks the sheets up on its first pass, alongside everything else. More on [what breaks at library scale](/best-music-player).

## foobar2000

fb-breadcrumb = foobar2000 alternative
fb-title = A foobar2000 alternative for Linux, macOS and Windows in { $year }
    .description = foobar2000 got panel layouts, tagging and themes right, and left most of it on Windows. rox is a native, open source player with all three on Linux and macOS.
    .image-alt = The rox logo above the words: a foobar2000 alternative that runs everywhere. Below them, the rox player in its Foobar look, with artist and album columns beside a track list grouped by album

fb-h1 = A foobar2000 alternative that runs everywhere
    .lede = foobar2000 got three things right that almost nothing else does at once, and stranded two of them on Windows. rox is the attempt to carry all three across.

fb-right = What foobar2000 got right
    .p1 = A UI you assemble out of panels instead of accepting whatever the developer shipped. A theme community on top of that, which is how CaTRoX, [NekoRoX](/nekorox) and Georgia exist at all. And tag and library management that doesn't fall over when the collection is tens of thousands of files deep.
    .p2 = Plenty of players do one. Very few do two. The stack that does all three has been effectively Windows-only for twenty years, and every attempt to move it has meant giving one of them up.

fb-leaves = Where it leaves you
    .p1 = On Linux there's no official foobar2000 build, so the honest options are Wine or something else. Wine works right up until it doesn't. A skin like CaTRoX leans on stacked workarounds and, in places, Internet Explorer rendering inside panels, and running that through a translation layer surfaces exactly how much is held together by luck. It's one OS update from breaking, every time.
    .p2 = macOS is better than it used to be. foobar2000 v2 ships a real Mac build with a layout you can customise, and some components now support it. Most of the component and skin ecosystem that made the Windows version worth configuring for a weekend is still Windows-only.
    .p3 = And on Windows itself, nothing is wrong. That's worth saying plainly: if you're on Windows and your foobar2000 setup works, rox is not an emergency.

fb-does = What rox does about it
    .p1 = Native on all three platforms, one binary each, written in Rust on [gpui](@gpui). Around fifty panel types you arrange yourself, duplicate with independent configs, and pop out into real OS windows. The library scanner reads full tags, true durations and each file's own codec, sample rate and bit depth rather than skimming headers, and it holds up at 60,000 tracks.
    .p2 = The theming answer is the part that changed most. A workspace is a single file carrying layout, palette and appearance together. You edit it, you break it, you hand it to someone else and they get exactly what you had. One of the { workspace-count } in the box is a [CaTRoX recreation](/catrox), which is the honest statement of intent.

fb-shot-alt = The CaTRoX workspace in rox: the foobar2000 skin recreated natively, with a circular CD render of the cover, a metadata field list down the left and album-grouped tracks with rating dots.

fb-table = Side by side
    .caption = foobar2000 and rox compared across platform support, theming, licensing and maturity
    .area = Area
    .method = Three rows go to foobar2000, and they're the three that would take years to close. A comparison table where one column wins everything is an advert, not a comparison.

fb-row-linux = Native on Linux
    .fb = No official build. Wine only.
    .rox = First-class, x86_64.

fb-row-macos = Native on macOS
    .fb = Official build since v2.
    .rox = First-class, Apple Silicon.

fb-row-windows = Native on Windows
    .fb = Its home. Twenty-plus years of it.
    .rox = First-class, x86_64.

fb-row-panels = Panels you compose
    .fb = Yes. The default UI has layout editing, and Columns UI adds its own panels.
    .rox = Around fifty panel types, built in, no components to install.

fb-row-sharing = Sharing a look
    .fb = A skin is components, configs and scripts. Famously fiddly.
    .rox = One file carrying layout, palette and appearance.

fb-row-source = Source available
    .fb = Closed source freeware.
    .rox = AGPL-3.0, all of it.

fb-row-components = Component ecosystem
    .fb = Built on everyone who came before. Anything you can think of.
    .rox = Plugins for sources, lyrics, tag lookups and artist info, renderers for visuals. No DSP, no UI.

fb-row-maturity = Maturity
    .fb = Since 2002. It does not surprise you.
    .rox = Since 2026. It will, occasionally.

fb-row-footprint = Footprint
    .fb = Famously tiny.
    .rox = One 166 MB binary in a 56 MB download, 164 MB resident with 60,000 tracks on Linux.

fb-not = Who should not switch
    .p1 = If you're on Windows, your components are configured, and the setup has been stable for a decade, there is nothing here worth the disruption. If you depend on a foobar2000 component for DSP or a UI panel of its own, rox can't replace it: its plugins add sources, lyrics, tag lookups and artist info, its renderers draw pictures, and that's where they stop. If you want software that has already made all its mistakes, rox is two decades too young.
    .p2 = If you moved to Linux and left the setup behind, or you're on a Mac without most of the components you relied on, that's the gap this was built in.
    .p3 = The other side of arriving late is worth stating. Nothing in rox has to stay compatible with a decision made in 2002, which is how a whole look ends up as one shareable file instead of a component graph, how one codebase covers all three platforms, and how around fifty panel types ship in the box rather than getting assembled one download at a time. It's also why track identity was never tied to file paths, which is the thing that makes merging a local library with anything else possible later. Most of that 166 MB is the same story.
    .aside = Panels that pop out into real OS windows, or a palette that retints itself from whatever cover is playing, never made the table above. There was nothing to put in the other column. If differences like that are what you're after, rox is the place to be.

fb-closer = Try it against your own library
    .body = Free, open source under the AGPL, no account, and it runs from a folder if you'd rather not install it. Point it at the collection that breaks other players.
    .fine = Or read the [source](@repo) first. That's a reasonable way to evaluate a player that wants your tag write access. Still weighing it up? The [criteria that separate library players](/best-music-player) are written out separately, benchmarks included.

## Mp3tag

mp3tag-breadcrumb = Mp3tag alternative
mp3tag-title = An Mp3tag alternative for Linux and macOS in { $year }
    .description = Batch tag editing from MP3 and FLAC to APE and Musepack, a per-file grid, ratings written into the files, and writes that never edit an original in place.
    .image-alt = The rox logo above the words: a tag editor you can point at ten thousand files. Below them, the rox player with eight tracks selected and the tag editor open beside them

mp3tag-h1 = A tag editor you can point at ten thousand files
    .lede = Mp3tag is the tool most people mean when they say tag editor, and there's no Linux build of it. rox has a full editor inside it, and a write path built for the case where a batch is large enough that "it usually works" isn't good enough.

mp3tag-isnt = Start with what this isn't
    .p1 = rox is a music player that contains a serious tag editor. Mp3tag is a dedicated tagger, and at being a dedicated tagger it's better: scripting, actions, format strings you can compose, and twenty years of accumulated sharp edges filed off. If what you want is a standalone tool to run over a folder and then close, on Windows, that's the one.
    .p2 = The case for doing it in rox is that tagging a library is not usually a task you finish. It's something you do while you're listening, to the file you just noticed was wrong, which means the editor being attached to the player and the library is the point rather than a compromise.

mp3tag-write = The write path
    .p1 = This is the part worth reading even if you never install rox. Most tag writers modify your file in place: they open the original, rewrite the metadata region, and hope. That is fine tens of thousands of times and catastrophic once, because a crash, a full disk or a yanked drive partway through leaves a file that no longer parses, with your audio inside it.
    .p2 = rox never writes into an original. Every edit copies the file, applies the change to the copy, verifies the result by reading the metadata back and hashing the audio stream to confirm it's byte-identical to what went in, and only then atomically renames the copy over the original. If any step fails the copy is unlinked and your file is untouched, because it was never opened for writing in the first place.
    .p3 = Each file is also isolated, so one pathological file in a batch of four thousand fails on its own instead of taking the run down with it.

mp3tag-cost = The cost
    .body = Copy-verify-rename means every edit briefly needs free space equal to the file, and it's slower than writing in place. On a batch of a few thousand FLACs that's real time and real disk. It's the trade rox makes on purpose, and it's the whole reason the editor is safe to point at a library rather than a folder.

mp3tag-batch = Editing a batch without flattening it
    .p1 = Select any number of tracks and the editor opens as one shared form. A field every file agrees on shows its value; fields that disagree show empty under a "multiple values" placeholder. Only fields you actually move write anything, so an untouched field never rewrites a file, and the ones that would be nonsense to stamp across a selection, title and track number and disc number, lock themselves in a batch.
    .p2 = When one file inside the batch is wrong, the form swaps for a table: one row per track, a column per field, the locked per-track fields editable in place. That's the view for the import where every title and number is differently wrong, and it beats stepping into fields one at a time. Both views commit as a single batch through the same write path, and the result lands in the library without a rescan.

mp3tag-specs = What it reads and writes
mp3tag-spec-formats = **Formats.** ID3v2, Vorbis comments, MP4 atoms and APEv2 behind one editor, so MP3, FLAC, Opus, M4A, WavPack, Monkey's Audio and Musepack are the same screen. Ogg Vorbis, WAV, AIFF, CAF, Matroska audio and bare AAC files play and get indexed, but rox can't write tags into them.
mp3tag-spec-ratings = **Ratings.** Written into the files themselves through FMPS and POPM, not into a database you can't take with you.
mp3tag-spec-genres = **Multi-value genres.** Real lists, with merges kept as a library opinion rather than a rewrite of your tags.
mp3tag-spec-art = **Cover art.** Multi-picture album art, added and replaced through the same atomic path.
mp3tag-spec-lookup = **Lookup.** Tags and covers from MusicBrainz, iTunes and Deezer, applied through the same diff so you see what changes before it writes.
mp3tag-spec-repair = **Repair.** A pass for files whose tags are damaged in specific known ways rather than merely wrong, the ones that make other taggers show a track as a filename and a zero duration.
mp3tag-spec-patterns = **Patterns, both directions.** A format string like `%artist% - %title%` reads tags out of a filename, and the same pattern run backwards renames files from their tags. Both preview every track before anything is written.
mp3tag-spec-replace = **Find and replace.** Any field whose values differ across a batch takes a find and a replace, literal or regex with `$1`, and the preview counts how many tracks change before anything is written.
mp3tag-spec-sortnames = **Sort names and readings.** The sort tags your files carry decide where a name files. Where there are none, MusicBrainz fills in artist sort names, and Japanese, Korean and Chinese names get a Latin reading that feeds search and the rails. Both live in rox's database, and your files stay untouched.
mp3tag-spec-health = **Library Health.** A window of tiles, one per tag, each opening the library filtered to the tracks missing it: genre, year, rating, sort names, ReplayGain, plus cover art, duplicates and track-number gaps.

mp3tag-stay = Who should stay with Mp3tag
    .p1 = If you're on Windows and you lean on actions, scripting or the more elaborate format-string work, rox has no equivalent and this would be a downgrade. If you want a tagger that isn't also a player, this is the wrong shape entirely.
    .p2 = If you're on Linux or a Mac, or your tagging happens in the middle of listening rather than as a separate chore, that's the gap this fills.
    .aside = The write path is the part that doesn't have a counterpart to compare against. Verifying an audio-stream hash before renaming over an original is not something a tagger does unless it expects to be pointed at everything you own. If that's the kind of caution you want between an edit and your files, that's what this is.

mp3tag-closer = Point it at the folder you've been avoiding
    .body = Free and open source, no account, and it runs from a folder if you'd rather not install it. The [library side of it](/best-music-player) is written up separately, and if you're coming off a Windows setup there's a [MusicBee](/musicbee-alternative) and a [foobar2000](/foobar2000-alternative) comparison too.

## The visualizer

viz-breadcrumb = Music visualizer
viz-title = A music visualizer built into the player - rox
    .description = Spectrum, waveform and VU panels, Milkdrop presets in a panel or behind the whole app, and WGSL shaders driven by signals taken from the playing audio.
    .image-alt = The rox logo above the words: a visualizer that lives in the player. Below them, a Milkdrop preset drawing amber rings around a glowing horizon line

viz-h1 = A visualizer that lives in the player
    .lede = Most players give you a spectrum analyzer and stop. rox has those panels, a Milkdrop engine for twenty years of presets, and under them a modulation layer: named signals pulled off the audio, routed into shader inputs you write yourself, saved into the same file the rest of your theme lives in.

viz-panels = The ordinary panels, first
    .p1 = A spectrum panel with bar, block or line styles, gradients, peak caps with their own gravity, frequency labels, and split zoning that analyses above and below a chosen frequency at different window sizes, so each end of the range trades reactivity for resolution on its own terms. A waveform strip that draws the whole track, per channel, and seeks where you click. A VU meter. An art shelf that turns covers in real 3D. None of it needs a word of code and it's what most people will use.
    .p2 = Pausing freezes the bars where they were, rather than letting them fall to the floor. That sounds small until you're trying to look at the exact moment you paused on.

viz-milkdrop = Milkdrop, in a panel and behind everything
    .p1 = A Milkdrop panel renders presets through libprojectM on its own thread and draws the result through the same shader chain as everything else, so it docks, tabs and pops out like any other panel, and a surface shader goes over it the same way. rox ships eighteen presets of its own. Drop a preset pack into the folder named on the Presets page, Cream of the Crop or the original MilkDrop set, and hit Rescan. Textures shipped inside a pack are found on their own.
    .p2 = Choose Preset opens a browser in its own window: a folder tree or a grid of thumbnails, a filter, a favourites switch, and keyboard navigation. Clicking a preset loads it behind the window right away, so what you see is the real render rather than a preview. Rotation sets what Next, Previous and the timed switch cycle through, and Lock holds one preset across tracks.
    .p3 = The same engine runs as a backdrop behind every window, composited over the blurred cover art at a strength you set. A preset can keep its own colours, flip for the light theme, paint in the palette, or take the playing cover's colour with its own detail kept, and an album tint shifts the hues toward the art. A stopped queue fades it out and the render thread stops, so an idle visual costs nothing.

viz-shaders = Shaders, on every surface rox has
    .p1 = A rox shader is one WGSL fragment stage. It can run over a single panel's body, as a Shader panel of its own, as an overlay across the whole window, as a backdrop over the cover art and under every panel, or as an item on a canvas. Overlay and backdrop each take a switch that extends them to every window rox has open. Same language, same uniform block, same routing in all of them.
    .p2 = Every shader gets the clock, the resolution, the pointer, and eight meta floats describing the moment: volume, where the playhead sits in the track, whether audio is actually moving, the track's length, and how dark the current palette renders, so one shader can dress itself for light and dark instead of shipping for the theme it was written against.
    .p3 = A panel shader can also read what the panel actually drew. A mask binding hands it the panel's own painting replayed onto transparency, and panels publish the shape of their content, so a shadow or a glow follows a letterboxed cover rather than the empty bars either side of it.
    .p4 = Past one stage, a `// @pass` comment splits the text into a chain of up to eight, each one able to read the passes before it by name. That's what a blur pyramid or a two-stage bloom needs. A `// @asset` line names an image to sample, and `// @asset art: @cover` binds the playing track's own cover, rebinding when the track turns over. Ten examples ship with the app, each one demonstrating a different part of that contract rather than ten variations on a plasma.
    .p5 = Point the panel at a file on disk and rox watches it. Save in your editor and the window has it. A save that doesn't compile leaves the last good version on screen with the error in the panel, because losing the picture is a bad way to find out you typed a semicolon wrong.

viz-signals = Signals are the part that's different
    .p1 = A shader with a clock in it is a screensaver. What makes it a visualizer is what you feed it, and in rox that's a pool of named signals shared by the whole app. You build them in a window of their own, under Application, next to the equalizer, and it carries a spectrum and a transport for the same reason the equalizer does: you pick a band by eye and ear against the thing you're actually playing.
    .p2 = Seven kinds of source. A **band** is the energy between two frequencies, which is the signal a swell rides. **Level** is the whole mix. An **onset** pulses when a band jumps past its own recent average, which is the signal a hit rides. A **beat** pulses on each beat in a band, and keeps finding them when the music is dense and loud. A **trigger** pulses when a band crosses a line you drew, for material where the moving average never gets to drop and an onset goes quiet after the first bar. A **total** adds another signal up over time and wraps at one, so a shader can read it as a phase that advances while the music is loud and stalls while it isn't. A **new track** pulses when a different track starts.
    .p3 = Each one carries response smoothing and a gate. The gate is the setting that earns its place: a band riding room tone holds every knob attached to it slightly off its rest position forever, and a threshold with a curve above it hands over silence between the hits instead. The meter draws the ungated value with the threshold marked across it, since a bar that vanished under its own gate would be no help at all in placing the gate.
    .p4 = A route attaches one signal to one parameter with an output span and a curve: this signal, this target, from here to there, bent the way you pick. Routes reach the sixteen slots every shader has, and a canvas item's position, rotation, scale and opacity. A shader slot nothing is routed to gets a plain slider, so a look can be half performed and half set by hand.

viz-canvas = The canvas
    .p1 = A Canvas panel places items in depth under one camera: grids that hold ordinary panels, images, text, shaders, and groups of them that move and tilt together. Images, render targets and simple shaders take real perspective. Panels and text stay flat to the screen and still keep their depth order and parallax. One canvas can fill the whole window.
    .p2 = A route moves an item's position, rotation, scale or opacity on a signal, or on a time cycle that runs on the canvas's own clock. A click on an item can run one command from rox's own list, the one a Custom Controls button picks from. Text can show what's playing through a pattern with `%field%` placeholders, and an item can change its look or hide with player state, picked from lists. An item can also stay hidden until the pointer moves or hovers over it.
    .p3 = Export Object saves one item, often a group, as a `.roxo` file with the images, shaders and signals it uses. A clock or a badge from someone else's look can go on your canvas that way, without replacing your own.

viz-renderers = Renderers
    .body = A renderer is a program outside rox that draws the picture for a Renderer panel, a render target on a canvas, or the window's backdrop. It's the split Spout and Syphon made familiar in VJ software, one program drawing and another showing, carried over shared memory that rox hands the renderer. rox sends it the music's signals and the playing position and shows the frames it writes back, so it can draw what one WGSL stage can't, like video or a 3D scene, without any of its code running inside rox. It installs as a `.roxr` package, switches on through a card and runs in a sandbox. [How renderers install and run](/plugins#renderers).

viz-tap = Measured before the volume knob
    .body = The tap the visuals read sits ahead of the output volume. Turning the music down doesn't make it look quieter than it is, and a signal tuned at one volume holds at any other. The equalizer and ReplayGain still show, since those run upstream and are part of what you're hearing.

viz-critters = Critters, as the argument
    .body = One of the workspaces in the box is the whole player rendered as a 1-bit print: an ordered dither over every surface, tones crushing with the sub-bass, and a noise wall behind the panels that moves with the song. It's five signals and four shaders in a single file, and none of it is a special case in the app.
    .caption = Load it from the welcome window, then open the settings and take it apart. [The rest of them](/#looks).

viz-trust = Running a stranger's shader
    .p1 = Shaders travel inside workspace and object files, which means an imported look arrives carrying somebody else's code.
    .p2 = Nothing runs until you say so. Each shader's source is fingerprinted, and the approved list is machine-local and only ever written by a direct action: you picked the file, you hit reload, you chose a preset, you pressed Approve. A look that arrived in a bundle sits there inert with a button under it until then. The examples that ship with rox are trusted by construction, because they're compiled into the binary.
    .p3 = Turning one on opens a confirmation window that waits for an answer instead of counting down, and that window is never itself shaded. Whatever the shader does to the rest of the screen, the way back out stays readable.

viz-limits = What isn't handled
    .aside = The distance between "I want the whole player to strobe on the kick" and having it is a band, a gate and a route, and none of the three needs a rebuild.

viz-limit-routes = Routes reach shader slots and canvas items. A panel's own settings, like a spectrum's frequency range, are still knobs you set by hand, so a panel that moves with the music is a panel on a canvas.
viz-limit-canvas = On a canvas, panels and text stay flat to the screen. A shader that reads the screen, an image or its own last frame, or runs more than one pass, stays flat too.
viz-limit-avs = Milkdrop presets, not AVS. There's no importer for Winamp's AVS. And a preset is a file on your disk, so which one is loaded stays per machine rather than travelling inside a workspace.
viz-limit-midi = No MIDI or OSC control surface. What moves is driven by the audio, the pointer and a canvas's own clock.
viz-limit-battery = A full-window pass is a real GPU pass every frame, and a renderer backdrop or a canvas on a time route keeps the window drawing with the music stopped. On a laptop on battery, that's a choice you're making.

viz-closer = Try it on your own library
    .body = Nothing here phones anywhere: the analysis is the audio already going through the player. More on [what a workspace carries](/#exchange).

## NekoRoX

neko-title = NekoRoX, the foobar2000 theme, rebuilt native
    .description = NekoRoX was a CaTRoX fork for foobar2000 with custom panels and synced lyrics. It's archived, and rox is the native player its author built instead.
    .image-alt = The rox logo above the words: NekoRoX, the foobar2000 theme, and where it went. Below them, the NekoRoX theme running in foobar2000, with a cover flow of album art beside a track list with star ratings

neko-h1 = NekoRoX, the foobar2000 theme, and where it went
    .lede = NekoRoX was a foobar2000 theme: a fork of CaTRoX with a decade of panels, plugins and fixes piled on top. I maintained it as [catlinman](https://github.com/catlinman) until it stopped being maintainable. rox is what I built instead, and its default look is that layout rebuilt from scratch.

neko-shot-alt = The NekoRoX foobar2000 theme: a dark layout with INF, BIO, LYR, ART and LIB tabs, a cover art wall on the left, album-grouped tracks with star ratings on the right, and an amber waveform with a spectrum analyzer across the bottom.
neko-shot-caption = NekoRoX running in foobar2000, on Windows, in 2022.

neko-was = What NekoRoX was
    .p1 = A ready-made foobar2000 setup you unzipped into `%appdata%` and had a finished player. Dark, dense, tabs for info, biography, lyrics, art and library, a cover wall down one side, album-grouped tracks with rating dots, and an amber waveform along the bottom with a spectrum under it. Underneath were Columns UI, a pile of JScript panels, an `.fcl` layout file and a fonts folder you had to install by hand.
    .p2 = It started as [CaTRoX](/catrox), eXtremeHunter1972's theme, later carried forward by TheQwertiest. NekoRoX added tree and filter navigation, mini player modes, a synced lyric panel, a cover flow, Discord presence and Last.fm tools, and merged a lot of TheQwertiest's work back in as it went. None of the underlying scripts were mine and the README has always said so.

neko-where = Where to find it
    .body = The repository is still up at [github.com/catlinman/foobar2000](https://github.com/catlinman/foobar2000) and the files still work. It's unmaintained, it's Windows only, and several of the components it depends on have gone stale or vanished from their original hosts. If you want to run it, run it. Just know nobody is fixing it.

neko-alpha = AlphaRoX, the light one
    .body = Same theme with the palette inverted, published under this account as [AlphaRoX](https://github.com/zealsprince/foobar2000). It's a fork of NekoRoX, which is a fork of CaTRoX, which tells you most of what was wrong with distributing a look this way. Same state as NekoRoX now: up, working, unmaintained.
    .alt = The AlphaRoX foobar2000 theme: the light counterpart to NekoRoX, with a white background, a cover art wall on the left, album-grouped tracks with star ratings, and a blue waveform and spectrum analyzer across the bottom.

neko-stopped = Why it stopped
    .p1 = I moved to Linux full time, which meant the whole assembly went through Wine. It ran. It also rendered Internet Explorer inside panels, and a stack held together by stacked workarounds does not enjoy a translation layer. Every foobar2000 update, and every Wine update, was a coin flip on a decade of configuration.
    .p2 = The deeper problem was the format. A NekoRoX install isn't a file, it's a component list, an install order and a set of paths that only reassemble on the machine they were built on. That's why the README told people to copy four directories into two different places. Sharing a look shouldn't take a page of instructions.

# $others is the shipped workspace count minus the default and CaTRoX, both
# already named in the sentence. It used to read "four others".
neko-rox = What rox does with it
    .body = rox is a native player written in Rust, on Linux, macOS and Windows, with no foobar2000 and no Wine underneath it. Its default workspace is the NekoRoX layout rebuilt out of native panels, which is why the two shots look related. There's a [CaTRoX workspace](/catrox) in the box too, along with { $others } others.

neko-default-alt = The default rox workspace, a native reconstruction of the NekoRoX layout: a cover art grid beside a playlist with star ratings, an amber waveform seek bar along the bottom, and tabs for biography, lyrics and metadata.

neko-carried = The feature list, line by line
    .after = The thing NekoRoX couldn't do is the one I care about most. In rox a whole look is a single file carrying layout, palette and appearance together, so you hand someone a workspace and they have your setup. No component list, no install order, no fonts directory.

neko-had-nav = Tree and filter based navigation
    .now = Folder Tree panel, plus a cascading Filter panel over artist, album, genre and year.
neko-had-mini = Mini and micro player modes
    .now = One mini layout per workspace, toggled from the transport, with its own window size.
neko-had-ontop = Always on top
    .now = A Pin button in the window controls keeps the window above the others, and Mini Player on Top pins it whenever the mini layout is up. On Wayland that takes KWin and an install outside Flatpak.
neko-had-ratings = Rating and play count views
    .now = Five-star or ten-point ratings, written to POPM and FMPS, and a sortable plays column.
neko-had-youtube = YouTube audio search and playback
    .now = Nothing. rox plays files off your disk.
neko-had-covers = Cover art viewer and cover flow
    .now = A Cover Art panel and an Album Carousel that scales and dims its neighbours toward the edges.
neko-had-lyrics = Real time synced lyrics
    .now = LRC sheets highlighted on the playhead, word by word where the sheet has word times, click a line to seek, fetched from lrclib.
neko-had-viz = Visualization and amplitude seek bar
    .now = A whole-track waveform you can scrub, an FFT spectrum, a VU meter, and Milkdrop presets through projectM.
neko-had-discord = Discord rich presence
    .now = Now playing, play state and elapsed time over Discord IPC.
neko-had-bio = Live biography lookup
    .now = Artist biography with fanart, tags, listener counts and similar artists.
neko-had-lastfm = Last.fm integration
    .now = Scrobbling, now-playing, hearts mirrored as loves, and a loved-tracks import.

neko-closer = Get rox
    .body = Free, open source, one binary per platform. The [home page](/#looks) shows the { workspace-count } shipped looks, and the [foobar2000 comparison](/foobar2000-alternative) covers where foobar2000 is still ahead.

## ReplayGain

rg-title = ReplayGain explained, and what turning it on costs
    .description = What ReplayGain does, track gain versus album gain, why the peak value matters, and why ReplayGain and bit-perfect playback can't both be on.

rg-h1 = ReplayGain, and what it costs you
    .lede = Why one album is twice as loud as the next, what the fix actually does to your audio, and why you can't have it and bit-perfect playback at the same time.

rg-problem = The problem it solves
    .p1 = Records aren't mastered to a common loudness. A 1985 CD and a 2005 remaster of the same album can differ by ten decibels or more, which is the difference between comfortable and reaching for the volume knob. Shuffle a library across four decades and you're adjusting volume every third track.
    .p2 = ReplayGain fixes this without touching your audio. An analysis pass measures how far a track sits from a reference loudness and writes that number, in decibels, into the file's tags. At playback the player reads the number and applies it. Nothing is re-encoded and nothing is destroyed, because the correction lives in a tag and the audio underneath is the audio you had.

rg-modes = Track gain and album gain
    .p1 = Every measured file carries two numbers, and picking between them is the one setting that actually changes how listening feels.
    .track = **Track gain** levels each track independently. Every song arrives at the same loudness, which is what you want on shuffle. It also flattens albums that were built with dynamics on purpose: the quiet interlude before the loud closer gets pulled up to match it, and the effect the producer intended is gone.
    .album = **Album gain** applies one figure to every track on the record, worked out from the album as a whole. Relative differences inside the album survive exactly as mastered, and the album as a unit sits level with other albums. This is the right default if you listen to records front to back.
    .setting = rox takes this as a setting and applies the chosen figure per track as it opens, so it's a preference rather than something baked into the files.

rg-peak = The peak, and why a boost can clip
    .p1 = Alongside the gain, a measurement pass records the loudest sample in the track. That number matters because ReplayGain corrections go both ways: a quiet recording gets a positive gain, and multiplying samples that already reach near full scale pushes them past it. Past full scale there's nowhere to go, so the waveform flattens and you hear distortion that wasn't in the file.
    .p2 = The peak is what prevents it. rox clamps a boost against the peak the tag reports, so a quiet track gets turned up only as far as it can go without clipping. The result is that some quiet tracks land slightly below the target loudness, which is the correct trade and the reason peak values are stored at all.

rg-unmeasured = The files nobody ever measured
    .p1 = ReplayGain only works on files that carry the tags, and in a real library assembled over twenty years a large fraction won't. Historically that meant running a separate tagger over everything before your player was any use.
    .p2 = rox reads the tags where they exist, under the standard names in every format it indexes: TXXX frames in ID3v2, Vorbis comments in FLAC, freeform atoms in MP4, APEv2 tags in WavPack, Monkey's Audio and Musepack, and the R128 gain tags Opus carries, shifted to the ReplayGain reference on the way in. For everything else it measures the files itself with an EBU R128 loudness pass and stores the result against the library, marked as measured so a later rescan can tell rox's own numbers apart from what a tagger wrote. If you'd rather the numbers lived in the files, a setting writes them back through the same verified write path the tag editor uses.
    .p3 = That pass can run itself. With automatic measuring on, files get measured once the folder watcher settles after an import, and a track dropped into an album that was already measured sends the whole record back for re-metering, since album gain is a figure about the record rather than the file.

rg-skip = The part most pages skip
    .p1 = ReplayGain multiplies your samples by a number. That is processing. It is not lossless, it is not a passthrough, and any player claiming both ReplayGain and bit-perfect output at the same time is describing something that cannot happen.
    .p2 = This matters if you own a DAC you chose carefully. Bit-perfect means the samples that reach the converter are the samples in the file, unmodified, so anything that scales them, a volume control below unity, an equalizer, ReplayGain, ends the claim. There is no version of loudness normalisation that leaves the bits alone, because changing the loudness is changing the bits.
    .choice = Which of the two you want is a real choice rather than a trick question. Bit-perfect matters for critical listening to one album on good hardware. ReplayGain matters for every other hour, when the library is on shuffle and you'd rather not touch the volume. Most people should run ReplayGain and stop worrying about it. The point is knowing which one is on.

rg-bitperfect = What bit-perfect means in rox
    .body = Three conditions, stated rather than decorated: the processing chain empty or disabled, volume at 100%, and the device running at the source file's own rate. Meet all three and the converter receives bit-identical samples. Miss any one and it doesn't, and rox says so instead of showing a badge. ReplayGain on is processing on, and it reads as processing on.

rg-exclusive = Exclusive output, separately
    .p1 = Bit-perfect also needs the operating system out of the path, which is what an exclusive output mode is for. rox takes the device directly: the ALSA `hw:` name on Linux, with no dmix, no plug and no sound server in the way; WASAPI exclusive on Windows; hog mode through CoreAudio on macOS. It follows the source rate where the device allows it, and reports what the hardware actually agreed to rather than what was asked for.
    .p2 = The trade is what exclusive means everywhere: while rox holds the device, nothing else on the machine plays through it. If the device can't be acquired, rox falls back to shared mode with the state visible, rather than going quiet and leaving you to work out why.

rg-limits = What isn't handled
    .aside = A player that tells you which of bit-perfect and ReplayGain is currently true, and measures the files your taggers never got to, is a short list. If that's the kind of honesty you want from the thing between your library and your DAC, rox is on it.

rg-limit-itunes = iTunes' `iTunNORM` is out of scope. Nothing else writes it and its per-channel figures aren't a decibel gain.
rg-limit-rate-switch = Following the source rate in exclusive mode costs an audible gap between two tracks of different sample rates, since the stream reopens. Gapless within one rate is unaffected.

rg-closer = Point it at your library
    .body = The measurement pass runs in the background over everything missing a gain, and keeps running with the settings window closed. More on [what else matters at library scale](/best-music-player).

## Control

ctl-title = Control rox from outside: the socket, MCP and Icecast
    .description = rox's machine interface: a local JSON-RPC socket with pushed events, a bundled CLI, an MCP proxy for AI tooling and an Icecast stream out.

ctl-h1 = A player you can build on
    .lede = rox has what other players bundle a web server to get: a local JSON-RPC socket, events pushed as things change, an MCP proxy, and an Icecast stream out.

ctl-refused = The server rox refuses to be
    .p1 = The usual way a desktop player opens itself up is to embed a web server. That buys remote control and costs everything else: a port on your machine, an auth story, a web UI that abandons the player's own look, and an attack surface a music player has no business having. Every user pays for it so that the few who script their player can.
    .p2 = rox keeps the capability and refuses the delivery. Its machine interface is a local socket, a Unix domain socket on Linux and macOS and a named pipe on Windows, keyed to the data directory so two portable instances never cross. Auth is filesystem permissions: anything that could read your music can already do what the socket allows. Nothing listens on a port, and no HTTP server ships in the binary.

ctl-socket = One socket, the whole player
    .p1 = The protocol is JSON-RPC 2.0, one object per line, opened with a version handshake. `transport.*` drives the deck: toggle, seek, volume, the A-B section. `queue.*` edits the play order by stable entry id, so the row you moved is still the row you meant. `library.*` searches, returns the playing track's full tags, and hands over cover art. `library.rescan` and `tasks.*` start, watch and stop the rescans and analysis passes, and the start reply carries the track count and time estimate the window would have shown you. Every method reads and drives the same player and library the panels do, so the socket can never say something the UI wouldn't.
    .files = `library.add_folder` and `library.remove_folder` edit the folders the library reads. `settings.*` reads and sets what the Settings window's switches set, and leaves accounts, the folders and programs rox uses, the audio device and every approval to the window. `workspace.import`, `plugins.install` and `renderers.install` do what double-clicking the file does, and `workspace.export`, `objects.export` and the two `pack` verbs write what the window's Export and Pack would. `plugins.browse`, `plugins.search` and `plugins.action` reach a plugin's source the way its panel does. None of them applies a look, approves a shader or switches a plugin on.
    .p2 = The prior art is mpv's JSON IPC and mpd's protocol, and the cost is theirs too: a consumer needs a socket client where a server would have offered curl. `rox ctl` covers the shell case from the player's own binary. It's a developer tool, off until you turn on Enable rox ctl in Settings > Application. From there it's one call per invocation, `--json` when a script is reading, so `rox ctl next` and `rox ctl search miles davis` work before you've written a line of anything.

ctl-events = Push, so you never poll
    .p1 = A front end that can't subscribe will poll, so events are in the contract from version one. Call `subscribe` and the socket pushes frames as things move: `event.track` on turnover, `event.playback` when play state, volume or mute change, `event.queue` when the order does.
    .p2 = A consumer that falls behind is cut off rather than waited on, so a stalled reader can never back up into playback. `rox ctl watch` prints the stream as it arrives, which is a now-playing display for a status bar solved in one shell loop.

ctl-mcp = MCP, which no other player has
    .p1 = Beside the app sits `rox-mcp`, a thin binary speaking [MCP](@mcp-spec) over stdio on one side and the socket on the other. Point Claude or any MCP client at it and the player becomes tools: what's playing, search the library, read the queue, work the transport, start a rescan or an analysis pass. "Queue up something quiet from the 70s" stops being a feature rox would have to grow and becomes a sentence your assistant can act on.
    .p2 = Every tool proxies a socket method, so the MCP surface is by construction a subset of what the socket serves and can't drift ahead of it. And it's opt-in twice over: an AI features toggle, off by default, reveals an MCP settings page with its own switch, and every tool call rechecks the toggles in the running app before it answers. Off means a clear refusal, not a hang.

ctl-broadcast = The audio half
    .p1 = Control is half of a front end; the other half is hearing something. rox connects out to an [Icecast](@icecast) server as a source client and pushes the processed stream, encoded to MP3, at the mount you name. The tap comes after the processing chain, so the broadcast is exactly what the speakers get, equalizer and all.
    .p2 = The direction is the point. rox connects out, it never serves: the mount, the listeners and the network face all belong to Icecast. An unreachable server drops chunks on the floor rather than touch local playback, and the sink reconnects on its own clock for as long as the config is in place.

ctl-build = What that opens up
    .p1 = Each piece is useful alone. A media-keys daemon or a status bar widget is the socket and a few lines. A hardware controller, a stream deck or a knob on a microcontroller, is `transport.*` from whatever can reach a socket. Kiosk duty for a listening room is the queue methods and `event.track` driving a display.
    .p2 = Put them together and rox is the backend of a personal streaming setup: transport and queue over the socket, audio embedded off the Icecast mount, and a front end you write in whatever you like, with your library playing on the machine that stores it.

ctl-honest = Where the line is
    .body = The socket stays local; that's the security model. Remote access is yours to add on your own terms, an SSH forward or a reverse proxy in front of Icecast. Two more things to plan around: a paused rox starves the stream until playback resumes, and Icecast is a separate install, the cost of rox not shipping a server.

ctl-closer = Bring a socket client
    .body = The socket is on wherever rox runs, `rox-mcp` ships beside the app, and the MCP page in settings has the config line for your client. `rox ctl` is in the app too, behind its own switch in Settings > Application.

## Plugins

plg-title = Plugins for rox: bring any music source into your player
    .description = rox plugins add outside music sources to the player, and renderers draw pictures inside it. How both install, what you approve, and how to write your own.
    .image-alt = The rox logo above the words: bring the rest of your music in. Below them, the rox player browsing the Internet Archive plugin, with a row of its most downloaded releases
plg-breadcrumb = Plugins
plg-h1 = Bring the rest of your music in
    .lede = A plugin brings one outside music source into rox. rox browses that source, searches it, plays it gapless and keeps what you ask it to, in the same panels and queue as the files on your disk.

plg-what = What a plugin is
    .p1 = A plugin is a manifest and a program, packed into one `.roxp` file. The program can be a script with its interpreter, like Python 3 or Node, or a native binary, and it talks to rox over its standard input and output. rox starts it the first time something needs it and restarts it if it crashes. Five crashes in ten minutes stop it until you switch it off and on again.
    .p2 = What a plugin can do is a short list: list and search a catalogue, sync collections into your library, serve audio, run a radio, link to its own web pages, add items to the menus on its tracks, and add preset panels under its name. It can also answer lyrics, tag lookups and artist info for every track in your library, with or without a source of its own. It can't run code in rox's window, change how rox looks or reach into other panels. Drawing pictures is what a renderer does, further down this page.

plg-install = Installing one
    .p1 = Turn on Enable Plugins at the top of Settings > Plugins, press Install and pick the plugin's `.roxp`. Opening the file from your file manager or dropping it on rox's window does the same. The plugin lists on the Plugins page switched off, and installing runs nothing.
    .p2 = To update a plugin, install its new `.roxp`. It replaces the old one and switches off until you switch it on again, when the card shows what changed. Uninstall, the trash can on its row, moves the package to the system trash and drops the plugin's tracks, synced collections and settings. What the plugin saved in its own data folder stays.
    .p3 = A plugin can also be a plain folder in the plugins folder, which Reveal Folder opens. That's the authoring path: rox loads a folder the way it loads a package, and Pack turns it into one when it's ready to share.

plg-browse = Browsing a source
    .p1 = Each running plugin gets an entry under Add Panel > Plugins, which opens an External Sources panel on its source. The panel lists the plugin's folders, playlists and albums, searches, shows cover art and loads more as you scroll. A service's home page lists under the panel's top level, so it's there without a click.
    .p2 = What else the panel shows depends on the plugin. Chips over a list switch between the plugin's views, like search narrowed to albums. Shelves of covers scroll sideways, and a page of nothing but covers wraps into a grid. Columns the service knows and your tags don't, like a download count, sort with a click on their heading. While one of the plugin's tracks plays, the top level shows it with what's up next.
    .shot = The Internet Archive example plugin in an External Sources panel: a notice at the top, rows to browse, a shelf of release covers, and download and year columns.
    .caption = The [Internet Archive example](@plugin-archive), browsing Creative Commons releases from the Archive's netlabels collection. It's in rox's repository, ready to copy.

plg-play = Playing and keeping
    .p1 = Plugin tracks go in the queue, playlists and history like your own files, and play gapless back to back. A track that drops partway through reconnects and carries on from the same spot. A live stream from a plugin gets pause and the rewind buffer, like a radio station.
    .p2 = Playing a track doesn't add it to your library, and Add to Library keeps it. Hover a collection and click its checkmark to keep the whole thing. It syncs into your library, follows the collection as it changes, and opens from there even with the plugin stopped or the network down.
    .p3 = Open in Browser and Copy Link go to a track's or album's page on the service, from anywhere its tracks show in rox. Scrobbling is off unless the plugin asks for it, and then it's a switch on the plugin's row.

plg-radio = Radio
    .p1 = A plugin with a radio adds Play Similar to its tracks, albums, playlists and artists. An album, playlist or artist plays its own tracks first, while a track only seeds the station and is left out of it. The service's picks then keep the queue going as it runs low. Shuffle switches to Similar, and for the plugin's tracks that works without your library's acoustic analysis. An album you play from the panel goes on the same way when it ends, instead of running into your local library.
    .p2 = The radio's tracks play through rox's own engine like any other track. They don't join your library, the station skips what already played this session, and it carries on after a restart. Turn Keep Playing off in Settings > Playback and the queue stops at its end.

plg-trust = What you're approving
    .p1 = A new plugin shows up switched off. Switching it on is the approval, and the card you confirm says what the plugin adds to rox, which programs it uses and whether they're on this computer, and how it runs: sandboxed, with each thing it asks for past the sandbox as a row of its own, or with your permissions.
    .p2 = The approval covers the files in the package, by a hash over every one of them, and how the card said it runs: the sandbox tier, every ask and what this system's kernel can enforce. A change to any of those switches the plugin off until you approve it again, and so does a changed list of hosts. When its files change, its row reads Changed on disk, and the card then shows what changed in the manifest. The approval is stored per machine, so a copied settings file doesn't bring someone else's decision along.

plg-sandbox = The sandbox
    .p1 = A plugin runs in a sandbox unless its manifest asks to run outside it. It can read and run its own files, keep files in a data folder and a home folder rox makes for it, and use the system's libraries and programs. It can't read your files or rox's data, use the network, reach your desktop or signal rox. On Linux the kernel enforces that through Landlock and a seccomp filter, on macOS a Seatbelt profile does, and on Windows an AppContainer of the plugin's own.
    .p2 = Anything past that, the plugin asks for in its manifest, and each ask is a row on its card: the network, your library's folders, your own folders like Music or Pictures, or a folder you pick in its settings. Folders are read-only. A plugin that needs the network usually names the hosts it talks to. rox then leaves it one way out, a proxy in rox. The proxy lets it reach those hosts and nothing else, and refuses a listed name that resolves to an address on your own network. What the plugin tried to reach and why it was turned away shows on its row.
    .p3 = A plugin that asks for the whole network can reach any computer, and its card says so. Under the network's row, the card also says what the plugin could send there, built from what rox hands it, like what you search for and play through its source, what you type into its settings, and the tags of tracks it's asked to look up.
    .p4 = A plugin can ask to run unconfined instead, with your permissions. Its card says so in its strongest banner and its row reads Unconfined. That's meant for what the sandbox can't hold, like a helper that needs the keyring or a device.
    .p5 = On Linux, a kernel too old for part of the sandbox still enforces the rest, and the card names each thing it can't stop, including reaching hosts off the list when the kernel can't give the plugin a network of its own. A kernel without Landlock can't sandbox at all, and there the card says the plugin will run with your permissions. On Windows rox can't sandbox when its data folder is on a FAT, exFAT or network drive, and the card says the same there.
plg-elsewhere = On macOS and Windows
    .body = The sandbox holds a plugin to what its card lists on Linux, macOS and Windows alike, and on none of them can it reach a host it doesn't name. Windows has two gaps, and the card names both: the sandbox there can't stop a plugin reading the registry or anything on a FAT or exFAT drive. rox doesn't ship plugins for any service, and the four in its repository are examples.

plg-renderers = Renderers
    .p1 = A renderer is a program that draws a picture inside rox. The idea comes from Spout on Windows and Syphon on macOS, which VJ software uses to pass live video from one program to another: one program draws the frames and another shows them. rox carries those frames over a channel of its own, so a renderer is written for rox. It gets shared memory to draw frames into, the music's signals and the playing position, and rox shows what it draws. It ships as a `.roxr` file, lists on its own Renderers page in Settings, and has a switch of its own that Enable Plugins doesn't reach. It adds nothing to your library and never touches the audio.
    .p2 = It draws in one of three places. A Renderer panel docks, tabs and pops out like any panel. A render target is an item on a [canvas](/music-visualizer) that moves, scales and tilts with the rest of it. Renderer Backdrop, under Settings > Appearance, puts one behind every panel as the window's background. Each panel and target runs its own copy of the renderer, only while it's on screen, and rox never starts one at launch.
    .p3 = Installing and switching on work as they do for a plugin, through the same card. A renderer runs in the same sandbox, with the graphics card and a cache folder of its own, and it can ask for the network or read-only folders. The card also lists what rox will hand it: the signals, the playing position and your pointer while it's over the picture, and on request your theme's colours, the playing cover and the music's spectrum and tempo. The spectrum is how loud each frequency is, never the sound itself.
    .p4 = Two examples are in the [repository](@renderer-examples). bars is one Python file on the standard library, and plasma is a Rust program with settings you can change on a render target. The [renderer guide](@renderer-guide) covers the manifest, the wire and the shared memory.

plg-addons = Add-ons
    .p1 = Application > Add-ons in rox browses workspaces, renderers and plugins that were reviewed before they were listed. Install downloads one, checks it against the size and SHA-256 checksum the listing states, and hands it to the same path a file opened from disk takes, with the same card. Nothing applies or switches on until you say so.
    .p2 = The Renderers and Plugins tabs list sandboxed packages, with network access shown on each entry. A package that runs with your permissions shows only behind a filter that counts them, and the filter is off each time the window opens.
    .p3 = The same listing is on the web at [addons.rox.music](@addons), where each package has an install link. The link opens the Add-ons window in rox on that package and leaves pressing Install to you. With Check for Updates on, rox looks once a day for newer versions of what you installed from it.

plg-write = Write your own
    .p1 = A plugin speaks JSON-RPC, one message per line over standard input and output, so any language that reads and writes lines will do. The [plugin guide](@plugin-guide) covers the manifest, the sandbox, every method, the timeouts and how audio reaches the player. The Plugin Guide button on the Plugins page opens it for the version you're running.
    .p2 = Four examples are in the [repository](@plugin-examples), all in Python with nothing beyond the standard library, and each runs in the sandbox asking only for what it uses. tones generates sine tones and chords and asks for nothing, and it's the one for learning the protocol. Internet Archive uses every optional part of it against a real catalogue, with home shelves, views, columns, radio and links, and lists the hosts it reaches. Lyrics Folder has no tracks of its own and answers lyrics for any track in your library from a folder of `.lrc` files, the one folder you set in its settings. Tone Lists is a source with playlists you can create, rename and edit, kept in a file that stands in for a service.
    .p3 = Write a plugin as a folder in the plugins folder. Developer mode on its row approves your own edits until rox quits and restarts the plugin each time you save, though a change to what the manifest declares still switches it off. Pack, beside it, writes the folder to a `.roxp` to share.
    .p4 = `rox --check` reads a package the way installing it does and prints its sandbox tier, what it asks for and its card as text, without opening a window. Each newer part of the protocol is opt-in. rox lists the ones it supports when the plugin starts, so a plugin never has to send something an older rox would refuse.

plg-limits = Where plugins stop
plg-limit-scope = Plugins bring in sources, lyrics, tag lookups, artist info and menu actions, and renderers draw pictures. Neither processes audio or runs code in rox's window, so a foobar2000 component that added a DSP or a new kind of panel has no equivalent.
plg-limit-signin = A sandboxed plugin can't open a browser, use the keyring or wait for a sign-in on a local port. rox opens a plugin's links in your browser when you click them, so signing in takes a link, a device code or a token you paste into its settings.
plg-limit-python = Script plugins need Python 3 on the machine. Most Linux installs have it, and Windows and macOS usually don't.
plg-limit-flatpak = The Flatpak can't see programs installed on the host. It includes Python 3, so a plugin that only needs the standard library runs as is. Anything else has to ship in the plugin's own `bin` folder.
plg-limit-macos = A Mac app started from Finder or the Dock doesn't get your shell's PATH, so programs installed with Homebrew show as missing until you add Homebrew's folder to Program Folders in Settings > Plugins.
plg-limit-windows = On Windows, a native plugin kept as a folder can't have its files replaced while it runs, so switch it off before updating the folder. A package doesn't need that: its new version unpacks beside the running copy.

plg-closer = Try one
    .body = Download rox, turn on Enable Plugins in Settings > Plugins, press Reveal Folder and copy the [Internet Archive example](@plugin-archive)'s folder into it. It needs the network and no account, and it reaches only the Internet Archive's own hosts.

## Stream

strm-title = Streaming in rox: Subsonic, radio and Icecast
    .description = How rox plays a Subsonic server and internet radio beside your own files, rewinds and saves what a station plays, and streams its own output to Icecast.
    .image-alt = The rox logo above the words: music that isn't on your disk. Below them, a radio station's buffer drawn as a row of songs, with the playhead 4 minutes 48 seconds behind the live edge

strm-h1 = Music that isn't on your disk
    .lede = A Subsonic server, a radio station and a plugin's catalogue land in the same library, queue and history as your files. What rox plays can also go back out to an Icecast server.

strm-server = A Subsonic server, in the library
    .p1 = Open Settings > Library, press Add under Sources and pick Subsonic Server. Give it an address and an account, press Connect, and rox reads the server's catalogue into your library. Its albums sort, filter and search beside your local ones. Any server that speaks the Subsonic API works, such as Navidrome, Gonic or Airsonic, and you can add more than one.
    .p2 = Playing a track asks the server for the original file and never a transcode, so what rox decodes is the file you put on the server.
    .p3 = Hearts and ratings sync both ways. Whichever side changed since the last sync carries over, and rox wins when both did. The server's playlists and radio stations come in with the catalogue. With Report Plays on, the server hears what's playing and counts a play at the same threshold your scrobbles use.

strm-radio = Radio stations
    .p1 = Paste a stream URL into Settings > Radio and it becomes a station. Find Stations searches the [radio-browser](https://www.radio-browser.info) directory, and Import Stations reads a list from an M3U, PLS or XSPF file.
    .p2 = Stations have a panel of their own. While one plays, the song it announces shows in the transport and goes into your history and your scrobbles.

strm-rewind = Rewind a live stream
    .p1 = rox holds the last fifteen minutes of a station in memory, so you can seek back to the start of a song you walked in on. Pause, and the connection stays up while the buffer keeps filling. Play carries on from where you stopped, and Jump to live returns to the present.
    .p2 = Live Buffer under Settings > Playback sets how far back it reaches, from thirty seconds to twelve hours, and it never takes more than a tenth of the machine's memory. After thirty minutes on pause rox hangs up, and Play rejoins the station live.

strm-capture = Keep the songs a station plays
    .p1 = Turn on Save Songs From Streaming Sources in Settings > Radio. Every song a station plays from start to finish is written to a folder as it arrived, tagged with the station, with its cover beside it when one can be found. Add to Library makes that folder a library source, so the songs show up with the rest.
    .p2 = Song boundaries come from the titles the station announces, and those run a few seconds off the audio, so a saved song can carry the tail of the one before it. A song longer than the live buffer is never saved, so a mix or a podcast stays on air.

strm-plugins = Everything else, through plugins
    .body = A plugin brings in a source rox doesn't know by itself. It browses and searches a catalogue, plays from it, and can keep a collection in step with your library. A live stream from a plugin gets the same pause and rewind as a station. [How plugins work](/plugins).

strm-scrobble = Scrobbling
    .body = Last.fm, Libre.fm and ListenBrainz are built in under Settings > Integrations and share one threshold, which is how much of a track has to play before it counts. Songs on a station scrobble as the station announces them. A plugin's tracks scrobble only when the plugin declares it and you leave its switch on.

strm-out = Send it out
    .p1 = Stream to Icecast, at the foot of Settings > Integrations, makes rox a source client. It connects out to your [Icecast](@icecast) server and pushes what's playing as MP3 at 96 to 320 kbps, with each song's artist and title. The mount, the listeners and the network side all belong to Icecast.
    .p2 = The stream is tapped after ReplayGain, crossfade and the equalizer and before the volume slider, so listeners get the processed sound at full level whatever your own volume is. If the server can't be reached, rox retries every five seconds and local playback is never held up. The [control page](/control) covers the socket and the events a front end would use beside it.

strm-limits = What isn't handled

strm-limit-hls = HLS streams don't play. A station has to be one continuous stream over http or https.

strm-limit-offline = Server and plugin tracks aren't stored for offline play. The catalogue stays browsable without the network, and the audio is fetched when a track starts.

strm-limit-transcode = A Subsonic server is never asked to transcode, and there's no bitrate setting. A slow connection gets the full file like any other.

strm-limit-out = The stream out is MP3 to Icecast, over TLS if you turn on Encrypted Connection. There's no Opus or FLAC stream, and no AirPlay, Chromecast or DLNA output.

strm-aside = None of this goes through an account with rox, because there isn't one. Every service here is a server you picked, with its credentials kept on your machine.

strm-closer = Point it at your server
    .body = rox is free and open source, with one build each for Linux, macOS and Windows. [How rox is made](/how-rox-is-made) lists everything it sends over the network.

## Setups

setup-title = rox setups: tagging desk, mini player, visuals rig
    .description = Six ways to set rox up for one job: a tagging desk, a listening room, a mini player, a visuals rig, a remote-controlled player and a portable copy.
    .image-alt = The rox logo above the words: six ways to set it up. Below them, the Library Health panel from the tagging desk setup, with how much of the library is tagged and what each field is missing

setup-h1 = Six ways to set it up
    .lede = rox is assembled from panels, windows and layouts, and the workspaces in the box are starting points. Each setup below does one job, with the panels, windows and settings that make it.

setup-tag = A tagging desk
    .p1 = Start in Library Health, under the Library menu. It counts what's missing across the collection: titles, artists, albums, genres and years, cover art, gaps in an album's track numbers, duplicates, ReplayGain and sort names. Show These on a tile lists the tracks behind its number.
    .p2 = Select them and choose Edit Tags, or press Alt+Enter. Table view puts every file on a row. Guess fills fields from the filename with a pattern like `%artist% - %title%`, find and replace takes a regex, and Look Up checks a track against [MusicBrainz](@musicbrainz) and has you confirm each field before it's written. Every save goes to a copy that is read back and verified before it replaces your file.
    .p3 = Rename Files finishes the job. Its default pattern is `%albumartist%/%album%/%track% - %title%`, and a `/` in a pattern makes folders from the library root.
    .tiles-alt = Library Health. A ring shows 30% of the tracks fully tagged, bars cover title, artist, album, genre and year, and tiles count the tracks with no genre, year, rating, sort name, ReplayGain or tempo, with buttons that list those tracks or fill the gaps.
    .form-alt = The Tag Editor's form for one album's tracks. Artist, album artist, album and year hold one value each, and Title and Track read Multiple values.

setup-listen = A listening room
    .p1 = The Default workspace has a Cinema layout behind a button of its own. It swaps the panels for a 1920 by 1080 canvas holding Milkdrop, the synced lyrics and the cover, with the library in a drawer that opens when the pointer reaches the bottom edge. The same button goes back.
    .p2 = Milkdrop plays `.milk` presets, and rox ships eighteen of its own. Its preset window names three packs worth having, and Preset Folders takes any folder you already keep them in. Diffuse is the quieter room: the playing album over a wash of its own cover, with the library in a drawer on the right.
    .alt = The Cinema layout. A Milkdrop preset fills the window behind the playing album's cover, with the seek bar, spectrum and waveform underneath.

setup-mini = A corner of the screen
    .p1 = Six of the workspaces in the box carry a mini layout, and the mini-player button in the menubar swaps between it and the full one. A layout keeps its own window size, so the mini comes back the size you left it. Llama's is a 510 by 216 strip and Metro's is a 320 by 440 cover with its controls.
    .p2 = Mini Player on Top, under Settings > Application, keeps it above other windows. On Wayland that needs KWin and an install outside Flatpak.
    .metro-alt = Metro's mini layout: the album cover over the track title, a seek bar and three transport buttons.
    .llama-alt = Llama's mini layout: a scrolling title, a small cover beside a spectrum, a seek bar, the transport buttons and a volume slider.

setup-stage = A visuals rig
    .p1 = Put a Canvas panel in a layout and build the picture on it from images, text, shaders, live panels and renderers, on a stage that starts at 1920 by 1080. Make signals from the audio, such as a band, a level, an onset or the beat, and route them to an item's position, rotation, scale or opacity. With Design Mode on, Pop Out gives the panel a window of its own. Turn Bare Child Windows on and both OS Decorations and Child Window Titlebar off, and that window has no chrome at all.
    .p2 = On Windows and macOS a panel can go straight into another program. Send to Spout or Send to Syphon, in the panel's settings, shows it in OBS with a transparent background and keeps sending while rox is minimised. Lyrics, cover art, track info, the spectrum and shader panels can all be sent. Linux has no equivalent, so there OBS captures the popped-out window.
    .alt = Design Mode on a canvas layout. The cover art item is selected with its handles showing, and the Canvas inspector lists every item, with the selected one's anchor, position and size under the list.

setup-remote = A player with a remote
    .p1 = rox listens on a local socket from the moment it starts, and anything that can open a socket can drive it: a status bar widget, a stream deck, a script on a timer. Media keys arrive through MPRIS on Linux and the system's own controls on Windows and macOS. Remain in Tray keeps the music going with every window closed.
    .p2 = The [control page](/control) has the protocol, the events it pushes and the MCP server.

setup-portable = A player on a stick
    .body = Turn on Portable Mode under Settings > Application and rox copies its settings, library and caches into a `rox-data` folder beside the executable, then runs from that folder on the next launch. An empty file named `portable` next to the executable does the same, and `--portable` does it for one run. The [download page](/download) has the builds that need no installer.

setup-share = Hand it to someone
    .p1 = Export Workspace, in the Workspace menu, writes the look on screen to one `.roxw` file with its layouts, palette, fonts, images, shaders and signals, and up to six screenshots for its card. For a saved one, use Export on its row in Settings > Workspace. A look that started as someone else's goes out as a fork that credits the original.
    .p2 = Some things stay on your machine: the library, the keymap, window sizes and pins, and the switch that sends a panel to another program. Plugins and renderers are named in the file, and rox offers to find them when someone opens it.

setup-closer = Start from one in the box
    .body = rox ships with { workspace-count } workspaces, and the bar at the foot of this page puts the site in each of them.

## /benchmarks

benchmarks-title = rox benchmarks against other music players
    .description = Launch time, memory, idle CPU and first import for rox and ten other music players on Linux and Windows, at 10,000 and 60,000 tracks. Every run is a CSV download.

benchmarks-h1 = How rox measures up
    .lede = Seven players on Linux and five on Windows, with 10,000 and 60,000 tracks, on an SSD and on a hard drive. I ran every one of them myself, on one PC, through the same harness. Pick your system and a library, then point at any player to see its runs.

# The next five are each a figure's section. The heading is the figure's own name from the block above.
benchmarks-window = From starting the player to its first window. The library is already imported, so this is what every ordinary start costs.
benchmarks-loaded = A window isn't a player you can use yet. This runs from launch to the start of the first three seconds in which the player uses under 5% of one core and reads under 1 MB from disk.
benchmarks-memory = Memory half a minute after launch, with the library loaded and nothing playing. On Linux it's PSS across every process the player starts. On Windows it's the private working set. Those are different measures, so compare players within one system.
benchmarks-idle = The share of one core a player uses over 30 seconds with its window visible and nothing playing. A player that keeps redrawing or polling while you do nothing shows up here. The half minute starts right after loading, so it also catches work a player puts off until then. rox uses it to check a stored thumbnail for every album, which is why its figure grows with the library. Once that's done it uses 0.002% of a core with 60,000 tracks.
benchmarks-import = The player is pointed at a library it has never seen. The clock stops once CPU and disk have been quiet for ten seconds. Music files were cleared from memory first, so every player reads the drive. They don't all read the same things: some skip covers, and some don't find every track.

# One line over each chart. $value is rox's figure, $rank is benchmark-rank, $player the neighbour and $other its figure.
benchmarks-verdict-first = rox: { $value }, { $rank }. Next: { $player } at { $other }.
benchmarks-verdict-behind = rox: { $value }, { $rank }. Ahead of it: { $player } at { $other }.

benchmarks-reads = What an import reads
    .body = An import that finishes fast and misses tracks isn't finished. This is each player's first import again, with how much it read and how many tracks it ended up with. Linux reads further ahead on a hard drive than on an SSD, so the same import reads more from one.
    .time = Import
    .cpu = CPU time
    .read = Read from the drive
    .tracks = Tracks found

benchmarks-method = How it was measured
benchmarks-method-machine = **The machine.** A Ryzen 9 5950X PC, running Linux and Windows 11. On Linux the players ran on a 1920x1080 Wayland screen with no network and no sound server. On Windows they ran on a 5120x1440 screen at 240 Hz.
benchmarks-method-libraries = **The libraries.** The large one is 59,879 tracks. The small one is 10,000 tracks in 812 whole folders drawn at random from it. The small one is 107 GB: 79.4% MP3, 13.6% M4A and 7.0% FLAC.
# One of .all, .both and .one follows the sentence, then .linux and .windows. $system is Linux or Windows.
benchmarks-method-drives = **The drives.** An SSD and a hard drive, holding the same files.
    .linux = On Linux the small library's SSD and the large one's are two NVMe drives, and the second is encrypted.
    .windows = On Windows the SSD is an external drive on USB.
    .all = Every player was measured with both libraries on both.
    .both = On { $system }, every player was measured with both libraries on both.
    .one = On { $system }, the small library was on the SSD and the large one on the hard drive.
benchmarks-method-launches = **Launches.** Each figure is the median of five launches with the library already imported. Point at a player in any chart to see all five.
benchmarks-method-imports = **Imports.** One run each, into a fresh profile. On Linux the clock starts at launch. On Windows the player is already open, and the clock starts when its scan does.
# $versions is a list of player names and version numbers.
benchmarks-method-versions = **Versions.** { $versions }.

benchmarks-data = The data
    .summary = One row per player, system, library and drive: the medians every chart on this page is drawn from, with the import figures and each player's version.
    .runs = One row per run: each of the five launches and the import, with its timestamp.

## How rox is made

made-title = How rox is made
    .description = What rox is written in, how it's tested, measured and released, what it sends over the network, and who writes it.

made-h1 = How rox is made
    .lede = rox is one Rust codebase for Linux, macOS and Windows, released from a public repository under the AGPL. This page covers what's in it, how a build reaches you, what it sends over the network, and who writes it.

made-who = One person, with AI tools
    .p1 = rox is written by one person, and it's written with AI tools. I'm building it as the music player I want to use myself, and that's what lets one person keep the release pace and turn feedback around quickly. The product and the UX are mine, and everything that lands runs on my own library first.
    .p2 = If that's a dealbreaker, that's alright. Pull requests are welcome, written by hand or with your own agent, and review treats both the same.

made-stack = What it's built from
    .p1 = The interface is [gpui](@gpui), the GPU-drawn toolkit behind the [Zed](@zed) editor, pinned to one release and patched in the tree where rox needs something upstream hasn't shipped. There's no browser engine in it.
    .p2 = Decoding is Symphonia, with separate decoders in pure Rust for Opus, WavPack, Monkey's Audio and Musepack. Output goes through cpal, with exclusive modes written against ALSA, WASAPI and CoreAudio. The library is a SQLite file read into columns in memory, so sorting and searching never go to disk. Tags are read and written by Lofty. Milkdrop is libprojectM, built from source and linked in.

made-measure = Measured, then written down
    .p1 = The [benchmarks](/benchmarks) are mine: eleven players on one machine, seven on Linux and five on Windows, with the same two libraries and one harness. Every run is on that page as a CSV file.
    .p2 = The repository carries a scale bench of its own, which loads, searches, filters and sorts a generated library of a million tracks.

made-gates = From a commit to a download
    .p1 = Every pull request and every push to main is formatted, linted with warnings as errors and run through the test suite on Linux. A release starts from a green main. It builds for the three platforms, signs the macOS and Windows builds, notarises the macOS one and publishes a checksum for every file. The updater inside rox refuses a download that doesn't match its checksum.
    .p2 = A release candidate goes through the same steps and is published as a prerelease. It only reaches you with Include Release Candidates turned on.

made-sandbox = Add-ons run in a sandbox
    .body = A plugin or a renderer is a separate program, and rox starts it inside a sandbox: Landlock and seccomp on Linux, a Seatbelt profile on macOS, an AppContainer on Windows. It can't read your files or reach the network unless its card says so, and nothing runs until you switch it on. Switching it on approves exactly the files in it by hash, so a changed file switches it off again. [Plugins and what they bring in](/plugins) has the detail, the two gaps on Windows included.

made-network = What it sends
    .p1 = rox has no account, no telemetry and no crash reporting. Playing and browsing your own files never touches the network.
    .p2 = It asks GitHub for a new release once a day, which the welcome window and the settings can turn off, and it downloads nothing until you say so. Lookups for lyrics, covers and tags run only when you ask for one, unless you turn on Look Up When a Track Starts for lyrics or Suggest Missing Covers. Scrobbling, a Subsonic server, a station and a plugin each talk to the service you connected.
    .p3 = The acoustic analysis behind Similar runs on your machine, and the control socket is local. The AI features and the MCP server are off until you switch them on.

made-languages = Ten languages
    .body = The app and this site ship in English, German, French, Italian, Spanish, Brazilian Portuguese, Russian, Ukrainian, Japanese and Simplified Chinese. Tests fail when a translation is missing a string, names a different variable or lacks a plural form its language needs. Translations are edited on [Weblate](https://hosted.weblate.org/projects/rox/app/) and arrive as pull requests.

made-licence = The licence
    .body = rox is free software under the [GNU AGPL, version 3](@license). libprojectM is LGPL and linked in with its source available, and the bundled fonts and icons carry their licences beside them in the repository. [The source](@repo) is all there, the patches to its dependencies included.

made-closer = Read it, or run it
    .body = The [repository](@repo) has the code, the issues and the plugin and renderer guides. The build is one download.
