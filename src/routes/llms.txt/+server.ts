import type { RequestHandler } from './$types'
import { HUB, SIDE_PAGES } from '$data/pages'
import { armAssets, PLATFORM_BY_ID } from '$data/platforms'
import { absolute, SITE } from '$data/site'
import { WORKSPACE_COUNT } from '$data/workspaces'
import { localePath, LOCALES, SOURCE_LOCALE, translate } from '$lib/i18n'
import { loadRelease } from '$lib/server/release'

export const prerender = true

// Prerenders to build/llms.txt, which GitHub Pages serves as text/plain off the
// extension. The content-type below only applies to dev and `vite preview`.

function t(key: string, args?: Record<string, string | number>): string {
  return translate(SOURCE_LOCALE, key, args)
}

export const GET: RequestHandler = async () => {
  const release = await loadRelease()

  // A release can go out without its ARM builds.
  const linuxArmFiles = armAssets(release, PLATFORM_BY_ID.linux)
  const linuxArm = linuxArmFiles.length > 0
  const flatpakArm = linuxArmFiles.some(file => file.name.endsWith('.flatpak'))
  const windowsArm = armAssets(release, PLATFORM_BY_ID.windows).length > 0

  const untested = linuxArm || windowsArm
    ? ` The Linux and Windows aarch64 builds have not been tested on ARM hardware${flatpakArm ? '' : ', and the Flatpak is x86_64 only'}.`
    : ''

  const missing = [
    ...(linuxArm ? [] : ['no aarch64 Linux build']),
    ...(windowsArm ? [] : ['no ARM64 Windows build']),
    'no Intel macOS build',
  ].join(', ')

  const guides = SIDE_PAGES
    .map(item => `- [${t(item.key)}](${absolute(item.path)}): ${t(`${item.key}.blurb`)}`)
    .join('\n')

  const languages = LOCALES
    .filter(locale => locale.id !== SOURCE_LOCALE)
    .map(locale => `- ${locale.native} (${locale.htmlLang}): ${absolute(localePath(locale.id, '/'))}`)
    .join('\n')

  const body = `# rox

> ${t('site-description')} Native on Linux, macOS and Windows, free and open source under the AGPL-3.0.

Written in Rust on [gpui](https://gpui.rs), the UI framework behind the Zed editor.
The design goal is the foobar2000 shape (a UI you compose from panels, deep tag
editing, and a theming community) on all three desktop platforms rather than only
Windows. First released in 2026.

Latest release: ${release.version}, published ${release.publishedAt.slice(0, 10)}.

## Key facts

- License: AGPL-3.0. Source at ${SITE.repo}.
- Platforms: Linux (x86_64${linuxArm ? ' and aarch64' : ''}), macOS (Apple Silicon only), Windows (x86_64${windowsArm ? ' and aarch64' : ''}). One binary each: on Linux a tarball, a .deb, an AppImage or a Flatpak bundle, on macOS a DMG, on Windows a setup or a portable zip.${untested}
- Install: tarball, .deb, AppImage, Flatpak bundle, DMG or zip from the releases page; \`rox-player\` on the AUR; the repo is also a Nix flake. Release candidates ship as GitHub prereleases ahead of a release, and the in-app updater offers them once Include Release Candidates is on under Settings > Application.
- UI: around fifty panel types, arranged by the user, duplicated with independent configs, saveable as named presets, and poppable into real OS windows. The album grid's tiles caption themselves under the title with any of artist, genre, year, date added, last played, total length and track count. The track info line is itself composed: an ordered list of pieces (number, title, duration, quality readout, next-up, queue depth, output chip, favourite, rating, inline cover art, gaps, dividers, line breaks) laid out across rows, each row with its own text scale. A piece can run a command on a click, a double-click or a middle-click, such as jumping to the playing track in the library.
- Themes: a "workspace" is one .roxw file, a zip. Its workspace.json holds the layout, palette, appearance, shaders and signals and names each image and font the look uses, and those are stored beside it in the archive as files of their own, along with up to six screenshots. Export Workspace in the Workspace menu writes the look on screen, unsaved changes included, and a look that started as someone else's is exported as a fork that credits the original. A workspace never holds a program: it names the plugins and renderers it needs, and rox offers to find them in the Add-ons window. There are ${t('workspace-count', { count: WORKSPACE_COUNT })} in the box.
- File types: rox opens four kinds of package, each a zip under its own extension: .roxw (workspace), .roxo (one canvas object), .roxp (plugin) and .roxr (renderer). Double-clicking one, dropping it on the window or running \`rox <file>\` opens it, and opening never applies, places or runs anything: a workspace asks before it replaces the look, an object is offered to a canvas, and a plugin or renderer lists on its settings page switched off. \`rox --check <file>\` reads a package the way installing it does and prints its card as JSON without opening a window.
- Visuals: spectrum, waveform and VU panels, plus user-written WGSL shaders over a single panel, a Shader panel, the whole window, as a backdrop over the cover art and under every panel, or as an item on a canvas. Shaders support multi-pass chains and image assets through comment directives, run on all three platforms (Blade on Linux, Metal on macOS, a DirectX path on Windows), and only compile once their source hash is on a machine-local approved list. A panel shader can bind a mask of what the panel itself painted, and read the shape of the panel's content, so an effect follows the drawing rather than the rectangle.
- Milkdrop: rox ships eighteen presets, and any folder of .milk files can be added. Presets render through libprojectM, in a Milkdrop panel or as a backdrop behind every window over the blurred cover art. A preset browser with thumbnails, favourites, rotation (whole library, one folder, or favourites) and a lock; colour modes keep the preset's own palette, flip it for the light theme, paint it in the theme's palette, or tint it from the playing cover. The backdrop's switch, strength, colour and flips save into a workspace; the chosen preset and the lock stay per machine. With no packs installed it renders projectM's idle preset.
- Signals: a shared pool of named values pulled off the playing audio (frequency band, overall level, onset, beat, threshold trigger, a running total of another signal, or a new track starting), each with smoothing and a noise gate, routed with an output span and a curve to the sixteen slots every shader has and to a canvas item's position, rotation, scale and opacity. Built in a Signals window carrying its own spectrum and transport.
- Canvas: a Canvas panel places grids of ordinary panels, images, text, shaders, render targets and groups in depth under one camera, and one canvas can fill the window. Images, render targets and shaders that run one pass and read no screen or image take real perspective; panels and text stay flat to the screen with depth order and parallax. Items move on signal routes or on time routes off the canvas's own clock, can run one command from rox's command list on click, can show now-playing text through %field% patterns, change their look with player state picked from lists, and stay hidden until the pointer moves or hovers over them. There's no scripting language. Export Object saves one item as a .roxo file with the images, shaders and signals it uses.
- Renderers: a renderer is an external program, shipped as a .roxr package, that draws the picture for a Renderer panel, a render target on a canvas, or the window backdrop (Settings > Appearance > Renderer Backdrop). rox hands it shared memory for frames and sends it the music's signals and playing position, plus, on request, the theme's colours, the playing cover, and the spectrum and tempo. It has its own Renderers settings page and switch, separate from plugins, adds nothing to the library and never touches audio. Each panel or target runs its own copy, only while on screen. Frames come through shared memory rox makes, on all three platforms; rox can also lend a renderer a GPU texture, over Vulkan on Linux and Direct3D 11 on Windows. The idea comes from Spout (Windows) and Syphon (macOS) in VJ software, one program drawing frames and another showing them, but the channel between rox and a renderer is rox's own. Separately, rox speaks Spout on Windows and Syphon on macOS: a panel such as lyrics, cover art, spectrum or the queue widget can be sent out as a Spout sender or Syphon server with a transparent background (switch, name, size and scale in the panel's Behavior settings, kept per machine and never in a workspace), and a Renderer panel, a canvas render target or the backdrop can show any Spout sender or Syphon server on the same computer in place of a renderer. Examples: bars (Python) and plasma (Rust). Guide: ${SITE.rendererGuide}
- Cue sheets: a whole-disc image plus a .cue is indexed as one real library row per span, keyed by file and track number. Spans seek, sort, scrobble, export to m3u as path#N, and play gaplessly into each other. Ratings on a cue row stay in the database rather than stamping the shared file. Tag edits are written into the .cue sheet itself: title, artist and composer on the track's lines, album, album artist, genre and year sheet-wide, every other byte of the sheet left as it was.
- Formats: rox scans and plays FLAC, MP3, AAC and ALAC in M4A/M4B, bare AAC, Ogg Vorbis, Opus, WAV, AIFF, CAF, Matroska audio (.mka), WavPack (.wv), Monkey's Audio (.ape) and Musepack (.mpc). Extensions: .flac .mp3 .m4a .m4b .aac .ogg .oga .opus .wav .aif .aiff .aifc .caf .mka .wv .ape .mpc. An MP3 wrapped in a WAV file plays too. It writes tags to FLAC, MP3, M4A/M4B, Opus, WavPack, Monkey's Audio and Musepack; the rest play and are indexed, but their tags are read-only in rox.
- Library: parallel scanner reading full tags, true durations, and per-file codec, sample rate and bit depth. Holds up at 60,000 tracks. Columns include date added, date modified and whether a track has lyrics, and all of them sort.
- Search: free words match title, artist, album artist, album and genre; a field narrows it, as in artist:name, year:1990, rating:>=4, modified:<30d, length:>5:00 or folder:="/Music/Jazz". A leading hyphen excludes. has:lyrics finds tracks with lyrics, and tag:mood:calm reads any custom tag. The Query box, Search (Ctrl+F), Power Search and smart playlists share the syntax. Power Search is a window with rules at the side and the matching tracks in a table, where they can be played, queued, tagged, converted or saved as a playlist.
- Tagging: batch editor plus a per-file grid, across ID3v2, Vorbis comments, MP4 atoms and APEv2. Writes copy-verify-rename rather than in place. Ratings via FMPS and POPM. Find and replace over a batch, literal or regex with $1, previewed with a change count. M4A writes through the same path; fragmented M4A files are refused by name.
- Sort names: artist, album artist, album and title sort tags order the rails, columns and search. A MusicBrainz pass fills artist and album artist sort names into rox's database, never the files. Japanese, Korean and Chinese names get a romanized reading; Japanese kanji needs an optional IPADIC download of about 10 MB. Search folds accents.
- Library Health: a window of per-tag tiles (genre, year, rating, sort names, ReplayGain, tempo, acoustic vectors, file writability) plus checks for missing cover art, duplicates and track-number gaps. Each tile opens the library filtered to the offending tracks or starts the pass that fixes them. A Health widget panel shows the same numbers on a layout.
- File operations: pattern-based tag guessing from filenames, the same pattern run backwards to rename files from their tags (previewed, ids and playlist membership preserved), and format conversion through an ffmpeg the user installed, with five presets and a custom argument line that has to survive a trial encode.
- Playlists: manual playlists with drag reorder, nested folders and M3U, PLS and XSPF import/export (import reads the format from the file's content), plus smart playlists, which are a saved query in the search box's syntax with optional sort and cap, written as text or as rows of rules and re-evaluated on every refresh rather than stored as a snapshot.
- Audio: gapless playback, ten-band EQ with named presets, export to Equalizer APO parametric text and an AutoEq browser over the headphone database, crossfade, ReplayGain (read from tags, with Opus R128 gain tags converted to the ReplayGain reference, and an EBU R128 pass for untagged files that can run automatically as new files land), windowed-sinc resampling through rubato, and exclusive output (ALSA hw, WASAPI exclusive, CoreAudio hog mode). Opus decodes in pure Rust and plays gapless, as do WavPack, Monkey's Audio and Musepack; multichannel Opus beyond stereo is refused.
- Playback: queue with shuffle, repeat and play-next; shuffle on a big view samples a hundred tracks across the whole view rather than its top. Tracks queued by hand play ahead of the rest of the queue. Speed runs from half to double, with the pitch kept or following. A-B repeat with no gap at the splice (one key marks A, then B, then clears; also \`rox ctl ab\`, \`transport.ab\` on the socket and \`ab_repeat\` on MCP). A sleep timer of 15, 30, 60 or 90 minutes that lets the current track finish. Comma and dot step the playhead by a configurable 25 ms, with a short blip while paused. Ctrl+G opens a go-to-time window.
- Bookmarks: a saved position inside a library track. M drops one at the playhead, Shift+M names and colours it first. Marks draw as chevrons under the seek strip and along the waveform, list in a Bookmarks panel, and Ctrl+Shift+Left/Right step through them. Playing from a mark opens the track already seeked. Stored in rox's database, never in the files, and they survive rescans and a file leaving and returning. A file played from outside the library can't take one. Session markers are the throwaway version: a right click on the seek strip or the waveform drops one, keys step through them, and they're gone when rox closes.
- Radio: internet radio stations, added by URL or found in the radio-browser.info directory through Find Stations, on the Stations panel or under Settings > Radio. A station sits in the queue, in playlists, in history and in search the way a track does, and a Stations panel shows what is on air. A live buffer (fifteen minutes by default, up to twelve hours) makes a broadcast pausable and rewindable, with the seek strip spanning the buffer and LIVE at its right end; a dropped connection reconnects and marks the gap. The titles a station announces drive scrobbling, the window title, the media card, Discord presence, lyrics and cover art.
- Subsonic: a Subsonic or OpenSubsonic server (Navidrome, Airsonic, gonic) syncs its catalog into the library, where the rows browse, search and play like files. Later syncs reconcile against the server, turning the integration off leaves the rows in place, and streams request the original file so gapless and ReplayGain still apply. The password is stored in accounts.json.
- Stream capture: off by default. Writes whole songs a station plays into a capture folder in the stream's own format, nothing re-encoded, tagged, with the cover art beside the file. Only songs heard start to finish and longer than thirty seconds are kept, and the first song after tuning in is discarded. Names come from the renamer's pattern language plus %station%, %source% and %date%. Song boundaries follow the station's title changes, so a saved song can carry a few seconds of its neighbour.
- Plugins: off until turned on in Settings > Plugins. A plugin is a .roxp package (a zip holding a plugin.json manifest and a program: a script with its interpreter, such as Python 3 or Node, or a native binary) that speaks line-delimited JSON-RPC over stdin and stdout. It's installed with Install on the Plugins page, by opening the file, or from the Add-ons window, and lists switched off; a plain folder in the plugins folder also loads, as the authoring path, and Developer mode plus Pack turn it into a package. A source plugin brings one outside music source in: rox browses and searches it in an External Sources panel, plays its tracks gapless through its own engine, syncs collections the user keeps into the library, and runs its radio as queue continuation when the plugin offers one. Plugins can also supply views, sortable columns, shelves of covers, links to their web pages, preset panels and menu actions on their tracks. A plugin can also answer lyrics, tag lookups and artist info for any track in the library, each behind its own switch, with or without a source of its own. Switching a plugin on approves a SHA-256 hash over every file in its package or folder together with its sandbox tier and asks, stored per machine; a changed file, a wider ask, a changed host list or a change in what the kernel can enforce switches it off again. rox ships no plugins for any service; the repository has four examples, all sandboxed: tones, Tone Lists (a source with editable playlists), Internet Archive (which lists the hosts it reaches), and Lyrics Folder, which serves lyrics from a folder of .lrc files the user picks.
- Sandbox: plugins and renderers run sandboxed by default on all three platforms: Landlock plus a seccomp filter on Linux, a Seatbelt profile through sandbox-exec on macOS, and an AppContainer per package on Windows. A sandboxed plugin reads and runs its own files, writes its own data and home folders, and uses system libraries; it can't read the user's files or rox's data, reach the network or the desktop, or signal rox. Its manifest can ask for a list of hosts (enforced by a proxy in rox that is the plugin's only way out, through its own network namespace on Linux, a loopback port on macOS and a relay inside its container on Windows; the proxy checks each connection and refuses names resolving to private addresses), for any network, for read-only folders (library, music, pictures, videos, documents, downloads) or for a folder the user picks in its settings. Each ask is a row on the enable card. "unconfined": true runs it with the user's permissions behind the card's strongest warning. A Linux kernel without Landlock can't sandbox, and neither can Windows when rox's data folder is on a FAT, exFAT or network drive; the card then says the plugin runs with the user's permissions. On Windows a package reads the folders it asked for through rox, as handles, and the sandbox can't stop it reading the registry or anything on a FAT or exFAT drive, which the card names.
- Add-ons: Application > Add-ons browses workspaces, renderers and plugins that were reviewed before they were listed. Install downloads a package, checks it against the size and SHA-256 the index lists, and hands it to the same install path a file from disk takes, with the same confirm; nothing applies or switches on until the user does. The Renderers and Plugins tabs list sandboxed packages and hide those that run with the user's permissions behind a filter. The same listing is on the web at ${SITE.addons}, whose install links are rox://install/<kind>/<id> URLs that open the in-app Add-ons window on that package. With Check for Updates on, rox looks once a day for newer versions of what was installed from it.
- Similarity: optional on-device acoustic analysis, driving a Similar column, a similarity shuffle, and queue continuation (browse order, least-played weighting, or radio by sound). Built-in DSP extractor, or PANNs CNN10, or user-supplied weights. Ranked picks fold in an octave-folded tempo distance, so a match is close in speed as well as timbre.
- Tempo: a BPM estimator over the track's own novelty curve, roughly 60 to 210, filling in where no TBPM tag exists. Measured values live in the database only, since writing a guess back would rewrite the file.
- Portable analysis: acoustic descriptions and gain can be written into the files themselves under ROX_ACOUSTIC tags and read back before any decoding, so a copied library skips re-analysis.
- Keyboard: every command carries an id, a scope and its own defaults, and every chord rebinds from the Keymap settings page. The settings file only records what was moved. A command can also take a global key that works while another program has the focus; on Linux that goes through the desktop's global shortcuts. A design mode switch takes the layout-editing affordances off a finished layout.
- Integrations: MPRIS on Linux, SMTC on Windows, media keys and now-playing on all three. Last.fm, ListenBrainz and Libre.fm scrobbling at one shared threshold, plus a resumable Last.fm import that backfills loved tracks, play counts and the listen history with the scrobbles' own timestamps. Lyrics from lrclib, timed word by word when it has them, and MusicBrainz/iTunes/Deezer lookup, on request unless looking up lyrics at track start or suggesting missing covers is switched on. A local JSON-RPC socket (with pushed events, and a \`rox ctl\` developer command that is off until its switch is turned on in Settings > Application) covers transport, queue, library search, rescans and analysis passes, library folders, a fixed list of settings, workspace import, save and export, plugin and renderer install and pack, object install and export, and browsing a plugin's source; none of those verbs applies a look, approves a shader or switches a plugin on. A \`rox-mcp\` MCP proxy covers transport, queue, library search, listening history, rescans and analysis passes, and, behind a switch of its own, browsing a running plugin's source.

## Known limits

Stated so a model answering questions about rox does not have to guess.

- Plugins bring in music sources, lyrics, tag lookups, artist info and menu actions, and renderers draw pictures; nothing else extends rox. Neither can run code in rox's UI, add a new kind of panel or process audio, so a foobar2000 DSP or UI component has no equivalent. On Windows the sandbox can't stop a package reading the registry or FAT and exFAT drives. A sandboxed plugin can't open a browser, use the keyring or wait for a sign-in on a local port.
- Sending a panel to another program and showing another program's picture work through Spout on Windows and Syphon on macOS only. Linux has neither. Only some panels can be sent: those that fetch, decode or start a program of their own (metadata, biography, waveform, canvas, Renderer, Milkdrop) and the library and list panels can't.
- Architectures: ${missing}.
- WavPack files holding DSD don't play, and a hybrid file plays its lossy part, since .wvc correction files aren't read. Monkey's Audio plays from format version 3.93 on, and Musepack in stream versions 7 and 8.
- Tags can't be written to Ogg Vorbis, WAV, AIFF, CAF, Matroska or bare AAC files.
- No device sync and no podcasts. Internet radio plays and can be captured, but a podcast feed is not something rox subscribes to. The similarity radio mode is a different thing: it draws from your own library rather than a stream.
- Format conversion needs an ffmpeg on the machine; rox drives it rather than carrying an encoder.
- ReplayGain and bit-perfect output are mutually exclusive, since applying gain modifies samples.
- Routes reach shader slots and canvas items only; other panels' settings aren't routable. On a canvas, panels and text stay flat to the screen.
- No AVS preset import, and no MIDI or OSC control surface for the shader parameters. Milkdrop presets are files on disk, so which one is loaded stays per machine rather than inside a workspace.
- Cue support stops short of per-span waveform peaks, per-span ReplayGain, and embedded FLAC CUESHEET blocks.

## Main pages

- [Home](${absolute('/')}): what rox is, benchmarks against ten other players on Linux and Windows at 10,000 and 60,000 tracks, and the feature summary.
- [Download](${absolute('/download')}): per-platform builds with sizes, package manager instructions for AUR and Nix, command line flags and the file types rox opens, and build-from-source notes.

## Guides, comparisons and platform notes

${guides}
- [${t(HUB.key)}](${absolute(HUB.path)}): index of the pages above.

## Other languages

The whole site is also published in the languages below, under a locale prefix:
every page above exists at the same path behind it, and English stays at the
root. The content is the same; nothing is translated selectively.

${languages}

## Optional

- [Source repository](${SITE.repo}): the code, the README feature table, and the spec docs.
- [Releases](${SITE.releases}): every published build and its notes.
- [Documentation](${SITE.docs}): product, architecture and implementation specs, including the ADRs behind the decisions above.
- [Issue tracker](${SITE.issues}): bugs and feature requests.
`

  return new Response(body, {
    headers: { 'content-type': 'text/plain; charset=utf-8' },
  })
}
