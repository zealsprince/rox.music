# rox.music, Deutsch.
#
# Gespiegelt von en-CA. Was hier fehlt, fällt zur Laufzeit still auf Englisch
# zurück, deshalb ist scripts/check-locales.ts die Stelle, an der Lücken
# auffallen und nicht die Seite selbst.
#
# Produktnamen bleiben stehen: rox, foobar2000, CaTRoX, NekoRoX, MusicBee,
# Mp3tag, ReplayGain, gpui. Übersetzt wird, was jemand liest, nicht, was jemand
# anklickt oder eintippt.
#
# "Workspace" heißt hier Arbeitsfläche, weil die App selbst das so nennt
# (crates/rox-i18n/locales/de). Wer auf der Seite über Arbeitsflächen liest,
# soll das Wort in den Einstellungen wiederfinden. Feminin, also "die
# CaTRoX-Arbeitsfläche", "eine der mitgelieferten".
#
# Anführungszeichen sind „…“, nicht "…". Die Zahlen sind schon lokalisiert
# (50.000, 0,3 Sekunden, 100 %); das bitte so halten.

## Rahmen

skip-to-content = Zum Inhalt springen

nav-home = rox-Startseite
nav-main = Hauptnavigation
nav-download = Download
nav-workspaces = Arbeitsflächen
nav-addons = Add-ons
nav-more = Mehr
nav-github = rox auf GitHub
    .stars = rox auf GitHub, { $stars } Sterne

language-picker = Sprache
language-missing = Deine Sprache fehlt?
theme-toggle = Design wechseln
    .label = Zwischen hellem und dunklem Design wechseln

# Die Leiste, die unten am Fenster festsitzt. Sie wählt die Arbeitsfläche, die
# die Seite einfärbt, und hell oder dunkel.
bar-group = Aussehen der Seite
bar-workspace = Arbeitsfläche
bar-previous = Vorherige Arbeitsfläche
bar-next = Nächste Arbeitsfläche
bar-shuffle = Zufällige Arbeitsfläche wählen

# Read by a screen reader after the workspace's name on the button in the bar
# that opens the large view of all nine.
bar-browse = Die Arbeitsflächen durchsehen

# The button in the large view that puts the site in the workspace on show.
bar-apply = Diese Arbeitsfläche verwenden

# Shown in place of bar-apply, and on the hover card, when the workspace on
# show is the one the site is already in.
bar-applied = In Benutzung

bar-close = Schließen

# One line each on the card that appears over a workspace's colour chip in the
# bar. Short enough to sit under the name in a narrow card.
bar-line-default = rox ab Werk: durchscheinende Flächen, Cover-Einfärbung aus.

bar-line-foobar = Das klassische foobar2000-Layout. Deckend, dicht, Menüleiste da, wo sie immer war.

bar-line-catrox = Der CaTRoX-Skin für foobar2000, nachgebaut.

bar-line-llama = Winamp, so wie du es in Erinnerung hast. Tahoma, dunkel, kein Fensterrahmen.

bar-line-metro = Flache Panels mit Cover-Einfärbung, die Palette folgt dem Cover.

bar-line-phosphor = Alles Monospace, ein Terminal, das zufällig Musik spielt.

bar-line-critters = Die ganze App als 1-Bit-Druck, über jeder Fläche gedithert.

bar-line-diffuse = Nur das laufende Album über einem weichen Verlauf aus seinem Cover.

bar-line-evergreen = Eine Startseite für deine Bibliothek, rechts Läuft gerade.

footer-credit = rox wird von [Andrew Lake (zealsprince)](@author) in Rust auf [gpui](@gpui) gebaut, dem UI-Framework hinter [Zed](@zed). Frei und quelloffen unter der [AGPL-3.0](@license).
footer-nav = Fußzeile
footer-source = Quellcode
footer-irc = IRC
footer-irc-direct = Direkt
footer-irc-web = Webchat
footer-discord = Discord
footer-bug = Fehler melden
footer-translate = Mitübersetzen

## Die Seite selbst

# Der Titel für die Suche, nicht der Satz für Menschen. Zielt auf "foobar2000
# alternative", die eine Suche, die rox gewinnen kann. 59 Zeichen im Englischen,
# damit Google ihn ganz anzeigt; hier gilt dasselbe Budget. Eine Plattform
# fallen zu lassen ist der billigste Weg, Platz zu schaffen.
site-tagline = rox - ein nativer Musikplayer für Linux, macOS und Windows

# Unter 160 Zeichen, sonst schneidet Google mitten im Satz ab.
site-description = Nativer Musikplayer für große, sorgfältig getaggte lokale Sammlungen. Panels selbst bauen, Themes als Datei weitergeben, bei 60.000 Titeln schnell bleiben.

# Alle vier Social-Cards unter static/social/ sind für jede Sprache dieselbe
# Datei, und der Satz steht als englischer Text im Bild. Der Alt-Text muss also
# sagen, was dort wirklich steht, und dass es Englisch ist. Gilt genauso für
# download-title, workspaces-title und viz-title.
social-image-alt = Das rox-Logo über dem englischen Satz: the music player you want to use. Darunter der Player rox mit Albumcovern und einer Playlist

# Die Anzahl der mitgelieferten Arbeitsflächen, ausgeschrieben. Eine Ziffer
# unter zehn liest sich mitten im Satz wie ein Datenblatt, und welche Zahlen
# ausgeschrieben werden, entscheidet jede Sprache selbst. Jeder Satz, der die
# Anzahl nennt, sagt { workspace-count } und reicht $count durch.
workspace-count = { $count ->
    [1] ein
    [2] zwei
    [3] drei
    [4] vier
    [5] fünf
    [6] sechs
    [7] sieben
    [8] acht
    [9] neun
   *[other] { $count }
}

## Aussagen im Structured-Data-Graph

app-feature-panels = Zusammenstellbare Panel-Oberfläche mit auskoppelbaren Fenstern
app-feature-workspaces = Teilbare Arbeitsflächen mit Layout, Palette und Erscheinungsbild
app-feature-tagging = Tiefe Tag-Bearbeitung mit atomaren Schreibvorgängen und Stapelverarbeitung
app-feature-gapless = Lückenlose Wiedergabe
app-feature-dsp = Equalizer, Crossfade und ReplayGain
app-feature-exclusive = Exklusive bitgenaue Ausgabe
app-feature-lyrics = Synchronisierte Songtexte
app-feature-scrobbling = Scrobbling zu Last.fm, ListenBrainz und Libre.fm
app-feature-radio = Internetradio mit rückspulbarem Live-Puffer
app-feature-subsonic = Abgleich mit Subsonic- und OpenSubsonic-Bibliotheken

## Startseite

# _..._ markiert die Wendung in der Farbe des Looks. Kurz halten: sie steht in
# einer eigenen Zeile in sehr großer Schrift.
home-hero = Der Musikplayer, _den du nutzen willst._
    .lede = rox ist ein kostenloser Open-Source-Musikplayer für große lokale Sammlungen: foobar2000, wäre es dieses Jahr entstanden. Bau das Fenster aus Panels und teile das ganze Setup als eine Datei.

# Foobar recreates the classic foobar2000 layout. For people coming from foobar2000.
home-hero-foobar = Der Musikplayer, _der sich wie zu Hause anfühlt._
    .lede = Das klassische foobar2000-Layout, in rox nachgebaut: Filterspalten für Künstler und Album, eine dichte Titeltabelle und die Menüleiste da, wo sie immer war. Es läuft nativ unter Linux, macOS und Windows, und der Quellcode ist offen.

# CaTRoX recreates a foobar2000 skin, ready to use as it comes.
home-hero-catrox = Der Musikplayer _mit eingebautem Skin._
    .lede = CaTRoX war der foobar2000-Skin, den du entpackt hast, um einen fertigen Player zu haben. rox bringt dieses Layout nachgebaut mit: das Cover als CD gezeichnet, die Tag-Felder links, Alben gruppiert mit Bewertungspunkten. Sonst ist nichts zu installieren.

# Llama is shaped like Winamp. For people who miss it.
home-hero-llama = Der Musikplayer, _mit dem du aufgewachsen bist._
    .lede = Llama ist das Winamp von rox: ein in Pixeln gezeichnetes Deck mit Equalizer-Leiste und der Playlist darunter angedockt. Es öffnet sich so klein wie früher, und eine Taste verdoppelt es. Deine Milkdrop-Presets laufen auch.

# Metro: flat panels whose palette follows the cover that's playing.
home-hero-metro = Der Musikplayer _in den Farben des Albums._
    .lede = Metro besteht aus flachen Panels und großzügigen Zeilen mit der Cover-Einfärbung von rox, sodass die ganze Palette dem Cover folgt, das gerade läuft. Alben sind eine Wand aus Covern, daneben die Biografie des laufenden Künstlers.

# Phosphor is a green terminal. Keep "20XX" as it is, a placeholder year.
home-hero-phosphor = Der Musikplayer, _gebaut für 20XX._
    .lede = Phosphor setzt alles in Monospace, Grün auf Schwarz: ein Terminal, das zufällig Musik spielt. Darunter ist rox eine native Rust-App, die du per Skript oder Statusleiste über einen lokalen Socket steuerst.

# Evergreen looks like the streaming app people already use, and plays your own library.
home-hero-evergreen = Der Musikplayer _ohne Abo._
    .lede = In Evergreen gibt rox deiner eigenen Bibliothek eine Startseite, aufgebaut wie eine Streaming-App: Reihen mit dem, was du zuletzt gehört hast und was neu dazukam, und rechts Läuft gerade. Das Grün nimmt den Farbton jedes Covers an.

# Critters runs shaders driven by the music over the whole window.
home-hero-critters = Der Musikplayer _mit Puls._
    .lede = Critters druckt den ganzen Player in 1 Bit: ein geordneter Dither über jeder Fläche, der mit dem Subbass zusammenbricht, und eine Rauschwand, die sich mit dem Song bewegt. Gebaut ist es aus den Shadern und Audiosignalen von rox, du kannst also selbst so etwas schreiben.

# Diffuse shows only the playing album.
home-hero-diffuse = Der Musikplayer, _der im Fokus bleibt._
    .lede = Diffuse reduziert rox auf das Album, das gerade läuft, über einem weichen Verlauf aus seinem eigenen Cover. Bibliothek, Warteschlange und Songtexte liegen in einer Schublade am rechten Rand, und die Tasten blenden sich aus, solange der Zeiger ruht.

# Der Screenshot neben dem Pitch zerfällt in seine Panels, und die runden
# Knöpfe auf den Nähten tauschen zwei Nachbarn.
home-stage = Eine rox-Arbeitsfläche zum Auseinandernehmen
home-stage-edit = Panels verschieben
home-stage-reset = Panels zurücksetzen
home-stage-swap =
    .x = Links und rechts tauschen
    .y = Oben und unten tauschen

home-library = Schnell in jeder Größe.
    .lede = Auf einer Maschine gemessen, neben den Playern, die du stattdessen nehmen würdest.

home-queue = Eine Warteschlange für all deine Musik.
    .body = Fang mit einem FLAC auf deiner Platte an. Reih ein Album von deinem Subsonic-Server ein. Oder spiel mit einem Plugin alles ab, was woanders liegt. In rox laufen sie direkt nacheinander.
    .next = Ist die Warteschlange leer, sucht Weiterspielen etwas aus, das du vernachlässigt hast. Stell die Wiedergabereihenfolge auf Ähnlich, und auf jeden Song folgt einer, der ähnlich klingt. Die Analyse läuft auf deinem Rechner.
home-queue-plugins = Wie Plugins funktionieren
home-queue-addons = Add-ons finden

# Five tabs, each pairing a short story with a real file, command or settings
# dialog from rox. The value of home-int names the section for screen readers.
# Names in code (plugin.json, rox-mcp, rox ctl, file paths) stay as they are.
home-int = Integration
    .tabs = Wege, rox anzubinden

home-int-plugins = Plugins
    .title = Eigene Quelle einbinden.
    .body = Ein Plugin ist ein kleines Programm, das rox eine externe Quelle hinzufügt, etwa den Katalog eines Dienstes samt seinem Radio. Es spricht JSON über Standardein- und -ausgabe, jede Sprache reicht also.
    .trust = Jedes Plugin wird ausgeschaltet installiert und läuft in einer Sandbox. Dieses erreicht die Hosts, die es nennt, und sonst nichts.
    .more = Wie Plugins funktionieren
    .file = Das Internet-Archive-Beispiel aus dem Repository von rox

# The lettered notes beside the manifest. Play Similar, Open in Browser, Copy
# Link and Download Original are labels in rox's own menus.
home-int-plugins-note =
    .entry = rox startet es mit python3 und spricht über seine Standardein- und -ausgabe
    .network = Die einzigen Hosts, die die Sandbox ihm erlaubt
    .radio = Fügt seinen Titeln, Alben und Künstlern Ähnliches abspielen hinzu
    .links = Fügt Im Browser öffnen und Link kopieren hinzu
    .action = Fügt den Menüs seiner Titel Download Original hinzu
    .pack = Mit seinem Skript als eine .roxp-Datei gepackt

home-int-radio = Radio
    .title = Hör den Song von vorn.
    .body = Füg eine Stream-URL in Einstellungen > Radio ein oder wähl einen Sender aus dem Verzeichnis. rox hält im Speicher, was der Sender spielt, du kannst also pausieren, dahin zurückspulen, wo der Song anfing, und zu Live springen, wenn du bereit bist.
    .capture = Schalt die Aufnahme ein, und jeder Song, den der Sender komplett durchspielt, landet getaggt in einem Ordner.
    .more = Sender und der Live-Puffer
    .alt = Der Live-Puffer eines Senders von fünfzehn Minuten, gezeichnet als Band aus Songs, rechts läuft der Sender am Live-Rand ein. Der Wiedergabekopf steht am Anfang des Songs vor dem gerade gesendeten, vier Minuten achtundfünfzig hinter Live, und darunter sind die Songs, die komplett durchgelaufen sind, als Dateien gespeichert.

home-radio-fig =
    .buffer = Live-Puffer
    .live = LIVE
    .jump = Zum Live-Punkt springen
    .play = Wiedergabe
    .pause = Pause
    .capture = Song-Aufnahme
    .on = An
    .off = Aus
    .head = Wiedergabekopf

# Notes under the Radio figure. Live Buffer is rox's own label.
home-int-radio-note =
    .buffer = Der Live-Puffer fasst standardmäßig 15 Minuten. Einstellbar von 30 Sekunden bis 12 Stunden unter Einstellungen > Wiedergabe
    .marks = Die Songgrenzen kommen aus dem Titel, den der Sender meldet, deshalb kann eine ein paar Sekunden danebenliegen
    .capture = Die Song-Aufnahme behält die Bytes des Senders unverändert, ein MP3-Stream wird also als MP3-Dateien gespeichert. Der Song, bei dem du eingeschaltet hast, wird übersprungen

home-int-subsonic = Subsonic
    .title = Server neben deinen Dateien.
    .body = Füg Navidrome, Gonic oder einen anderen Subsonic-Server unter Einstellungen > Bibliothek hinzu. Seine Alben kommen in deine Bibliothek, Herzen und Bewertungen werden zu ihm zurückgespielt, und rox spielt die Originaldatei ab, nie eine Transkodierung.
    .more = Server in deiner Bibliothek

# rox's own Add a Subsonic Server dialog, redrawn. Every label and placeholder
# is the one rox shows, so match rox's translation where it has one.
home-int-dialog = Subsonic-Server hinzufügen
    .note = Funktioniert mit jedem Server, der die Subsonic-API spricht
    .name = Name
    .name-hint = Zuhause
    .server = Server
    .login = Anmeldung
    .user = Benutzername
    .password = Passwort
    .connect = Verbinden
    .cancel = Abbrechen
    .add = Hinzufügen

home-int-dialog-note =
    .where = Einstellungen > Bibliothek, Hinzufügen unter Quellen
    .rest = Die Adresse des Servers, ohne /rest am Ende
    .vault = Das Passwort steht in accounts.json, nie in settings.json

home-int-mcp = MCP
    .title = Lass einen Assistenten ran.
    .body = `rox-mcp` liegt neben der App und gibt Claude oder jedem MCP-Client den Player als Werkzeuge: die Bibliothek durchsuchen, die Warteschlange lesen und füllen, die Wiedergabe steuern. Es bleibt aus, bis du in Einstellungen > Anwendung KI-Funktionen aktivieren einschaltest und dann MCP-Server aktivieren.
    .more = MCP und der Steuer-Socket
    .config = Einstellungen > MCP > Client-Konfiguration
    .path = Der Pfad für rox unter Programme auf macOS. Die Einstellungsseite trägt den für deine Installation ein.
    .tools = Werkzeuge
    .plugins = Diese vier brauchen MCP-Clients Plugins nutzen lassen

home-int-ipc = IPC
    .title = Steuer den Player per Shell.
    .body = rox lauscht an einem lokalen Socket, unter Windows an einer Named Pipe, und nimmt JSON-RPC von allem an, das unter deinem Benutzer läuft. Es wird kein Port geöffnet. `rox ctl` ist die Kommandozeile für Entwickler dazu. Sie bleibt aus, bis du unter Einstellungen > Anwendung rox ctl aktivieren einschaltest. Danach ist jeder Aufruf ein Befehl, und `--json` gibt einem Skript die rohe Antwort.
    .more = Steuerung und Automatisierung
    .file = rox ctl, mit dem Beispiel-Plugin Tones, das mit der Bibliothek abgeglichen ist
    .method = Socket-Methode

# Notes under the IPC session. Enable rox ctl and Control Socket are rox's own
# labels.
home-int-ipc-note =
    .gate = Standardmäßig aus. rox ctl aktivieren steht unter Steuersocket in Einstellungen > Anwendung
    .check = rox prüft den Schalter bei jedem Befehl, wer ihn ausschaltet, lehnt also schon den nächsten ab
    .socket = Der Socket bedient rox-mcp und jeden anderen JSON-RPC-Client in beiden Fällen

# Drei Tabs, jeder mit einer Zeichnung, die man bewegen kann. Keine davon macht
# einen Ton. Der Wert von home-sound steht außerdem groß an der Seite des Abschnitts.
home-sound = Audio
    .tabs = Audiofunktionen

# Link under the ReplayGain and Output tabs to the page about ReplayGain.
home-sound-page = ReplayGain und bitgenaue Ausgabe

home-eq = Equalizer
    .title = Stimm deine Kopfhörer ab.
    .body = Such dein Modell in AutoEq und fang mit einer Korrektur an, die für genau diesen Kopfhörer gemessen wurde. Nimm scharfe Höhen zurück oder gib der Kick etwas mehr Gewicht. Speicher das Ergebnis als Preset.
    .bands = Zehn Bänder, jedes bis zu 12 dB in beide Richtungen. Zieh eines auf eine beliebige Frequenz von 20 Hz bis 20 kHz und scroll darüber, um es breiter oder schmaler zu machen.
home-eq-presets = EQ-Beispielkurven
home-eq-preset =
    .loudness = Loudness
    .vocals = Gesang
    .flat = Linear
home-eq-plot = Gemeinsamer Frequenzgang der zehn Bänder
home-eq-hint = Zieh an einem Band, um den Frequenzgang zu sehen. Pegel in dB, Frequenzen in Hz.

# Crossfeed and stereo width, from the Spatial part of the equalizer window.
home-space = Räumlich
    .title = Hör die Bühne vor dir.
    .body = Kopfhörer legen eine hart gepannte Gitarre auf ein Ohr und nichts auf das andere. Crossfeed gibt jeder Seite ein wenig von der anderen ab, 0,26 ms später und bei 700 Hz tiefpassgefiltert, damit die Bühne vor dich rückt. Breite zieht den Mix Richtung Mono zusammen oder spreizt ihn über das hinaus, was er war.
    .surround = Für virtuellen Surround nimm eines der acht HeSuVi-Profile, die im Equalizer-Fenster eingebaut sind, oder lade eine eigene Impulsantwort aus einer WAV-Datei.

# A phase scope (goniometer) plots left against right. It heads the drawing.
home-space-scope = Phasenscope

home-space-correlation = Korrelation

home-space-crossfeed = Crossfeed

home-space-width = Breite

home-space-plot = Phasenscope des Beispielmixes nach Crossfeed und Breite

home-space-hint = Ein Beispielmix mit einem Teil hart links, einem hart rechts und einem in der Mitte. Mono steht senkrecht, und eine Korrelation von +1 heißt, dass beide Seiten dasselbe Signal tragen.

home-fade = Überblenden
    .title = Zwischen Alben überblenden.
    .curve = Der nächste Song setzt ein, während der letzte ausklingt, bis zu 12 Sekunden lang. Es ist eine Überblendung mit gleicher Leistung, der Übergang hält also seine Lautstärke: Beide Songs liegen bei -3 dB, wo sich die Kurven kreuzen.
    .album = Spielst du aufeinanderfolgende Titel desselben Albums, lässt rox den Übergang in Ruhe. Ein Konzert läuft am Stück durch.
home-fade-tracks =
    .out = Ausklingender Titel
    .in = Einsetzender Titel
home-fade-plot = Zwei Titel, die sich beim Überblenden überlappen

# Two buttons: where the next track in the queue comes from.
home-fade-next = Nächster Titel
    .other = Von einem anderen Album
    .same = Gleiches Album

# A switch named after the rox setting, showing its state.
home-fade-inside = Innerhalb von Alben blenden
    .on = An
    .off = Aus

# Under the drawing, followed by a number of seconds.
home-fade-overlap = Überlappung

home-fade-gapless = Lückenloser Übergang, keine Überlappung

home-gain = ReplayGain
    .heading = Pegel einmal einstellen.
    .body = Im Modus Titel hält ReplayGain eine gemischte Warteschlange auf gleichbleibender Lautstärke. Der Modus Album bewahrt den Unterschied zwischen einem leisen Intro und dem lauten Titel danach.
    .measured = rox liest die Gain-Tags, auch Opus-R128-Gains, und misst Dateien ohne Tags selbst gegen -18 LUFS. Die Vorverstärkung hebt die ganze Bibliothek wieder an, und der getaggte Spitzenwert jedes Titels deckelt die Anhebung, damit nie etwas übersteuert.
home-gain-levels = Pegel der Beispieltitel

# The rox setting and its three choices.
home-gain-mode = Pegeln nach
    .off = Aus
    .track = Titel
    .album = Album

home-gain-preamp = Vorverstärkung

# Small tag beside the first two example tracks.
home-gain-album = Album

home-gain-hint = Vier Beispieltitel, die ersten beiden von einem Album, das bei { $album } LUFS gemessen wurde. Durchgezogene Balken zeigen, was gespielt wird, die gestrichelte Linie ist die Referenz von { $reference } LUFS plus Vorverstärkung, und ein Strich markiert jeden Spitzenwert. Ein gepunkteter Wert wird von seinem Spitzenwert zurückgehalten.

# Output device settings: Exclusive Mode and Sample Rate.
home-out = Ausgabe
    .title = Am Systemmixer vorbei.
    .body = Der Exklusivmodus belegt das Ausgabegerät allein für rox, unter ALSA, WASAPI und CoreAudio, und fährt es mit der Rate der Datei selbst, wo die Hardware sie annimmt. Unter Windows gilt er noch als experimentell. Gemeinsam spielt über den Mixer des Desktops, zusammen mit allem anderen.
    .status = Der Ausgabestatus sagt, was das Gerät akzeptiert hat und ob etwas die Datei neu abgetastet hat. Muss eine Rate doch geändert werden, wandelt rox sie mit einem gefensterten Sinc-Filter mit 128 Taps um.

home-out-path = Signalweg

home-out-file = Datei

home-out-mode = Modus
    .shared = Gemeinsam
    .exclusive = Exklusiv

home-out-rate = Abtastrate
    .follow = Der Datei folgen

# The four boxes of the signal path, after File.
home-out-node =
    .resampler = Resampler
    .mixer = Systemmixer
    .device = Gerät

# Shown in the resampler box when the rates match.
home-out-pass = Durchgereicht

home-out-mixer =
    .in = Im Signalweg
    .out = Umgangen

# Over a copy of the status line rox shows in its audio settings.
home-out-example = Beispielstatus

home-out-native = Diese Datei hat { $rate } Hz, es wird also nichts neu abgetastet

home-out-resampled = Diese Datei hat { $rate } Hz und wird neu abgetastet, um das Gerät zu erreichen

home-out-plot = Signalweg von der Datei zum Gerät

# L is the default keyboard shortcut and stays as it is.
home-ab = A-B-Schleife
    .title = Loop die harte Stelle.
    .body = Drück L, wo eine Passage anfängt, und noch einmal, wo sie endet. rox spielt sie ohne Lücke an der Nahtstelle in Schleife, so lange du willst. Ein dritter Druck löscht die Marken, und der Titel läuft weiter.
    .keys = Die Schleife darf so kurz wie eine Viertelsekunde sein, und L lässt sich wie jedes andere Kürzel in rox neu belegen.

# Followed by the example track's length.
home-ab-track = Beispieltitel

home-ab-start = Start (A)

home-ab-end = Ende (B)

home-ab-loop = Schleifenlänge

home-ab-plot = Wellenform eines Beispieltitels mit markierter Schleifenpassage

# Five tabs, each with a looping capture from rox beside it. The value of
# home-composition is also set large down the side of the section. Each tab's
# .title is set very large and should wrap to two lines like the others, so
# keep them about as short. Ember is a renderer and Rings, Mandala and Jets
# are its scenes; Critters is a workspace; Cream of the Crop is a preset pack.
# These names stay as they are. Renderer panel, Canvas panel, Shader panel,
# Rescan, Album Color and Song Theming are names in the rox app: use the app's
# own translation for them.
home-composition = Komposition
    .tabs = Arten von Visuals

home-visuals-more = Visuals und Signale entdecken

home-renderers = Renderer
    .title = Beat an Renderer übergeben.
    .body = Ein externes Programm kann Bilder erzeugen, die auf die Musik reagieren. Zeig die Ausgabe in einem Panel, auf einer Leinwand oder hinter dem Player.
    .alt = Embers Szene Rings reagiert auf Kosmonaut von Meganeko
    .more = Wie Renderer installiert werden und laufen

home-canvas = Leinwand
    .title = Bau dem Song eine Bühne.
    .body = Platziere Panels, Bilder, Text und Shader in unterschiedlicher Tiefe auf einer Leinwand. Bewege sie über die Zeit oder als Reaktion auf die Musik.
    .alt = Fünf Leinwand-Objekte in verschiedenen Tiefen unter einer Kamera über einem zurückweichenden Boden: ein Raster aus Panels, ein Bild, ein Shader, ein Render-Ziel und der Text %title%. Eine Zeitroute dreht das Bild.

# Labels inside the Canvas figure. Each is the app's own name for the thing.
home-canvas-fig =
    .grid = Raster
    .image = Bild
    .text = Text
    .shader = Shader
    .target = Render-Ziel
    .camera = Kamera
    .fov = Blickwinkel
    .stage = Bühne
    .time = Zeit
    .sine = Sinus
    .rotation-y = Drehung Y

home-milkdrop = Milkdrop
    .title = Klassische Presets im Dock.
    .body = Ein Milkdrop-Panel rendert Presets über libprojectM, und es dockt an, bildet Reiter und löst sich als Fenster wie jedes andere Panel. Dieselbe Engine läuft als Hintergrund hinter jedem Fenster, über dem unscharfen Cover.
    .packs = rox bringt achtzehn eigene Presets mit. Leg ein Paket wie Cream of the Crop in den Preset-Ordner und drück Neu einlesen. Albumfarbe verschiebt die Farbtöne eines Presets zum Cover hin.
    .alt = Ein Milkdrop-Preset zeichnet goldene Lichtschlieren auf dunklem Grund, in Farben, die der Arbeitsfläche folgen, die die Seite gerade trägt

home-milkdrop-fig =
    .random = Zufälliges Preset
    .presets = Presets

home-shaders = Shader
    .title = Shader für jedes Panel.
    .body = Mit WGSL kannst du verändern, wie ein Panel oder das ganze Fenster aussieht. Ein Shader kann die Pixel eines Panels lesen und Effekte wie Leuchten oder Glas hinzufügen.
    .alt = Eine bewegliche Linse verzerrt eine Nahaufnahme der gewählten Arbeitsfläche

# { workspace-count } renders the number of shipped workspaces as a word.
home-theming = Look
    .title = Trag einen Look, bau einen.
    .body = Eine Arbeitsfläche ist ein ganzer Look in einer Datei: Layouts, Palette und Erscheinungsbild, mit den Shadern und Signalen, die sie nutzt. rox bringt { workspace-count } mit, jede in Dunkel und Hell, und Songfarben kann die Palette zum laufenden Cover hin tönen.
    .share = Ändere eine und exportier sie auf der Einstellungsseite Arbeitsfläche als `.roxw`-Datei, damit jemand anderes sie anwenden kann.
    .grid = Die Arbeitsflächen, die mit rox kommen
    .more = Sechs Wege, rox einzurichten

# Die vier Dateien, die rox schreibt und annimmt, jede mit einer eigenen
# Plattenhülle. _..._ wird kursiv gesetzt.
home-exchange = Selbst bauen. _Weitergeben._
    .body = Teil eine Datei direkt oder stöber im Add-ons-Fenster der App. Plugins und Renderer sind anfangs ausgeschaltet, damit du vorher prüfen kannst, worauf sie zugreifen.
home-exchange-workspace = Arbeitsfläche
    .body = Exportier das ganze Layout des Players aus den Einstellungen. Palette, Schriften, Bilder und Shader reisen mit.
    .link = Arbeitsflächen entdecken
home-exchange-object = Objekt
    .body = Wähl eine Gruppe auf der Leinwand und dann Objekt exportieren. Ein Freund kann dein Songtext-Overlay in seine eigene Szene ziehen.
    .link = Eine Leinwand bauen
home-exchange-plugin = Plugin
    .body = Hol einen Katalog in die Bibliothek. Fang mit dem Internet-Archive-Beispiel an und pass seine Regale und seine Suche an.
    .link = Das Beispiel öffnen
home-exchange-renderer = Renderer
    .body = Mach aus den Signalen der Musik ein bewegtes Bild. Nutz es in einem Panel, hinter der Bibliothek oder auf einer Leinwand.
    .link = Einen Renderer schreiben
home-exchange-browse = Add-ons durchstöbern

# Acht Aufgaben als Fragen. Der Wert ist die Aufgabe, `.body` wie rox sie löst
# und `.link` die Seite, die weiterführt.
home-guides = Mehr als die Play-Taste.
home-guides-more = Mehr über rox

# The four headings the eight tasks are paired under, set small in capitals.
home-guides-group =
    .library = Deine Bibliothek
    .albums = Ganze Alben
    .sources = Andere Quellen
    .programs = Andere Programme
home-guide-tags = Die Tags eines Box-Sets reparieren
    .body = Öffne den Bibliothekszustand, um die CDs ohne Jahr oder mit Lücken in den Titelnummern zu finden. Wähl das ganze Set aus, sieh dir ein Suchen und Ersetzen in der Vorschau an und schreib die Änderungen dann in die Dateien zurück. Hast du nur nackte Dateinamen, errate die Tags aus dem Muster der Dateinamen oder schlag das Release auf MusicBrainz nach.
    .link = Stapelbearbeitung und Bewertungen
home-guide-cue = Ein FLAC einer ganzen CD Titel für Titel spielen
    .body = Leg ein Cue-Sheet neben den Rip. Jeder Song bekommt eine eigene Zeile in deiner Bibliothek, sodass du nur die Zugabe einreihen oder die ganze Show lückenlos spielen kannst. Die Originaldatei bleibt unangetastet.
    .link = So funktionieren Cue-Sheets
home-guide-gapless = Ein Live-Album lückenlos halten
    .body = Schalt Überblenden für deine gemischte Warteschlange ein. rox lässt aufeinanderfolgende Titel desselben Albums in Ruhe. Nutz ReplayGain im Modus Album, damit die Dynamik der Show erhalten bleibt, oder wechsle zur exklusiven Ausgabe und sieh nach, welches Format dein DAC angenommen hat.
    .link = ReplayGain, EQ und bitgenaue Ausgabe
home-guide-ear = Eine Warteschlange nach Gehör bauen
    .body = Lass rox den Klang deiner Sammlung analysieren. Es misst Tempo und andere Eigenschaften auf deinem Rechner und sortiert die Titel danach, wie ähnlich sie klingen. Für einen wiederkehrenden Mix schreibst du die Suche als intelligente Playlist. Neue Treffer tauchen auf, sobald du Musik hinzufügst.
    .link = Weitere Werkzeuge für die Bibliothek
home-guide-server = Musik von deinem Server spielen
    .body = Verbinde einen Subsonic- oder OpenSubsonic-Server und durchstöber seinen Katalog neben deinen Dateien. Für andere Quellen installierst du ein Plugin aus den Add-ons. Prüf die Ordner und Hosts, die es anfordert, bevor du es einschaltest. Seine Titel landen in derselben Warteschlange.
    .link = Server, Sender und Plugins
home-guide-radio = Einen Radiosender zurückspulen
    .body = Füg eine Stream-URL ein oder wähl einen Sender aus dem Senderverzeichnis. Pausier die Sendung, spul im Live-Puffer zurück oder schalt die Song-Aufnahme ein, um ganze Songs im Format des Senders mit Tags und Cover zu speichern.
    .link = Sender und der Live-Puffer
home-guide-stream = Songtexte in einen Stream schicken
    .body = Behalt Warteschlange und Bibliothek auf deinem Desktop. Schick nur die synchronisierten Songtexte, das Cover oder das Spektrum auf transparentem Hintergrund über Spout unter Windows oder Syphon unter macOS. Für eine reine Audiosendung kann rox einen Icecast-Mount beliefern.
    .link = Sechs Arten, rox einzurichten
home-guide-script = rox per Skript steuern
    .body = Über den lokalen JSON-RPC-Socket durchsuchst du die Bibliothek, fügst Songs zur Warteschlange hinzu oder aktualisierst deine Statusleiste, wenn ein Titel wechselt. Ein optionaler MCP-Proxy gibt dieselben Steuerungen an einen KI-Client weiter. Er ist anfangs ausgeschaltet.
    .link = Steuerung und Automatisierung

## Die Benchmarks: das Panel der Startseite, die Tabellen auf anderen Seiten und /benchmarks

benchmark-system = System
benchmark-size = Größe der Sammlung
benchmark-drive = Laufwerk
benchmark-figure = Messwert
# $tracks ist die Größe der Sammlung, schon formatiert. SSD und HDD bleiben stehen.
benchmark-size-tracks = { $tracks } Titel
benchmark-ssd = SSD
benchmark-hdd = HDD
# Eine Sammlung und das Laufwerk, auf dem sie lag, als Wendung, die unten als $library in die Sätze eingesetzt wird. Jede beginnt einen, bekommt aber keinen eigenen Großbuchstaben.
benchmark-on-ssd = { $tracks } Titel auf einer SSD
benchmark-on-hdd = { $tracks } Titel auf einer Festplatte
# $library ist eine der beiden oben und $system ist Linux oder Windows.
benchmark-where = { $library }, { $system }.
benchmark-caption = Musikplayer unter { $system }, Sammlung: { $library }
benchmark-player = Player
benchmark-site = Website von { $player }
benchmark-window-up = Fenster da
    .sub = Vom Start bis zum ersten Fenster.
benchmark-loaded = Vollständig geladen
    .sub = Vom Start, bis der Player nichts mehr tut.
benchmark-memory = Speicher
    .sub = Eine halbe Minute nach dem Start, ohne Wiedergabe.
benchmark-idle-cpu = CPU im Leerlauf
    .sub = Anteil eines Kerns, Fenster offen, ohne Wiedergabe.
benchmark-import = Erster Import
    .sub = Ein Ordner, den er noch nie gesehen hat, bis er zur Ruhe kommt.
benchmark-all = Alle Werte
    .sub = Weniger ist besser. Wähl einen Wert, um die Player danach zu ordnen.
    .back = Alle Werte
# Wo rox bei einem Wert unter den Playern steht: „Platz 2 von 5“.
benchmark-rank = Platz { $place } von { $count }
# Dahinter steht der Wert jedes einzelnen Starts.
benchmark-launches = { $player }, { $count } Starts
benchmark-cpu-time = CPU-Zeit
benchmark-read = Gelesen
benchmark-tracks = Titel
benchmark-note-m4a = Hat einen Teil der Sammlung ausgelassen. Die fehlenden Dateien sind m4a.
benchmark-note-partial = Hat einen Teil der Sammlung ausgelassen.
benchmark-note-entries = Führt manche Dateien als mehrere Einträge, deshalb ist die Titelzahl nicht vergleichbar.
benchmark-note-restart = Zeigte nach dem Import eine leere Sammlung, bis er neu gestartet wurde.
benchmark-note-busy = Der PC hat während dieses Imports noch andere Arbeit erledigt.
benchmark-note-rescan = Durchsucht die Sammlung bei jedem Start erneut.
benchmark-ahead = Vor rox
    .key = Fett gedruckte Werte liegen vor rox.
benchmark-how = Wie gemessen wurde
benchmark-more = Alle Benchmarks und die Daten

# $system ist Linux oder Windows. $library ist benchmark-on-ssd oder benchmark-on-hdd.
benchmark-method = Alle Werte habe ich selbst gemessen, auf einer Maschine (Ryzen 9 5950X) unter { $system }, immer mit derselben Sammlung: { $library }. Jeder Player lief durch dieselbe Testumgebung. Fenster da, vollständig geladen und Speicher sind der Median aus fünf Starts mit bereits importierter Sammlung. „Vollständig geladen“ ist der Zeitpunkt, an dem sich die CPU nach dem Start beruhigt.
    .linux = Speicher ist PSS über den gesamten Prozessbaum. CPU im Leerlauf ist ein Player mit sichtbarem Fenster und ohne Wiedergabe, in der halben Minute nach dem Laden.
    .windows = Speicher ist der private Arbeitssatz aller Prozesse des Players.
    .import = Der erste Import ist ein einzelner Durchlauf, von einem leeren Profil, bis der Player zur Ruhe kommt.
    .left-out = Diese Player haben einen Teil der Sammlung ausgelassen.
benchmark-sheet = Eine Maschine (Ryzen 9 5950X) unter { $system }, Sammlung: { $library }. Ich habe jeden Player selbst durch dieselbe Testumgebung geschickt.
    .launches = Median aus fünf Starts.
    .memory-linux = PSS über den gesamten Prozessbaum.
    .memory-windows = Der private Arbeitssatz aller Prozesse des Players.
    .idle = Gemessen in der halben Minute nach dem Laden.
    .import = Ein einzelner Durchlauf, von einem leeren Profil.

## Der Download-Button, überall wo er auftaucht

download-cta = Hol dir rox
# %s ist die Stelle, an der enhance.js den erkannten Plattformnamen einsetzt.
# Muss bleiben: das Skript kennt keine Sprache und kann nur ersetzen, die
# Wortstellung muss also hier stimmen.
download-cta-detected = Für %s herunterladen
download-all = Alle Downloads
download-packaged = Auf Arch oder NixOS? [Installiere es stattdessen aus dem AUR oder dem Nix-Flake](/download#packages).
download-meta = [alle Downloads](/download)
    .platforms = Linux, macOS, Windows

## Download-Zahlen, wo immer sie auftauchen

stats-all-time = Downloads insgesamt: { $count }
stats-title = Downloads pro Release
stats-title-week = Downloads pro Woche
stats-view-week = Woche
stats-view-release = Release
stats-tip = v{ $version }, { $date }, { $count } Downloads
stats-tip-week = Woche ab { $date }, { $count } Downloads
stats-note = Gezählt werden die Release-Dateien auf GitHub, das Älteste links. Dazu gehören Installationen von rox-player-bin aus dem AUR, das den Linux-Tarball herunterlädt. Aus dem Quellcode gebaute Kopien, über das AUR oder das Nix-Flake, stecken nicht in der Summe.
stats-note-week = Eine Woche läuft von Montag bis Sonntag. Die laufende fehlt.

## Download

download-title = rox für Linux, macOS oder Windows herunterladen
    .description = rox kostenlos für Linux, macOS oder Windows herunterladen. Plattform und Format wählen, kein Konto. Quelloffen unter der AGPL.
    .image-alt = Das rox-Logo über dem englischen Satz: download rox for Linux, macOS or Windows. Darunter der Player rox mit Albumcovern und einer Playlist

download-h1 = Hol dir rox
    .lede = Plattform und Format wählen. Kein Konto, nichts, was im Hintergrund weiterläuft, wenn es zu ist.

download-released = veröffentlicht am { $date }
download-notes = Versionshinweise
download-missing = In dieser Version gibt es keinen Build für { $platform }. [Sieh auf der Releases-Seite nach](@releases).
download-channel-stable = Aktuell
download-channel-candidate = Vorabversion
    .body = Eine Vorschau auf die nächste Version, die vorab erscheint, damit die letzten Fehler vor dem Release gefunden werden. Nimm sie, wenn du beim Testen helfen möchtest, und rox aktualisiert dich auf das Release, sobald es da ist.

install-linux-tarball = Irgendwohin entpacken und `./rox` starten.
install-linux-deb = Mit `apt install ./rox_*.deb` installieren.
install-linux-appimage = Mit `chmod +x` ausführbar machen und starten. Beim ersten Start wird ein Menüeintrag angeboten.
install-linux-flatpak = Das Bundle mit `flatpak install --user` installieren. Die Laufzeitumgebung kommt von Flathub.
install-linux-note = Auf Arch oder Nix? Nimm [deinen Paketmanager](/download#packages).
install-macos-1 = Das DMG öffnen.
install-macos-2 = rox nach Programme ziehen.
install-windows-installer = Setup ausführen. rox landet im Startmenü.
install-windows-portable = Irgendwohin entpacken und `rox.exe` starten.

download-btn-tarball = Tarball herunterladen
    .short = Tarball
download-btn-deb = .deb herunterladen
    .short = .deb
download-btn-appimage = AppImage herunterladen
    .short = AppImage
download-btn-flatpak = Flatpak herunterladen
    .short = Flatpak
download-btn-dmg = DMG herunterladen
download-btn-portable = Portable Version herunterladen
    .short = Portable
download-btn-installer = Installer herunterladen
    .short = Installer
# Under the cards while ARM64 is picked.
download-arm = Die ARM64-Builds für Linux und Windows wurden noch nicht auf ARM-Hardware getestet, also [melde bitte, was dir auffällt](@issues).

download-packages = Paketmanager
    .body = Zwei Wege, auf denen rox mit dem Rest deines Systems aktuell bleibt.

package-aur =
    .scope = AUR, aus dem Quellcode oder vorgebaut
    .body = Drei Pakete, alle vom rox-Autor mitbetreut: `rox-player` baut das neueste Release aus dem Quellcode, `rox-player-bin` installiert dasselbe Release fertig gebaut, und `rox-player-git` baut den aktuellen Stand von main. Jeder AUR-Helfer funktioniert, oder du klonst das Paket und rufst `makepkg -si` selbst auf.
    .link = rox-player im AUR

package-nix =
    .scope = direkt aus dem Flake
    .body = Das Repository ist ein Flake. Der erste Befehl startet rox, ohne etwas zu installieren, der zweite legt es in dein Profil. Unter NixOS nimmst du das Flake als Input auf und bindest `packages.default` ein, oder du benutzt das Overlay, das es exportiert.
    .link = flake.nix

download-cli = Mit der Kommandozeile
    .body = Übergib rox Dateien oder Ordner, und es spielt sie sofort und ersetzt, was geladen war. Ordner werden zu den Audiodateien direkt darin aufgelöst.
    .files = Gib ihm eine seiner eigenen Dateien, und rox öffnet stattdessen die: eine Arbeitsfläche als `.roxw`, ein Leinwand-Objekt als `.roxo`, ein Plugin als `.roxp` oder einen Renderer als `.roxr`. Ein Doppelklick auf die Datei oder sie aufs Fenster zu ziehen tut dasselbe. Öffnen wendet nie etwas an, platziert nichts und führt nichts aus: Eine Arbeitsfläche landet bei deinen gespeicherten und fragt, bevor sie den Look ersetzt, ein Objekt wird der Leinwand im Vordergrund angeboten, und ein Plugin oder Renderer steht ausgeschaltet auf seiner Einstellungsseite.
    .flags = `--enqueue` (oder `-e`) hängt an die Warteschlange an, statt sofort zu spielen. `--portable` hält Bibliothek, Einstellungen und Caches für diesen Start in einem Ordner `rox-data` neben der ausführbaren Datei. Damit das über Starts hinweg gilt, legst du eine leere Datei namens `portable` daneben oder schaltest Portabler Modus unter Einstellungen > Anwendung ein.

download-build = Compile und entwickle rox selbst
    .body = Mit Nix bekommst du über `nix develop` und dann `cargo run` eine Entwicklungsumgebung mit der Rust-Toolchain und den Bibliotheken, die gpui zur Laufzeit lädt. Ohne Nix brauchst du stabiles Rust, cmake und gpuis Systembibliotheken aus deiner Distribution, dazu einmal die beiden Vendor-Skripte. Der [Entwicklungsabschnitt der README](@readme-dev) hat die vollständige Liste.

## Arbeitsflächen

workspace-default = Wie rox ohne Zutun aussieht: durchscheinende Flächen, Cover-Einfärbung aus.
    .alt = Die Standard-Arbeitsfläche von rox: ein Cover-Raster neben einer Playlist mit Sternebewertungen, eine bernsteinfarbene Wellenform als Fortschrittsleiste am unteren Rand und Reiter für Biografie, Songtext und Metadaten.

workspace-foobar = Das Layout, mit dem dieses ganze Projekt streitet. Deckend, dicht, Fensterrahmen an, Menüleiste da, wo sie immer war.
    .alt = Die Foobar-Arbeitsfläche von rox: ein klassisches foobar2000-Layout mit Menüleiste, Filterspalten für Künstler und Album, einer dichten Titeltabelle mit Wiedergabezählern und Bewertungen und Cover unten links.

workspace-catrox = Der CaTRoX-Skin für foobar2000, mit dem hier alles anfing. Ja, genau der.
    .alt = Die CaTRoX-Arbeitsfläche von rox: der foobar2000-Skin nachgebaut, mit einer runden CD-Darstellung des Covers, einer Metadatenliste links und nach Alben gruppierten Titeln mit Bewertungspunkten.

workspace-llama = WinAmp, so wie du es in Erinnerung hast und nicht, wie es war. Tahoma, dunkel, kein Fensterrahmen.
    .alt = Die Llama-Arbeitsfläche von rox: ein gepunkteter Spektrumanalysator im Winamp-Stil oben, grüne Transportknöpfe und darunter eine dichte Titelliste, ganz ohne Fensterrahmen.

workspace-metro = Flache Panels und großzügige Zeilen mit Cover-Einfärbung, damit die Palette dem folgt, was gerade läuft.
    .alt = Die Metro-Arbeitsfläche von rox: ein Raster aus Albumcovern über die volle Breite mit Titeln darunter, und rechts ein Künstlerbiografie-Panel mit Foto, Genre-Tags und Hörerzahlen.

workspace-phosphor = Alles Monospace. Consolas, kein Cover in der Suche, ein Terminal, das zufällig Musik spielt.
    .alt = Die Phosphor-Arbeitsfläche von rox: durchgehend grün auf schwarz in Monospace, ein Ordnerbaum neben einer Titeltabelle und eine grüne Wellenform am unteren Rand, wie ein Terminal, das Musik spielt.

workspace-critters = Die ganze App als 1-Bit-Druck. Ein geordneter Dither über jeder Fläche, Tonwerte, die mit dem Subbass zusammenbrechen, und eine Rauschwand hinter den Panels, die sich mit dem Song bewegt.
    .alt = Die Critters-Arbeitsfläche von rox: das gesamte Fenster in schwarz-weißem geordnetem Dither, mit einem gebogenen Regal aus Albumcovern über Fortschrittsleiste, Transportzeile, Wellenformstreifen und Titeltabelle, alles auf einem wandernden Rauschfeld.

workspace-diffuse = Nur das Album, das gerade läuft, über einem weichen Verlauf aus seinem eigenen Cover. Absichtlich monochrom, damit die Farbe vom Bild kommt, und die Bibliothek wartet in einer Schublade am rechten Rand. Die Tasten und die Lautstärke blenden sich aus, solange der Zeiger ruht.
    .alt = Die Diffuse-Arbeitsfläche von rox: ein großes Albumcover füllt die linke Fensterhälfte vor einem weichgezeichneten Verlauf desselben Bildes, daneben Titel, Künstler und Album über einer dünnen Fortschrittslinie, einer Reihe Transportknöpfe und einem Lautstärkeregler.

workspace-evergreen = Eine Startseite für deine eigene Bibliothek: links eine Navigationsleiste, Reihen mit dem, was du zuletzt gehört hast und was neu dazukam, und rechts, was gerade läuft. Der grüne Akzent nimmt die Farbe jedes Covers an.
    .alt = Die Evergreen-Arbeitsfläche von rox: eine dunkelgrüne Navigationsleiste mit Titeln, Alben, Künstlern und Playlists, eine Startseite mit Begrüßung, Hörstatistik und Reihen von Albumcovern, und rechts das Cover des laufenden Titels über der Warteschlange.

## Mehr

more-title = Mehr über rox
    .description = Die Seiten abseits der Hauptnavigation: der foobar2000-Vergleich, worauf es bei einem Player für eine lokale Sammlung ankommt, und wie rox auf Linux, macOS und Windows jeweils läuft.

more-lede = Die Seiten, die nicht in die Navigation gehören, aber zu schade zum Löschen sind.

more-why = Warum es die gibt
    .p1 = Diese Seiten existieren, um gefunden zu werden. Wer { $year } nach einer foobar2000-Alternative für Linux sucht oder herausfinden will, welcher Player eine Sammlung dieser Größe überlebt, sollte irgendwo landen, wo das beantwortet wird, und nicht auf einer Startseite für Leute, die rox schon kennen.
    .p2 = Sie stehen absichtlich nicht in der Navigation. Die eigentliche Website sind drei Seiten: was rox ist, wie man es bekommt, wie es aussieht. Den Rest in die Kopfzeile zu stapeln würde das, weswegen du gekommen bist, schwerer auffindbar machen, und das ist ein schlechter Tausch für alle, die schon wussten, was sie wollen.
    .p3 = Vielleicht weißt du all das über rox und foobar2000 längst. Viele, die hier landen, wissen es nicht, und für die sind diese Seiten da. Jede sagt, wo rox verliert, und nicht nur, wo es gewinnt, und wiederholt nichts von dem, was auf der [Startseite](/) steht.

more-pages = Die Seiten
more-closer = Wenn du das alles überspringen willst: von der [Download-Seite](/download) sind es zwei Klicks bis zu einem laufenden Player, und der [Quellcode](@repo) ist die ehrlichste Dokumentation hier.

## Die Seiten abseits der Navigation

page-foobar2000-alternative = Die foobar2000-Alternative
    .blurb = Was foobar2000 richtig gemacht hat, wo es dich hängen lässt und was rox dagegen tut. Inklusive der Punkte, in denen foobar2000 weiter vorne liegt.

page-catrox = CaTRoX, nativ neu gebaut
    .blurb = Das foobar2000-Theme, mit dem das hier angefangen hat, wer es gemacht hat, und was nötig war, damit dieser Look ohne Windows darunter läuft.

page-nekorox = NekoRoX, und wohin es ging
    .blurb = Der CaTRoX-Fork, den ich zehn Jahre gepflegt habe, warum das aufgehört hat, und welche seiner Panels es heute in rox gibt. Inklusive AlphaRoX, dem „Light Theme".

page-music-visualizer = Die Visualisierung, und die Schicht darunter
    .blurb = Spektrum- und Wellenform-Panels, Milkdrop-Presets über projectM, WGSL-Shader, eine Leinwand, die sich mit der Musik bewegt, Renderer und die benannten Signale aus dem Audiomaterial, die sie antreiben.

page-cue-sheets = FLAC- und CUE-Rips
    .blurb = Ein Abbild einer ganzen CD und sein Sheet, indiziert als echte Titel, die spulen, sortieren, scrobbeln und lückenlos ineinander laufen.

page-mp3tag-alternative = Eine Mp3tag-Alternative für Linux
    .blurb = Stapelbearbeitung, ein Raster pro Datei, und ein Schreibweg, der kopiert, prüft und umbenennt, statt deine Dateien an Ort und Stelle zu verändern.

page-musicbee-alternative = Eine MusicBee-Alternative
    .blurb = Was MusicBee kann und rox nicht, was rox kann und MusicBee nicht, und warum die ehrliche Antwort von deinem Betriebssystem abhängt.

page-replaygain = ReplayGain, und was es kostet
    .blurb = Was ReplayGain wirklich tut. Titel-Gain gegen Album-Gain. Wie man die Dateien misst, die nie jemand getaggt hat. Und warum es anzuschalten bedeutet, auf bitgenaue Wiedergabe zu verzichten.

page-control = Ein Player, auf dem du bauen kannst
    .blurb = Der JSON-RPC-Steuersocket, die Ereignisse, die er pusht, der MCP-Proxy und der Icecast-Stream nach draußen, und wie die Teile zusammen dein eigenes Frontend ergeben.

page-plugins = Plugins, und was sie hereinholen
    .blurb = Wie Plugins Musik von außen in rox holen und Renderer Bilder darin zeichnen: ein Paket installieren, die Sandbox, was das Einschalten freigibt, das Add-ons-Fenster, und wie du dein eigenes schreibst.

page-best-music-player = Der beste Musikplayer für eine lokale Sammlung
    .blurb = Was Player wirklich unterscheidet, sobald deine Sammlung echt ist, und wie sich das Feld auf 60.000 Titeln schlägt.

page-linux = rox unter Linux
    .blurb = AUR und Nix, Wayland und X11, exklusive ALSA-Ausgabe, MPRIS-Medientasten, und Benchmarks gegen sechs andere Linux-Player.

page-windows = rox unter Windows
    .blurb = Ein Setup oder ein portables Zip, exklusive WASAPI-Ausgabe, und eine ehrliche Einschätzung dazu, mit foobar2000 auf dessen Heimatplattform zu konkurrieren.

page-macos = rox unter macOS
    .blurb = Apple Silicon, signiert und notarisiert, Menüs in der Systemleiste, exklusive CoreAudio-Ausgabe.

page-stream = Musik, die nicht auf deiner Festplatte liegt
    .blurb = Ein Subsonic-Server, der in die Bibliothek gespiegelt wird, Radiosender mit Rückspulpuffer und Song-Aufnahme, Scrobbling und der Icecast-Stream nach draußen.

page-setups = Sechs Arten, es einzurichten
    .blurb = Ein Tagging-Platz, ein Hörraum, ein Mini-Player, ein Visuals-Rig, ein ferngesteuerter Player und eine portable Kopie, jeweils mit den Panels, Fenstern und Einstellungen, die dazugehören.

page-benchmarks = Benchmarks
    .blurb = Start, Speicher, CPU im Leerlauf und erster Import für rox und zehn weitere Player unter Linux und Windows, jeder Durchlauf als CSV-Datei.

page-made = Wie rox gebaut wird
    .blurb = Worin rox geschrieben ist, wie es getestet, gemessen und veröffentlicht wird, was es übers Netzwerk sendet und wer daran schreibt.

## Nicht gefunden

notfound-title = Seite nicht gefunden
    .description = Diese Seite gibt es auf rox.music nicht.
notfound-h1 = Tja, hier gibts nichts zu finden
notfound-nav = Zurück ins Trockene

## Die drei Plattformseiten, gemeinsamer Rahmen

platform-breadcrumb = rox unter { $platform }
platform-limits = Was es unter { $platform } nicht kann
platform-closer = Zeig ihm deine Sammlung
    .body = Frei und quelloffen unter der AGPL. Kein Konto, und nichts, was im Hintergrund weiterläuft, wenn es zu ist.
platform-more = Mehr dazu, [wie es aussieht](/#looks), der [vollständige foobar2000-Vergleich](/foobar2000-alternative), oder was die exklusive Ausgabe oben eigentlich tut, unter [ReplayGain und bitgenau](/replaygain).

## Linux

linux = rox - ein nativer Musikplayer für Linux
    .description = Ein nativer Linux-Musikplayer für große lokale Sammlungen. Im AUR und als Nix-Flake, Wayland und X11, exklusive ALSA-Ausgabe, MPRIS-Medientasten und bei 60.000 Titeln ein Fenster in unter einer Sekunde.
    .image-alt = Das rox-Logo über dem englischen Satz: a music player for Linux that was built for Linux. Darunter der Player rox in der Phosphor-Arbeitsfläche, grüne Monospace-Schrift mit einer Titelliste über einer Fortschrittsleiste und einer Wellenform
    .h1 = Ein Musikplayer für Linux, der für Linux gebaut wurde
    .lede = Keine Portierung, kein Electron-Wrapper und kein foobar2000 unter Wine. Eine native Binärdatei, die Linux als erstklassiges Ziel behandelt statt als drittes.
    .aside = Exklusive Ausgabe, die zurückmeldet, worauf die Soundkarte sich wirklich eingelassen hat, statt was du verlangt hast, und ein Look, den du hier baust und jemandem unter Windows in die Hand drückst. Wenn du auf so etwas unter Linux bisher verzichten musstest: hier gibt es das.
    .siblings = Derselbe Player unter [Windows](/windows) und [macOS](/macos).

linux-why = Das Problem, für das er geschrieben wurde
linux-why-1 = Die guten Linux-Player geben jeweils etwas auf. Tauons Tagging bleibt an der Oberfläche. Bei Strawberry stellst du nichts selbst zusammen. Quod Libet ist nichts, wofür jemand ein Theme bauen würde. Das Paket aus Panels, tiefem Tagging und einer Theming-Kultur hängt seit zwanzig Jahren unter Windows fest.
linux-why-2 = Dieses Paket über Wine laufen zu lassen funktioniert, bis es das nicht mehr tut. Ein Skin wie CaTRoX wird von aufeinandergestapelten Behelfslösungen zusammengehalten und rendert stellenweise Internet Explorer in Panels. Durch eine Übersetzungsschicht wird offensichtlich, wie viel davon Glück ist, und jedes Systemupdate ist eine Gelegenheit, das herauszufinden.
linux-why-3 = rox ist diese Form, nativ geschrieben: rund fünfzig Panel-Typen, die du selbst anordnest, Tag-Bearbeitung, der du eine echte Sammlung anvertrauen kannst, und Themes, die als eine einzelne Datei reisen.

linux-install = Installieren
linux-install-1 = Unter Arch gibt es im AUR `rox-player`, das das neueste Release aus dem Quellcode baut, `rox-player-bin`, das es fertig gebaut installiert, und `rox-player-git`, das den aktuellen Stand von main baut. Der Autor betreut alle drei mit. Jeder Helfer funktioniert, oder du klonst und rufst `makepkg -si` selbst auf.
linux-install-2 = Das Repository ist außerdem ein Flake, also bekommen Nix und NixOS es ohne Paketierungsschritt. Der erste Befehl startet rox, ohne etwas zu installieren, der zweite legt es in dein Profil.
linux-install-3 = Überall sonst entpackst du den Tarball und startest `./rox`. Eine Binärdatei, kein Installer, nichts, was zurückbleibt, wenn du sie löschst.

linux-display = Wayland und X11
linux-display-1 = Beides, nativ, über gpui. Fensterdekorationen sind eine Einstellung pro Arbeitsfläche statt einer Entscheidung zur Übersetzungszeit, du kannst also auf einem Layout serverseitige Dekorationen fahren und auf dem nächsten randlos, ohne in einen anderen Build neu zu starten.

linux-alsa = Exklusive Ausgabe über ALSA
linux-alsa-1 = Der exklusive Modus öffnet die Soundkarte direkt als `hw:CARD=x,DEV=n`. Das ist der eine ALSA-Name ohne dmix, ohne plug und ohne Soundserver irgendwo im Weg, und genau deshalb der einzige Weg, der eine Abtastrate ablehnt, die er nicht kann, statt still auf etwas anderes umzurechnen.
linux-alsa-2 = Der Tausch ist ehrlich: solange rox die Karte im exklusiven Modus hält, hält es sie. Nichts anderes auf dem System spielt über dieses Gerät, bis du aufhörst. rox sagt dir, worauf die Hardware sich wirklich eingelassen hat, statt was du verlangt hast, und eine Abweichung taucht so als Zahl auf statt als Verdacht.
linux-alsa-3 = Der geteilte Modus ist der Standard und verhält sich wie jedes andere Programm auf deinem Desktop.

linux-desktop = Desktop-Anbindung
linux-desktop-1 = Medientasten und die Titelanzeige laufen über einen echten MPRIS-Dienst, also sehen playerctl, die Medien-Widgets von GNOME und KDE und alles andere, was `org.mpris.MediaPlayer2` spricht, es ohne Konfiguration.
linux-desktop-2 = Das Tray-Symbol geht über StatusNotifierItem auf den Bus, und genau das macht Schließen-ins-Tray sicher: läuft kein SNI-Host, der es entgegennimmt, beendet sich rox beim Schließen des letzten Fensters, statt einen unerreichbaren Prozess ohne Oberfläche zurückzulassen.

linux-benchmarks = Gegen Linux-Player gemessen
linux-benchmarks-1 = Sechs der Player in den [Benchmarks](/benchmarks) sind Linux-Software: Elisa, fooyin, Quod Libet, Strawberry, Museeks und Tauon. Alle liefen auf derselben Maschine mit denselben zwei Sammlungen. Mit 60.000 Titeln auf einer Festplatte hat rox als erster ein Fenster da, ist als erster fertig geladen und braucht am wenigsten Speicher.

linux-limit-arch = Nur x86_64. Es gibt keinen aarch64-Build für Linux, also brauchen ARM-Boards und Asahi einen Build aus dem Quellcode.
linux-limit-arm = Die ARM64-Builds wurden noch nicht auf ARM-Hardware getestet.
linux-limit-plugins = [Plugins](/plugins) bringen Musikquellen, Songtexte, Tag-Suche, Künstlerinfos und Menüaktionen, und Renderer zeichnen Bilder in einem Panel, auf einer Leinwand oder hinter dem Fenster. Unter Linux laufen beide in einer Sandbox, die sie auf das beschränkt, was ihre Karte aufführt. Keins von beiden kann Audio verarbeiten oder eine neue Art von Panel hinzufügen, hier ersetzt also nichts eine foobar2000-Komponente, die eins davon tut.

## Windows

windows = rox - ein Musikplayer für Windows, installiert oder portabel
    .description = Ein nativer Windows-Musikplayer für große lokale Sammlungen. Ein Setup oder ein portables Zip, exklusive WASAPI-Ausgabe, tiefe Tag-Bearbeitung und Panels, die du selbst zusammenstellst.
    .image-alt = Das rox-Logo über dem englischen Satz: a music player for Windows, from someone who left Windows. Darunter der Player rox in der Llama-Arbeitsfläche, mit einem Spektrumanalysator im Winamp-Stil über einer grünen Titelliste
    .h1 = Ein Musikplayer für Windows, von jemandem, der Windows verlassen hat
    .lede = Windows ist foobar2000s Zuhause und es ist dort sehr gut. Diese Seite sagt das offen, und genauso offen, warum du rox trotzdem wollen könntest.
    .aside = Was du hier baust, ist eine Datei, und sie öffnet sich genauso auf der Linux- oder Mac-Maschine daneben. Wenn ein Setup, in das du ein Wochenende gesteckt hast, jemals auf einem Betriebssystem gestrandet ist, ist das der Teil, der einen Nachmittag wert ist.
    .siblings = Derselbe Player unter [Linux](/linux) und [macOS](/macos).

windows-awkward = Fangen wir mit dem unangenehmen Teil an
windows-awkward-1 = Wenn du unter Windows unterwegs bist, dein foobar2000 so eingerichtet ist, wie du es magst, und das seit Jahren stabil ist, dann ist rox kein Upgrade. foobar2000 hat zwei Jahrzehnte Komponenten, ist genügsamer und hält keine Überraschungen mehr bereit. Auf einer Seite wie dieser etwas anderes zu behaupten wäre ein einfacher Weg, deinen Nachmittag zu verschwenden.
windows-awkward-2 = Die Gründe, trotzdem hinzusehen, sind eng gefasst und echt. Du willst denselben Player und dasselbe Layout auf der Linux- oder Mac-Maschine, die du auch benutzt. Du willst lesbaren Quellcode und eine AGPL-Lizenz statt geschlossener Freeware. Oder du willst ein Theming, bei dem ein ganzer Look eine Datei ist, die du jemandem schicken kannst, statt eines Ordners aus Komponenten, Konfigurationen und Skripten, der sich nur auf deiner Maschine wieder zusammensetzt.

windows-install = Installieren
windows-install-1 = Führ das Setup aus, und rox landet in deinem Startmenü, wo jede neue Version es an Ort und Stelle aktualisiert. Oder entpack die portable Version irgendwohin und starte `rox.exe`, dann gibt es nicht einmal einen Eintrag in der Softwareliste. So oder so gibt es keinen Dienst, und nichts läuft im Hintergrund weiter, sobald es zu ist.
windows-install-2 = Der portable Modus hält Bibliothek, Einstellungen und Caches in einem Ordner `rox-data` neben der ausführbaren Datei, das Ganze lebt also auf einem Stick. Übergib `--portable` für einen Start, oder lege eine leere Datei namens `portable` daneben, damit es dauerhaft gilt.
windows-install-3 = Das Setup ist signiert, ebenso `rox.exe` und `rox-mcp.exe` im Setup und in der portablen Version.

windows-wasapi = Exklusive Ausgabe über WASAPI
windows-wasapi-1 = Der exklusive Modus übernimmt den Endpunkt in WASAPI exclusive, was die eigene Abtastrate und Bittiefe der Datei ohne Zwischenschritt vor den Wandler stellt. rox meldet zurück, was das Gerät tatsächlich angenommen hat, wenn die Hardware deine 192 kHz also still abgelehnt hat, erfährst du es von einer Anzeige statt aus einer Forumsdiskussion.
windows-wasapi-2 = Solange es den Endpunkt hält, spielt nichts anderes auf der Maschine über dieses Gerät. Genau das heißt exklusiv, und genau deshalb ist es nicht der Standard.

windows-integration = Der Rest der Windows-Anbindung
windows-integration-1 = Medientasten und die Titeleinblendung laufen über SMTC, dieselbe Systemoberfläche, die eingebaute Apps benutzen, die Lautstärke-Einblendung zeigt also den Titel und die Transportknöpfe funktionieren.
windows-integration-2 = Es gibt ein Tray-Symbol mit Schließen-ins-Tray, das Schließen des letzten Fensters lässt die Musik also weiterlaufen, und das Symbol ist der Weg zurück. Eine Arbeitsfläche kann den Fensterrahmen auch ganz weglassen, oder den Rahmen behalten und nur den Größenänderungsrand aufgeben, was Schatten, Snap-Layouts und Win+Pfeil intakt lässt und allein das Ziehen an der Kante kostet.

windows-renderers = Renderer, nach dem Vorbild von Spout
windows-renderers-1 = Mit Spout reicht VJ-Software unter Windows Live-Bilder von einem Programm an ein anderes weiter, und die Renderer von rox übernehmen diese Idee: Ein Programm zeichnet, rox zeigt. Ein Renderer zeichnet ein Renderer-Panel, ein Ziel auf einer [Leinwand](/music-visualizer) oder den Hintergrund des Fensters und bekommt dafür die Signale der Musik. Ein Bild, das die Shader von rox nicht hinbekommen, etwa eine 3D-Szene, kann so aus einem Programm kommen, das dafür gebaut ist. Die Bilder laufen über einen eigenen Kanal von rox, einen Block gemeinsamen Speichers, den rox dem Renderer leiht, und rox kann ihm zusätzlich eine Direct3D-11-Textur zum Zeichnen leihen. Ein Renderer läuft in einem eigenen AppContainer, und die Karte, mit der du ihn einschaltest, führt auf, worum er bittet. rox spricht Spout auch selbst. Ein Panel wie die Songtexte, das Cover oder das Spektrum kann als Spout-Sender mit transparentem Hintergrund hinausgehen, damit OBS oder Resolume es aufnehmen, und ein Renderer-Panel, ein Ziel auf einer Leinwand oder der Hintergrund kann jeden Spout-Sender auf demselben Computer zeigen. [Wie Renderer funktionieren](/plugins#renderers).

windows-limit-arch = Nur x86_64. Es gibt keinen ARM64-Build für Windows.
windows-limit-arm = Die ARM64-Builds wurden noch nicht auf ARM-Hardware getestet.
windows-limit-plugins = [Plugins](/plugins) bringen Musikquellen, Songtexte, Tag-Suche, Künstlerinfos und Menüaktionen, und Renderer zeichnen Bilder in einem Panel, auf einer Leinwand oder hinter dem Fenster. Keins von beiden kann Audio verarbeiten oder eine neue Art von Panel hinzufügen, eine foobar2000-Komponente, die eins davon tut, hat hier also kein Gegenstück. Beide laufen in einer Sandbox, einem eigenen AppContainer, der nicht verhindern kann, dass sie die Registry oder irgendetwas auf einem FAT- oder exFAT-Laufwerk lesen. Die Karte nennt beides. Liegt der Datenordner von rox auf einem FAT-, exFAT- oder Netzlaufwerk, kann rox gar keine Sandbox bieten, und die Karte sagt, dass das Plugin oder der Renderer mit deinen Rechten läuft.

## macOS

macos = rox - ein nativer Musikplayer für macOS
    .description = Ein nativer macOS-Musikplayer für große lokale Sammlungen. Apple Silicon, signiert und notarisiert, Menüs in der Systemleiste, exklusive CoreAudio-Ausgabe und tiefe Tag-Bearbeitung.
    .image-alt = Das rox-Logo über dem englischen Satz: a native music player for macOS. Darunter der Player rox in der Evergreen-Arbeitsfläche, mit einer Startseite voller Albumcover und rechts dem Cover des laufenden Titels
    .h1 = Ein nativer Musikplayer für macOS
    .lede = foobar2000 hat inzwischen einen echten Mac-Build. Was es auf dem Mac nicht hat, ist der Grund, aus dem Leute es unter Windows eingerichtet haben.
    .aside = Menüs da, wo macOS sie hinsetzt, rund fünfzig Panel-Typen zum Anordnen wie du willst, und { workspace-count } fertige Looks einen Klick entfernt im Willkommensfenster. Wenn das Einrichten des Players der Teil ist, den du wirklich magst, ist das hier für dich.
    .siblings = Derselbe Player unter [Linux](/linux) und [Windows](/windows).

macos-gap = Die Lücke, die auf dem Mac bleibt
macos-gap-1 = foobar2000 v2 hat eine offizielle macOS-Version, und diese Seite wird nicht so tun, als gäbe es sie nicht. Der Haken ist, dass das Komponenten- und Skin-Ökosystem, also das, was eine Windows-Installation ein Wochenende Einrichten wert gemacht hat, auf der Windows-Seite liegt. Auf einem Mac bekommst du den Player ohne das Ökosystem, das die Wahl gerechtfertigt hat.
macos-gap-2 = rox bringt das Zusammenstellen und das Theming zurück: rund fünfzig Panel-Typen, angeordnet wie du willst, dupliziert mit eigenen Konfigurationen, in echte Fenster ausgekoppelt, und ein ganzes Erscheinungsbild in einer teilbaren Datei. Eine der { workspace-count } mitgelieferten Arbeitsflächen ist ein CaTRoX-Nachbau, was eine faire Aussage darüber ist, worauf das Ganze zielt.

macos-install = Installieren
macos-install-1 = Öffne das DMG und zieh rox nach Programme. Releases sind mit einer Apple Developer ID signiert und notarisiert, Gatekeeper lässt es also ohne das Rechtsklick-Öffnen-Theater und ohne Ausflug in die Sicherheitseinstellungen starten.

macos-native = Es verhält sich wie ein Mac-Programm
macos-native-1 = Die Menüs sitzen in der Systemmenüleiste, wo macOS sie erwartet, nicht in einer Leiste, die ins Fenster gezeichnet wird. Der grüne Knopf macht natives Vollbild, und mit gehaltener Wahltaste bekommst du stattdessen Zoom.
macos-native-2 = Das Schließen des letzten Fensters lässt rox im Dock, statt es zu beenden, was der Plattformkonvention entspricht und die macOS-Hälfte des Schließen-ins-Tray-Verhaltens ist.

macos-coreaudio = Exklusive Ausgabe über CoreAudio
macos-coreaudio-1 = Der exklusive Modus fährt das Gerät über CoreAudio mit der eigenen Abtastrate der Datei und meldet, worauf die Hardware sich eingelassen hat, statt was verlangt wurde. Nützlich vor allem, wenn du einen DAC hast, für den sich die Mühe lohnt, und standardmäßig aus, weil dem restlichen System ein Gerät wegzunehmen eine Entscheidung sein sollte, die du absichtlich triffst.

macos-renderers = Renderer, nach dem Vorbild von Syphon
macos-renderers-1 = Syphon hat VJ-Software auf dem Mac einen Weg gegeben, Live-Bilder von einem Programm an ein anderes zu reichen, und Renderer holen diese Aufteilung in rox. Ein Renderer ist ein eigenes Programm, das ein Renderer-Panel, ein Ziel auf einer [Leinwand](/music-visualizer) oder den Hintergrund hinter allen Panels zeichnet, mit den Signalen der Musik als Eingabe. Seine Bilder erreichen rox über gemeinsamen Speicher, den rox ihm leiht, einen Kanal von rox selbst. Er läuft unter einem Seatbelt-Profil, das deine Dateien, die Zwischenablage und deine anderen Apps außer Reichweite hält, und seine Karte führt auf, worum er bittet. rox spricht Syphon auch selbst. Ein Panel wie die Songtexte, das Cover oder das Spektrum kann als Syphon-Server mit transparentem Hintergrund hinausgehen, damit OBS oder Resolume es aufnehmen, und ein Renderer-Panel, ein Ziel auf einer Leinwand oder der Hintergrund kann jeden Syphon-Server auf demselben Mac zeigen. [Wie Renderer funktionieren](/plugins#renderers).

macos-limit-silicon = Nur Apple Silicon. Es gibt keinen Intel-Build, ein Intel-Mac braucht also einen Build aus dem Quellcode.
macos-limit-xcode = Ein Build aus dem Quellcode braucht Xcode, mit oder ohne nix: gpui übersetzt Metal-Shader zur Build-Zeit, und nix kann Apples Metal-Toolchain nicht mitliefern.
macos-limit-plugins = [Plugins](/plugins) bringen Musikquellen, Songtexte, Tag-Suche, Künstlerinfos und Menüaktionen, und Renderer zeichnen Bilder in einem Panel, auf einer Leinwand oder hinter dem Fenster. Keins von beiden kann Audio verarbeiten oder eine neue Art von Panel hinzufügen, eine foobar2000-Komponente, die eins davon tut, hat hier also kein Gegenstück. Beide laufen in einer Sandbox, einem Seatbelt-Profil, das sie wie unter Linux an das hält, was ihre Karte aufführt.

## Bester Musikplayer für eine lokale Sammlung

best-breadcrumb = Bester Musikplayer
best-title = Der beste Musikplayer für eine lokale Sammlung { $year }
    .description = Streaming-Apps und Bibliotheks-Player werden an unterschiedlichen Dingen gemessen. Fünf Kriterien, die Desktop-Musikplayer wirklich unterscheiden, sobald deine Sammlung echt ist, gemessen an 60.000 Titeln.

best-lede = Nicht die beste Musik-App. Das sind Streaming-Clients, und die werden am Katalog und am Preis gemessen. Hier geht es um die kleinere Frage: welcher Desktop-Player mit einer großen Sammlung klarkommt, die längst auf deiner Platte liegt.

disclosure = Offenlegung
best-disclosure = rox ist einer der Player in diesem Vergleich und das hier ist seine eigene Seite. Lies also erst die Kriterien und dann die Zahlen. Alle fünf gelten unabhängig davon, ob du am Ende irgendetwas herunterlädst.

best-criteria = Fünf Dinge, die die Player wirklich unterscheiden

best-criterion-size = Er muss die Größe deiner Sammlung überleben
    .body = Die meisten Player werden an ein paar hundert Alben vorgeführt. Die interessanten Ausfälle fangen im Zehntausenderbereich an, wo das Einlesen einen Abend dauert, das Scrollen stockt und der Speicherverbrauch steigt, bis irgendetwas nachgibt. Das ist das eine Kriterium, das du von einem Screenshot nicht ablesen kannst, und es ist das, das entscheidet, ob du das Ding in einem Jahr noch benutzt.

best-criterion-read = Er muss deine Tags richtig lesen
    .body = Ein überflogener Header bringt dir einen Titelnamen und eine falsche Laufzeit. Tief lesen heißt vollständige Tags, echte Laufzeiten und den Codec, die Abtastrate und die Bittiefe jeder einzelnen Datei. Es heißt auch, dass Dateien mit kaputten Tags indiziert werden statt still zu verschwinden, denn eine Sammlung, die klammheimlich 300 Dateien verliert, ist schlimmer als eine, die es zugibt.

best-criterion-write = Er muss dich an deine Tags lassen
    .body = Eine Sammlung, die kuratiert wurde, ist eine Sammlung, an der bearbeitet wird. Stapelbearbeitung, atomare Schreibvorgänge, damit ein Absturz keine Datei abschneidet, und Bewertungen in den Dateien selbst statt in einer Datenbank, die du nicht mitnehmen kannst.

best-criterion-layout = Das Layout muss deins sein
    .body = Der Geschmack ist hier wirklich persönlich, und genau das spricht fürs Zusammenstellen statt für eine gute Vorgabe. Panels, die du anordnest, mit eigenen Konfigurationen duplizierst und in echte Fenster auskoppelst, schlagen jedes einzelne Layout, das jemand anderes ausgesucht hat.

best-criterion-yours = Er muss dir gehören und das auch bleiben
    .body = Auf lokale Sammlungen fällt man zurück, wenn ein Dienst ein Album entfernt oder seine Bedingungen ändert. Ein Player, der darauf mit Konto, Telemetrie oder Abo antwortet, hat den Sinn dessen verfehlt, was er abspielt.

best-measured = Wie das erste Kriterium gemessen aussieht
    .body = Elf Player unter Linux und Windows, zwei Sammlungen, eine Maschine, eine Testumgebung. Startzeit und Leerlaufkosten sind die Teile, die du jeden einzelnen Tag spürst.

best-shortlist = Die ehrliche Empfehlung
    .p1 = Wenn du unter Windows bist und ohnehin [foobar2000](/foobar2000-alternative) benutzt, hast du die Antwort längst, aber das wusstest du schon. Nichts auf dieser Seite schlägt ein funktionierendes foobar2000-Setup auf seiner eigenen Plattform.
    .p2 = Wenn du etwas mit einem großen Plugin-Ökosystem und langer Linux-Historie willst, sind Quod Libet und Strawberry beide echte Antworten, und beide kosten beim Laden einer Sammlung dieser Größe mehr Geduld, als sie danach Freude machen. Wenn das Tagging-Kriterium das ist, das dich wirklich interessiert, steht das separat als [Mp3tag-Alternative](/mp3tag-alternative), und die Lautheitsseite von Kriterium eins steht unter [ReplayGain](/replaygain).
    .p3 = rox ist die Antwort, wenn du die foobar2000-Form nativ unter Linux oder macOS willst: Panels, die du zusammenstellst, tiefes Tagging, Themes als einzelne teilbare Dateien, und ein Player, der bei einer Sammlung dieser Größe in unter einer Sekunde ein Fenster hat. Er ist neu, und seine [Plugins](/plugins) hören bei Quellen, Songtexten, Tag-Suche und Künstlerinfos auf, mit Renderern für Visuelles und nichts für DSP. Beides sind echte Kosten.
    .aside = Die fünf Kriterien oben sind die Untergrenze, nicht die Obergrenze. Bewertungen gehen über FMPS und POPM in die Dateien selbst statt in eine Datenbank, die du nicht mitnehmen kannst, und mehrwertige Genres werden als Meinung der Bibliothek zusammengeführt statt als Umschreiben deiner Tags. Wenn du so etwas aus einer Bibliothek haben wolltest, ist das hier der, den du auf deine Platte loslässt.

best-closer = Miss ihn an deiner eigenen Sammlung
    .body = Der Benchmark, der zählt, ist der auf deiner Platte. Frei und quelloffen, kein Konto, und es läuft aus einem Ordner, wenn du nichts installieren willst.

## MusicBee

musicbee-breadcrumb = MusicBee-Alternative
musicbee-title = Eine MusicBee-Alternative für Linux und macOS { $year }
    .description = MusicBee gibt es nur für Windows. rox ist ein nativer Player für große lokale Sammlungen unter Linux, macOS und Windows, mit tiefem Tagging und einem Layout, das du selbst zusammenstellst. Inklusive dessen, was MusicBee weiterhin besser macht.
    .image-alt = Das rox-Logo über dem englischen Satz: a MusicBee alternative that isn't Windows-only. Darunter der Player rox in der Metro-Arbeitsfläche, mit einem Raster aus Albumcovern und rechts dem Cover des laufenden Albums

musicbee-h1 = Eine MusicBee-Alternative, die nicht nur unter Windows läuft
    .lede = Von einer Linux- oder Mac-Maschine aus hat MusicBee genau ein Problem: es ist ausgezeichnet, und es ist nicht da. Auf dieser Seite geht es darum, was wirklich mitkommt und was nicht.

musicbee-good = Was MusicBee gut kann
    .p1 = Breite. Es verwaltet eine große Sammlung ordentlich, kann Auto-Playlists und Warteschlangen-Automatik, synchronisiert auf tragbare Geräte, macht Podcasts und Internetradio, konvertiert Formate und lässt sich in etwas verwandeln, das du gern ansiehst. Es ist kostenlos, es ist ausgereift, und für viele Leute ist es der letzte Musikplayer, den sie je installieren mussten.
    .p2 = Es läuft außerdem unter Windows und sonst nirgends. Über Wine bekommst du eine Version davon, mit dem üblichen Vorbehalt, dass sie funktioniert, bis ein Update anderer Meinung ist.

musicbee-gaps = Was rox nicht kann
    .body = Das zuerst, weil es für viele Leute die Frage entscheidet und es weiter unten zu verstecken deine Zeit verschwenden würde.
    .close = Vier echte Punkte, und die Liste ist nicht aufgefüllt worden, damit sie ehrlich aussieht. Wenn zwei davon für dich zu einem Player dazugehören, hör hier auf.

musicbee-gap-sync = **Keine Gerätesynchronisierung.** Wenn du Musik über deinen Player auf ein Telefon oder einen DAP schiebst, hat rox darauf gar keine Antwort.
musicbee-gap-radio = **Keine Podcasts.** Radiostationen laufen und lassen sich nebenbei mitschneiden, aber einen Podcast-Feed abonniert rox nicht.
musicbee-gap-plugins = **Plugins ändern den Player nicht.** Ein [Plugin](/plugins) fügt eine Quelle zum Durchsuchen und Abspielen hinzu, oder Songtexte, Tag-Suche und Künstlerinfos für die ganze Bibliothek, und ein Renderer zeichnet Bilder. Eine Erweiterung, die verändert hätte, wie der Player selbst arbeitet, muss schon in rox existieren.
musicbee-gap-ffmpeg = **Konvertierung braucht ffmpeg.** rox konvertiert zwischen Formaten, aber es steuert ein ffmpeg, das du installiert hast, statt einen eigenen Encoder mitzubringen, und es kodiert nichts auf dem Weg zu einem Gerät neu, weil es keine Synchronisierung gibt, für die man neu kodieren müsste.

musicbee-transfers = Was mitkommt, und was besser ist
    .p1 = Die Bibliothek hält der Größe stand, die MusicBee-Nutzer üblicherweise haben. Ein paralleler Scanner liest vollständige Tags, echte Laufzeiten und den Codec, die Abtastrate und die Bittiefe jeder Datei, statt Header zu überfliegen, und Dateien mit unlesbaren Tags werden über den Dateinamen indiziert statt still zu verschwinden. Die Tag-Bearbeitung ist ein echter Editor mit Stapelbearbeitung, einem Raster pro Datei und einem [Schreibweg, der kopiert und prüft](/mp3tag-alternative), statt Originale an Ort und Stelle zu verändern.
    .p2 = Die Oberfläche ist der größere Unterschied. MusicBee gibt dir ein gutes Layout und etwas Skinning; rox gibt dir rund fünfzig Panel-Typen, die du selbst anordnest, mit eigenen Konfigurationen duplizierst und in echte Betriebssystemfenster auskoppelst. Ein ganzes Erscheinungsbild ist eine Datei mit Layout, Palette und Aussehen, die Anordnung, bei der du am Ende landest, ist also etwas, das du jemandem geben oder auf deine andere Maschine mitnehmen kannst, statt etwas, das auf einer Installation lebt.
    .p3 = Auto-Playlists kommen mit. Eine intelligente Playlist in rox ist eine gespeicherte Abfrage in derselben Syntax, die das Suchfeld benutzt, mit optionaler Sortierung und Obergrenze, und sie läuft bei jeder Aktualisierung des Panels neu statt eine veraltete Momentaufnahme zu halten. Der Editor nimmt die Abfrage als Text oder als Zeilen mit Regeln und zeigt dabei laufend, was sie greift, du merkst also, dass du die falsche Regel geschrieben hast, bevor du sie unter einem Namen speicherst.
    .p4 = Warteschlangen-Automatik gibt es auch: rox füllt die Warteschlange nach, wenn sie leer läuft, aus deiner Browse-Reihenfolge, aus den Titeln, zu denen du nie kommst, oder danach, wie der laufende Titel klingt. Letzteres kommt aus der Analyse deiner Dateien auf deiner eigenen Maschine, es funktioniert also auch bei einer Sammlung, von der im Internet niemand je gehört hat.

musicbee-size = Die Größenfrage
    .body = MusicBee steht in der Windows-Tabelle, gemessen auf derselben Maschine mit denselben zwei Sammlungen wie jeder andere Player hier. Wechsle zwischen 10.000 und 60.000 Titeln, um zu sehen, was deine Sammlungsgröße bei jedem kostet.

musicbee-split = Die ehrliche Trennlinie
    .p1 = Du bleibst unter Windows, mit einem MusicBee-Setup, das dein Telefon synchronisiert und mit Podcasts füttert? Nichts hier ersetzt das, und ein Wechsel würde dich zwei Funktionen kosten, die rox schlicht nicht hat.
    .p2 = Du wechselst zu Linux oder auf einen Mac, oder du bist schon dort und siehst die Lücke, die MusicBee hinterlassen hat? Genau dafür gibt es das hier, und der Tausch ist konkret: du gibst Synchronisierung und Podcasts auf und bekommst einen nativen Player mit tieferem Tagging, einem Layout, das du selbst baust, und einer Bibliothek, die bei sechzigtausend Titeln flott bleibt.
    .aside = Ein Panel in ein eigenes Betriebssystemfenster auszukoppeln oder dein gesamtes Layout als eine Datei weiterzugeben, sind keine Zeilen in einem Funktionsvergleich, weil es auf der anderen Seite nichts zu vergleichen gibt. Wenn du darauf aus warst, bist du bei rox richtig.

musicbee-closer = Probier es an deiner eigenen Sammlung
    .body = Frei und quelloffen unter der AGPL, kein Konto, und es läuft aus einem Ordner, wenn du nichts installieren willst. Es gibt auch einen [foobar2000-Vergleich](/foobar2000-alternative), falls es eigentlich das Setup ist, das du verlässt.

## CaTRoX

catrox-title = CaTRoX, als nativer Player neu gebaut
    .description = Das CaTRoX-Theme für foobar2000, wer es gebaut hat, und was nötig war, damit dieser Look nativ unter Linux und macOS läuft, ohne Windows oder Wine darunter.
    .image-alt = Das rox-Logo über dem englischen Satz: CaTRoX, without Windows underneath it. Darunter der Player rox in der CaTRoX-Arbeitsfläche, mit einem Albumcover in Form einer CD neben einer nach Alben gruppierten Titelliste

catrox-h1 = CaTRoX, ohne Windows darunter
    .lede = rox bringt eine CaTRoX-Arbeitsfläche mit. Das hier ist die Seite über das Warum und über die Leute, auf deren Arbeit das alles steht.

catrox-credit = Anerkennung, wo sie hingehört
    .body = CaTRoX ist ein Theme für foobar2000. Design und Farbschema stammen ursprünglich von eXtremeHunter1972, und die Ausgabe, die die meisten Leute tatsächlich benutzt haben, ist [CaTRoX_QWR](https://theqwertiest.github.io/CaTRoX_QWR/), neu gebaut und gepflegt von TheQwertiest. rox steht mit keinem von beiden in Verbindung, und nichts hiervon ist ihr Code. Die Arbeitsfläche unten ist ein Nachbau eines Looks, den sie gemacht haben.

catrox-was = Was CaTRoX war
    .p1 = Ein dichtes, dunkles, informationsgetriebenes Layout für foobar2000: Cover als CD gerendert, eine Metadatenliste an einer Seite, nach Alben gruppierte Titel mit Bewertungspunkten, und eine Menüleiste genau da, wo eine Menüleiste hingehört. Es ist das, was Leute meinen, wenn sie sagen, foobar2000 könne gut aussehen, und es ist der Hauptgrund, aus dem sich überhaupt jemand das Einrichten von foobar2000 angetan hat.
    .p2 = Ein Skin im Sinne eines Musikplayers war es nie. CaTRoX ist ein Stapel aus Komponenten, Panel-Skripten und Konfiguration, zusammengesetzt. Das hat es mächtig gemacht, und genau das macht es schwer zu bewegen, schwer zu teilen und leicht kaputtzumachen.

catrox-nekorox = Wo NekoRoX ins Spiel kam
    .p1 = rox' Autor hat jahrelang einen Fork davon gefahren. [NekoRoX](/nekorox) war CaTRoX mit einem Haufen eigener Panels, Plugins und Komfortmodule obendrauf: Baum- und Filternavigation, Mini- und Mikro-Player-Modi, ein Panel für synchrone Songtexte, ein Cover-Flow, Discord-Präsenz, Last.fm-Werkzeuge. Oben in der README steht inzwischen ein Hinweis, dass es nicht mehr gepflegt wird, und ein Verweis hierher.
    .p2 = Der Grund für diesen Hinweis ist der ehrliche Inhalt dieser Seite. Der Wechsel zu Linux als Hauptsystem hieß, das ganze Konstrukt durch Wine zu fahren, und ein Stapel, den aufeinandergestapelte Behelfslösungen zusammenhalten und der stellenweise Internet Explorer in Panels rendert, verträgt eine Übersetzungsschicht nicht gut. Er lief. Er fühlte sich auch ein Update davon entfernt an, endgültig stehenzubleiben, mit einem Jahrzehnt Konfiguration darin.

catrox-recreation = Der Nachbau
    .body = Die CaTRoX-Arbeitsfläche in rox ist dieses Layout, aus nativen Panels neu gebaut: die runde Cover-Darstellung, die Metadatenliste, die nach Alben gruppierte Titelliste mit ihren Bewertungspunkten, die Menüleiste. Es ist ein Look, reproduziert, keine Portierung von irgendetwas. Nichts von CaTRoX' Code steckt in rox, und das ginge auch gar nicht, denn rox ist Rust auf [gpui](@gpui) und CaTRoX sind Panel-Skripte, die in foobar2000 laufen. Die größere Auseinandersetzung mit foobar2000, samt der Punkte, in denen es weiter vorne liegt, steht auf [einer eigenen Seite](/foobar2000-alternative).
    .after = Was sich geändert hat, ist, was es kostet, das zu haben. In rox ist ein ganzes Erscheinungsbild eine einzelne Datei mit Layout, Palette und Aussehen zusammen, die CaTRoX-Arbeitsfläche ist also ein Klick im Willkommensfenster, und was du daraus baust, ist eine Datei, die du jemandem geben kannst. Keine Komponentenliste, keine Installationsreihenfolge, keine Konfiguration, die sich nur auf der Maschine wieder zusammensetzt, auf der sie gebaut wurde.

catrox-shot-alt = Die CaTRoX-Arbeitsfläche in rox: eine runde CD-Darstellung des Covers, links eine Metadatenliste mit Titel, Künstler, Album, Codec und Bitrate, und rechts nach Alben gruppierte Titel mit Bewertungspunkten.

catrox-limits = Was du nicht zurückbekommst
    .aside = Was du stattdessen bekommst, ist ein Layout, das unter Linux und macOS läuft, ohne dass Wine auch nur in die Nähe kommt, ein Systemupdate übersteht und als eine Datei reist. Nach einem Jahrzehnt Pflege des Originals ist dieser Tausch der ganze Grund, aus dem es rox gibt.

catrox-limit-panels = Nicht jedes CaTRoX-Panel hat ein Gegenstück. rox hat rund fünfzig eigene Panel-Typen, und es sind nicht dieselben fünfzig.
catrox-limit-youtube = Keine YouTube-Wiedergabe. CaTRoX und NekoRoX hatten sie beide über Komponenten; rox spielt, was auf deiner Platte liegt.
catrox-limit-plugins = Plugins bringen Quellen, Songtexte, Tag-Suche und Künstlerinfos, und Renderer zeichnen Bilder, aber keins von beiden kann Audio verarbeiten oder eine neue Art von Panel hinzufügen. Was du mit so einer foobar2000-Komponente gelöst hättest, muss es in rox schon geben, oder es gibt es gar nicht.
catrox-limit-fidelity = Es ist ein Nachbau von außen. Details unterscheiden sich, und eine pixelgenaue Übereinstimmung war nie das Ziel.

# $others ist die Anzahl der mitgelieferten Arbeitsflächen minus dieser einen.
catrox-closer = Probier es aus
    .body = Die CaTRoX-Arbeitsfläche ist mit dabei, einen Klick entfernt im Willkommensfenster. { $others } weitere ebenso, darunter ein [Foobar-Layout und eins, das aussieht wie WinAmp](/#looks).

## Cue-Sheets

cue-breadcrumb = Cue-Sheets
cue-title = FLAC- und CUE-Rips abspielen, Titel für Titel
    .description = Ein Abbild einer ganzen CD neben einem Cue-Sheet, indiziert als echte Titel: jeder Abschnitt spult, sortiert, scrobbelt und läuft lückenlos in den nächsten, und deine Playlists erfahren nie, dass sich drei Zeilen eine Datei teilen.

cue-h1 = Cue-Sheets, und Rips, die sich wie Alben verhalten
    .lede = Wenn du CDs gerippt hast, bevor das Aufteilen Standard war, liegt ein Teil deiner Sammlung als ein FLAC pro CD mit einer Textdatei daneben. Die meisten Player ignorieren das Sheet entweder oder behandeln, was darin beschrieben ist, als zweitklassig. Hier steht, was rox damit macht.

cue-what = Was ein CUE-Rip eigentlich ist
    .p1 = Eine Audiodatei mit einer ganzen CD darin, und ein `.cue`-Sheet, das auflistet, wo jeder Titel anfängt. So bewahrt man eine CD originalgetreu, denn die Pausen zwischen den Titeln gehören zur CD, und beim Aufteilen fallen sie weg. Es ist auch das Format, das die Annahme bricht, auf der jede Musikbibliothek gebaut ist: dass eine Datei ein Titel ist.
    .p2 = Player lösen das auf eine von drei Arten. Das Sheet ignorieren und einen siebzigminütigen Titel zeigen. Die Titel des Sheets zeigen, sie aber von der eigentlichen Bibliothek getrennt halten, sodass Suche, Sortierung und Playlists sich bei ihnen anders verhalten. Oder den Bruch ernst nehmen und ihn ein einziges Mal verdauen.

cue-rows = Echte Zeilen, keine Fragmente
    .p1 = rox indiziert jeden Abschnitt des Sheets als ganz normale Zeile in der Bibliothek, identifiziert über seine Datei plus seine Titelnummer. Alles Weitere liest ihn als Titel, weil er für alles Weitere einer ist. Playlists halten ihn fest, Hörvorgänge hängen an ihm, die Suche findet ihn, die Sortierspalten sortieren ihn, und keines davon weiß, dass elf Zeilen auf dasselbe FLAC zeigen.
    .p2 = Die Alternative, für die sich die meisten Implementierungen entscheiden, ist ein künstlicher Pfad, `album.flac#3`, der die Datenbank ordentlich hält und das Problem auf jedes Stück Code verschiebt, das diesen Pfad später öffnet. Ein vergessenes Abschneiden dort ist ein stiller Fehler, der Tag-Bytes aus dem Nichts liest. Eine Sammlung ohne Cue-Sheets zahlt für nichts davon: die Abschnitte leben in einer Nebentabelle, und auf den heißen Pfaden liest sie niemand.

cue-playing = Einen Abschnitt wie eine Datei abspielen
    .p1 = Die Engine behandelt einen Abschnitt als die ganze Welt für diesen Titel: ein präziser Sprung an seinen Anfang, ein sampleexakter Schnitt an beiden Kanten, und eine Endgrenze, die denselben Weg nimmt wie ein echtes Dateiende. Lückenlos, Crossfade, Nach-aktuellem-Titel-stoppen und Wiederholen funktionieren alle, ohne zu wissen, dass es Abschnitte gibt.
    .p2 = Der Schnitt am Anfang ist das Detail, auf das es ankommt. Ein präziser Sprung landet auf einer Paketgrenze statt exakt auf dem Sample, ohne das Verwerfen der Frames zwischen der Landung und dem Abschnittsbeginn fängt also jeder Titel mit dem Ende des vorherigen an. Genau so klingt eine Cue-Umsetzung, die niemand zu Ende gebracht hat.
    .p3 = Aufeinanderfolgende Titel eines Rips teilen sich eine Albumgruppe, und genau das hält den Crossfade davon ab, über die eigenen lückenlosen Übergänge einer CD zu blenden. Ein Rip spielt wie die Platte, von der er stammt.

cue-scanning = Einlesen, und wenn du es dir anders überlegst
    .p1 = Das Sheet beansprucht sein Abbild. Solange ein Cue eine Datei auflistet, bekommt diese Datei keine eigene Zeile, du landest also nicht bei elf Titeln plus einem siebzigminütigen Duplikat. Die Aktualität richtet sich danach, welches der beiden zuletzt geändert wurde, das Bearbeiten von Sheet oder Audio schneidet den Rip beim nächsten Einlesen also neu. Lösch das Sheet, und aus dem Abbild wird wieder eine einzelne schlichte Zeile.
    .p2 = Die Metadaten bevorzugen das Sheet und fallen auf die eigenen Tags des Abbilds zurück. Sheets, die vor der UTF-8-Disziplin geschrieben wurden, bekommen einen cp1252-Rückfall, denn alte Rips sind genau die Gruppe, für die es diese Funktion gibt.

cue-ratings = Bewertungen, die nicht die ganze CD stempeln
    .p1 = rox schreibt Bewertungen normalerweise in die Dateien selbst, was richtig ist, solange eine Datei ein Titel ist. Bei einem CUE-Rip ist sie das nicht: das Abbild gehört allen elf Titeln, ein Schreibvorgang pro Titel würde also jedem einzelnen dieselben Sterne aufdrücken.
    .p2 = Der Schreibweg verweigert bei diesen Zeilen die Datei-Hälfte, und die Datenbank behält den Wert. Tag-Änderungen landen dagegen im Sheet selbst: Titel, Interpret und Komponist in den Zeilen des Titels, die Album-Felder für das ganze Sheet. Du bekommst Bewertungen pro Titel auf einem Rip, und dein Abbild kommt byteidentisch daraus hervor.

cue-outstanding = Vorerst außen vor
    .body = Wellenform-Spitzenwerte und der akustische Analysedurchlauf lesen weiterhin das ganze Abbild statt den Abschnitt. Songtexte gelten pro Datei, ein Rip teilt sich also einen Songtext. ReplayGain-Messung pro Abschnitt und eingebettete FLAC-CUESHEET-Blöcke sind beide nicht abgedeckt. Jedes davon kommt oben auf die Art drauf, wie Abschnitte identifiziert werden, und keines ändert sie.

cue-later = Die Teile, die dir erst später auffallen würden
    .aside = Der Maßstab dafür ist nicht, ob ein Rip abspielt. Sondern ob sich einen Monat später noch irgendetwas in der Bibliothek anders verhält, weil es aus einem Abbild kam.

cue-later-m3u = Der m3u-Export schreibt Abschnitte als `path#N`, und der Import bevorzugt eine exakte Pfadübereinstimmung, eine Liste übersteht den Umweg über andere Software also, ohne auf das Abbild zusammenzufallen.
cue-later-scrobble = Scrobbling und Titelanzeige deduplizieren auf dem Paar, die elf Titel einer CD scrobbeln also als elf Titel und nicht als ein sehr langer.
cue-later-listens = Hörvorgänge hängen sich nach einem erneuten Einlesen wieder pro Abschnitt an, eine CD behält ihre Wiedergabehistorie also pro Titel, selbst wenn jeder Abschnitt identische Tags trägt.
cue-later-replaygain = Nur das Album-Paar der ReplayGain-Werte wird übernommen. Titelwerte, die gegen ein Abbild einer ganzen CD geschrieben wurden, beschreiben die CD, sie werden also ignoriert statt geglaubt.

cue-closer = Zeig ihm das Regal, das du nie aufgeteilt hast
    .body = Der Scanner nimmt die Sheets im ersten Durchlauf mit, zusammen mit allem anderen. Mehr dazu, [was bei großen Sammlungen kaputtgeht](/best-music-player).

## foobar2000

fb-breadcrumb = foobar2000-Alternative
fb-title = Eine foobar2000-Alternative für Linux, macOS und Windows { $year }
    .description = foobar2000 hat Panel-Layouts, tiefes Tagging und eine Theme-Kultur richtig gemacht und das meiste davon unter Windows stranden lassen. rox ist ein nativer, quelloffener Player, der alle drei nach Linux und macOS bringt.
    .image-alt = Das rox-Logo über dem englischen Satz: a foobar2000 alternative that runs everywhere. Darunter der Player rox in der Foobar-Arbeitsfläche, mit Spalten für Interpreten und Alben neben einer nach Alben gruppierten Titelliste

fb-h1 = Eine foobar2000-Alternative, die überall läuft
    .lede = foobar2000 hat drei Dinge richtig gemacht, die fast nichts sonst gleichzeitig kann, und zwei davon unter Windows stranden lassen. rox ist der Versuch, alle drei mit hinüberzunehmen.

fb-right = Was foobar2000 richtig gemacht hat
    .p1 = Eine Oberfläche, die du aus Panels zusammensetzt, statt zu akzeptieren, was der Entwickler ausgeliefert hat. Darauf eine Theme-Kultur, und nur deshalb gibt es CaTRoX, [NekoRoX](/nekorox) und Georgia überhaupt. Und Tag- und Bibliotheksverwaltung, die nicht umfällt, wenn die Sammlung Zehntausende Dateien tief ist.
    .p2 = Viele Player können eins davon. Sehr wenige können zwei. Das Paket aus allen dreien gibt es seit zwanzig Jahren praktisch nur unter Windows, und jeder Versuch, es zu bewegen, hieß, eins davon aufzugeben.

fb-leaves = Wo es dich hängen lässt
    .p1 = Unter Linux gibt es keinen offiziellen foobar2000-Build, die ehrlichen Optionen sind also Wine oder etwas anderes. Wine funktioniert genau so lange, bis es das nicht mehr tut. Ein Skin wie CaTRoX stützt sich auf aufeinandergestapelte Behelfslösungen und stellenweise auf Internet Explorer, der in Panels rendert, und das durch eine Übersetzungsschicht zu fahren zeigt genau, wie viel davon Glück ist. Es ist jedes Mal ein Systemupdate vom Kaputtgehen entfernt.
    .p2 = macOS ist besser als früher. foobar2000 v2 bringt einen echten Mac-Build mit anpassbarem Layout mit, und einige Komponenten unterstützen ihn inzwischen. Der größte Teil des Komponenten- und Skin-Ökosystems, das die Windows-Version ein Wochenende Einrichten wert gemacht hat, ist weiterhin nur für Windows da.
    .p3 = Und unter Windows selbst ist nichts falsch. Das gehört klar gesagt: wenn du unter Windows bist und dein foobar2000-Setup funktioniert, ist rox kein Notfall.

fb-does = Was rox dagegen tut
    .p1 = Nativ auf allen drei Plattformen, je eine Binärdatei, in Rust auf [gpui](@gpui) geschrieben. Rund fünfzig Panel-Typen, die du selbst anordnest, mit eigenen Konfigurationen duplizierst und in echte Betriebssystemfenster auskoppelst. Der Bibliotheksscanner liest vollständige Tags, echte Laufzeiten und den Codec, die Abtastrate und die Bittiefe jeder Datei, statt Header zu überfliegen, und er hält bei 60.000 Titeln stand.
    .p2 = Beim Theming hat sich am meisten geändert. Eine Arbeitsfläche ist eine einzelne Datei mit Layout, Palette und Aussehen zusammen. Du bearbeitest sie, du machst sie kaputt, du gibst sie weiter, und was ankommt, ist genau das, was du hattest. Eine der { workspace-count } mitgelieferten ist ein [CaTRoX-Nachbau](/catrox), was die ehrliche Absichtserklärung ist.

fb-shot-alt = Die CaTRoX-Arbeitsfläche in rox: der foobar2000-Skin nativ nachgebaut, mit einer runden CD-Darstellung des Covers, einer Metadatenliste links und nach Alben gruppierten Titeln mit Bewertungspunkten.

fb-table = Nebeneinander
    .caption = foobar2000 und rox im Vergleich: Plattformunterstützung, Theming, Lizenz und Reife
    .area = Bereich
    .method = Drei Zeilen gehen an foobar2000, und es sind die drei, deren Aufholen Jahre dauern würde. Eine Vergleichstabelle, in der eine Spalte alles gewinnt, ist Werbung und kein Vergleich.

fb-row-linux = Nativ unter Linux
    .fb = Kein offizieller Build. Nur Wine.
    .rox = Erstklassig, x86_64.

fb-row-macos = Nativ unter macOS
    .fb = Offizieller Build seit v2.
    .rox = Erstklassig, Apple Silicon.

fb-row-windows = Nativ unter Windows
    .fb = Heimspiel, seit über zwanzig Jahren.
    .rox = Erstklassig, x86_64.

fb-row-panels = Panels zum Zusammenstellen
    .fb = Ja. Die Standardoberfläche hat einen Layout-Bearbeitungsmodus, und Columns UI bringt eigene Panels mit.
    .rox = Rund fünfzig Panel-Typen, eingebaut. Nichts nachzurüsten.

fb-row-sharing = Einen Look teilen
    .fb = Ein Skin ist Komponenten, Konfigurationen und Skripte. Berüchtigte Frickelei.
    .rox = Eine Datei mit Layout, Palette und Aussehen.

fb-row-source = Quellcode verfügbar
    .fb = Geschlossene Freeware.
    .rox = AGPL-3.0, komplett.

fb-row-components = Komponenten-Ökosystem
    .fb = Jeder hat auf dem Vorherigen aufgebaut. Es gibt nichts, was es nicht gibt.
    .rox = Plugins für Quellen, Songtexte, Tag-Suche und Künstlerinfos, Renderer für Visuelles. Kein DSP, keine UI.

fb-row-maturity = Reife
    .fb = Seit 2002. Es überrascht dich nicht.
    .rox = Seit 2026. Ab und zu schon.

fb-row-footprint = Fußabdruck
    .fb = Legendär klein.
    .rox = Eine Binärdatei mit 166 MB in einem 56-MB-Download, 164 MB im Speicher mit 60.000 Titeln unter Linux.

fb-not = Wer nicht wechseln sollte
    .p1 = Wenn du unter Windows bist, deine Komponenten eingerichtet sind und das Setup seit einem Jahrzehnt stabil läuft, ist hier nichts die Umstellung wert. Wenn du auf eine foobar2000-Komponente für DSP oder ein eigenes UI-Panel angewiesen bist, kann rox sie nicht ersetzen: Seine Plugins bringen Quellen, Songtexte, Tag-Suche und Künstlerinfos, seine Renderer zeichnen Bilder, und da ist Schluss. Wenn du Software willst, die all ihre Fehler schon gemacht hat, ist rox zwei Jahrzehnte zu jung.
    .p2 = Wenn du zu Linux gewechselt bist und das Setup zurückgelassen hast, oder auf einem Mac sitzt und die meisten Komponenten vermisst, auf die du dich verlassen hast, dann ist das die Lücke, in der das hier gebaut wurde.
    .p3 = Spät zu kommen hat auch eine andere Seite, und die gehört gesagt. Nichts in rox muss zu einer Entscheidung von 2002 kompatibel bleiben, und genau deshalb wird ein ganzer Look eine teilbare Datei statt eines Komponentengraphen, deckt eine Codebasis alle drei Plattformen ab, und liegen rund vierzig Panel-Typen bei statt Download für Download zusammengesetzt zu werden. Es ist auch der Grund, aus dem die Identität eines Titels nie an Dateipfade gebunden war, und das ist es, was das Zusammenführen einer lokalen Sammlung mit irgendetwas anderem später möglich macht. Der Großteil dieser 166 MB ist dieselbe Geschichte.
    .aside = Panels, die sich in echte Betriebssystemfenster auskoppeln, oder eine Palette, die sich am gerade laufenden Cover neu einfärbt, haben es nie in die Tabelle oben geschafft. Es gab nichts, was man in die andere Spalte hätte schreiben können. Wenn du auf solche Unterschiede aus bist, bist du bei rox richtig.

fb-closer = Probier es an deiner eigenen Sammlung
    .body = Frei, quelloffen unter der AGPL, kein Konto, und es läuft aus einem Ordner, wenn du nichts installieren willst. Zeig es der Sammlung, an der andere Player scheitern.
    .fine = Oder lies erst den [Quellcode](@repo). Das ist eine vernünftige Art, einen Player zu beurteilen, der Schreibzugriff auf deine Tags will. Noch am Abwägen? Die [Kriterien, die Bibliotheks-Player unterscheiden](/best-music-player), stehen separat ausgeschrieben, Benchmarks inklusive.

## Mp3tag

mp3tag-breadcrumb = Mp3tag-Alternative
mp3tag-title = Eine Mp3tag-Alternative für Linux und macOS { $year }
    .description = Stapelweise Tag-Bearbeitung von MP3 und FLAC bis APE und Musepack, ein Raster pro Datei für die unordentlichen Importe, Bewertungen in den Dateien selbst und ein Schreibweg, der ein Original nie an Ort und Stelle verändert.
    .image-alt = Das rox-Logo über dem englischen Satz: a tag editor you can point at ten thousand files. Darunter der Player rox mit acht ausgewählten Titeln und daneben dem geöffneten Tag-Editor

mp3tag-h1 = Ein Tag-Editor, den du auf zehntausend Dateien loslassen kannst
    .lede = Mp3tag ist das Werkzeug, das die meisten Leute meinen, wenn sie Tag-Editor sagen, und es gibt keinen Linux-Build davon. rox hat einen vollwertigen Editor eingebaut, und einen Schreibweg für den Fall, dass eine Stapelverarbeitung groß genug ist, dass „läuft meistens“ nicht mehr reicht.

mp3tag-isnt = Zuerst das, was das hier nicht ist
    .p1 = rox ist ein Musikplayer, in dem ein ernstzunehmender Tag-Editor steckt. Mp3tag ist ein spezialisierter Tagger, und als spezialisierter Tagger ist es besser: Skripting, Aktionen, zusammensetzbare Formatzeichenfolgen und zwanzig Jahre abgeschliffene Kanten. Wenn du ein eigenständiges Werkzeug willst, das du über einen Ordner laufen lässt und danach schließt, unter Windows, dann ist Mp3tag das Richtige.
    .p2 = Das Argument dafür, es in rox zu tun, ist, dass das Taggen einer Sammlung normalerweise keine Aufgabe ist, die man abschließt. Es ist etwas, das man beim Hören tut, an der Datei, die einem gerade als falsch aufgefallen ist, und deshalb ist es Absicht und kein Kompromiss, dass der Editor am Player und an der Bibliothek hängt.

mp3tag-write = Der Schreibweg
    .p1 = Das ist der Teil, der sich zu lesen lohnt, selbst wenn du rox nie installierst. Die meisten Tag-Schreiber verändern deine Datei an Ort und Stelle: sie öffnen das Original, schreiben den Metadatenbereich neu und hoffen. Das geht zehntausende Male gut und einmal katastrophal schief, denn ein Absturz, eine volle Platte oder ein herausgezogenes Laufwerk mittendrin hinterlassen eine Datei, die nicht mehr lesbar ist, mit deinem Audiomaterial darin.
    .p2 = rox schreibt nie in ein Original. Jede Änderung kopiert die Datei, wendet die Änderung auf die Kopie an, prüft das Ergebnis, indem sie die Metadaten zurückliest und den Audiostream hasht, um zu bestätigen, dass er byteidentisch zu dem ist, was hineinging, und benennt die Kopie erst dann atomar über das Original um. Scheitert irgendein Schritt, wird die Kopie gelöscht und deine Datei bleibt unberührt, weil sie gar nicht erst zum Schreiben geöffnet wurde.
    .p3 = Jede Datei ist außerdem isoliert, eine einzige kaputte Datei in einem Stapel von viertausend scheitert also für sich, statt den ganzen Durchlauf mitzureißen.

mp3tag-cost = Der Preis
    .body = Kopieren, prüfen, umbenennen heißt, dass jede Änderung kurzzeitig freien Platz in Größe der Datei braucht, und es ist langsamer, als an Ort und Stelle zu schreiben. Bei einem Stapel von ein paar tausend FLACs ist das echte Zeit und echter Plattenplatz. Es ist der Tausch, den rox absichtlich macht, und es ist der ganze Grund, aus dem der Editor sicher auf eine Bibliothek statt auf einen Ordner gerichtet werden kann.

mp3tag-batch = Einen Stapel bearbeiten, ohne ihn einzuebnen
    .p1 = Markiere beliebig viele Titel, und der Editor öffnet sich als ein gemeinsames Formular. Ein Feld, in dem alle Dateien übereinstimmen, zeigt seinen Wert; Felder, die sich unterscheiden, bleiben leer unter einem Platzhalter für mehrere Werte. Nur Felder, die du wirklich anfasst, schreiben etwas, ein unberührtes Feld schreibt also keine Datei neu, und die Felder, die über eine Auswahl gestempelt Unsinn wären, also Titel, Titelnummer und CD-Nummer, sperren sich in einem Stapel selbst.
    .p2 = Wenn eine Datei innerhalb des Stapels falsch ist, wird aus dem Formular eine Tabelle: eine Zeile pro Titel, eine Spalte pro Feld, die gesperrten Felder pro Titel direkt bearbeitbar. Das ist die Ansicht für den Import, bei dem jeder Titel und jede Nummer auf andere Weise falsch ist, und das ist besser, als sich Feld für Feld durchzuklicken. Beide Ansichten schreiben als ein Stapel über denselben Schreibweg, und das Ergebnis landet ohne erneutes Einlesen in der Bibliothek.

mp3tag-specs = Was er liest und schreibt
mp3tag-spec-formats = **Formate.** ID3v2, Vorbis-Kommentare, MP4-Atome und APEv2 hinter einem Editor, MP3, FLAC, Opus, M4A, WavPack, Monkey's Audio und Musepack sind also dieselbe Maske. Ogg Vorbis, WAV, AIFF, CAF, Matroska-Audio und reine AAC-Dateien spielt und indiziert rox, kann aber keine Tags hineinschreiben.
mp3tag-spec-ratings = **Bewertungen.** Über FMPS und POPM in die Dateien selbst geschrieben, nicht in eine Datenbank, die du nicht mitnehmen kannst.
mp3tag-spec-genres = **Mehrwertige Genres.** Echte Listen, deren Zusammenführungen als Meinung der Bibliothek gehalten werden statt als Umschreiben deiner Tags.
mp3tag-spec-art = **Cover.** Albumcover mit mehreren Bildern, hinzugefügt und ersetzt über denselben atomaren Weg.
mp3tag-spec-lookup = **Abgleich.** Tags und Cover von MusicBrainz, iTunes und Deezer, angewendet über denselben Diff, du siehst also, was sich ändert, bevor geschrieben wird.
mp3tag-spec-repair = **Reparatur.** Ein Durchlauf für Dateien, deren Tags auf bestimmte bekannte Arten beschädigt statt bloß falsch sind, also die, bei denen andere Tagger einen Titel als Dateinamen mit Laufzeit null anzeigen.
mp3tag-spec-patterns = **Muster, in beide Richtungen.** Eine Formatzeichenfolge wie `%artist% - %title%` liest Tags aus einem Dateinamen, und dasselbe Muster rückwärts benennt Dateien nach ihren Tags um. Beide zeigen jeden Titel in der Vorschau, bevor irgendetwas geschrieben wird.
mp3tag-spec-replace = **Suchen und Ersetzen.** Jedes Feld, dessen Werte sich über einen Stapel unterscheiden, nimmt einen Such- und einen Ersetzungstext, wörtlich oder als Regex mit `$1`, und die Vorschau zählt, wie viele Titel sich ändern, bevor irgendetwas geschrieben wird.
mp3tag-spec-sortnames = **Sortiernamen und Lesungen.** Die Sortier-Tags in deinen Dateien entscheiden, wo ein Name einsortiert wird. Wo keine sind, füllt MusicBrainz die Sortiernamen der Interpreten, und japanische, koreanische und chinesische Namen bekommen eine lateinische Lesung, die Suche und Buchstabenleisten speist. Beides liegt in rox' Datenbank, deine Dateien bleiben unangetastet.
mp3tag-spec-health = **Bibliothekszustand.** Ein Fenster aus Kacheln, eine pro Tag, jede öffnet die Bibliothek gefiltert auf die Titel, denen er fehlt: Genre, Jahr, Bewertung, Sortiernamen, ReplayGain, dazu Cover, Duplikate und Lücken in der Titelnummerierung.

mp3tag-stay = Wer bei Mp3tag bleiben sollte
    .p1 = Wenn du unter Windows bist und dich auf Aktionen, Skripting oder die aufwendigere Arbeit mit Formatzeichenfolgen stützt, hat rox kein Gegenstück und das hier wäre ein Rückschritt. Wenn du einen Tagger willst, der nicht auch ein Player ist, ist das hier die völlig falsche Form.
    .p2 = Wenn du unter Linux oder auf einem Mac bist, oder dein Taggen mitten im Hören passiert statt als getrennte Pflichtübung, dann ist das die Lücke, die das hier füllt.
    .aside = Der Schreibweg ist der Teil, für den es kein Gegenstück zum Vergleichen gibt. Einen Hash des Audiostreams zu prüfen, bevor über ein Original umbenannt wird, tut ein Tagger nicht, wenn er nicht damit rechnet, auf alles gerichtet zu werden, was du besitzt. Wenn du diese Art Vorsicht zwischen einer Änderung und deinen Dateien willst, ist das hier genau das.

mp3tag-closer = Zeig ihm den Ordner, um den du einen Bogen machst
    .body = Frei und quelloffen, kein Konto, und es läuft aus einem Ordner, wenn du nichts installieren willst. Die [Bibliotheksseite davon](/best-music-player) steht separat, und wenn du von einem Windows-Setup kommst, gibt es auch einen [MusicBee-](/musicbee-alternative) und einen [foobar2000-Vergleich](/foobar2000-alternative).

## Die Visualisierung

viz-breadcrumb = Musik-Visualisierung
viz-title = Eine Musik-Visualisierung, die im Player eingebaut ist - rox
    .description = Spektrum-, Wellenform- und VU-Panels, Milkdrop-Presets in einem Panel oder hinter der ganzen App, und WGSL-Shader, angetrieben von benannten Signalen, die du aus dem laufenden Audiomaterial ziehst und schickst, wohin du willst.
    .image-alt = Das rox-Logo über dem englischen Satz: a visualizer that lives in the player. Darunter ein Milkdrop-Preset, das bernsteinfarbene Ringe um eine leuchtende Horizontlinie zeichnet

viz-h1 = Eine Visualisierung, die im Player wohnt
    .lede = Die meisten Player geben dir einen Spektrumanalysator und hören da auf. rox hat diese Panels, eine Milkdrop-Engine für zwanzig Jahre Presets, und darunter eine Modulationsschicht: benannte Signale aus dem Audiomaterial, geleitet in Shader-Eingänge, die du selbst schreibst, gespeichert in derselben Datei, in der auch der Rest deines Themes lebt.

viz-panels = Zuerst die gewöhnlichen Panels
    .p1 = Ein Spektrum-Panel mit Balken-, Block- oder Linienstil, Verläufen, Spitzenkappen mit eigener Schwerkraft, Frequenzbeschriftungen und geteilter Zonierung, die ober- und unterhalb einer gewählten Frequenz mit unterschiedlichen Fenstergrößen analysiert, damit jedes Ende des Bereichs Reaktionsfreude gegen Auflösung zu eigenen Bedingungen tauscht. Ein Wellenformstreifen, der den ganzen Titel zeichnet, pro Kanal, und dorthin springt, wo du klickst. Ein VU-Meter. Ein Cover-Regal, das Cover in echtem 3D dreht. Nichts davon braucht eine Zeile Code, und es ist das, was die meisten Leute benutzen werden.
    .p2 = Pausieren friert die Balken dort ein, wo sie waren, statt sie auf den Boden fallen zu lassen. Das klingt nach Kleinigkeit, bis du dir genau den Moment ansehen willst, in dem du pausiert hast.

viz-milkdrop = Milkdrop, in einem Panel und hinter allem
    .p1 = Ein Milkdrop-Panel rendert Presets über libprojectM in einem eigenen Thread und zeichnet das Ergebnis durch dieselbe Shader-Kette wie alles andere. Es dockt, tabt und löst sich also wie jedes andere Panel, und ein Flächen-Shader legt sich genauso darüber. rox bringt achtzehn eigene Presets mit. Leg ein Preset-Paket in den Ordner, der auf der Presets-Seite steht, Cream of the Crop oder das originale MilkDrop-Set, und drück auf Neu einlesen. Texturen, die im Paket mitkommen, werden von allein gefunden.
    .p2 = Preset wählen öffnet einen Browser in einem eigenen Fenster: ein Ordnerbaum oder ein Raster aus Vorschaubildern, ein Filter, ein Favoriten-Schalter und Tastaturnavigation. Ein Klick auf ein Preset lädt es sofort hinter dem Fenster, du siehst also das echte Rendering und keine Vorschau. Rotation legt fest, was Weiter, Zurück und der Zeitwechsel durchlaufen, und Sperren hält ein Preset über Titelwechsel hinweg fest.
    .p3 = Dieselbe Engine läuft als Hintergrund hinter jedem Fenster, über das unscharfe Cover gelegt, in einer Stärke, die du wählst. Ein Preset kann seine eigenen Farben behalten, sich für das helle Theme umkehren, in der Palette malen oder die Farbe des laufenden Covers annehmen und dabei seine Details behalten, und eine Album-Tönung schiebt die Farbtöne Richtung Cover. Eine gestoppte Warteschlange blendet es aus, und der Render-Thread hält an, ein untätiges Visual kostet also nichts.

viz-shaders = Shader, auf jeder Fläche, die rox hat
    .p1 = Ein rox-Shader ist eine WGSL-Fragmentstufe. Er kann über der Fläche eines einzelnen Panels laufen, als eigenes Shader-Panel, als Overlay über dem ganzen Fenster, als Hintergrund über dem Cover und unter allen Panels, oder als Element auf einer Leinwand. Overlay und Hintergrund haben je einen Schalter, der sie auf jedes offene rox-Fenster ausdehnt. Dieselbe Sprache, derselbe Uniform-Block, dieselbe Signalführung überall.
    .p2 = Jeder Shader bekommt die Uhr, die Auflösung, den Zeiger und acht Meta-Fließkommawerte, die den Moment beschreiben: Lautstärke, wo der Abspielkopf im Titel steht, ob überhaupt Audio läuft, die Länge des Titels, und wie dunkel die aktuelle Palette rendert, damit ein Shader sich für hell und dunkel passend anziehen kann, statt nur auf dem Theme zu funktionieren, für das er geschrieben wurde.
    .p3 = Ein Panel-Shader kann außerdem lesen, was das Panel tatsächlich gezeichnet hat. Eine Maskenbindung reicht ihm die eigene Zeichnung des Panels, auf Transparenz abgespielt, und Panels veröffentlichen die Form ihres Inhalts, ein Schatten oder ein Leuchten folgt also einem Cover im Letterbox-Format statt den leeren Balken links und rechts davon.
    .p4 = Über eine Stufe hinaus teilt ein `// @pass`-Kommentar den Text in eine Kette von bis zu acht, von denen jede die vorherigen Durchläufe namentlich lesen kann. Genau das braucht eine Blur-Pyramide oder ein zweistufiges Bloom. Eine `// @asset`-Zeile benennt ein Bild zum Abtasten, und `// @asset art: @cover` bindet das Cover des laufenden Titels und bindet neu, wenn der Titel wechselt. Zehn Beispiele liegen der App bei, jedes davon führt einen anderen Teil dieses Vertrags vor statt zehn Varianten eines Plasmas.
    .p5 = Zeig das Panel auf eine Datei auf der Platte, und rox beobachtet sie. Speichere in deinem Editor, und das Fenster hat es. Ein Speichern, das nicht übersetzt, lässt die letzte funktionierende Fassung auf dem Bildschirm und schreibt den Fehler ins Panel, denn das Bild zu verlieren ist eine schlechte Art herauszufinden, dass du ein Semikolon vertippt hast.

viz-signals = Signale sind der Teil, der anders ist
    .p1 = Ein Shader mit einer Uhr darin ist ein Bildschirmschoner. Zur Visualisierung wird er durch das, womit du ihn fütterst, und in rox ist das ein Pool benannter Signale, den sich die ganze App teilt. Du baust sie in einem eigenen Fenster unter Anwendung, neben dem Equalizer, und es bringt ein Spektrum und einen Transport mit, aus demselben Grund wie der Equalizer: du wählst ein Band mit Auge und Ohr an dem aus, was du tatsächlich abspielst.
    .p2 = Sieben Arten von Quelle. Ein **Band** ist die Energie zwischen zwei Frequenzen, das Signal, auf dem eine Welle reitet. **Pegel** ist die ganze Mischung. Ein **Onset** pulst, wenn ein Band über seinen eigenen jüngsten Durchschnitt springt, das Signal, auf dem ein Schlag reitet. Ein **Beat** pulst auf jedem Beat in einem Band und findet sie auch dann noch, wenn die Musik dicht und laut ist. Ein **Auslöser** pulst, wenn ein Band eine Linie überschreitet, die du gezogen hast, für Material, bei dem der gleitende Durchschnitt nie zum Abfallen kommt und ein Onset nach dem ersten Takt verstummt. Eine **Summe** zählt ein anderes Signal über die Zeit auf und läuft bei eins über, ein Shader kann sie also als Phase lesen, die vorrückt, solange die Musik laut ist, und stehenbleibt, wenn sie es nicht ist. Ein **neuer Titel** pulst, wenn ein anderer Titel beginnt.
    .p3 = Jedes trägt eine Ansprechglättung und ein Gate. Das Gate ist die Einstellung, die sich ihren Platz verdient: ein Band, das auf Raumgeräusch mitreitet, hält jeden daran hängenden Regler für immer ein wenig aus der Ruhelage, und eine Schwelle mit einer Kurve darüber liefert stattdessen zwischen den Schlägen Stille. Das Messwerk zeichnet den ungegateten Wert mit der Schwelle quer darüber, denn ein Balken, der unter seinem eigenen Gate verschwunden ist, wäre beim Setzen des Gates überhaupt keine Hilfe.
    .p4 = Eine Route hängt ein Signal an einen Parameter, mit einem Ausgangsbereich und einer Kurve: dieses Signal, dieses Ziel, von hier bis dort, so gebogen, wie du es wählst. Routen erreichen die sechzehn Plätze, die jeder Shader hat, und Position, Drehung, Größe und Deckkraft eines Leinwand-Elements. Ein Shader-Platz, auf den nichts geleitet ist, bekommt einen einfachen Regler, ein Look kann also zur Hälfte von der Musik gespielt und zur Hälfte von Hand gesetzt sein.

viz-canvas = Die Leinwand
    .p1 = Ein Leinwand-Panel ordnet Elemente in der Tiefe unter einer Kamera an: Raster, die gewöhnliche Panels enthalten, Bilder, Text, Shader und Gruppen davon, die sich gemeinsam bewegen und neigen. Bilder, Render-Ziele und einfache Shader bekommen echte Perspektive. Panels und Text bleiben flach zum Bildschirm und behalten trotzdem ihre Tiefenreihenfolge und Parallaxe. Eine Leinwand kann das ganze Fenster füllen.
    .p2 = Eine Route bewegt Position, Drehung, Größe oder Deckkraft eines Elements nach einem Signal oder nach einem Zeitzyklus, der auf der eigenen Uhr der Leinwand läuft. Ein Klick auf ein Element kann einen Befehl aus der Liste von rox ausführen, derselben, aus der ein Panel „Eigene Steuerung“ wählt. Text kann über ein Muster mit `%field%`-Platzhaltern zeigen, was gerade läuft, und ein Element kann mit dem Zustand des Players sein Aussehen ändern oder verschwinden, ausgewählt aus Listen. Ein Element kann auch verborgen bleiben, bis sich der Zeiger bewegt oder darüber steht.
    .p3 = Objekt exportieren speichert ein Element, oft eine Gruppe, als `.roxo`-Datei mit den Bildern, Shadern und Signalen, die es benutzt. So kann eine Uhr oder ein Abzeichen aus dem Look von jemand anderem auf deine Leinwand, ohne deinen eigenen zu ersetzen.

viz-renderers = Renderer
    .body = Ein Renderer ist ein Programm außerhalb von rox, das das Bild für ein Renderer-Panel, ein Render-Ziel auf einer Leinwand oder den Hintergrund des Fensters zeichnet. Das ist die Aufteilung, die Spout und Syphon in VJ-Software geläufig gemacht haben, ein Programm zeichnet und ein anderes zeigt, hier über gemeinsamen Speicher, den rox dem Renderer gibt. rox schickt ihm die Signale der Musik und die Wiedergabeposition und zeigt die Bilder, die es zurückschreibt. Es kann also zeichnen, was eine einzelne WGSL-Stufe nicht kann, etwa Video oder eine 3D-Szene, ohne dass sein Code in rox läuft. Es wird als `.roxr`-Paket installiert, über eine Karte eingeschaltet und läuft in einer Sandbox. [Wie Renderer installiert werden und laufen](/plugins#renderers).

viz-tap = Gemessen vor dem Lautstärkeregler
    .body = Der Abgriff, den die Visualisierung liest, sitzt vor der Ausgangslautstärke. Die Musik leiser zu drehen lässt sie nicht leiser aussehen, als sie ist, und ein bei einer Lautstärke abgestimmtes Signal stimmt auch bei jeder anderen. Equalizer und ReplayGain schlagen weiterhin durch, denn die laufen davor und gehören zu dem, was du hörst.

viz-critters = Critters, als Argument
    .body = Eine der mitgelieferten Arbeitsflächen ist der ganze Player als 1-Bit-Druck: ein geordneter Dither über jeder Fläche, Tonwerte, die mit dem Subbass zusammenbrechen, und eine Rauschwand hinter den Panels, die sich mit dem Song bewegt. Es sind fünf Signale und vier Shader in einer einzigen Datei, und nichts davon ist ein Sonderfall in der App.
    .caption = Lade ihn aus dem Willkommensfenster, öffne dann die Einstellungen und nimm ihn auseinander. [Der Rest davon](/#looks).

viz-trust = Den Shader eines Fremden ausführen
    .p1 = Shader reisen in den Dateien von Arbeitsflächen und Objekten mit, ein importierter Look kommt also mit dem Code von jemand anderem an.
    .p2 = Nichts läuft, bevor du es sagst. Der Quellcode jedes Shaders bekommt einen Fingerabdruck, und die Freigabeliste ist maschinenlokal und wird nur durch eine direkte Handlung geschrieben: du hast die Datei ausgewählt, du hast neu geladen, du hast eine Vorlage gewählt, du hast Freigeben gedrückt. Ein Look, der in einem Bündel ankam, sitzt bis dahin untätig da, mit einem Knopf darunter. Die Beispiele, die rox mitbringt, sind konstruktionsbedingt vertrauenswürdig, weil sie in die Binärdatei einkompiliert sind.
    .p3 = Eines anzuschalten öffnet ein Bestätigungsfenster, das auf eine Antwort wartet, statt herunterzuzählen, und dieses Fenster wird selbst nie geshadert. Was der Shader auch mit dem Rest des Bildschirms anstellt, der Weg hinaus bleibt lesbar.

viz-limits = Was nicht abgedeckt ist
    .aside = Der Weg von „ich will, dass der ganze Player auf den Kick blitzt“ bis dahin, dass er es tut, sind ein Band, ein Gate und eine Route, und keines der drei braucht einen neuen Build.

viz-limit-routes = Routen erreichen Shader-Plätze und Leinwand-Elemente. Die eigenen Einstellungen eines Panels, etwa der Frequenzbereich eines Spektrums, bleiben Regler, die du von Hand setzt. Ein Panel, das sich mit der Musik bewegt, ist also ein Panel auf einer Leinwand.
viz-limit-canvas = Auf einer Leinwand bleiben Panels und Text flach zum Bildschirm. Ein Shader, der den Bildschirm, ein Bild oder sein eigenes letztes Bild liest oder mehr als einen Durchlauf hat, bleibt ebenfalls flach.
viz-limit-avs = Milkdrop-Presets, nicht AVS. Für Winamps AVS gibt es keinen Importer. Und ein Preset ist eine Datei auf deiner Platte, welches geladen ist, bleibt also pro Rechner, statt in einer Arbeitsfläche mitzureisen.
viz-limit-midi = Keine MIDI- oder OSC-Steueroberfläche. Was sich bewegt, treiben das Audiomaterial, der Zeiger und die eigene Uhr einer Leinwand an.
viz-limit-battery = Ein Durchlauf über das ganze Fenster ist ein echter GPU-Durchlauf pro Bild, und ein Renderer-Hintergrund oder eine Leinwand mit einer Zeit-Route lässt das Fenster auch bei gestoppter Musik weiterzeichnen. Auf einem Laptop im Akkubetrieb ist das eine Entscheidung, die du triffst.

viz-closer = Probier es an deiner eigenen Sammlung
    .body = Nichts hier telefoniert nach Hause: die Analyse ist das Audiomaterial, das ohnehin durch den Player läuft. Mehr dazu, [was eine Arbeitsfläche mit sich trägt](/#exchange).

## NekoRoX

neko-title = NekoRoX, das foobar2000-Theme, nativ neu gebaut
    .description = NekoRoX war ein CaTRoX-Fork für foobar2000: eigene Panels, synchrone Songtexte, Discord-Präsenz, Last.fm-Werkzeuge. Es ist inzwischen archiviert, und rox ist der native Player, den sein Autor stattdessen gebaut hat.
    .image-alt = Das rox-Logo über dem englischen Satz: NekoRoX, the foobar2000 theme, and where it went. Darunter das Theme NekoRoX in foobar2000, mit einem Cover-Flow aus Albumcovern neben einer Titelliste mit Sternebewertungen

neko-h1 = NekoRoX, das foobar2000-Theme, und wohin es ging
    .lede = NekoRoX war ein foobar2000-Theme: ein Fork von CaTRoX mit einem Jahrzehnt aufgestapelter Panels, Plugins und Korrekturen. Ich habe es als [catlinman](https://github.com/catlinman) gepflegt, bis es nicht mehr pflegbar war. rox ist, was ich stattdessen gebaut habe, und sein Standard-Look ist dieses Layout, von Grund auf neu gebaut.

neko-shot-alt = Das foobar2000-Theme NekoRoX: ein dunkles Layout mit den Reitern INF, BIO, LYR, ART und LIB, links eine Cover-Wand, rechts nach Alben gruppierte Titel mit Sternebewertungen, und unten eine bernsteinfarbene Wellenform mit einem Spektrumanalysator.
neko-shot-caption = NekoRoX in foobar2000, unter Windows, im Jahr 2022.

neko-was = Was NekoRoX war
    .p1 = Ein fertig geschnürtes foobar2000-Setup, das du nach `%appdata%` entpackt hast, und der Player stand. Dunkel, dicht, Reiter für Info, Biografie, Songtext, Cover und Bibliothek, an einer Seite eine Cover-Wand, nach Alben gruppierte Titel mit Bewertungspunkten, und unten eine bernsteinfarbene Wellenform mit einem Spektrum darunter. Darunter lagen Columns UI, ein Haufen JScript-Panels, eine `.fcl`-Layoutdatei und ein Schriftartenordner, den du von Hand installieren musstest.
    .p2 = Angefangen hat es als [CaTRoX](/catrox), dem Theme von eXtremeHunter1972, später von TheQwertiest weitergeführt. NekoRoX kam mit Baum- und Filternavigation, Mini-Player-Modi, einem Panel für synchrone Songtexte, einem Cover-Flow, Discord-Präsenz und Last.fm-Werkzeugen dazu und hat unterwegs viel von TheQwertiests Arbeit zurückgeführt. Keines der darunterliegenden Skripte war von mir, und die README hat das immer gesagt.

neko-where = Wo du es findest
    .body = Das Repository steht weiterhin unter [github.com/catlinman/foobar2000](https://github.com/catlinman/foobar2000), und die Dateien funktionieren noch. Es wird nicht gepflegt, es läuft nur unter Windows, und mehrere Komponenten, von denen es abhängt, sind veraltet oder von ihren ursprünglichen Servern verschwunden. Wenn du es benutzen willst, benutz es. Nur repariert es niemand mehr.

neko-alpha = AlphaRoX, das helle
    .body = Dasselbe Theme mit umgedrehter Palette, unter diesem Konto als [AlphaRoX](https://github.com/zealsprince/foobar2000) veröffentlicht. Es ist ein Fork von NekoRoX, das ein Fork von CaTRoX ist, was ziemlich genau zeigt, was daran falsch war, einen Look auf diese Art zu verteilen. Derselbe Stand wie NekoRoX heute: online, funktionierend, ungepflegt.
    .alt = Das foobar2000-Theme AlphaRoX: das helle Gegenstück zu NekoRoX, mit weißem Hintergrund, einer Cover-Wand links, nach Alben gruppierten Titeln mit Sternebewertungen, und einer blauen Wellenform mit Spektrumanalysator am unteren Rand.

neko-stopped = Warum es aufgehört hat
    .p1 = Ich bin ganz zu Linux gewechselt, was hieß, dass das ganze Konstrukt durch Wine ging. Es lief. Es hat auch Internet Explorer in Panels gerendert, und ein Stapel, den aufeinandergestapelte Behelfslösungen zusammenhalten, hat mit einer Übersetzungsschicht keine Freude. Jedes foobar2000-Update und jedes Wine-Update war ein Münzwurf über ein Jahrzehnt Konfiguration.
    .p2 = Das tiefere Problem war das Format. Eine NekoRoX-Installation ist keine Datei, sie ist eine Komponentenliste, eine Installationsreihenfolge und ein Satz Pfade, die sich nur auf der Maschine wieder zusammensetzen, auf der sie gebaut wurden. Deshalb stand in der README, man solle vier Verzeichnisse an zwei verschiedene Orte kopieren. Einen Look zu teilen sollte keine Seite Anleitung brauchen.

# $others ist die Anzahl minus der Standard-Arbeitsfläche und CaTRoX, die
# beide schon im Satz stehen.
neko-rox = Was rox daraus macht
    .body = rox ist ein nativer Player in Rust, unter Linux, macOS und Windows, ohne foobar2000 und ohne Wine darunter. Seine Standard-Arbeitsfläche ist das NekoRoX-Layout, aus nativen Panels neu gebaut, deshalb sehen die beiden Screenshots verwandt aus. Es gibt auch eine [CaTRoX-Arbeitsfläche](/catrox) dazu, und { $others } weitere.

neko-default-alt = Die Standard-Arbeitsfläche von rox, eine native Rekonstruktion des NekoRoX-Layouts: ein Cover-Raster neben einer Playlist mit Sternebewertungen, eine bernsteinfarbene Wellenform als Fortschrittsleiste am unteren Rand, und Reiter für Biografie, Songtext und Metadaten.

neko-carried = Die Funktionsliste, Zeile für Zeile
    .after = Das, was NekoRoX nicht konnte, ist mir am wichtigsten. In rox ist ein ganzes Erscheinungsbild eine einzelne Datei mit Layout, Palette und Aussehen zusammen, du gibst also jemandem eine Arbeitsfläche weiter und damit dein ganzes Setup. Keine Komponentenliste, keine Installationsreihenfolge, kein Schriftartenverzeichnis.

neko-had-nav = Baum- und filterbasierte Navigation
    .now = Ordnerbaum-Panel, dazu ein kaskadierendes Filter-Panel über Künstler, Album, Genre und Jahr.
neko-had-mini = Mini- und Mikro-Player-Modi
    .now = Ein Mini-Layout pro Arbeitsfläche, aus dem Transport heraus umschaltbar, mit eigener Fenstergröße.
neko-had-ontop = Immer im Vordergrund
    .now = Ein Anheften-Knopf in den Fenstersteuerungen hält das Fenster über den anderen, und Mini-Player im Vordergrund heftet es an, sobald das Mini-Layout aktiv ist. Unter Wayland braucht das KWin und eine Installation außerhalb von Flatpak.
neko-had-ratings = Bewertungs- und Wiedergabezähler-Ansichten
    .now = Bewertungen mit fünf Sternen oder zehn Punkten, in POPM und FMPS geschrieben, und eine sortierbare Spalte für Wiedergaben.
neko-had-youtube = YouTube-Audiosuche und -wiedergabe
    .now = Nichts. rox spielt Dateien von deiner Platte.
neko-had-covers = Cover-Betrachter und Cover-Flow
    .now = Ein Cover-Panel und ein Album-Karussell, das seine Nachbarn zu den Rändern hin verkleinert und abdunkelt.
neko-had-lyrics = Echtzeit-synchrone Songtexte
    .now = LRC-Dateien, auf dem Abspielkopf hervorgehoben, Wort für Wort, wenn die Datei Wortzeiten hat, Klick auf eine Zeile springt dorthin, geholt von lrclib.
neko-had-viz = Visualisierung und Amplituden-Fortschrittsleiste
    .now = Eine Wellenform über den ganzen Titel, an der du ziehen kannst, ein FFT-Spektrum, ein VU-Meter, und Milkdrop-Presets über projectM.
neko-had-discord = Discord Rich Presence
    .now = Laufender Titel, Wiedergabestatus und verstrichene Zeit über Discord-IPC.
neko-had-bio = Biografie-Abruf in Echtzeit
    .now = Künstlerbiografie mit Fanart, Tags, Hörerzahlen und ähnlichen Künstlern.
neko-had-lastfm = Last.fm-Anbindung
    .now = Scrobbling, laufender Titel, Herzen als Loves gespiegelt, und ein Import der geliebten Titel.

neko-closer = Nimm stattdessen rox
    .body = Frei, quelloffen, eine Binärdatei pro Plattform. Die [Startseite](/#looks) zeigt die { workspace-count } mitgelieferten Looks, und der [foobar2000-Vergleich](/foobar2000-alternative) deckt ab, wo foobar2000 weiter vorne liegt.

## ReplayGain

rg-title = ReplayGain erklärt, und was es kostet, es anzuschalten
    .description = Was ReplayGain wirklich tut, Titel-Gain gegen Album-Gain, warum der Spitzenwert zählt, wie man mit Dateien umgeht, die nie jemand gemessen hat, und warum ReplayGain und bitgenaue Wiedergabe einander ausschließen.

rg-h1 = ReplayGain, und was es dich kostet
    .lede = Warum ein Album doppelt so laut ist wie das nächste, was die Lösung wirklich mit deinem Audiomaterial macht, und warum du es und bitgenaue Wiedergabe nicht gleichzeitig haben kannst.

rg-problem = Das Problem, das es löst
    .p1 = Platten werden nicht auf eine gemeinsame Lautheit gemastert. Eine CD von 1985 und ein Remaster desselben Albums von 2005 können sich um zehn Dezibel oder mehr unterscheiden, und das ist der Unterschied zwischen angenehm und zum Lautstärkeregler greifen. Wirf eine Sammlung über vier Jahrzehnte in den Zufallsmodus, und du stellst bei jedem dritten Titel die Lautstärke nach.
    .p2 = ReplayGain behebt das, ohne dein Audiomaterial anzufassen. Ein Analysedurchlauf misst, wie weit ein Titel von einer Referenzlautheit entfernt liegt, und schreibt diese Zahl in Dezibel in die Tags der Datei. Bei der Wiedergabe liest der Player die Zahl und wendet sie an. Nichts wird neu kodiert und nichts wird zerstört, denn die Korrektur lebt in einem Tag und das Audiomaterial darunter ist das, das du hattest.

rg-modes = Titel-Gain und Album-Gain
    .p1 = Jede gemessene Datei trägt zwei Zahlen, und zwischen ihnen zu wählen ist die eine Einstellung, die wirklich verändert, wie sich Hören anfühlt.
    .track = **Titel-Gain** pegelt jeden Titel für sich. Jedes Stück kommt mit derselben Lautheit an, und genau das willst du im Zufallsmodus. Es ebnet auch Alben ein, die absichtlich mit Dynamik gebaut wurden: das leise Zwischenspiel vor dem lauten Schlussstück wird auf dessen Höhe gezogen, und der Effekt, den die Produktion wollte, ist weg.
    .album = **Album-Gain** wendet eine Zahl auf jeden Titel der Platte an, berechnet aus dem Album als Ganzem. Die relativen Unterschiede innerhalb des Albums überleben genau so, wie sie gemastert wurden, und das Album als Einheit liegt auf Höhe anderer Alben. Das ist die richtige Vorgabe, wenn du Platten von vorne bis hinten hörst.
    .setting = rox nimmt das als Einstellung und wendet die gewählte Zahl beim Öffnen pro Titel an, es bleibt also deine Entscheidung und nichts, was in die Dateien eingebrannt wird.

rg-peak = Der Spitzenwert, und warum eine Anhebung übersteuern kann
    .p1 = Neben dem Gain hält ein Messdurchlauf das lauteste Sample im Titel fest. Diese Zahl zählt, weil ReplayGain-Korrekturen in beide Richtungen gehen: eine leise Aufnahme bekommt einen positiven Gain, und Samples, die ohnehin fast Vollausschlag erreichen, mit ihm zu multiplizieren schiebt sie darüber hinaus. Jenseits von Vollausschlag ist kein Platz mehr, die Wellenform wird also flach und du hörst Verzerrung, die nicht in der Datei war.
    .p2 = Der Spitzenwert verhindert das. rox begrenzt eine Anhebung anhand des Spitzenwerts, den das Tag meldet, ein leiser Titel wird also nur so weit angehoben, wie es ohne Übersteuern geht. Das Ergebnis ist, dass manche leisen Titel etwas unter der Ziellautheit landen, und das ist der richtige Tausch und der Grund, aus dem Spitzenwerte überhaupt gespeichert werden.

rg-unmeasured = Die Dateien, die nie jemand gemessen hat
    .p1 = ReplayGain funktioniert nur bei Dateien, die die Tags tragen, und in einer über zwanzig Jahre gewachsenen Sammlung wird ein großer Teil das nicht tun. Historisch hieß das, einen separaten Tagger über alles laufen zu lassen, bevor dein Player zu etwas zu gebrauchen war.
    .p2 = rox liest die Tags, wo es sie gibt, unter den Standardnamen in jedem Format, das es indiziert: TXXX-Frames in ID3v2, Vorbis-Kommentare in FLAC, Freiform-Atome in MP4, APEv2-Tags in WavPack, Monkey's Audio und Musepack, und die R128-Gain-Tags, die Opus trägt, beim Einlesen auf die ReplayGain-Referenz umgerechnet. Für alles andere misst es die Dateien selbst mit einem EBU-R128-Lautheitsdurchlauf und legt das Ergebnis in der Bibliothek ab, als gemessen markiert, damit ein späteres erneutes Einlesen rox' eigene Zahlen von dem unterscheiden kann, was ein Tagger geschrieben hat. Wenn die Zahlen lieber in den Dateien stehen sollen, schreibt eine Einstellung sie über denselben geprüften Schreibweg zurück, den auch der Tag-Editor benutzt.
    .p3 = Dieser Durchlauf kann sich selbst starten. Bei eingeschaltetem automatischem Messen werden Dateien gemessen, sobald sich die Ordnerüberwachung nach einem Import beruhigt hat, und ein Titel, der in ein bereits gemessenes Album fällt, schickt die ganze Platte zurück zur Neumessung, denn Album-Gain ist eine Zahl über die Platte und nicht über die Datei.

rg-skip = Der Teil, den die meisten Seiten überspringen
    .p1 = ReplayGain multipliziert deine Samples mit einer Zahl. Das ist Verarbeitung. Es ist nicht verlustfrei, es ist keine Durchleitung, und jeder Player, der ReplayGain und bitgenaue Ausgabe gleichzeitig behauptet, beschreibt etwas, das es nicht geben kann.
    .p2 = Das zählt, wenn du einen sorgfältig ausgewählten DAC besitzt. Bitgenau heißt, dass die Samples, die den Wandler erreichen, die Samples in der Datei sind, unverändert. Alles, was sie skaliert, eine Lautstärke unter 100 %, ein Equalizer, ReplayGain, macht das zunichte. Es gibt keine Version von Lautheitsangleichung, die die Bits in Ruhe lässt, denn die Lautheit zu ändern heißt, die Bits zu ändern.
    .choice = Welches von beiden du willst, ist eine echte Wahl und keine Fangfrage. Bitgenau zählt beim kritischen Hören eines Albums auf guter Hardware. ReplayGain zählt in jeder anderen Stunde, wenn die Sammlung im Zufallsmodus läuft und du den Regler lieber nicht anfassen würdest. Die meisten Leute sollten ReplayGain laufen lassen und sich keine Gedanken machen. Worauf es ankommt, ist zu wissen, welches von beiden gerade an ist.

rg-bitperfect = Was bitgenau in rox heißt
    .body = Drei Bedingungen, aufgezählt statt ausgeschmückt: die Verarbeitungskette leer oder abgeschaltet, Lautstärke auf 100 %, und das Gerät läuft mit der eigenen Abtastrate der Quelldatei. Erfülle alle drei, und der Wandler bekommt bitidentische Samples. Verfehle eine davon, und er bekommt sie nicht, und rox sagt das, statt ein Gütesiegel zu zeigen. ReplayGain an heißt Verarbeitung an, und es wird als Verarbeitung an angezeigt.

rg-exclusive = Exklusive Ausgabe, getrennt betrachtet
    .p1 = Bitgenau braucht außerdem das Betriebssystem aus dem Weg, und genau dafür gibt es einen exklusiven Ausgabemodus. rox nimmt das Gerät direkt: den ALSA-Namen `hw:` unter Linux, ohne dmix, ohne plug und ohne Soundserver im Weg; WASAPI exclusive unter Windows; Hog-Modus über CoreAudio unter macOS. Es folgt der Abtastrate der Quelle, wo das Gerät es zulässt, und meldet, worauf die Hardware sich wirklich eingelassen hat, statt was verlangt wurde.
    .p2 = Der Tausch ist das, was exklusiv überall heißt: solange rox das Gerät hält, spielt nichts anderes auf der Maschine darüber. Lässt sich das Gerät nicht übernehmen, fällt rox mit sichtbarem Zustand auf den geteilten Modus zurück, statt still zu werden und dich rätseln zu lassen.

rg-limits = Was nicht abgedeckt ist
    .aside = Die Liste der Player, die dir sagen, welches von bitgenau und ReplayGain gerade gilt, und die Dateien messen, zu denen deine Tagger nie gekommen sind, ist kurz. Wenn du diese Art Ehrlichkeit von dem Ding zwischen deiner Sammlung und deinem DAC willst, steht rox darauf.

rg-limit-itunes = iTunes' `iTunNORM` ist außen vor. Nichts sonst schreibt es, und seine Werte pro Kanal sind kein Dezibel-Gain.
rg-limit-rate-switch = Der Abtastrate der Quelle im exklusiven Modus zu folgen kostet eine hörbare Lücke zwischen zwei Titeln unterschiedlicher Abtastrate, weil der Stream neu geöffnet wird. Lückenlos innerhalb einer Rate ist davon nicht betroffen.

rg-closer = Zeig ihm deine Sammlung
    .body = Der Messdurchlauf läuft im Hintergrund über alles, dem ein Gain fehlt, und läuft auch mit geschlossenem Einstellungsfenster weiter. Mehr dazu, [was sonst noch bei großen Sammlungen zählt](/best-music-player).

## Control

ctl-title = rox von außen steuern: der Socket, MCP und Icecast
    .description = Die Maschinenschnittstelle von rox: ein lokaler JSON-RPC-Socket mit gepushten Ereignissen, eine mitgelieferte CLI, ein MCP-Proxy für KI-Tooling und ein Icecast-Stream nach draußen. Was jedes Teil tut und was sie zusammen ergeben.

ctl-h1 = Ein Player, auf dem du bauen kannst
    .lede = rox hat, wofür andere Player einen Webserver einbauen: einen lokalen JSON-RPC-Socket, Ereignisse, die gepusht werden, sobald sich etwas bewegt, einen MCP-Proxy und einen Icecast-Stream nach draußen.

ctl-refused = Der Server, der rox nicht sein will
    .p1 = Der übliche Weg, wie ein Desktop-Player sich öffnet, ist ein eingebauter Webserver. Das kauft Fernsteuerung und kostet alles andere: einen Port auf deiner Maschine, eine Auth-Geschichte, eine Web-UI, die den eigenen Look des Players aufgibt, und eine Angriffsfläche, die bei einem Musikplayer nichts verloren hat. Jeder Nutzer zahlt dafür, damit die wenigen, die ihren Player skripten, es können.
    .p2 = rox behält die Fähigkeit und verweigert die Lieferung. Seine Maschinenschnittstelle ist ein lokaler Socket, ein Unix Domain Socket unter Linux und macOS und eine Named Pipe unter Windows, gebunden an den Datenordner, damit zwei portable Instanzen sich nie in die Quere kommen. Auth sind Dateisystemrechte: Alles, was deine Musik lesen könnte, darf schon, was der Socket erlaubt. Nichts lauscht auf einem Port, und kein HTTP-Server steckt in der Binärdatei.

ctl-socket = Ein Socket, der ganze Player
    .p1 = Das Protokoll ist JSON-RPC 2.0, ein Objekt pro Zeile, eröffnet mit einem Versions-Handshake. `transport.*` bedient das Deck: Umschalten, Spulen, Lautstärke, die A-B-Schleife. `queue.*` bearbeitet die Reihenfolge über stabile Eintrags-IDs, die Zeile, die du verschoben hast, ist also noch die Zeile, die du meintest. `library.*` sucht, liefert die vollen Tags des laufenden Titels und reicht Coverbilder heraus. `library.rescan` und `tasks.*` starten, beobachten und stoppen das erneute Einlesen und die Analysedurchläufe, und die Antwort auf den Start trägt die Titelzahl und die Zeitschätzung, die dir das Fenster gezeigt hätte. Jede Methode liest und bedient denselben Player und dieselbe Bibliothek wie die Panels, der Socket kann also nie etwas sagen, was die UI nicht sagen würde.
    .files = `library.add_folder` und `library.remove_folder` bearbeiten die Ordner, aus denen die Bibliothek liest. `settings.*` liest und setzt, was die Schalter im Einstellungsfenster setzen, und überlässt Konten, die Ordner und Programme, die rox benutzt, das Audiogerät und jede Freigabe dem Fenster. `workspace.import`, `plugins.install` und `renderers.install` tun, was ein Doppelklick auf die Datei tut, und `workspace.export`, `objects.export` und die beiden `pack`-Verben schreiben, was Exportieren und Packen im Fenster schreiben würden. `plugins.browse`, `plugins.search` und `plugins.action` erreichen die Quelle eines Plugins so, wie sein Panel es tut. Keins davon wendet einen Look an, gibt einen Shader frei oder schaltet ein Plugin ein.
    .p2 = Vorbilder sind das JSON-IPC von mpv und das Protokoll von mpd, und die Kosten sind auch ihre: Ein Verbraucher braucht einen Socket-Client, wo ein Server curl angeboten hätte. `rox ctl` deckt den Shell-Fall aus der eigenen Programmdatei des Players ab. Es ist ein Entwicklerwerkzeug und bleibt aus, bis du unter Einstellungen > Anwendung rox ctl aktivieren einschaltest. Danach ist es ein Aufruf pro Start, mit `--json`, wenn ein Skript liest, sodass `rox ctl next` und `rox ctl search miles davis` funktionieren, bevor du auch nur eine Zeile geschrieben hast.

ctl-events = Push, damit du nie pollst
    .p1 = Ein Frontend, das nicht abonnieren kann, wird pollen, also stecken Ereignisse seit Version eins im Vertrag. Ruf `subscribe` auf, und der Socket pusht Frames, sobald sich etwas bewegt: `event.track` beim Titelwechsel, `event.playback`, wenn sich Wiedergabezustand, Lautstärke oder Stummschaltung ändern, `event.queue`, wenn die Reihenfolge es tut.
    .p2 = Ein Konsument, der nicht hinterherkommt, wird getrennt statt abgewartet, ein hängender Leser kann sich also nie in die Wiedergabe zurückstauen. `rox ctl watch` druckt den Strom, wie er ankommt, und das ist eine Titelanzeige für die Statusleiste, gelöst in einer Shell-Schleife.

ctl-mcp = MCP, das kein anderer Player hat
    .p1 = Neben der App sitzt `rox-mcp`, eine schlanke Binärdatei, die auf der einen Seite [MCP](@mcp-spec) über stdio spricht und auf der anderen den Socket. Richte Claude oder einen beliebigen MCP-Client darauf, und der Player wird zu Werkzeugen: was läuft, die Bibliothek durchsuchen, die Warteschlange lesen, den Transport bedienen, ein erneutes Einlesen oder einen Analysedurchlauf starten. „Leg was Ruhiges aus den 70ern in die Warteschlange“ hört auf, ein Feature zu sein, das rox erst bekommen müsste, und wird ein Satz, auf den dein Assistent reagieren kann.
    .p2 = Jedes Werkzeug leitet an eine Socket-Methode weiter, die MCP-Oberfläche ist also per Konstruktion eine Teilmenge dessen, was der Socket bedient, und kann ihm nicht davonlaufen. Und es ist doppelt Opt-in: Ein Schalter für KI-Funktionen, standardmäßig aus, gibt eine MCP-Einstellungsseite mit eigenem Schalter frei, und jeder Werkzeugaufruf prüft die Schalter in der laufenden App neu, bevor er antwortet. Aus heißt klare Absage, kein Hänger.

ctl-broadcast = Die Audio-Hälfte
    .p1 = Steuerung ist die eine Hälfte eines Frontends; die andere ist, etwas zu hören. rox verbindet sich als Quell-Client nach draußen zu einem [Icecast](@icecast)-Server und schiebt den verarbeiteten Stream, kodiert als MP3, an den Mount, den du nennst. Der Abgriff kommt nach der Verarbeitungskette, der Broadcast ist also genau das, was die Lautsprecher bekommen, Equalizer inklusive.
    .p2 = Die Richtung ist der Punkt. rox verbindet sich nach draußen, es serviert nie: der Mount, die Hörer und die Seite zum Netz hin gehören alle zu Icecast. Ein unerreichbarer Server lässt Chunks fallen, statt die lokale Wiedergabe anzurühren, und die Senke verbindet sich nach eigenem Takt neu, solange die Konfiguration da ist.

ctl-build = Was das aufmacht
    .p1 = Jedes Teil ist für sich nützlich. Ein Medientasten-Daemon oder ein Statusleisten-Widget ist der Socket und ein paar Zeilen. Ein Hardware-Controller, ein Stream Deck oder ein Drehknopf an einem Mikrocontroller, ist `transport.*` von allem aus, was einen Socket erreicht. Kiosk-Dienst für einen Hörraum sind die Warteschlangen-Methoden und `event.track` an einer Anzeige.
    .p2 = Setz sie zusammen, und rox ist das Backend eines persönlichen Streaming-Aufbaus: Transport und Warteschlange über den Socket, Audio eingebettet vom Icecast-Mount, und ein Frontend in was auch immer du magst, während deine Bibliothek auf der Maschine spielt, auf der sie liegt.

ctl-honest = Wo die Grenze liegt
    .body = Der Socket bleibt lokal; das ist das Sicherheitsmodell. Fernzugriff fügst du zu deinen eigenen Bedingungen hinzu, ein SSH-Forward oder ein Reverse-Proxy vor Icecast. Zwei Dinge noch zum Einplanen: Ein pausiertes rox lässt den Stream verhungern, bis die Wiedergabe weiterläuft, und Icecast ist eine eigene Installation, der Preis dafür, dass rox keinen Server mitbringt.

ctl-closer = Bring einen Socket-Client mit
    .body = Der Socket ist überall an, wo rox läuft, `rox-mcp` liegt neben der App, und die MCP-Seite in den Einstellungen hat die Konfigurationszeile für deinen Client. `rox ctl` steckt ebenfalls in der App, hinter einem eigenen Schalter unter Einstellungen > Anwendung.

## Plugins

plg-title = Plugins für rox: jede Musikquelle in deinen Player holen
    .description = rox-Plugins bringen Musikquellen von außen in den Player, und Renderer zeichnen Bilder darin. Wie beides installiert wird, was die Sandbox zurückhält, was du freigibst, und wie du dein eigenes schreibst.
    .image-alt = Das rox-Logo über dem englischen Satz: bring the rest of your music in. Darunter der Player rox im Plugin für das Internet Archive, mit einer Reihe der meistgeladenen Veröffentlichungen
plg-breadcrumb = Plugins
plg-h1 = Hol dir den Rest deiner Musik dazu
    .lede = Ein Plugin bringt eine Musikquelle von außen in rox. rox durchsucht diese Quelle, sucht in ihr, spielt sie lückenlos ab und behält, was du ihm sagst, in denselben Panels und derselben Warteschlange wie die Dateien auf deiner Platte.

plg-what = Was ein Plugin ist
    .p1 = Ein Plugin ist ein Manifest und ein Programm, gepackt in eine einzige `.roxp`-Datei. Das Programm kann ein Skript mit seinem Interpreter sein, etwa Python 3 oder Node, oder eine native Binärdatei, und es spricht mit rox über seine Standardein- und -ausgabe. rox startet es, sobald es zum ersten Mal gebraucht wird, und startet es neu, wenn es abstürzt. Fünf Abstürze in zehn Minuten stoppen es, bis du es aus- und wieder einschaltest.
    .p2 = Was ein Plugin kann, ist eine kurze Liste: einen Katalog auflisten und durchsuchen, Sammlungen in deine Bibliothek synchronisieren, Audio ausliefern, ein Radio betreiben, auf eigene Webseiten verlinken, Einträge in die Menüs seiner Titel bringen und vorgefertigte Panels unter seinem Namen hinzufügen. Es kann auch Songtexte, Tag-Suche und Künstlerinfos für jeden Titel deiner Bibliothek liefern, mit oder ohne eigene Quelle. Es kann keinen Code im Fenster von rox ausführen, das Aussehen von rox ändern oder in andere Panels hineinreichen. Bilder zu zeichnen ist die Aufgabe eines Renderers, weiter unten auf dieser Seite.

plg-install = Eins installieren
    .p1 = Schalte Plugins aktivieren oben in Einstellungen > Plugins ein, drück auf Installieren und wähl die `.roxp` des Plugins. Die Datei aus dem Dateimanager zu öffnen oder sie auf das Fenster von rox zu ziehen tut dasselbe. Das Plugin steht ausgeschaltet auf der Plugins-Seite, und das Installieren führt nichts aus.
    .p2 = Um ein Plugin zu aktualisieren, installier seine neue `.roxp`. Sie ersetzt die alte, und das Plugin schaltet sich aus, bis du es wieder einschaltest. Die Karte zeigt dann, was sich geändert hat. Deinstallieren, der Mülleimer in seiner Zeile, verschiebt das Paket in den Papierkorb des Systems und löscht die Titel, synchronisierten Sammlungen und Einstellungen des Plugins. Was das Plugin in seinem eigenen Datenordner gespeichert hat, bleibt.
    .p3 = Ein Plugin kann auch ein einfacher Ordner im Plugins-Ordner sein, den Ordner zeigen öffnet. Das ist der Weg zum Schreiben: rox lädt einen Ordner so, wie es ein Paket lädt, und der Pack-Knopf macht daraus eins, wenn es zum Weitergeben bereit ist.

plg-browse = Eine Quelle durchsuchen
    .p1 = Jedes laufende Plugin bekommt einen Eintrag unter Panel hinzufügen > Plugins, der ein Externe-Quellen-Panel auf seiner Quelle öffnet. Das Panel listet die Ordner, Playlists und Alben des Plugins auf, sucht, zeigt Cover und lädt beim Scrollen nach. Die Startseite eines Dienstes steht auf der obersten Ebene des Panels, also ohne einen Klick schon da.
    .p2 = Was das Panel sonst noch zeigt, hängt vom Plugin ab. Chips über einer Liste wechseln zwischen den Ansichten des Plugins, etwa Suche auf Alben eingeschränkt. Regale aus Covern scrollen seitwärts, und eine Seite aus nichts als Covern wird zu einem Raster. Spalten, die der Dienst kennt und deine Tags nicht, etwa eine Downloadzahl, sortieren sich mit einem Klick auf die Überschrift. Während einer der Titel des Plugins läuft, zeigt die oberste Ebene ihn zusammen mit dem, was als Nächstes kommt.
    .shot = Das Beispiel-Plugin für das Internet Archive in einem Panel Externe Quellen: oben ein Hinweis, Zeilen zum Durchsuchen, ein Regal mit Release-Covern und Spalten für Downloads und Jahr.
    .caption = Das [Internet-Archive-Beispiel](@plugin-archive), beim Durchsuchen von Creative-Commons-Veröffentlichungen aus der Netlabels-Sammlung des Archivs. Es liegt im Repository von rox, bereit zum Kopieren.

plg-play = Abspielen und behalten
    .p1 = Titel aus Plugins landen in der Warteschlange, in Playlists und im Verlauf wie deine eigenen Dateien und laufen lückenlos hintereinander. Ein Titel, der mittendrin abbricht, verbindet sich neu und macht an derselben Stelle weiter. Ein Livestream aus einem Plugin bekommt Pause und den Live-Puffer, wie eine Station.
    .p2 = Einen Titel abzuspielen fügt ihn nicht zur Bibliothek hinzu, das macht Zur Bibliothek hinzufügen. Fahr über eine Sammlung und klick auf ihr Häkchen, um die ganze Sammlung zu behalten. Sie synchronisiert sich in deine Bibliothek, folgt der Sammlung, wenn sie sich ändert, und öffnet sich von dort aus auch bei gestopptem Plugin oder ohne Netzwerk.
    .p3 = Im Browser öffnen und Link kopieren führen zur Seite eines Titels oder Albums beim Dienst, von überall dort, wo seine Titel in rox auftauchen. Scrobbling ist aus, außer das Plugin fragt danach, dann ist es ein Schalter in der Zeile des Plugins.

plg-radio = Radio
    .p1 = Ein Plugin mit Radio fügt Ähnliches abspielen zu seinen Titeln, Alben, Playlists und Künstlern hinzu. Ein Album, eine Playlist oder ein Künstler spielt zuerst die eigenen Titel, ein Titel dagegen dient der Station nur als Ausgangspunkt und läuft selbst nicht mit. Danach hält die Auswahl des Dienstes die Warteschlange am Laufen, wenn sie zur Neige geht. Die Zufallswiedergabe wechselt auf Ähnlich, und für die Titel des Plugins braucht sie dafür keine Klanganalyse deiner Bibliothek. Ein Album, das du aus dem Panel abspielst, geht am Ende genauso weiter, statt in deine lokale Bibliothek überzugehen.
    .p2 = Die Titel des Radios laufen über die eigene Engine von rox wie jeder andere Titel. Sie kommen nicht in deine Bibliothek, die Station überspringt, was in dieser Sitzung schon lief, und macht nach einem Neustart weiter. Schalte Weiterspielen in Einstellungen > Wiedergabe aus, und die Warteschlange stoppt an ihrem Ende.

plg-trust = Was du damit freigibst
    .p1 = Ein neues Plugin taucht ausgeschaltet auf. Es einzuschalten ist die Freigabe, und die Karte, die du bestätigst, sagt, was das Plugin rox hinzufügt, welche Programme es benutzt und ob sie auf diesem Computer sind, und wie es läuft: in der Sandbox, mit allem, worum es darüber hinaus bittet, als eigener Zeile, oder mit deinen Rechten.
    .p2 = Die Freigabe gilt für die Dateien im Paket, über einen Hash über jede einzelne davon, und dafür, wie es laut Karte läuft: die Sandbox-Stufe, jede Bitte und was der Kernel dieses Systems durchsetzen kann. Eine Änderung an einem davon schaltet das Plugin aus, bis du es erneut freigibst, und eine geänderte Host-Liste ebenso. Ändern sich seine Dateien, zeigt seine Zeile Auf der Festplatte geändert, und die Karte zeigt dann, was sich im Manifest geändert hat. Die Freigabe wird pro Rechner gespeichert, eine kopierte Einstellungsdatei bringt also nicht die Entscheidung von jemand anderem mit.
plg-sandbox = Die Sandbox
    .p1 = Ein Plugin läuft in einer Sandbox, außer sein Manifest bittet darum, außerhalb zu laufen. Es kann seine eigenen Dateien lesen und ausführen, Dateien in einem Datenordner und einem Home-Ordner ablegen, den rox dafür anlegt, und die Bibliotheken und Programme des Systems benutzen. Es kann deine Dateien und die Daten von rox nicht lesen, das Netzwerk nicht benutzen, deinen Desktop nicht erreichen und rox keine Signale schicken. Unter Linux setzt der Kernel das über Landlock und einen seccomp-Filter durch, unter macOS ein Seatbelt-Profil und unter Windows ein eigener AppContainer des Plugins.
    .p2 = Alles darüber hinaus erbittet das Plugin in seinem Manifest, und jede Bitte ist eine Zeile auf seiner Karte: das Netzwerk, die Ordner deiner Bibliothek, deine eigenen Ordner wie Musik oder Bilder, oder ein Ordner, den du in seinen Einstellungen wählst. Ordner sind nur lesbar. Ein Plugin, das das Netzwerk braucht, nennt meist die Hosts, mit denen es spricht. rox lässt ihm dann nur einen Ausgang, einen Proxy in rox. Der Proxy lässt es diese Hosts erreichen und sonst nichts, und er lehnt einen aufgeführten Namen ab, der auf eine Adresse in deinem eigenen Netzwerk zeigt. Was das Plugin zu erreichen versucht hat und warum es abgewiesen wurde, steht in seiner Zeile.
    .p3 = Ein Plugin, das um das ganze Netzwerk bittet, kann jeden Computer erreichen, und seine Karte sagt das. Unter der Zeile zum Netzwerk sagt die Karte auch, was das Plugin dorthin schicken könnte, abgeleitet aus dem, was rox ihm gibt, etwa was du über seine Quelle suchst und abspielst, was du in seine Einstellungen eintippst und die Tags der Titel, die es nachschlagen soll.
    .p4 = Ein Plugin kann stattdessen darum bitten, ohne Sandbox zu laufen, mit deinen Rechten. Seine Karte sagt das mit ihrem deutlichsten Banner, und seine Zeile zeigt Ohne Sandbox. Das ist für das gedacht, was die Sandbox nicht halten kann, etwa ein Hilfsprogramm, das den Schlüsselbund oder ein Gerät braucht.
    .p5 = Unter Linux setzt ein Kernel, der für einen Teil der Sandbox zu alt ist, den Rest trotzdem durch, und die Karte nennt alles, was er nicht verhindern kann, auch das Erreichen von Hosts außerhalb der Liste, wenn der Kernel dem Plugin kein eigenes Netzwerk geben kann. Ein Kernel ohne Landlock kann gar keine Sandbox bieten, und dort sagt die Karte, dass das Plugin mit deinen Rechten läuft. Unter Windows kann rox keine Sandbox bieten, wenn sein Datenordner auf einem FAT-, exFAT- oder Netzlaufwerk liegt, und die Karte sagt dort dasselbe.

plg-elsewhere = Unter macOS und Windows
    .body = Die Sandbox hält ein Plugin unter Linux, macOS und Windows gleichermaßen an das, was seine Karte aufführt, und auf keinem der drei erreicht es einen Host, den es nicht nennt. Windows hat zwei Lücken, und die Karte nennt beide: Die Sandbox kann dort nicht verhindern, dass ein Plugin die Registry oder irgendetwas auf einem FAT- oder exFAT-Laufwerk liest. rox liefert keine Plugins für irgendeinen Dienst mit, und die vier in seinem Repository sind Beispiele.

plg-renderers = Renderer
    .p1 = Ein Renderer ist ein Programm, das ein Bild in rox zeichnet. Die Idee stammt von Spout unter Windows und Syphon unter macOS, mit denen VJ-Software Live-Video von einem Programm an ein anderes reicht: Ein Programm zeichnet die Bilder, ein anderes zeigt sie. rox trägt diese Bilder über einen eigenen Kanal, ein Renderer wird also für rox geschrieben. Er bekommt gemeinsamen Speicher, in den er Bilder zeichnet, die Signale der Musik und die Wiedergabeposition, und rox zeigt, was er zeichnet. Er kommt als `.roxr`-Datei, steht auf seiner eigenen Renderer-Seite in den Einstellungen und hat einen eigenen Schalter, den Plugins aktivieren nicht erreicht. Er fügt deiner Bibliothek nichts hinzu und rührt das Audio nie an.
    .p2 = Er zeichnet an einer von drei Stellen. Ein Renderer-Panel dockt an, bildet Tabs und lässt sich herauslösen wie jedes Panel. Ein Render-Ziel ist ein Element auf einer [Leinwand](/music-visualizer), das sich mit dem Rest davon bewegt, skaliert und neigt. Renderer-Hintergrund, unter Einstellungen > Aussehen, legt einen als Hintergrund des Fensters hinter alle Panels. Jedes Panel und jedes Ziel startet seine eigene Kopie des Renderers, nur solange es auf dem Bildschirm ist, und rox startet beim Start nie einen.
    .p3 = Installieren und Einschalten funktionieren wie bei einem Plugin, über dieselbe Karte. Ein Renderer läuft in derselben Sandbox, mit der Grafikkarte und einem eigenen Cache-Ordner, und er kann um das Netzwerk oder nur lesbare Ordner bitten. Die Karte führt auch auf, was rox ihm gibt: die Signale, die Wiedergabeposition und deinen Zeiger, solange er über dem Bild ist, und auf Wunsch die Farben deines Themes, das laufende Cover und das Spektrum und Tempo der Musik. Das Spektrum ist, wie laut jede Frequenz ist, nie der Klang selbst.
    .p4 = Zwei Beispiele liegen im [Repository](@renderer-examples). bars ist eine einzige Python-Datei auf der Standardbibliothek, und plasma ist ein Rust-Programm mit Einstellungen, die du an einem Render-Ziel ändern kannst. Die [Renderer-Anleitung](@renderer-guide) behandelt das Manifest, das Protokoll und den gemeinsamen Speicher.

plg-addons = Add-ons
    .p1 = Anwendung > Add-ons in rox durchsucht Arbeitsflächen, Renderer und Plugins, die geprüft wurden, bevor sie aufgenommen wurden. Installieren lädt eins herunter, prüft es gegen die Größe und die SHA-256-Prüfsumme aus der Liste, und gibt es an denselben Weg weiter, den eine von der Festplatte geöffnete Datei nimmt, mit derselben Karte. Nichts wird angewendet oder eingeschaltet, bevor du es sagst.
    .p2 = Die Reiter Renderer und Plugins listen Pakete in einer Sandbox, mit dem Netzwerkzugriff an jedem Eintrag. Ein Paket, das mit deinen Rechten läuft, steht nur hinter einem Filter, der sie zählt, und der Filter ist bei jedem Öffnen des Fensters aus.
    .p3 = Dieselbe Liste steht im Web unter [addons.rox.music](@addons), wo jedes Paket einen Installationslink hat. Der Link öffnet das Add-ons-Fenster in rox auf diesem Paket und überlässt dir den Druck auf Installieren. Mit Nach Updates suchen schaut rox einmal am Tag nach neueren Versionen dessen, was du daraus installiert hast.

plg-write = Schreib dein eigenes
    .p1 = Ein Plugin spricht JSON-RPC, eine Nachricht pro Zeile über Standardein- und -ausgabe, also reicht jede Sprache, die Zeilen liest und schreibt. Die [Plugin-Anleitung](@plugin-guide) behandelt das Manifest, die Sandbox, jede Methode, die Timeouts und wie Audio den Player erreicht. Der Knopf „Plugin-Anleitung“ auf der Plugins-Seite öffnet sie für die Version, die bei dir läuft.
    .p2 = Vier Beispiele liegen im [Repository](@plugin-examples), alle in Python ohne mehr als die Standardbibliothek, und jedes läuft in der Sandbox und bittet nur um das, was es benutzt. tones erzeugt Sinustöne und Akkorde, bittet um nichts und ist das Beispiel zum Lernen des Protokolls. Internet Archive nutzt jeden optionalen Teil davon an einem echten Katalog, mit Home-Regalen, Ansichten, Spalten, Radio und Links, und führt die Hosts auf, die es erreicht. Lyrics Folder hat keine eigenen Titel und liefert Songtexte für jeden Titel deiner Bibliothek aus einem Ordner mit `.lrc`-Dateien, dem einen Ordner, den du in seinen Einstellungen festlegst. Tone Lists ist eine Quelle mit Playlists, die du anlegen, umbenennen und bearbeiten kannst, gespeichert in einer Datei, die für einen Dienst steht.
    .p3 = Schreib ein Plugin als Ordner im Plugins-Ordner. Entwicklermodus in seiner Zeile gibt deine eigenen Änderungen frei, bis rox beendet wird, und startet das Plugin bei jedem Speichern neu, eine Änderung an dem, was das Manifest erklärt, schaltet es aber trotzdem aus. Der Pack-Knopf daneben schreibt den Ordner in eine `.roxp` zum Weitergeben.
    .p4 = `rox --check` liest ein Paket so, wie das Installieren es tut, und gibt seine Sandbox-Stufe, seine Bitten und seine Karte als Text aus, ohne ein Fenster zu öffnen. Jeder neuere Teil des Protokolls ist opt-in. rox listet beim Start des Plugins auf, welche es unterstützt, ein Plugin muss also nie etwas schicken, das ein älteres rox ablehnen würde.

plg-limits = Wo Plugins aufhören
plg-limit-scope = Plugins bringen Quellen, Songtexte, Tag-Suche, Künstlerinfos und Menüaktionen, und Renderer zeichnen Bilder. Keins von beiden verarbeitet Audio oder führt Code im Fenster von rox aus, eine foobar2000-Komponente, die einen DSP oder eine neue Art von Panel hinzugefügt hat, hat also kein Gegenstück.
plg-limit-signin = Ein Plugin in der Sandbox kann keinen Browser öffnen, den Schlüsselbund nicht benutzen und nicht auf einem lokalen Port auf eine Anmeldung warten. rox öffnet die Links eines Plugins in deinem Browser, wenn du sie anklickst, eine Anmeldung braucht also einen Link, einen Gerätecode oder einen Token, den du in seine Einstellungen einfügst.
plg-limit-python = Skript-Plugins brauchen Python 3 auf der Maschine. Die meisten Linux-Installationen haben es, Windows und macOS meistens nicht.
plg-limit-flatpak = Das Flatpak sieht keine auf dem Host installierten Programme. Es bringt Python 3 mit, ein Plugin, das nur die Standardbibliothek braucht, läuft also so, wie es ist. Alles andere muss im eigenen `bin`-Ordner des Plugins mitgeliefert werden.
plg-limit-macos = Eine vom Finder oder Dock gestartete Mac-App bekommt den PATH deiner Shell nicht, mit Homebrew installierte Programme erscheinen also als fehlend, bis du Homebrews Ordner zu Programmordner in Einstellungen > Plugins hinzufügst.
plg-limit-windows = Unter Windows lassen sich die Dateien eines nativen Plugins, das als Ordner vorliegt, nicht ersetzen, während es läuft. Schalte es also aus, bevor du den Ordner aktualisierst. Ein Paket braucht das nicht: Seine neue Version wird neben der laufenden Kopie entpackt.

plg-closer = Probier eins aus
    .body = Lad dir rox herunter, schalte Plugins aktivieren in Einstellungen > Plugins ein, drück auf Ordner zeigen und kopier den Ordner des [Internet-Archive-Beispiels](@plugin-archive) hinein. Es braucht das Netzwerk und kein Konto, und es erreicht nur die eigenen Hosts des Internet Archive.

## Stream

strm-title = Streaming in rox: Subsonic, Radio und Icecast
    .description = Wie rox einen Subsonic-Server und Internetradio neben deinen eigenen Dateien abspielt, zurückspult und speichert, was ein Sender spielt, es scrobbelt und die eigene Ausgabe zu Icecast streamt.
    .image-alt = Das rox-Logo über dem englischen Satz: music that isn't on your disk. Darunter der Puffer eines Radiosenders als Reihe von Titeln, die Wiedergabeposition 4 Minuten 48 Sekunden hinter der Live-Kante

strm-h1 = Musik, die nicht auf deiner Festplatte liegt
    .lede = Ein Subsonic-Server, ein Radiosender und der Katalog eines Plugins landen in derselben Bibliothek, Warteschlange und Historie wie deine Dateien. Was rox spielt, kann auch wieder zu einem Icecast-Server hinausgehen.

strm-server = Ein Subsonic-Server, in der Bibliothek
    .p1 = Öffne Einstellungen > Bibliothek, drück unter Quellen auf Hinzufügen und wähl Subsonic-Server. Gib eine Adresse und ein Konto an, drück auf Verbinden, und rox liest den Katalog des Servers in deine Bibliothek ein. Seine Alben lassen sich neben deinen lokalen sortieren, filtern und durchsuchen. Jeder Server, der die Subsonic-API spricht, funktioniert, etwa Navidrome, Gonic oder Airsonic, und du kannst mehrere hinzufügen.
    .p2 = Beim Abspielen fragt rox den Server nach der Originaldatei und nie nach einer Transkodierung. Was rox dekodiert, ist also genau die Datei, die du auf den Server gelegt hast.
    .p3 = Herzen und Bewertungen werden in beide Richtungen abgeglichen. Es gilt, was sich seit dem letzten Abgleich geändert hat, und rox gewinnt, wenn sich auf beiden Seiten etwas geändert hat. Die Playlists und Radiosender des Servers kommen mit dem Katalog herein. Ist Wiedergaben melden eingeschaltet, erfährt der Server, was gerade läuft, und zählt eine Wiedergabe ab derselben Schwelle, die auch deine Scrobbles nutzen.

strm-radio = Radiosender
    .p1 = Füg eine Stream-URL in Einstellungen > Radio ein, und sie wird zu einem Sender. Sender finden durchsucht das Verzeichnis [radio-browser](https://www.radio-browser.info), und Sender importieren liest eine Liste aus einer M3U-, PLS- oder XSPF-Datei.
    .p2 = Sender haben ein eigenes Panel. Solange einer läuft, steht der Song, den er ankündigt, im Transport und landet in deiner Historie und in deinen Scrobbles.

strm-rewind = Einen Live-Stream zurückspulen
    .p1 = rox hält die letzten fünfzehn Minuten eines Senders im Speicher, damit du an den Anfang eines Songs zurückspringen kannst, in den du hineingeraten bist. Wenn du pausierst, bleibt die Verbindung bestehen, und der Puffer füllt sich weiter. Abspielen macht dort weiter, wo du aufgehört hast, und Zum Live-Punkt springen bringt dich in die Gegenwart zurück.
    .p2 = Live-Puffer unter Einstellungen > Wiedergabe legt fest, wie weit er zurückreicht, von dreißig Sekunden bis zwölf Stunden, und er nimmt nie mehr als ein Zehntel des Arbeitsspeichers. Nach dreißig Minuten Pause legt rox auf, und Abspielen steigt wieder live in den Sender ein.

strm-capture = Die Songs eines Senders behalten
    .p1 = Schalt Songs aus Streaming-Quellen speichern in Einstellungen > Radio ein. Jeder Song, den ein Sender von Anfang bis Ende spielt, wird so in einen Ordner geschrieben, wie er angekommen ist, mit dem Sender als Tag und, wenn sich eins finden lässt, dem Cover daneben. Zur Bibliothek hinzufügen macht aus dem Ordner eine Bibliotheksquelle, und die Songs erscheinen dann bei allen anderen.
    .p2 = Die Songgrenzen ergeben sich aus den Titeln, die der Sender ankündigt, und die laufen ein paar Sekunden neben dem Audio her. Ein gespeicherter Song kann deshalb das Ende des vorherigen enthalten. Ein Song, der länger ist als der Live-Puffer, wird nie gespeichert, ein Mix oder ein Podcast bleibt also auf Sendung.

strm-plugins = Alles andere über Plugins
    .body = Ein Plugin bringt eine Quelle mit, die rox von sich aus nicht kennt. Es durchstöbert und durchsucht einen Katalog, spielt daraus ab und kann eine Sammlung mit deiner Bibliothek im Gleichschritt halten. Ein Live-Stream von einem Plugin bekommt dasselbe Pausieren und Zurückspulen wie ein Sender. [Wie Plugins funktionieren](/plugins).

strm-scrobble = Scrobbling
    .body = Last.fm, Libre.fm und ListenBrainz sind unter Einstellungen > Integrationen eingebaut und teilen sich eine Schwelle, nämlich wie viel von einem Titel gespielt sein muss, bevor er zählt. Songs auf einem Sender werden so gescrobbelt, wie der Sender sie ankündigt. Die Titel eines Plugins werden nur gescrobbelt, wenn das Plugin es angibt und du seinen Schalter eingeschaltet lässt.

strm-out = Nach draußen schicken
    .p1 = Zu Icecast streamen, ganz unten in Einstellungen > Integrationen, macht rox zu einem Source-Client. Es verbindet sich nach draußen zu deinem [Icecast](@icecast)-Server und schickt, was gerade läuft, als MP3 mit 96 bis 320 kbit/s, jeweils mit Künstler und Titel des Songs. Der Mount, die Hörer und die ganze Netzwerkseite gehören Icecast.
    .p2 = Der Stream wird nach ReplayGain, Überblendung und Equalizer abgegriffen und vor dem Lautstärkeregler, die Hörer bekommen also den bearbeiteten Klang in voller Lautstärke, egal wie laut du selbst hörst. Ist der Server nicht erreichbar, versucht rox es alle fünf Sekunden neu, und die lokale Wiedergabe wird nie aufgehalten. Die [Steuerungsseite](/control) behandelt den Socket und die Ereignisse, die ein Frontend daneben nutzen würde.

strm-limits = Was nicht abgedeckt ist

strm-limit-hls = HLS-Streams werden nicht abgespielt. Ein Sender muss ein durchgehender Stream über http oder https sein.

strm-limit-offline = Titel von Servern und Plugins werden nicht für die Offline-Wiedergabe gespeichert. Der Katalog bleibt auch ohne Netzwerk durchsuchbar, und das Audio wird geholt, wenn ein Titel startet.

strm-limit-transcode = Ein Subsonic-Server wird nie um eine Transkodierung gebeten, und es gibt keine Bitraten-Einstellung. Eine langsame Verbindung bekommt die volle Datei wie jede andere.

strm-limit-out = Der Stream nach draußen ist MP3 zu Icecast, mit „Verschlüsselte Verbindung“ auch über TLS. Es gibt keinen Opus- oder FLAC-Stream und keine Ausgabe über AirPlay, Chromecast oder DLNA.

strm-aside = Nichts davon läuft bei rox über ein Konto, denn es gibt keins. Jeder Dienst hier ist ein Server, den du ausgesucht hast, und seine Zugangsdaten bleiben auf deinem Rechner.

strm-closer = Zeig rox deinen Server
    .body = rox ist frei und quelloffen, mit je einem Build für Linux, macOS und Windows. [Wie rox gebaut wird](/how-rox-is-made) listet alles auf, was es übers Netzwerk sendet.

## Setups

setup-title = rox-Setups: Tagging-Platz, Mini-Player, Visuals-Rig
    .description = Sechs Arten, rox für eine Aufgabe einzurichten: ein Tagging-Platz, ein Hörraum, ein Mini-Player, ein Visuals-Rig, ein ferngesteuerter Player und eine portable Kopie, jeweils mit den Panels, Fenstern und Einstellungen, die dazugehören.
    .image-alt = Das rox-Logo über dem englischen Satz: six ways to set it up. Darunter das Panel Bibliothekszustand vom Tagging-Platz, mit dem Anteil der vollständig getaggten Bibliothek und dem, was in jedem Feld fehlt

setup-h1 = Sechs Arten, es einzurichten
    .lede = rox setzt sich aus Panels, Fenstern und Layouts zusammen, und die mitgelieferten Arbeitsflächen sind Ausgangspunkte. Jedes Setup unten erledigt eine Aufgabe, mit den Panels, Fenstern und Einstellungen, die es dafür braucht.

setup-tag = Ein Tagging-Platz
    .p1 = Fang im Bibliothekszustand an, unter dem Menü Bibliothek. Er zählt, was in der Sammlung fehlt: Titel, Künstler, Alben, Genres und Jahre, Cover, Lücken in den Titelnummern eines Albums, Duplikate, ReplayGain und Sortiernamen. Diese anzeigen auf einer Kachel listet die Titel hinter ihrer Zahl auf.
    .p2 = Wähl sie aus und nimm Tags bearbeiten oder drück Alt+Enter. Die Ansicht Tabelle legt jede Datei in eine Zeile. Raten füllt Felder aus dem Dateinamen nach einem Muster wie `%artist% - %title%`, Suchen und Ersetzen nimmt einen regulären Ausdruck, und Nachschlagen gleicht einen Titel mit [MusicBrainz](@musicbrainz) ab und lässt dich jedes Feld bestätigen, bevor es geschrieben wird. Jedes Speichern geht in eine Kopie, die zurückgelesen und geprüft wird, bevor sie deine Datei ersetzt.
    .p3 = Dateien umbenennen erledigt den Rest. Das Standardmuster ist `%albumartist%/%album%/%track% - %title%`, und ein `/` in einem Muster legt Ordner ab der Wurzel der Bibliothek an.
    .tiles-alt = Bibliothekszustand. Ein Ring zeigt, dass 30 % der Titel vollständig getaggt sind, Balken decken Titel, Interpret, Album, Genre und Jahr ab, und Kacheln zählen die Titel ohne Genre, Jahr, Bewertung, Sortiernamen, ReplayGain oder Tempo, mit Schaltflächen, die diese Titel auflisten oder die Lücken füllen.
    .form-alt = Das Formular des Tag-Editors für die Titel eines Albums. Interpret, Album-Interpret, Album und Jahr haben je einen Wert, und Titel und Titelnr. zeigen Mehrere Werte.

setup-listen = Ein Hörraum
    .p1 = Die Arbeitsfläche Default hat ein Layout Cinema hinter einer eigenen Schaltfläche. Es ersetzt die Panels durch eine Leinwand von 1920 mal 1080 mit Milkdrop, den synchronisierten Songtexten und dem Cover, und die Bibliothek liegt in einer Schublade, die aufgeht, sobald der Zeiger den unteren Rand erreicht. Dieselbe Schaltfläche führt zurück.
    .p2 = Milkdrop spielt `.milk`-Presets, und rox bringt achtzehn eigene mit. Sein Preset-Fenster nennt drei Pakete, die sich lohnen, und Preset-Ordner nimmt jeden Ordner, in dem du sie schon sammelst. Diffuse ist der ruhigere Raum: das laufende Album über einem Schleier aus seinem eigenen Cover, mit der Bibliothek in einer Schublade rechts.
    .alt = Das Layout Cinema. Ein Milkdrop-Preset füllt das Fenster hinter dem Cover des laufenden Albums, darunter die Fortschrittsleiste, das Spektrum und die Wellenform.

setup-mini = Eine Ecke des Bildschirms
    .p1 = Sechs der mitgelieferten Arbeitsflächen haben ein Mini-Layout, und die Mini-Player-Schaltfläche in der Menüleiste wechselt zwischen ihm und dem vollen. Ein Layout behält seine eigene Fenstergröße, das Mini kommt also in der Größe zurück, in der du es verlassen hast. Das von Llama ist eine Leiste von 510 mal 216, das von Metro ein Cover von 320 mal 440 mit seinen Bedienelementen.
    .p2 = Mini-Player im Vordergrund unter Einstellungen > Anwendung hält es über anderen Fenstern. Unter Wayland braucht das KWin und eine Installation außerhalb von Flatpak.
    .metro-alt = Das Mini-Layout von Metro: das Albumcover über dem Titel, eine Fortschrittsleiste und drei Transport-Schaltflächen.
    .llama-alt = Das Mini-Layout von Llama: ein laufender Titel, ein kleines Cover neben einem Spektrum, eine Fortschrittsleiste, die Transport-Schaltflächen und ein Lautstärkeregler.

setup-stage = Ein Visuals-Rig
    .p1 = Leg ein Leinwand-Panel in ein Layout und bau darauf das Bild aus Bildern, Text, Shadern, Live-Panels und Renderern, auf einer Bühne, die bei 1920 mal 1080 anfängt. Mach Signale aus dem Audio, etwa ein Band, einen Pegel, einen Einsatz oder den Beat, und leite sie an Position, Drehung, Größe oder Deckkraft eines Objekts. Bei eingeschaltetem Entwurfsmodus gibt Herauslösen dem Panel ein eigenes Fenster. Schalt Rahmenlose Unterfenster ein und Systemdekorationen und Titelleiste der Unterfenster aus, und das Fenster hat gar keinen Rahmen mehr.
    .p2 = Unter Windows und macOS kann ein Panel direkt in ein anderes Programm gehen. An Spout senden oder An Syphon senden, in den Einstellungen des Panels, zeigt es in OBS mit transparentem Hintergrund und sendet weiter, während rox minimiert ist. Songtexte, Cover, Titelinfo, Spektrum und Shader-Panels lassen sich alle senden. Linux hat nichts Vergleichbares, dort nimmt OBS das herausgelöste Fenster auf.
    .alt = Der Entwurfsmodus auf einem Leinwand-Layout. Das Cover-Objekt ist ausgewählt und zeigt seine Griffe, und der Leinwand-Inspektor listet alle Objekte auf, darunter Anker, Position und Größe des ausgewählten.

setup-remote = Ein Player mit Fernbedienung
    .p1 = rox lauscht ab dem Start an einem lokalen Socket, und alles, was einen Socket öffnen kann, kann es steuern: ein Widget in der Statusleiste, ein Stream Deck, ein Skript auf einem Timer. Medientasten kommen unter Linux über MPRIS an und unter Windows und macOS über die eigenen Steuerelemente des Systems. Im Tray bleiben lässt die Musik weiterlaufen, auch wenn alle Fenster geschlossen sind.
    .p2 = Die [Steuerungsseite](/control) hat das Protokoll, die Ereignisse, die es sendet, und den MCP-Server.

setup-portable = Ein Player auf dem Stick
    .body = Schalt Portabler Modus unter Einstellungen > Anwendung ein, und rox kopiert seine Einstellungen, die Bibliothek und die Caches in einen Ordner `rox-data` neben der ausführbaren Datei und läuft beim nächsten Start aus diesem Ordner. Eine leere Datei namens `portable` neben der ausführbaren Datei tut dasselbe, und `--portable` gilt für einen einzelnen Start. Auf der [Download-Seite](/download) findest du die Builds, die keinen Installer brauchen.

setup-share = Gib es weiter
    .p1 = „Arbeitsfläche exportieren“ im Menü Arbeitsfläche schreibt den Look, den du gerade siehst, in eine einzelne `.roxw`-Datei mit seinen Layouts, der Palette, den Schriften, Bildern, Shadern und Signalen und bis zu sechs Screenshots für seine Karte. Für eine gespeicherte Arbeitsfläche nimmst du Exportieren in ihrer Zeile unter Einstellungen > Arbeitsfläche. Ein Look, der als der eines anderen angefangen hat, wird als eigene Version exportiert, die das Original nennt.
    .p2 = Einiges bleibt auf deinem Rechner: die Bibliothek, die Tastenbelegung, Fenstergrößen und angeheftete Fenster und der Schalter, der ein Panel an ein anderes Programm sendet. Plugins und Renderer sind in der Datei namentlich genannt, und rox bietet an, sie zu suchen, wenn jemand sie öffnet.

setup-closer = Fang mit einer mitgelieferten an
    .body = rox bringt { workspace-count } Arbeitsflächen mit, und die Leiste am Fuß dieser Seite zeigt die Seite in jeder davon.

## /benchmarks

benchmarks-title = rox im Benchmark gegen andere Musikplayer
    .description = Startzeit, Speicher, CPU im Leerlauf und erster Import für rox und zehn weitere Musikplayer unter Linux und Windows, mit 10.000 und 60.000 Titeln. Jeder Durchlauf als CSV-Download.

benchmarks-h1 = Wie rox abschneidet
    .lede = Sieben Player unter Linux und fünf unter Windows, mit 10.000 und 60.000 Titeln, auf einer SSD und auf einer Festplatte. Ich habe jeden selbst laufen lassen, auf einem PC, durch dieselbe Testumgebung. Wähl dein System und eine Sammlung und fahr dann mit der Maus über einen Player, um seine Durchläufe zu sehen.

# Die nächsten fünf sind jeweils der Abschnitt zu einem Messwert. Die Überschrift ist der Name des Messwerts aus dem Block oben.
benchmarks-window = Vom Start des Players bis zu seinem ersten Fenster. Die Sammlung ist schon importiert, das kostet also jeder gewöhnliche Start.
benchmarks-loaded = Ein Fenster ist noch kein Player, den du benutzen kannst. Gemessen wird vom Start bis zum Beginn der ersten drei Sekunden, in denen der Player unter 5 % eines Kerns nutzt und weniger als 1 MB von der Platte liest.
benchmarks-memory = Speicher eine halbe Minute nach dem Start, mit geladener Sammlung und ohne Wiedergabe. Unter Linux ist es PSS über alle Prozesse, die der Player startet. Unter Windows ist es der private Arbeitssatz. Das sind verschiedene Maße, vergleich Player also innerhalb eines Systems.
benchmarks-idle = Der Anteil eines Kerns, den ein Player über 30 Sekunden nutzt, mit sichtbarem Fenster und ohne Wiedergabe. Ein Player, der ständig neu zeichnet oder pollt, während du nichts tust, fällt hier auf. Die halbe Minute beginnt direkt nach dem Laden, erfasst also auch Arbeit, die ein Player bis dahin aufschiebt. rox prüft in dieser Zeit für jedes Album ein gespeichertes Vorschaubild, deshalb wächst sein Wert mit der Sammlung. Ist das erledigt, nutzt es mit 60.000 Titeln 0,002 % eines Kerns.
benchmarks-import = Der Player wird auf eine Sammlung angesetzt, die er noch nie gesehen hat. Die Uhr stoppt, sobald CPU und Platte zehn Sekunden lang ruhig waren. Die Musikdateien wurden vorher aus dem Arbeitsspeicher geräumt, damit jeder Player vom Laufwerk liest. Sie lesen nicht alle dasselbe: manche überspringen Cover, und manche finden nicht jeden Titel.

# Eine Zeile über jedem Diagramm. $value ist der Wert von rox, $rank ist benchmark-rank, $player der Nachbar und $other dessen Wert.
benchmarks-verdict-first = rox: { $value }, { $rank }. Danach: { $player } mit { $other }.
benchmarks-verdict-behind = rox: { $value }, { $rank }. Davor: { $player } mit { $other }.

benchmarks-reads = Was ein Import liest
    .body = Ein Import, der schnell fertig ist und Titel übersieht, ist nicht fertig. Hier steht noch einmal der erste Import jedes Players, mit der gelesenen Datenmenge und der Zahl der Titel, die am Ende da waren. Linux liest auf einer Festplatte weiter voraus als auf einer SSD, deshalb liest derselbe Import von einer Festplatte mehr.
    .time = Import
    .cpu = CPU-Zeit
    .read = Vom Laufwerk gelesen
    .tracks = Gefundene Titel

benchmarks-method = Wie gemessen wurde
benchmarks-method-machine = **Die Maschine.** Ein PC mit Ryzen 9 5950X, unter Linux und Windows 11. Unter Linux liefen die Player auf einem Wayland-Bildschirm mit 1920x1080, ohne Netzwerk und ohne Soundserver. Unter Windows liefen sie auf einem Bildschirm mit 5120x1440 bei 240 Hz.
benchmarks-method-libraries = **Die Sammlungen.** Die große hat 59.879 Titel. Die kleine hat 10.000 Titel in 812 ganzen Ordnern, zufällig aus der großen gezogen. Sie ist 107 GB groß: 79,4 % MP3, 13,6 % M4A und 7,0 % FLAC.
# Auf den Satz folgt eines von .all, .both und .one, dann .linux. $system ist Linux oder Windows.
benchmarks-method-drives = **Die Laufwerke.** Eine SSD und eine Festplatte mit denselben Dateien.
    .linux = Unter Linux sind die SSD der kleinen Sammlung und die der großen zwei NVMe-Laufwerke, und das zweite ist verschlüsselt.
    .windows = Unter Windows ist die SSD ein externes Laufwerk an USB.
    .all = Jeder Player wurde mit beiden Sammlungen auf beiden Laufwerken gemessen.
    .both = Unter { $system } wurde jeder Player mit beiden Sammlungen auf beiden Laufwerken gemessen.
    .one = Unter { $system } lag die kleine Sammlung auf der SSD und die große auf der Festplatte.
benchmarks-method-launches = **Starts.** Jeder Wert ist der Median aus fünf Starts mit bereits importierter Sammlung. Fahr in einem Diagramm mit der Maus über einen Player, um alle fünf zu sehen.
benchmarks-method-imports = **Importe.** Je ein Durchlauf in ein frisches Profil. Unter Linux läuft die Uhr ab dem Start. Unter Windows ist der Player schon offen, und die Uhr läuft ab dem Beginn seines Scans.
# $versions ist eine Liste aus Playernamen und Versionsnummern.
benchmarks-method-versions = **Versionen.** { $versions }.

benchmarks-data = Die Daten
    .summary = Eine Zeile pro Player, System, Sammlung und Laufwerk: die Mediane, aus denen jedes Diagramm auf dieser Seite gezeichnet ist, mit den Importwerten und der Version jedes Players.
    .runs = Eine Zeile pro Durchlauf: jeder der fünf Starts und der Import, mit Zeitstempel.

## How rox is made

made-title = Wie rox gebaut wird
    .description = Worin rox geschrieben ist, wie es getestet, gemessen und veröffentlicht wird, was es übers Netzwerk sendet und wer daran schreibt.

made-h1 = Wie rox gebaut wird
    .lede = rox ist eine einzige Rust-Codebasis für Linux, macOS und Windows, veröffentlicht aus einem öffentlichen Repository unter der AGPL. Diese Seite behandelt, was darin steckt, wie ein Build zu dir kommt, was er übers Netzwerk sendet und wer daran schreibt.

made-who = Eine Person, mit KI-Werkzeugen
    .p1 = rox wird von einer Person geschrieben, und zwar mit KI-Werkzeugen. Ich baue es als den Musikplayer, den ich selbst benutzen will, und nur so kann eine Person das Release-Tempo halten und Feedback schnell umsetzen. Das Produkt und die UX sind meins, und alles, was reinkommt, läuft zuerst auf meiner eigenen Bibliothek.
    .p2 = Wenn dich das abschreckt, ist das in Ordnung. Pull Requests sind willkommen, von Hand geschrieben oder mit deinem eigenen Agenten, und beim Review wird beides gleich behandelt.

made-stack = Woraus es gebaut ist
    .p1 = Die Oberfläche ist [gpui](@gpui), das GPU-gezeichnete Toolkit hinter dem Editor [Zed](@zed), auf ein Release festgelegt und im Baum gepatcht, wo rox etwas braucht, das Upstream noch nicht ausgeliefert hat. Eine Browser-Engine steckt nicht drin.
    .p2 = Dekodiert wird mit Symphonia, mit eigenen Decodern in reinem Rust für Opus, WavPack, Monkey's Audio und Musepack. Die Ausgabe läuft über cpal, mit exklusiven Modi gegen ALSA, WASAPI und CoreAudio geschrieben. Die Bibliothek ist eine SQLite-Datei, die in Spalten in den Speicher gelesen wird, Sortieren und Suchen gehen also nie auf die Platte. Tags werden von Lofty gelesen und geschrieben. Milkdrop ist libprojectM, aus dem Quelltext gebaut und eingelinkt.

made-measure = Gemessen, dann aufgeschrieben
    .p1 = Die [Benchmarks](/benchmarks) stammen von mir: elf Player auf einer Maschine, sieben unter Linux und fünf unter Windows, mit denselben zwei Sammlungen und einer Testumgebung. Jeder Durchlauf steht auf der Seite als CSV-Datei.
    .p2 = Das Repository bringt einen eigenen Scale-Bench mit, der eine erzeugte Bibliothek aus einer Million Titeln lädt, durchsucht, filtert und sortiert.

made-gates = Vom Commit zum Download
    .p1 = Jeder Pull Request und jeder Push auf main wird formatiert, mit Warnungen als Fehlern gelintet und unter Linux durch die Testsuite geschickt. Ein Release beginnt bei einem grünen main. Es wird für die drei Plattformen gebaut, die Builds für macOS und Windows werden signiert, der für macOS wird notarisiert, und für jede Datei wird eine Prüfsumme veröffentlicht. Der Updater in rox lehnt einen Download ab, der nicht zu seiner Prüfsumme passt.
    .p2 = Ein Release Candidate durchläuft dieselben Schritte und wird als Vorabversion veröffentlicht. Er erreicht dich nur, wenn Release Candidates einbeziehen eingeschaltet ist.

made-sandbox = Add-ons laufen in einer Sandbox
    .body = Ein Plugin oder ein Renderer ist ein eigenes Programm, und rox startet es in einer Sandbox: Landlock und seccomp unter Linux, ein Seatbelt-Profil unter macOS, ein AppContainer unter Windows. Es kann deine Dateien nicht lesen und das Netzwerk nicht erreichen, wenn seine Karte es nicht sagt, und nichts läuft, bevor du es einschaltest. Das Einschalten gibt genau die Dateien darin per Hash frei, eine geänderte Datei schaltet es also wieder aus. [Plugins und was sie hereinholen](/plugins) hat die Einzelheiten, die beiden Lücken unter Windows eingeschlossen.

made-network = Was es sendet
    .p1 = rox hat kein Konto, keine Telemetrie und kein Absturzreporting. Wenn du deine eigenen Dateien abspielst und durchstöberst, berührt es nie das Netzwerk.
    .p2 = Es fragt einmal am Tag bei GitHub nach einem neuen Release, was das Willkommensfenster und die Einstellungen abschalten können, und es lädt nichts herunter, bevor du es sagst. Abfragen nach Songtexten, Covern und Tags laufen nur, wenn du eine auslöst, es sei denn, du schaltest „Beim Titelstart suchen“ für Songtexte oder „Fehlende Cover vorschlagen“ ein. Scrobbling, ein Subsonic-Server, ein Sender und ein Plugin sprechen jeweils mit dem Dienst, den du verbunden hast.
    .p3 = Die akustische Analyse hinter Ähnlich läuft auf deinem Rechner, und der Steuerungs-Socket ist lokal. Die KI-Funktionen und der MCP-Server sind aus, bis du sie einschaltest.

made-languages = Zehn Sprachen
    .body = Die App und diese Seite gibt es auf Englisch, Deutsch, Französisch, Italienisch, Spanisch, brasilianischem Portugiesisch, Russisch, Ukrainisch, Japanisch und vereinfachtem Chinesisch. Tests schlagen fehl, wenn einer Übersetzung ein String fehlt, sie eine andere Variable nennt oder ihr eine Pluralform fehlt, die ihre Sprache braucht. Übersetzt wird auf [Weblate](https://hosted.weblate.org/projects/rox/app/), und die Übersetzungen kommen als Pull Requests an.

made-licence = Die Lizenz
    .body = rox ist freie Software unter der [GNU AGPL, Version 3](@license). libprojectM steht unter der LGPL und ist mit verfügbarem Quelltext eingelinkt, und die mitgelieferten Schriften und Icons haben ihre Lizenzen daneben im Repository. [Der Quelltext](@repo) liegt vollständig vor, die Patches für seine Abhängigkeiten eingeschlossen.

made-closer = Lies es, oder führ es aus
    .body = Das [Repository](@repo) hat den Code, die Issues und die Anleitungen für Plugins und Renderer. Der Build ist ein einziger Download.
