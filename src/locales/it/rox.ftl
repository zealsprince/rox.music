# rox.music, italiano.
#
# Ricalcato su en-CA. Quello che manca qui ricade in silenzio sull'inglese a
# runtime, quindi è scripts/check-locales.ts a far emergere i buchi, non la
# pagina.
#
# I nomi dei prodotti restano come sono: rox, foobar2000, CaTRoX, NekoRoX,
# MusicBee, Mp3tag, ReplayGain, gpui. Si traduce ciò che si legge, non ciò che
# si clicca o si digita.
#
# La terminologia segue quella dell'app (crates/rox-i18n/locales/it), così chi
# legge il sito ritrova la stessa parola nelle impostazioni:
#   workspace   -> spazio di lavoro (settings-page-workspace), mai il solo
#                  "spazio"
#   layout      -> layout, non "disposizione"
#   look        -> look, l'identità visiva intera che sta in un file
#   appearance  -> aspetto, il componente dentro il look. Due parole diverse
#                  perché sono due cose diverse: il sito le confondeva
#   route       -> route, femminile: una route, le route (route-header)
#   onset       -> attacco (signal-kind-onset)
#
# "Skin" è femminile: una skin, la skin CaTRoX, ricreata.
#
# Le virgolette in mezzo a una frase sono « », non "…". I numeri sono già
# localizzati (50.000, 0,3 secondi); tenerli così.

## Cornice

skip-to-content = Vai al contenuto

nav-home = Home di rox
nav-main = Principale
nav-download = Download
nav-workspaces = Spazi di lavoro
nav-addons = Componenti aggiuntivi
nav-more = Altro
nav-github = rox su GitHub
    .stars = rox su GitHub, { $stars } stelle

language-picker = Lingua
language-missing = Non trovi la tua lingua?
theme-toggle = Cambia tema
    .label = Alterna tema chiaro e scuro

# La barra fissata in fondo alla finestra. Sceglie lo spazio di lavoro che
# colora la pagina, e il tema chiaro o scuro.
bar-group = Aspetto della pagina
bar-workspace = Spazio di lavoro
bar-previous = Spazio di lavoro precedente
bar-next = Spazio di lavoro successivo
bar-shuffle = Scegli uno spazio di lavoro a caso

# Read by a screen reader after the workspace's name on the button in the bar
# that opens the large view of all nine.
bar-browse = Sfoglia gli spazi di lavoro

# The button in the large view that puts the site in the workspace on show.
bar-apply = Usa questo spazio di lavoro

# Shown in place of bar-apply, and on the hover card, when the workspace on
# show is the one the site is already in.
bar-applied = In uso

bar-close = Chiudi

# One line each on the card that appears over a workspace's colour chip in the
# bar. Short enough to sit under the name in a narrow card.
bar-line-default = rox appena installato: superfici traslucide, tinta dalla copertina spenta.

bar-line-foobar = Il layout classico di foobar2000. Opaco, denso, barra dei menu dov'è sempre stata.

bar-line-catrox = La skin CaTRoX per foobar2000, ricreata.

bar-line-llama = Winamp com'è nel tuo ricordo. Tahoma, scuro, senza cornice.

bar-line-metro = Pannelli piatti con la tinta dalla copertina, così la palette segue il disco.

bar-line-phosphor = Tutto a spaziatura fissa, un terminale che suona musica.

bar-line-critters = L'intera app come stampa a 1 bit, in dithering su ogni superficie.

bar-line-diffuse = Solo l'album in riproduzione, su una sfumatura morbida della sua copertina.

bar-line-evergreen = Una home per la tua libreria, con In riproduzione a destra.

footer-credit = rox è realizzato da [Andrew Lake (zealsprince)](@author) in Rust su [gpui](@gpui), il framework di interfaccia dietro [Zed](@zed). Libero e open source sotto [AGPL-3.0](@license).
footer-nav = Piè di pagina
footer-source = Codice sorgente
footer-irc = IRC
footer-irc-direct = Diretto
footer-irc-web = Webchat
footer-discord = Discord
footer-bug = Segnala un bug
footer-translate = Dai una mano a tradurre

## Il sito stesso

# Il titolo per la ricerca, non la frase per le persone. "If foobar2000 was
# made in the current year" è la frase migliore e resta l'h1 e il testo sulla
# social card, dove la legge qualcuno. Su Google non la digita nessuno.
#
# Questo punta a "foobar2000 alternative", una ricerca che rox può davvero
# vincere. "linux music player" non è vincibile contro vent'anni di listicle, e
# inseguirla costerebbe l'unico termine che converte. In inglese sono 59
# caratteri, così sopravvive intero alla larghezza con cui Google lo mostra: la
# traduzione ha lo stesso budget, e lasciar cadere il nome di una piattaforma è
# il modo più economico di fare spazio.
site-tagline = rox - un lettore musicale nativo per Linux, macOS e Windows

# Sotto i 160 caratteri, così Google la mostra intera invece di tagliarla a
# metà frase. Le piattaforme stanno già nel titolo, ed è questo che libera lo
# spazio per quello che il titolo non può dire.
site-description = Un lettore musicale nativo per grandi librerie locali taggate con cura. Componi i tuoi pannelli, condividi i temi come file, resta veloce a 60.000 tracce.

# Tutte e quattro le social card sotto static/social/ sono un'unica immagine
# per pagina, la stessa per ogni lingua, e la frase è testo inglese dentro il
# quadro. L'alt deve dire cosa c'è scritto davvero e che è in inglese: tradurlo
# racconterebbe a chi usa uno screen reader un'immagine che non esiste. Vale
# allo stesso modo per download-title, workspaces-title e viz-title.
social-image-alt = Il logo rox sopra la frase in inglese: the music player you want to use. Sotto, il lettore rox con copertine degli album e una playlist

# Il numero di spazi di lavoro inclusi, scritto in lettere. Una cifra sotto il
# dieci in mezzo a una frase si legge come una scheda tecnica, e quali numeri si
# scrivono in lettere lo decide ogni lingua per conto suo. Ogni frase che cita
# il conteggio dice { workspace-count } e passa $count.
#
# Attenzione: in italiano è il numero scritto in lettere a governare l'articolo
# davanti ("gli otto", ma "i nove"), e il conteggio cambia quando ne esce un
# altro. Dove si poteva, le frasi qui sotto sono girate in modo che nessun
# articolo tocchi il conteggio.
workspace-count = { $count ->
    [1] uno
    [2] due
    [3] tre
    [4] quattro
    [5] cinque
    [6] sei
    [7] sette
    [8] otto
    [9] nove
   *[other] { $count }
}

## Affermazioni nel grafo dei dati strutturati

app-feature-panels = Interfaccia a pannelli componibili, staccabili in finestre
app-feature-workspaces = Spazi di lavoro condivisibili con layout, palette e aspetto
app-feature-tagging = Editing dei tag approfondito, scritture atomiche e modifiche in blocco
app-feature-gapless = Riproduzione senza stacchi
app-feature-dsp = Equalizzatore, dissolvenza incrociata e ReplayGain
app-feature-exclusive = Uscita esclusiva bit-perfect
app-feature-lyrics = Testi sincronizzati
app-feature-scrobbling = Scrobbling su Last.fm, ListenBrainz e Libre.fm
app-feature-radio = Radio via internet con buffer live riavvolgibile
app-feature-subsonic = Sincronizzazione delle librerie Subsonic e OpenSubsonic

## Home

# _..._ segna la frase nel colore del look. Tenerla corta: sta su una riga sua,
# a dimensione molto grande.
home-hero = Il lettore musicale _che vuoi usare._
    .lede = rox è un lettore musicale gratuito e open source per grandi librerie locali: foobar2000, se fosse nato quest'anno. Costruisci la finestra con i pannelli, poi condividi tutta la configurazione come un solo file.

# Foobar recreates the classic foobar2000 layout. For people coming from foobar2000.
home-hero-foobar = Il lettore musicale _che sa di casa._
    .lede = Il layout classico di foobar2000, ricostruito in rox: colonne di filtro per artista e album, una tabella di tracce densa e la barra dei menu dov'è sempre stata. Gira in modo nativo su Linux, macOS e Windows, e il codice è aperto.

# CaTRoX recreates a foobar2000 skin, ready to use as it comes.
home-hero-catrox = Il lettore musicale _con la skin integrata._
    .lede = CaTRoX era la skin per foobar2000 che scompattavi per avere un lettore già pronto. rox include quel layout ricostruito: la copertina disegnata come un CD, i campi dei tag a sinistra, gli album raggruppati con i punti di valutazione. Non c'è nient'altro da installare.

# Llama is shaped like Winamp. For people who miss it.
home-hero-llama = Il lettore musicale _della tua adolescenza._
    .lede = Llama è il Winamp di rox: una piastra disegnata a pixel con una striscia di equalizzatore e la playlist agganciata sotto. Si apre piccolo com'era allora, e un tasto lo raddoppia. Girano anche i tuoi preset Milkdrop.

# Metro: flat panels whose palette follows the cover that's playing.
home-hero-metro = Il lettore musicale _con i colori dell'album._
    .lede = Metro è fatto di pannelli piatti e righe comode con la tinta dalla copertina di rox attiva, così tutta la palette segue la copertina in riproduzione. Gli album sono un muro di copertine, con accanto la biografia dell'artista in riproduzione.

# Phosphor is a green terminal. Keep "20XX" as it is, a placeholder year.
home-hero-phosphor = Il lettore musicale _fatto per il 20XX._
    .lede = Phosphor mette tutto a spaziatura fissa, verde su nero: un terminale a cui capita di suonare musica. Sotto, rox è un'app nativa in Rust che puoi pilotare da uno script o da una barra di stato attraverso un socket locale.

# Evergreen looks like the streaming app people already use, and plays your own library.
home-hero-evergreen = Il lettore musicale _senza abbonamento._
    .lede = In Evergreen, rox dà alla tua libreria una home, organizzata come un'app di streaming: file di ciò che hai ascoltato e di ciò che è appena arrivato, con In riproduzione a destra. Il verde prende la tinta di ogni copertina.

# Critters runs shaders driven by the music over the whole window.
home-hero-critters = Il lettore musicale _con il suo battito._
    .lede = Critters stampa tutto il lettore a 1 bit: un dithering ordinato su ogni superficie che collassa con i bassi profondi, e un muro di rumore che si muove con il brano. È fatto con gli shader e i segnali audio di rox, quindi puoi scriverne uno simile.

# Diffuse shows only the playing album.
home-hero-diffuse = Il lettore musicale _che resta a fuoco._
    .lede = Diffuse riduce rox all'album in riproduzione, su una velatura morbida ricavata dalla sua stessa copertina. La libreria, la coda e i testi sono in un cassetto sul bordo destro, e i pulsanti svaniscono finché il puntatore resta fermo.

# Lo screenshot accanto al testo di presentazione si divide nei suoi pannelli, e
# i pulsanti rotondi sulle giunture scambiano due vicini.
home-stage = Uno spazio di lavoro rox da smontare
home-stage-edit = Sposta i pannelli
home-stage-reset = Ripristina i pannelli
home-stage-swap =
    .x = Scambia sinistra e destra
    .y = Scambia sopra e sotto

home-library = Veloce a ogni scala.
    .lede = Misurato su una sola macchina, accanto ai lettori che sceglieresti al suo posto.

home-queue = Una coda per tutta la tua musica.
    .body = Parti da un FLAC sul tuo disco. Metti in coda un album dal tuo server Subsonic. Oppure usa un plugin per ascoltare da qualsiasi altra fonte. In rox suonano uno dopo l'altro.
    .next = Quando la coda finisce, Continua a suonare sceglie qualcosa che hai trascurato. Imposta l'ordine di riproduzione su Simili e a ogni brano ne segue uno che gli somiglia. L'analisi gira sul tuo computer.
home-queue-plugins = Come funzionano i plugin
home-queue-addons = Trova componenti aggiuntivi

# Five tabs, each pairing a short story with a real file, command or settings
# dialog from rox. The value of home-int names the section for screen readers.
# Names in code (plugin.json, rox-mcp, rox ctl, file paths) stay as they are.
home-int = Integrazione
    .tabs = Modi di collegare rox

home-int-plugins = Plugin
    .title = Porta una tua sorgente.
    .body = Un plugin è un piccolo programma che aggiunge a rox una sorgente esterna, come il catalogo di un servizio e la sua radio. Parla JSON su standard input e output, quindi va bene qualsiasi linguaggio.
    .trust = Ogni plugin si installa spento e gira in una sandbox. Questo può raggiungere gli host che nomina e nient'altro.
    .more = Come funzionano i plugin
    .file = L'esempio Internet Archive, dal repository di rox

# The lettered notes beside the manifest. Play Similar, Open in Browser, Copy
# Link and Download Original are labels in rox's own menus.
home-int-plugins-note =
    .entry = rox lo avvia con python3 e comunica su standard input e output
    .network = Gli unici host che la sandbox gli lascia raggiungere
    .radio = Aggiunge la voce Riproduci brani simili ai suoi brani, album e artisti
    .links = Aggiunge le voci Apri nel browser e Copia link
    .action = Aggiunge la voce Download Original ai menu dei suoi brani
    .pack = Impacchettato con il suo script in un solo file .roxp

home-int-radio = Radio
    .title = Ascolta il brano dall'inizio.
    .body = Incolla l'URL di uno stream in Impostazioni > Radio o scegli una stazione dalla directory. rox tiene in memoria ciò che la stazione trasmette, così puoi mettere in pausa, tornare indietro fino a dove il brano è partito e saltare alla diretta quando vuoi.
    .capture = Attiva la registrazione e ogni brano che la stazione trasmette per intero viene salvato in una cartella, con i tag.
    .more = Stazioni e buffer della diretta
    .alt = Il buffer della diretta di quindici minuti di una stazione, disegnato come un nastro di brani, con la stazione che arriva al margine della diretta sulla destra. La testina sta all'inizio del brano prima di quello in onda, quattro minuti e cinquantotto secondi dietro la diretta, e i brani trasmessi per intero sono salvati come file qui sotto.

home-radio-fig =
    .buffer = Buffer della diretta
    .live = IN DIRETTA
    .jump = Torna alla diretta
    .play = Riproduci
    .pause = Pausa
    .capture = Registrazione dei brani
    .on = Acceso
    .off = Spento
    .head = Testina

# Notes under the Radio figure. Live Buffer is rox's own label.
home-int-radio-note =
    .buffer = Il Buffer della diretta tiene 15 minuti per impostazione predefinita. Impostalo da 30 secondi a 12 ore in Impostazioni > Riproduzione
    .marks = I segni dei brani vengono dal titolo che la stazione annuncia, quindi uno può cadere qualche secondo fuori posto
    .capture = La registrazione conserva i byte originali della stazione, quindi uno stream MP3 salva file MP3. Il brano in cui ti sei sintonizzato viene saltato

home-int-subsonic = Subsonic
    .title = Il tuo server, accanto ai file.
    .body = Aggiungi Navidrome, Gonic o qualsiasi altro server Subsonic da Impostazioni > Libreria. I suoi album entrano nella tua libreria, i cuori e i voti tornano al server, e rox riproduce il file originale, mai una transcodifica.
    .more = Server nella tua libreria

# rox's own Add a Subsonic Server dialog, redrawn. Every label and placeholder
# is the one rox shows, so match rox's translation where it has one.
home-int-dialog = Aggiungi un server Subsonic
    .note = Funziona con qualsiasi server che parla l'API Subsonic
    .name = Nome
    .name-hint = Casa
    .server = Server
    .login = Accesso
    .user = Nome utente
    .password = Password
    .connect = Connetti
    .cancel = Annulla
    .add = Aggiungi

home-int-dialog-note =
    .where = Impostazioni > Libreria, Aggiungi sotto Sorgenti
    .rest = L'indirizzo del server, senza /rest in fondo
    .vault = La password resta in accounts.json, mai in settings.json

home-int-mcp = MCP
    .title = Dai il lettore a un assistente.
    .body = `rox-mcp` arriva insieme all'app e offre a Claude o a qualsiasi client MCP il lettore come set di strumenti: cercare nella libreria, leggere e riempire la coda, usare i controlli di trasporto. Resta spento finché non selezioni l'opzione Attiva le funzioni AI in Impostazioni > Applicazione, poi l'opzione Attiva il server MCP.
    .more = MCP e il socket di controllo
    .config = Impostazioni > MCP > Configurazione client
    .path = Il percorso di rox in Applicazioni su macOS. La pagina delle impostazioni inserisce quello della tua installazione.
    .tools = Strumenti
    .plugins = Questi quattro richiedono l'opzione Lascia usare i plugin ai client MCP

home-int-ipc = IPC
    .title = Guida il lettore da una shell.
    .body = rox ascolta su un socket locale, una named pipe su Windows, e accetta JSON-RPC da qualsiasi cosa giri come te. Non apre nessuna porta. `rox ctl` ne è la riga di comando per sviluppatori. Resta spenta finché non selezioni l'opzione Attiva rox ctl in Impostazioni > Applicazione. Poi ogni chiamata è un comando, e `--json` passa a uno script la risposta grezza.
    .more = Controllo e automazione
    .file = rox ctl, con il plugin di esempio Tones sincronizzato con la libreria
    .method = Metodo del socket

# Notes under the IPC session. Enable rox ctl and Control Socket are rox's own
# labels.
home-int-ipc-note =
    .gate = Spento in modo predefinito. Attiva rox ctl sta sotto Socket di controllo in Impostazioni > Applicazione
    .check = rox controlla l'interruttore a ogni comando, quindi se lo spegni il comando successivo viene rifiutato
    .socket = Il socket serve rox-mcp e qualsiasi altro client JSON-RPC in ogni caso

# Tre schede, ognuna con un disegno che chi legge può muovere. Nessuno emette
# suoni. Il valore di home-sound compare anche in grande lungo il lato della
# sezione.
home-sound = Audio
    .tabs = Funzioni audio

# Link under the ReplayGain and Output tabs to the page about ReplayGain.
home-sound-page = ReplayGain e uscita bit-perfect

home-eq = Equalizzatore
    .title = Regola le tue cuffie.
    .body = Cerca il tuo modello in AutoEq e parti da una correzione misurata proprio per quelle cuffie. Smorza degli acuti troppo taglienti o dai un po' più di peso alla cassa. Salva il risultato come preset.
    .bands = Dieci bande, ognuna fino a 12 dB in più o in meno. Trascinane una su qualsiasi frequenza da 20 Hz a 20 kHz, e scorri sopra di essa per allargarla o restringerla.
home-eq-presets = Curve EQ di esempio
home-eq-preset =
    .loudness = Loudness
    .vocals = Voce
    .flat = Piatta
home-eq-plot = Risposta in frequenza combinata delle dieci bande
home-eq-hint = Trascina una banda per vedere la risposta. Guadagni in dB, frequenze in Hz.

# Crossfeed and stereo width, from the Spatial part of the equalizer window.
home-space = Spaziale
    .title = Senti il palco davanti.
    .body = In cuffia una chitarra tutta a sinistra finisce in un orecchio e nell'altro non arriva niente. Il crossfeed manda a ogni lato un po' dell'altro, in ritardo di 0,26 ms e con un filtro passa-basso a 700 Hz, così il palco si sposta davanti a te. La larghezza stringe il mix verso il mono o lo apre oltre dov'era.
    .surround = Per il surround virtuale scegli uno degli otto profili HeSuVi incorporati nella finestra dell'equalizzatore, oppure carica una tua risposta all'impulso da un file WAV.

# A phase scope (goniometer) plots left against right. It heads the drawing.
home-space-scope = Oscilloscopio di fase

home-space-correlation = Correlazione

home-space-crossfeed = Crossfeed

home-space-width = Larghezza

home-space-plot = Oscilloscopio di fase del mix di esempio dopo crossfeed e larghezza

home-space-hint = Un mix di esempio con una parte tutta a sinistra, una tutta a destra e una al centro. Il mono sta in verticale, e una correlazione di +1 significa che i due lati portano lo stesso segnale.

home-fade = Dissolvenza incrociata
    .title = Sfuma da un album all'altro.
    .curve = Il brano successivo entra mentre il precedente sfuma, fino a 12 secondi. È una dissolvenza a potenza costante, quindi il passaggio mantiene il volume: entrambi i brani stanno a -3 dB dove le curve si incrociano.
    .album = Quando ascolti tracce consecutive dello stesso album, rox lascia stare il passaggio. Un concerto scorre senza interruzioni.
home-fade-tracks =
    .out = Traccia in uscita
    .in = Traccia in entrata
home-fade-plot = Due tracce che si sovrappongono in una dissolvenza incrociata

# Two buttons: where the next track in the queue comes from.
home-fade-next = Traccia successiva
    .other = Da un altro album
    .same = Stesso album

# A switch named after the rox setting, showing its state.
home-fade-inside = Dissolvi dentro gli album
    .on = Acceso
    .off = Spento

# Under the drawing, followed by a number of seconds.
home-fade-overlap = Sovrapposizione

home-fade-gapless = Passaggio senza stacchi, nessuna sovrapposizione

home-gain = ReplayGain
    .heading = Fissa il volume e basta.
    .body = In modalità Traccia, ReplayGain tiene una coda in ordine casuale a un livello d'ascolto costante. La modalità Album conserva la differenza tra un'intro tranquilla e la traccia forte che segue.
    .measured = rox legge i tag del guadagno, compresi quelli R128 di Opus, e misura da sé i file senza tag rispetto a -18 LUFS. L'opzione Preamplificazione rialza tutta la libreria, e il picco registrato in ogni traccia limita l'aumento, così non va mai in clipping.
home-gain-levels = Livelli delle tracce di esempio

# The rox setting and its three choices.
home-gain-mode = Livella per
    .off = Spento
    .track = Traccia
    .album = Album

home-gain-preamp = Preamplificazione

# Small tag beside the first two example tracks.
home-gain-album = Album

home-gain-hint = Quattro tracce di esempio, le prime due da un album misurato a { $album } LUFS. Le barre piene sono ciò che suona, la linea tratteggiata è il riferimento di { $reference } LUFS più Preamplificazione, e un trattino segna ogni picco. Un valore puntinato è trattenuto dal suo picco.

# Output device settings: Exclusive Mode and Sample Rate.
home-out = Uscita
    .title = Via il mixer di sistema.
    .body = L'opzione Modalità esclusiva prende il dispositivo di uscita solo per rox su ALSA, WASAPI e CoreAudio, e lo fa andare alla frequenza del file dove l'hardware la accetta. Su Windows è ancora segnata come sperimentale. Condivisa passa dal mixer del desktop insieme a tutto il resto.
    .status = Lo stato dell'uscita dice cosa ha accettato il dispositivo e se qualcosa ha ricampionato il file. Quando una frequenza deve davvero cambiare, rox la converte con un filtro sinc a finestra da 128 tap.

home-out-path = Percorso del segnale

home-out-file = File

home-out-mode = Modalità
    .shared = Condivisa
    .exclusive = Esclusiva

home-out-rate = Frequenza di campionamento
    .follow = Segui il file

# The four boxes of the signal path, after File.
home-out-node =
    .resampler = Ricampionatore
    .mixer = Mixer di sistema
    .device = Dispositivo

# Shown in the resampler box when the rates match.
home-out-pass = Passaggio diretto

home-out-mixer =
    .in = Nel percorso
    .out = Escluso

# Over a copy of the status line rox shows in its audio settings.
home-out-example = Stato di esempio

home-out-native = Il file in riproduzione è a { $rate } Hz, quindi non viene ricampionato

home-out-resampled = Il file in riproduzione è a { $rate } Hz, ricampionato per raggiungere il dispositivo

home-out-plot = Percorso del segnale dal file al dispositivo

# L is the default keyboard shortcut and stays as it is.
home-ab = Ripeti A-B
    .title = Ripeti il punto ostico.
    .body = Premi L dove inizia un passaggio e di nuovo dove finisce. rox lo ripete senza stacchi nel punto di giunzione per tutto il tempo che serve. Una terza pressione cancella i segni e il brano prosegue.
    .keys = Il loop può durare anche solo un quarto di secondo, e L si riassegna come ogni altra scorciatoia di rox.

# Followed by the example track's length.
home-ab-track = Traccia di esempio

home-ab-start = Inizio (A)

home-ab-end = Fine (B)

home-ab-loop = Durata del loop

home-ab-plot = La forma d'onda di una traccia di esempio con il passaggio in loop evidenziato

# Five tabs, each with a looping capture from rox beside it. The value of
# home-composition is also set large down the side of the section. Each tab's
# .title is set very large and should wrap to two lines like the others, so
# keep them about as short. Ember is a renderer and Rings, Mandala and Jets
# are its scenes; Critters is a workspace; Cream of the Crop is a preset pack.
# These names stay as they are. Renderer panel, Canvas panel, Shader panel,
# Rescan, Album Color and Song Theming are names in the rox app: use the app's
# own translation for them.
home-composition = Composizione
    .tabs = Tipi di visual

home-visuals-more = Esplora visual e segnali

home-renderers = Renderer
    .title = Dai il ritmo a un renderer.
    .body = Usa un programma esterno per generare immagini che reagiscono alla musica. Mostra il risultato in un pannello, su una tela o dietro il lettore.
    .alt = La scena Rings di Ember che reagisce a Kosmonaut di Meganeko
    .more = Come si installano e si avviano i renderer

home-canvas = Tela
    .title = Un palco per il brano.
    .body = Disponi pannelli, immagini, testo e shader a profondità diverse su una tela. Animali nel tempo o in risposta alla musica.
    .alt = Cinque elementi della Tela a profondità diverse sotto un'unica camera, sopra un pavimento che si perde in lontananza: una griglia di pannelli, un'immagine, uno shader, un target di rendering e il testo %title%. Una route nel tempo fa ruotare l'immagine.

# Labels inside the Canvas figure. Each is the app's own name for the thing.
home-canvas-fig =
    .grid = Griglia
    .image = Immagine
    .text = Testo
    .shader = Shader
    .target = Target di rendering
    .camera = Fotocamera
    .fov = Campo visivo
    .stage = Palco
    .time = Tempo
    .sine = Seno
    .rotation-y = Rotazione Y

home-milkdrop = Milkdrop
    .title = Preset classici, ancorati.
    .body = Un pannello Milkdrop renderizza i preset tramite libprojectM, e si aggancia, si divide in schede e si stacca come ogni altro pannello. Lo stesso motore gira come sfondo dietro ogni finestra, sopra la copertina sfocata.
    .packs = rox include diciotto preset. Metti un pacchetto come Cream of the Crop nella cartella dei preset e premi Riscansiona. L'opzione Colore dell'album sposta le tinte di un preset verso la copertina.
    .alt = Un preset Milkdrop che disegna riccioli di luce dorata su uno sfondo scuro, in colori che seguono lo spazio di lavoro che la pagina sta indossando

home-milkdrop-fig =
    .random = Preset a caso
    .presets = Preset

home-shaders = Shader
    .title = Shader su ogni pannello.
    .body = Con WGSL puoi cambiare l’aspetto di un pannello o dell’intera finestra. Uno shader può leggere i pixel di un pannello e aggiungere un bagliore o un effetto vetro.
    .alt = Una lente mobile distorce un dettaglio dello spazio di lavoro selezionato

# { workspace-count } renders the number of shipped workspaces as a word.
home-theming = Temi
    .title = Indossa un look o crealo.
    .body = Uno spazio di lavoro è un look intero in un file: layout, palette e aspetto, con gli shader e i segnali che usa. Con rox arrivano { workspace-count } spazi di lavoro, ognuno in versione scura e chiara, e l'opzione Colori del brano può tingere la palette verso la copertina in riproduzione.
    .share = Cambiane uno, poi esportalo dalla pagina delle impostazioni Spazio di lavoro come file `.roxw` che qualcun altro può applicare.
    .grid = Gli spazi di lavoro inclusi in rox
    .more = Sei modi di configurare rox

# I quattro file che rox crea e accetta, ognuno con la sua copertina di disco.
# _..._ va in corsivo.
home-exchange = Crealo. _Passalo avanti._
    .body = Condividi un file direttamente o sfoglia la finestra Componenti aggiuntivi nell'app. Plugin e renderer partono disattivati, così puoi controllare prima a cosa accedono.
home-exchange-workspace = Spazio di lavoro
    .body = Esporta l'intero layout del lettore dalle Impostazioni. Palette, font, immagini e shader viaggiano insieme a lui.
    .link = Esplora gli spazi di lavoro
home-exchange-object = Oggetto
    .body = Seleziona un gruppo sulla tela e scegli Esporta oggetto. Un amico può trascinare il tuo overlay dei testi nella sua scena.
    .link = Costruisci una tela
home-exchange-plugin = Plugin
    .body = Porta un catalogo nella libreria. Parti dall'esempio Internet Archive e adattane scaffali e ricerca.
    .link = Apri l'esempio
home-exchange-renderer = Renderer
    .body = Trasforma i segnali della musica in un'immagine in movimento. Usalo in un pannello, dietro la libreria o su una tela.
    .link = Scrivi un renderer
home-exchange-browse = Sfoglia i componenti aggiuntivi

# Otto compiti in forma di domanda. Il valore è il compito, `.body` come lo fa
# rox e `.link` la pagina che va più a fondo.
home-guides = Oltre il tasto play.
home-guides-more = Altro su rox

# The four headings the eight tasks are paired under, set small in capitals.
home-guides-group =
    .library = La tua libreria
    .albums = Album interi
    .sources = Altre sorgenti
    .programs = Altri programmi
home-guide-tags = Sistemare i tag di un cofanetto
    .body = Apri Stato della libreria per trovare i dischi senza anno o con un buco nella numerazione delle tracce. Seleziona tutto il cofanetto, guarda l'anteprima di un trova e sostituisci, poi riscrivi le modifiche nei file. Se parti da semplici nomi di file, ricava i tag dallo schema del nome o cerca la release su MusicBrainz.
    .link = Modifiche in blocco e valutazioni
home-guide-cue = Ascoltare un FLAC di un disco intero traccia per traccia
    .body = Metti un cue sheet accanto al rip. Ogni brano ha una sua riga nella libreria, così puoi mettere in coda solo il bis o ascoltare tutto il concerto senza stacchi. Il file originale resta intatto.
    .link = Come funzionano i cue sheet
home-guide-gapless = Tenere un album live senza stacchi
    .body = Attiva la dissolvenza incrociata per la tua coda in ordine casuale. rox lascia stare le tracce consecutive dello stesso album. Usa ReplayGain in modalità Album per conservare la dinamica del concerto, oppure passa all'uscita esclusiva e controlla il formato accettato dal tuo DAC.
    .link = ReplayGain, EQ e uscita bit-perfect
home-guide-ear = Costruire una coda a orecchio
    .body = Chiedi a rox di analizzare l'audio della tua collezione. Misura il tempo e altre caratteristiche sul tuo computer, poi ordina le tracce in base a quanto si somigliano all'ascolto. Per un mix ricorrente, scrivi la ricerca come playlist intelligente. I nuovi risultati compaiono man mano che aggiungi musica.
    .link = Altri strumenti per la libreria
home-guide-server = Ascoltare la musica dal tuo server
    .body = Collega un server Subsonic o OpenSubsonic e sfoglia il suo catalogo accanto ai tuoi file. Per altre sorgenti, installa un plugin da Componenti aggiuntivi. Controlla le cartelle e gli host che richiede prima di attivarlo. Le sue tracce finiscono nella stessa coda.
    .link = Server, stazioni e plugin
home-guide-radio = Riavvolgere una stazione radio
    .body = Incolla l'URL di uno stream o scegli una stazione dalla directory. Metti in pausa la trasmissione, riavvolgi il buffer della diretta o attiva la registrazione dei brani per salvare brani interi nel formato della stazione, con tag e copertina.
    .link = Stazioni e buffer della diretta
home-guide-stream = Mandare i testi in uno stream
    .body = Tieni la coda e la libreria sul tuo desktop. Manda solo i testi sincronizzati, la copertina o lo spettro su sfondo trasparente tramite Spout su Windows o Syphon su macOS. Per una trasmissione solo audio, rox può alimentare un mount Icecast.
    .link = Sei modi di configurare rox
home-guide-script = Controllare rox da uno script
    .body = Usa il socket JSON-RPC locale per cercare nella libreria, aggiungere brani alla coda o aggiornare la barra di stato quando cambia traccia. Un proxy MCP opzionale espone gli stessi controlli a un client IA. Parte disattivato.
    .link = Controllo e automazione

## I benchmark: il pannello della home, le tabelle nelle altre pagine e /benchmarks

benchmark-system = Sistema
benchmark-size = Dimensione della libreria
benchmark-drive = Disco
benchmark-figure = Misura
# $tracks è la dimensione della libreria, già formattata. SSD e HDD restano come sono.
benchmark-size-tracks = { $tracks } tracce
benchmark-ssd = SSD
benchmark-hdd = HDD
# Una libreria e il disco su cui stava, come espressione che entra nelle frasi qui sotto come $library. Ognuna ne apre una, quindi non prende una maiuscola sua.
benchmark-on-ssd = { $tracks } tracce su un SSD
benchmark-on-hdd = { $tracks } tracce su un disco rigido
# $library è una delle due qui sopra e $system è Linux o Windows.
benchmark-where = { $library }, { $system }.
benchmark-caption = Lettori musicali su { $system } con { $library }
benchmark-player = Lettore
benchmark-site = Sito di { $player }
benchmark-window-up = Finestra pronta
    .sub = Dall'avvio alla prima finestra.
benchmark-loaded = Caricato del tutto
    .sub = Dall'avvio finché il lettore smette di lavorare.
benchmark-memory = Memoria
    .sub = Mezzo minuto dopo l'avvio, senza niente in riproduzione.
benchmark-idle-cpu = CPU a riposo
    .sub = Quota di un core, finestra aperta, niente in riproduzione.
benchmark-import = Prima importazione
    .sub = Una cartella mai vista, finché il lettore non si quieta.
benchmark-all = Tutte le misure
    .sub = Meno è meglio. Scegli una misura per ordinare i lettori in base a quella.
    .back = Tutte le misure
# La posizione di rox tra i lettori per una misura: «2º di 5».
benchmark-rank = { $place }º di { $count }
# Seguito dal valore di ogni avvio.
benchmark-launches = { $player }, { $count } avvii
benchmark-cpu-time = Tempo CPU
benchmark-read = Letto
benchmark-tracks = Tracce
benchmark-note-m4a = Ha lasciato fuori parte della libreria. I file mancanti sono m4a.
benchmark-note-partial = Ha lasciato fuori parte della libreria.
benchmark-note-entries = Elenca alcuni file come più voci, quindi il suo numero di tracce non è confrontabile.
benchmark-note-restart = Dopo l'importazione mostrava una libreria vuota finché non è stato riavviato.
benchmark-note-busy = Durante questa importazione il PC stava facendo altro.
benchmark-note-rescan = Rifà la scansione della libreria a ogni avvio.
benchmark-ahead = Davanti a rox
    .key = Le misure in grassetto sono davanti a rox.
benchmark-how = Come sono state misurate
benchmark-more = Tutti i benchmark e i dati

# $system è Linux o Windows. $library è benchmark-on-ssd o benchmark-on-hdd.
benchmark-method = Ho misurato tutto io stesso, su una sola macchina (Ryzen 9 5950X) con { $system }, con la stessa libreria da { $library }. Ogni lettore è passato attraverso lo stesso banco di prova. Finestra pronta, caricato del tutto e memoria sono la mediana di cinque avvii con la libreria già importata. «Caricato del tutto» è quando l'uso della CPU si stabilizza dopo l'avvio.
    .linux = La memoria è il PSS sull'intero albero dei processi. La CPU a riposo è un lettore con la finestra visibile e niente in riproduzione, nel mezzo minuto dopo il caricamento.
    .windows = La memoria è il working set privato di tutti i processi del lettore.
    .import = La prima importazione è una sola esecuzione, da un profilo vuoto finché il lettore non si quieta.
    .left-out = Questi lettori hanno lasciato fuori parte della libreria.
benchmark-sheet = Una sola macchina (Ryzen 9 5950X) con { $system }, con una libreria da { $library }. Ho fatto passare io stesso ogni lettore attraverso lo stesso banco di prova.
    .launches = Mediana di cinque avvii.
    .memory-linux = PSS sull'intero albero dei processi.
    .memory-windows = Il working set privato di tutti i processi del lettore.
    .idle = Misurata nel mezzo minuto dopo il caricamento.
    .import = Una sola esecuzione, da un profilo vuoto.

## Il pulsante di download, ovunque compaia

download-cta = Scarica rox
# %s è il punto in cui enhance.js inserisce il nome della piattaforma rilevata.
# Va tenuto: lo script non conosce la lingua e sa solo sostituire, quindi
# l'ordine delle parole deve essere giusto già qui.
download-cta-detected = Scarica per %s
download-all = Tutti i download
download-packaged = Su Arch o NixOS? [Installalo invece dall'AUR o dal flake Nix](/download#packages).
download-meta = [tutti i download](/download)
    .platforms = Linux, macOS, Windows

## Numeri dei download, ovunque compaiano

stats-all-time = Download totali: { $count }
stats-title = Download per versione
stats-title-week = Download per settimana
stats-view-week = Settimana
stats-view-release = Versione
stats-tip = v{ $version }, { $date }, { $count } download
stats-tip-week = settimana del { $date }, { $count } download
stats-note = Si contano i file delle versioni pubblicate su GitHub, il più vecchio a sinistra. Ci rientrano le installazioni di rox-player-bin dall'AUR, che scarica il tarball Linux. Le copie compilate dai sorgenti, tramite l'AUR o il flake Nix, non rientrano nel totale.
stats-note-week = Le settimane vanno da lunedì a domenica. Quella in corso non compare.

## Download

download-title = Scarica rox per Linux, macOS o Windows
    .description = Scarica rox gratuitamente per Linux, macOS o Windows. Scegli piattaforma e formato, nessun account. Open source sotto AGPL.
    .image-alt = Il logo rox sopra la frase in inglese: download rox for Linux, macOS or Windows. Sotto, il lettore rox con copertine degli album e una playlist

download-h1 = Scarica rox
    .lede = Scegli piattaforma e formato. Nessun account, niente che resti in esecuzione in background quando lo chiudi.

download-released = pubblicato il { $date }
download-notes = note di rilascio
download-missing = Nessuna build per { $platform } in questa versione. [Controlla la pagina dei rilasci](@releases).
download-channel-stable = Ultima
download-channel-candidate = Anteprima
    .body = Un'anteprima della prossima versione, pubblicata in anticipo perché gli ultimi bug vengano trovati prima dell'uscita. Prendila se vuoi aiutare a provarla, e rox ti aggiornerà alla versione finale quando arriva.

install-linux-tarball = Estrailo dove vuoi e avvia `./rox`.
install-linux-deb = Installalo con `apt install ./rox_*.deb`.
install-linux-appimage = Dagli `chmod +x` e avvialo. Al primo avvio ti propone una voce di menu.
install-linux-flatpak = Installa il bundle con `flatpak install --user`. Il runtime arriva da Flathub.
install-linux-note = Su Arch o Nix? Passa dal [tuo gestore di pacchetti](/download#packages).
install-macos-1 = Apri il DMG.
install-macos-2 = Trascina rox in Applicazioni.
install-windows-installer = Avvia il setup. rox finisce nel menu Start.
install-windows-portable = Estrai lo zip dove vuoi e avvia `rox.exe`.

download-btn-tarball = Scarica il tarball
    .short = Tarball
download-btn-deb = Scarica il .deb
    .short = .deb
download-btn-appimage = Scarica l'AppImage
    .short = AppImage
download-btn-flatpak = Scarica il Flatpak
    .short = Flatpak
download-btn-dmg = Scarica il DMG
download-btn-portable = Scarica la versione portable
    .short = Portable
download-btn-installer = Scarica l'installer
    .short = Installer
# Under the cards while ARM64 is picked.
download-arm = Le build ARM64 per Linux e Windows non sono state provate su hardware ARM, quindi [facci sapere cosa trovi](@issues).

download-packages = Gestori di pacchetti
    .body = Due strade che tengono rox aggiornato insieme al resto del sistema.

package-aur =
    .scope = AUR, dai sorgenti o precompilato
    .body = Tre pacchetti, tutti co-mantenuti dall'autore di rox: `rox-player` compila l'ultima release dai sorgenti, `rox-player-bin` installa la stessa release precompilata e `rox-player-git` compila la punta di main. Va bene qualsiasi helper AUR, oppure cloni il pacchetto e lanci `makepkg -si` a mano.
    .link = rox-player sull'AUR

package-nix =
    .scope = direttamente dal flake
    .body = Il repository è un flake. Il primo comando avvia rox senza installare nulla, il secondo lo mette nel tuo profilo. Su NixOS aggiungi il flake come input e tiri dentro `packages.default`, oppure usi l'overlay che esporta.
    .link = flake.nix

download-cli = Avviarlo da un terminale
    .body = Passa a rox file o cartelle e li riproduce subito, sostituendo quello che era caricato. Le cartelle si espandono nei file audio contenuti direttamente al loro interno.
    .files = Passagli uno dei suoi file e rox apre quello: uno spazio di lavoro `.roxw`, un oggetto della tela `.roxo`, un plugin `.roxp` o un renderer `.roxr`. Fare doppio clic sul file o trascinarlo sulla finestra fa lo stesso. Aprirne uno non applica, non posiziona e non esegue mai niente: uno spazio di lavoro si aggiunge a quelli salvati e chiede prima di sostituire il look, un oggetto viene offerto alla tela in primo piano, e un plugin o un renderer compare spento nella sua pagina delle impostazioni.
    .flags = `--enqueue` (o `-e`) accoda invece di riprodurre subito. `--portable` tiene libreria, impostazioni e cache in una cartella `rox-data` accanto all'eseguibile, per quell'avvio. Per restare portatile tra un avvio e l'altro, metti un file vuoto chiamato `portable` accanto all'eseguibile, oppure attiva Modalità portatile in Impostazioni > Applicazione.

download-build = Compilarlo in proprio
    .body = Con Nix, `nix develop` e poi `cargo run` ti danno una shell di sviluppo con la toolchain Rust e le librerie che gpui carica a runtime. Senza Nix ti servono Rust stabile, cmake e le librerie di sistema di gpui dalla tua distribuzione, più un passaggio dei due script vendor. La [sezione sviluppo del README](@readme-dev) ha l'elenco completo.

## Spazi

workspace-default = Com'è rox appena installato: superfici traslucide, tinta dalla copertina disattivata.
    .alt = Lo spazio di lavoro Default di rox: una griglia di copertine accanto a una playlist con voti a stelle, una barra di scorrimento a forma d'onda ambrata in basso e schede per biografia, testo e metadati.

workspace-foobar = Il layout con cui tutto questo progetto litiga da sempre. Opaco, denso, decorazioni di sistema attive, barra dei menu dov'è sempre stata.
    .alt = Lo spazio di lavoro Foobar di rox: un classico layout foobar2000 con barra dei menu, colonne di filtro per artista e album, una tabella di tracce densa con conteggi di riproduzione e voti, e la copertina in basso a sinistra.

workspace-catrox = La skin CaTRoX per foobar2000 che conosci e ami, quella da cui è partito tutto.
    .alt = Lo spazio di lavoro CaTRoX di rox: la skin foobar2000 ricreata, con una resa circolare della copertina a CD, un elenco di campi di metadati a sinistra e tracce raggruppate per album con pallini di valutazione.

workspace-llama = WinAmp, com'è nel tuo ricordo e non com'era davvero. Tahoma, scuro, nessuna cornice.
    .alt = Lo spazio di lavoro Llama di rox: un analizzatore di spettro a puntini in stile Winamp in alto, controlli di riproduzione verdi e sotto un elenco di tracce denso, senza alcuna cornice di finestra.

workspace-metro = Pannelli piatti e righe comode con la tinta dalla copertina attiva, così la palette segue quello che sta suonando.
    .alt = Lo spazio di lavoro Metro di rox: una griglia a tutta larghezza di copertine con i titoli sotto, e a destra un pannello di biografia dell'artista con foto, etichette di genere e numero di ascoltatori.

workspace-phosphor = Tutto a spaziatura fissa. Consolas, nessuna copertina nella ricerca, un terminale a cui capita di suonare musica.
    .alt = Lo spazio di lavoro Phosphor di rox: verde su nero a spaziatura fissa ovunque, un albero di cartelle accanto a una tabella di tracce e una forma d'onda verde in basso, come un terminale che suona musica.

workspace-critters = L'intera applicazione come stampa a 1 bit. Un dithering ordinato su ogni superficie, toni che collassano con i bassi profondi, e un muro di rumore dietro i pannelli che si muove con il brano.
    .alt = Lo spazio di lavoro Critters di rox: l'intera finestra resa in dithering ordinato in bianco e nero, con una mensola curva di copertine sopra una barra di scorrimento, una riga di controlli, una striscia di forma d'onda e una tabella di tracce, tutto su un campo di rumore in movimento.

workspace-diffuse = Solo l'album in riproduzione, su una velatura morbida ricavata dalla sua stessa copertina. Monocromatico di proposito, così il colore lo porta l'immagine, e la libreria aspetta in un cassetto sul bordo destro. I pulsanti e il volume svaniscono finché il puntatore resta fermo.
    .alt = Lo spazio di lavoro Diffuse di rox: una grande copertina riempie la parte sinistra della finestra su una sfumatura sfocata della stessa immagine, con titolo, artista e album accanto sopra una sottile linea di scorrimento, una fila di pulsanti di riproduzione e un cursore del volume.

workspace-evergreen = Una home per la tua libreria: una barra di navigazione a sinistra, file di ciò che hai ascoltato e di ciò che è appena arrivato, e a destra quello che sta suonando. L'accento verde prende il colore di ogni copertina.
    .alt = Lo spazio di lavoro Evergreen di rox: una barra di navigazione verde scuro con brani, album, artisti e playlist, una home con un saluto, statistiche di ascolto e file di copertine, e a destra la copertina del brano in riproduzione sopra la coda.

## Altro

more-title = Altro su rox
    .description = Le pagine che stanno fuori dalla navigazione principale: il confronto con foobar2000, cosa cercare in un lettore per una libreria locale, e come funziona rox su Linux, macOS e Windows.

more-lede = Le pagine che non hanno posto nella navigazione, tenute a portata di mano invece che cancellate.

more-why = Perché esistono
    .p1 = Queste pagine esistono per essere trovate. Chi nel { $year } cerca un'alternativa a foobar2000 su Linux, o sta capendo quale lettore sopravvive a una libreria di queste dimensioni, dovrebbe atterrare dove gli si risponde, non su una home scritta per chi già sa cos'è rox.
    .p2 = Stanno fuori dalla navigazione di proposito. Il sito vero e proprio è tre pagine: cos'è rox, come si prende, com'è fatto. Impilare il resto nell'intestazione renderebbe più difficile trovare quello per cui sei venuto, e sarebbe un pessimo scambio per chi arriva sapendo già tutto.
    .p3 = Magari tutto questo su rox e foobar2000 lo sai già. Molti di quelli che atterrano qui non lo sanno, ed è per loro che ci sono. Ognuna dice dove rox perde tanto quanto dove vince, e non ripete niente di quello che trovi in [home](/).

more-pages = Le pagine
more-closer = Se preferisci saltare tutto questo, dalla [pagina di download](/download) mancano due clic a un lettore in funzione, e il [codice sorgente](@repo) è la documentazione più onesta che c'è qui.

## Le pagine fuori dalla navigazione

page-foobar2000-alternative = L'alternativa a foobar2000
    .blurb = Cosa ha fatto bene foobar2000, dove ti lascia a piedi e cosa fa rox al riguardo. Comprese le voci in cui foobar2000 è ancora avanti.

page-catrox = CaTRoX, ricostruito nativo
    .blurb = Il tema foobar2000 da cui è partito tutto, chi l'ha fatto, e cosa è servito per far girare quel look senza Windows sotto.

page-nekorox = NekoRoX, e dov'è finito
    .blurb = Il fork di CaTRoX che ho mantenuto per dieci anni, perché si è fermato, e quali dei suoi pannelli esistono oggi in rox. Compreso AlphaRoX, quello chiaro.

page-music-visualizer = La visualizzazione, e lo strato che c'è sotto
    .blurb = Pannelli di spettro e forma d'onda, preset Milkdrop tramite projectM, shader WGSL, una tela che si muove con la musica, renderer, e i segnali con nome ricavati dall'audio che li muovono.

page-cue-sheets = Rip FLAC e CUE
    .blurb = Un'immagine di disco intero e il suo sheet, indicizzati come tracce vere che si scorrono, si ordinano, si scrobblano e si concatenano senza stacchi.

page-mp3tag-alternative = Un'alternativa a Mp3tag per Linux
    .blurb = Modifiche in blocco, una griglia per file, e un percorso di scrittura che copia, verifica e rinomina invece di modificare i tuoi file sul posto.

page-musicbee-alternative = Un'alternativa a MusicBee
    .blurb = Cosa fa MusicBee che rox non fa, cosa fa rox che MusicBee non può fare, e perché la risposta onesta dipende dal tuo sistema operativo.

page-replaygain = ReplayGain, e quanto costa
    .blurb = Cosa fa davvero ReplayGain, guadagno per traccia contro guadagno per album, misurare i file che nessuno ha mai taggato, e perché accenderlo significa rinunciare al bit-perfect.

page-control = Un lettore su cui costruire
    .blurb = Il socket di controllo JSON-RPC, gli eventi che spinge, il proxy MCP e lo stream in uscita verso Icecast, e come i pezzi si sommano in un front end tutto tuo.

page-plugins = Plugin, e cosa portano dentro
    .blurb = Come i plugin portano musica da fuori dentro rox e i renderer ci disegnano immagini: installare un pacchetto, la sandbox, cosa approva accenderne uno, la finestra Componenti aggiuntivi, e come scrivere il tuo.

page-best-music-player = Il miglior lettore musicale per una libreria locale
    .blurb = Cosa distingue davvero i lettori una volta che la tua collezione è seria, e come se la cava il gruppo su 60.000 tracce.

page-linux = rox su Linux
    .blurb = AUR e Nix, Wayland e X11, uscita esclusiva ALSA, tasti multimediali MPRIS, e i benchmark contro altri sei lettori Linux.

page-windows = rox su Windows
    .blurb = Un installer o uno zip portatile, uscita esclusiva WASAPI, e una lettura onesta su cosa significhi competere con foobar2000 in casa sua.

page-macos = rox su macOS
    .blurb = Apple Silicon, firmato e notarizzato, menu nella barra di sistema, uscita esclusiva CoreAudio.

page-stream = Musica che non è sul tuo disco
    .blurb = Un server Subsonic rispecchiato nella libreria, stazioni radio con buffer per riavvolgere e registrazione dei brani, lo scrobbling e lo stream in uscita verso Icecast.

page-setups = Sei modi di configurarlo
    .blurb = Una postazione per i tag, una sala d'ascolto, un lettore mini, una postazione per i visual, un lettore telecomandato e una copia portatile, ciascuno con i pannelli, le finestre e le impostazioni che richiede.

page-benchmarks = Benchmark
    .blurb = Avvio, memoria, CPU a riposo e prima importazione per rox e altri dieci lettori su Linux e Windows, con ogni esecuzione in un file CSV.

page-made = Com'è fatto rox
    .blurb = In cosa è scritto rox, come viene testato, misurato e rilasciato, cosa invia in rete e chi lo scrive.

## Non trovata

notfound-title = Pagina non trovata
    .description = Questa pagina non esiste su rox.music.
notfound-h1 = Da queste parti non c'è niente
notfound-nav = Vie d'uscita

## Le tre pagine di piattaforma, cornice comune

platform-breadcrumb = rox su { $platform }
platform-limits = Cosa non può fare su { $platform }
platform-closer = Puntalo sulla tua libreria
    .body = Libero e open source sotto AGPL. Nessun account, e niente che resti in esecuzione in background quando lo chiudi.
platform-more = Altro su [com'è fatto](/#looks), il [confronto completo con foobar2000](/foobar2000-alternative), o cosa stia facendo davvero l'uscita esclusiva qui sopra, in [ReplayGain e bit-perfect](/replaygain).

## Linux

linux = rox - un lettore musicale nativo per Linux
    .description = Un lettore musicale Linux nativo per grandi librerie locali. Sull'AUR e come flake Nix, Wayland e X11, uscita esclusiva ALSA, tasti multimediali MPRIS, e una finestra in meno di un secondo a 60.000 tracce.
    .image-alt = Il logo rox sopra la frase in inglese: a music player for Linux that was built for Linux. Sotto, il lettore rox nello spazio di lavoro Phosphor, testo verde a spaziatura fissa con un elenco di tracce sopra una barra di scorrimento e una forma d'onda
    .h1 = Un lettore musicale per Linux, costruito per Linux
    .lede = Non un port, non un involucro Electron, e non foobar2000 sotto Wine. Un binario nativo che tratta Linux come piattaforma di prima classe invece che come la terza.
    .aside = Un'uscita esclusiva che riferisce cosa ha davvero accettato la scheda audio invece di cosa le hai chiesto, e un look che costruisci qui e passi a qualcuno che sta su Windows. Se è il genere di cosa a cui Linux ti ha abituato a rinunciare, è qui che la trovi.
    .siblings = Lo stesso lettore su [Windows](/windows) e [macOS](/macos).

linux-why = Il problema per cui è stato scritto
linux-why-1 = I buoni lettori Linux rinunciano ognuno a qualcosa. Il tagging di Tauon resta in superficie. Strawberry non lo componi a pannelli. Quod Libet non è un lettore per cui qualcuno si metterebbe a fare temi. Lo stack che fa insieme pannelli, tagging approfondito e un modo di fare i temi è bloccato su Windows da vent'anni.
linux-why-2 = Far girare quello stack sotto Wine funziona finché non funziona più. Una skin come CaTRoX sta insieme grazie a soluzioni di fortuna impilate e, in alcuni punti, a Internet Explorer che renderizza dentro i pannelli. Attraverso uno strato di traduzione diventa evidente quanta parte sia fortuna, e ogni aggiornamento del sistema è un'occasione per scoprirlo.
linux-why-3 = rox è quella forma scritta in modo nativo: una cinquantina di tipi di pannello che disponi tu, un editing dei tag a cui puoi affidare una collezione vera, e temi che viaggiano come un singolo file.

linux-install = Installarlo
linux-install-1 = Su Arch l'AUR ha `rox-player`, che compila l'ultima release dai sorgenti, `rox-player-bin`, che la installa precompilata, e `rox-player-git`, che compila la punta di main. L'autore li co-mantiene tutti e tre. Va bene qualsiasi helper, oppure cloni e lanci `makepkg -si` a mano.
linux-install-2 = Il repository è anche un flake, quindi Nix e NixOS lo ottengono senza un passaggio di pacchettizzazione. Il primo comando avvia rox senza installare nulla, il secondo lo mette nel tuo profilo.
linux-install-3 = Ovunque altro, estrai il tarball e avvia `./rox`. Un binario, nessun installer, niente che resti indietro quando lo cancelli.

linux-display = Wayland e X11
linux-display-1 = Entrambi, in modo nativo, tramite gpui. Le decorazioni della finestra sono un'impostazione per spazio di lavoro invece che una decisione presa in fase di compilazione, quindi puoi usare decorazioni lato server su un layout e una senza bordi sul successivo, senza riavviare in una build diversa.

linux-alsa = Uscita esclusiva tramite ALSA
linux-alsa-1 = La modalità esclusiva apre la scheda audio direttamente come `hw:CARD=x,DEV=n`. È l'unico nome ALSA senza dmix, senza plug e senza server audio da nessuna parte nel percorso, ed è proprio questo che ne fa l'unica strada che rifiuta una frequenza che non sa fare invece di ricampionare in silenzio verso qualcos'altro.
linux-alsa-2 = Lo scambio è quello onesto: finché rox tiene la scheda in modalità esclusiva, la tiene. Nient'altro nel sistema suona attraverso quel dispositivo finché non smetti. rox ti dice cosa ha davvero accettato l'hardware invece di cosa hai chiesto, così una discrepanza compare come un numero invece che come un sospetto.
linux-alsa-3 = La modalità condivisa è quella predefinita e si comporta come qualsiasi altra applicazione sul tuo desktop.

linux-desktop = Integrazione con il desktop
linux-desktop-1 = I tasti multimediali e il brano in riproduzione passano da un vero servizio MPRIS, quindi playerctl, i widget multimediali di GNOME e KDE, e qualsiasi altra cosa parli `org.mpris.MediaPlayer2` lo vedono senza configurazione.
linux-desktop-2 = L'icona nell'area di notifica va sul bus tramite StatusNotifierItem, ed è questo che rende sicura la chiusura in tray: se non c'è nessun host SNI in esecuzione a riceverla, chiudere l'ultima finestra chiude davvero, invece di lasciare in giro un processo senza interfaccia a cui non puoi più tornare.

linux-benchmarks = Misurato contro lettori Linux
linux-benchmarks-1 = Sei dei lettori nei [benchmark](/benchmarks) sono software Linux: Elisa, fooyin, Quod Libet, Strawberry, Museeks e Tauon. Hanno girato tutti su una sola macchina con le stesse due librerie. Con 60.000 tracce su un disco rigido, rox è il primo a mostrare una finestra, il primo a finire di caricare e quello che usa meno memoria.

linux-limit-arch = Solo x86_64. Non c'è una build Linux aarch64, quindi le schede ARM e Asahi richiedono una compilazione dai sorgenti.
linux-limit-arm = Le build ARM64 non sono state provate su hardware ARM.
linux-limit-plugins = I [plugin](/plugins) aggiungono sorgenti musicali, testi, ricerca dei tag, informazioni sugli artisti e azioni di menu, e i renderer disegnano immagini in un pannello, su una tela o dietro la finestra. Su Linux girano entrambi in una sandbox che li tiene a quello che dice la loro scheda. Nessuno dei due può elaborare l'audio o aggiungere un nuovo tipo di pannello, quindi niente qui sostituisce un componente foobar2000 che fa una delle due cose.

## Windows

windows = rox - un lettore musicale per Windows, installato o portatile
    .description = Un lettore musicale Windows nativo per grandi librerie locali. Un installer o uno zip portatile, uscita esclusiva WASAPI, editing dei tag approfondito, e pannelli che componi tu.
    .image-alt = Il logo rox sopra la frase in inglese: a music player for Windows, from someone who left Windows. Sotto, il lettore rox nello spazio di lavoro Llama, con un analizzatore di spettro in stile Winamp sopra un elenco di tracce verde
    .h1 = Un lettore musicale per Windows, da chi Windows l'ha lasciato
    .lede = Su Windows foobar2000 gioca in casa, e in casa è fortissimo. Questa pagina lo dice senza giri, insieme ai motivi precisi per cui potresti volere comunque rox.
    .aside = Quello che costruisci qui è un file, e si apre identico sulla macchina Linux o Mac accanto. Se una configurazione su cui hai passato un fine settimana è mai rimasta bloccata su un solo sistema operativo, è quella la parte che vale un pomeriggio.
    .siblings = Lo stesso lettore su [Linux](/linux) e [macOS](/macos).

windows-awkward = Partiamo dalla parte scomoda
windows-awkward-1 = Se usi Windows e il tuo foobar2000 è configurato come piace a te, stabile da anni, rox non è un passo avanti. foobar2000 ha due decenni di componenti, un ingombro minore e nessuna sorpresa rimasta dentro. Far finta del contrario su una pagina come questa sarebbe il modo più facile di farti buttare via il pomeriggio.
windows-awkward-2 = I motivi per dare comunque un'occhiata sono pochi e concreti. Vuoi lo stesso lettore e lo stesso layout sulla macchina Linux o Mac che comunque usi. Vuoi un codice leggibile e una licenza AGPL invece di freeware chiuso. Oppure vuoi un modo vero di condividere i temi, in cui un look intero è un file che puoi mandare a qualcuno, invece di una cartella di componenti, configurazioni e script che si rimonta solo sulla tua macchina.

windows-install = Installarlo
windows-install-1 = Avvia l'installer e rox finisce nel tuo menu Start, dove ogni nuova versione lo aggiorna sul posto. Oppure estrai la versione portatile dove vuoi e avvia `rox.exe`, senza nemmeno una voce di disinstallazione. In entrambi i casi nessun servizio, e niente resta in esecuzione in background una volta chiuso.
windows-install-2 = La modalità portatile tiene libreria, impostazioni e cache in una cartella `rox-data` accanto all'eseguibile, quindi tutto sta su una chiavetta. Passa `--portable` per un avvio, oppure metti un file vuoto chiamato `portable` accanto all'eseguibile per renderlo permanente.
windows-install-3 = L'installer è firmato, e lo sono anche `rox.exe` e `rox-mcp.exe`, sia nell'installer sia nella versione portatile.

windows-wasapi = Uscita esclusiva tramite WASAPI
windows-wasapi-1 = La modalità esclusiva prende l'endpoint in WASAPI exclusive, il che mette la frequenza e la profondità di bit del file davanti al convertitore senza niente in mezzo. rox riferisce cosa ha davvero accettato il dispositivo, quindi se l'hardware ha rifiutato in silenzio i tuoi 192 kHz lo scopri da un valore a schermo invece che da una discussione su un forum.
windows-wasapi-2 = Finché tiene l'endpoint, nient'altro sulla macchina suona attraverso quel dispositivo. È questo che significa esclusiva ed è il motivo per cui non è l'impostazione predefinita.

windows-integration = Il resto dell'integrazione con Windows
windows-integration-1 = I tasti multimediali e il riquadro del brano in riproduzione passano da SMTC, la stessa superficie di sistema che usano le app integrate, quindi il pannello dei tasti del volume mostra la traccia e i pulsanti di riproduzione funzionano.
windows-integration-2 = C'è un'icona nell'area di notifica con la chiusura in tray, quindi chiudere l'ultima finestra lascia la musica in riproduzione invece di fermarla, e l'icona è la strada per rientrare. Uno spazio di lavoro può anche togliere del tutto la cornice della finestra, o tenerla e rinunciare solo al bordo di ridimensionamento, il che lascia intatti l'ombra, i layout Snap e Win+freccia e costa solo il trascinamento dal bordo.

windows-renderers = Renderer, sulla scia di Spout
windows-renderers-1 = Su Windows Spout è il modo in cui i software per VJ passano fotogrammi dal vivo da un programma all'altro, e i renderer di rox riprendono quell'idea: un programma disegna, rox mostra. Un renderer disegna un pannello Renderer, un target su una [tela](/music-visualizer) o lo sfondo della finestra, nutrito dai segnali della musica, così un'immagine che gli shader di rox non sanno fare, come una scena 3D, può arrivare da un programma fatto apposta. I fotogrammi viaggiano su un canale tutto di rox, un blocco di memoria condivisa che rox presta al renderer, e rox può prestargli anche una texture Direct3D 11 su cui disegnare. Un renderer gira in un AppContainer tutto suo, e la scheda con cui lo accendi elenca quello che chiede. rox parla anche Spout direttamente. Un pannello come i testi, la copertina o lo spettro può uscire come mittente Spout con lo sfondo trasparente perché OBS o Resolume lo prendano, e un pannello Renderer, un target su una tela o lo sfondo possono mostrare qualsiasi mittente Spout sullo stesso computer. [Come funzionano i renderer](/plugins#renderers).

windows-limit-arch = Solo x86_64. Non c'è una build Windows ARM64.
windows-limit-arm = Le build ARM64 non sono state provate su hardware ARM.
windows-limit-plugins = I [plugin](/plugins) aggiungono sorgenti musicali, testi, ricerca dei tag, informazioni sugli artisti e azioni di menu, e i renderer disegnano immagini in un pannello, su una tela o dietro la finestra. Nessuno dei due può elaborare l'audio o aggiungere un nuovo tipo di pannello, quindi un componente foobar2000 che fa una delle due cose qui non ha un equivalente. Entrambi girano in una sandbox, un AppContainer tutto loro, che non può impedire che leggano il registro o qualsiasi cosa su un'unità FAT o exFAT. La scheda nomina entrambe le cose. Se la cartella dati di rox è su un'unità FAT, exFAT o di rete, rox non può isolare niente, e la scheda dice che il plugin o il renderer gira con i tuoi permessi.

## macOS

macos = rox - un lettore musicale nativo per macOS
    .description = Un lettore musicale macOS nativo per grandi librerie locali. Apple Silicon, firmato e notarizzato, menu nella barra di sistema, uscita esclusiva CoreAudio, ed editing dei tag approfondito.
    .image-alt = Il logo rox sopra la frase in inglese: a native music player for macOS. Sotto, il lettore rox nello spazio di lavoro Evergreen, con una pagina iniziale di copertine e a destra la copertina della traccia in riproduzione
    .h1 = Un lettore musicale nativo per macOS
    .lede = foobar2000 ora ha una vera build per Mac. Quello che sul Mac non ha è il motivo per cui la gente lo configurava su Windows.
    .aside = Menu dove macOS li mette, una cinquantina di tipi di pannello da disporre come vuoi, e { workspace-count } look completi a un clic dalla finestra di benvenuto. Se configurare il lettore è la parte che ti piace davvero, qui c'è di che divertirsi.
    .siblings = Lo stesso lettore su [Linux](/linux) e [Windows](/windows).

macos-gap = Cosa manca sul Mac, nello specifico
macos-gap-1 = foobar2000 v2 ha una versione macOS ufficiale, e questa pagina non farà finta di niente. Il punto è che l'ecosistema di componenti e skin, quello che rendeva un'installazione Windows degna di un fine settimana di configurazione, è rimasto su Windows. Su un Mac ottieni il lettore senza l'ecosistema che ne giustificava la scelta.
macos-gap-2 = rox riporta dentro la composizione e i temi: una cinquantina di tipi di pannello disposti come vuoi, duplicati con le loro configurazioni, staccati in finestre vere, e un look intero salvato come un file condivisibile. Uno degli spazi di lavoro inclusi, { workspace-count } in tutto, è una ricreazione di CaTRoX, il che dice onestamente a cosa punta.

macos-install = Installarlo
macos-install-1 = Apri il DMG e trascina rox in Applicazioni. I rilasci sono firmati con un Apple Developer ID e notarizzati, quindi Gatekeeper lo lascia aprire senza il balletto del clic destro e Apri né un giro nel pannello di sicurezza.

macos-native = Si comporta come un'applicazione Mac
macos-native-1 = I menu stanno nella barra dei menu di sistema, dove macOS se li aspetta, non in una barra disegnata dentro la finestra. Il pulsante verde fa lo schermo intero nativo, e tenendo premuto Opzione ottieni lo zoom.
macos-native-2 = Chiudere l'ultima finestra lascia rox nel Dock invece di uscire, il che è la convenzione della piattaforma e la metà macOS della chiusura in tray.

macos-coreaudio = Uscita esclusiva tramite CoreAudio
macos-coreaudio-1 = La modalità esclusiva pilota il dispositivo tramite CoreAudio alla frequenza propria del file, e riferisce cosa ha accettato l'hardware invece di cosa era stato richiesto. Utile soprattutto se hai un DAC che se lo merita, e disattivata di default perché togliere un dispositivo al resto del sistema dovrebbe essere una decisione presa apposta.

macos-renderers = Renderer, sulla scia di Syphon
macos-renderers-1 = Syphon ha dato ai software per VJ su Mac un modo per passare fotogrammi dal vivo da un programma all'altro, e i renderer portano quella divisione dei ruoli dentro rox. Un renderer è un programma a parte che disegna un pannello Renderer, un target su una [tela](/music-visualizer) o lo sfondo dietro tutti i pannelli, con i segnali della musica come ingresso. I suoi fotogrammi arrivano a rox attraverso memoria condivisa che rox gli presta, un canale tutto di rox. Gira sotto un profilo Seatbelt che tiene fuori dalla sua portata i tuoi file, gli appunti e le tue altre app, e la sua scheda elenca quello che chiede. rox parla anche Syphon direttamente. Un pannello come i testi, la copertina o lo spettro può uscire come server Syphon con lo sfondo trasparente perché OBS o Resolume lo prendano, e un pannello Renderer, un target su una tela o lo sfondo possono mostrare qualsiasi server Syphon sullo stesso Mac. [Come funzionano i renderer](/plugins#renderers).

macos-limit-silicon = Solo Apple Silicon. Non c'è una build Intel, quindi un Mac Intel richiede una compilazione dai sorgenti.
macos-limit-xcode = Compilare dai sorgenti richiede Xcode, con o senza nix: gpui compila shader Metal in fase di build e nix non può distribuire la toolchain Metal di Apple.
macos-limit-plugins = I [plugin](/plugins) aggiungono sorgenti musicali, testi, ricerca dei tag, informazioni sugli artisti e azioni di menu, e i renderer disegnano immagini in un pannello, su una tela o dietro la finestra. Nessuno dei due può elaborare l'audio o aggiungere un nuovo tipo di pannello, quindi un componente foobar2000 che fa una delle due cose qui non ha un equivalente. Entrambi girano in una sandbox, un profilo Seatbelt che li tiene a quello che elenca la loro scheda, come su Linux.

## Miglior lettore per una libreria locale

best-breadcrumb = Miglior lettore musicale
best-title = Il miglior lettore musicale per una libreria locale nel { $year }
    .description = Le app di streaming e i lettori di libreria si giudicano su cose diverse. Cinque criteri che distinguono davvero i lettori musicali desktop una volta che la tua collezione è seria, misurati su 60.000 tracce.

best-lede = Non la migliore app musicale. Quelle sono client di streaming e si giudicano su catalogo e prezzo. Qui la domanda è più stretta: quale lettore desktop regge quando la musica è già sul tuo disco e ce n'è tanta.

disclosure = Trasparenza
best-disclosure = rox è uno dei lettori in questo confronto e questo è il suo sito, quindi leggi prima i criteri e poi i numeri. Tutti e cinque reggono, che tu finisca per scaricare qualcosa oppure no.

best-criteria = Cinque cose che li distinguono davvero

best-criterion-size = Deve sopravvivere alle dimensioni della tua libreria
    .body = La maggior parte dei lettori viene mostrata su qualche centinaio di album. I guasti interessanti cominciano nell'ordine delle decine di migliaia, dove la scansione si porta via una serata, lo scorrimento scatta e la memoria sale finché qualcosa cede. È l'unico criterio che non puoi valutare da uno screenshot, ed è quello che decide se fra un anno userai ancora quella cosa.

best-criterion-read = Deve leggere bene i tuoi tag
    .body = Una scorsa all'intestazione ti dà un nome di traccia e una durata sbagliata. Leggere in profondità vuol dire tag completi, durate reali, e il codec, la frequenza e la profondità di bit di ogni singolo file. Vuol dire anche che i file con tag rotti vengono indicizzati invece di essere scartati in silenzio, perché una libreria che perde di nascosto 300 file è peggio di una che lo ammette.

best-criterion-write = Deve lasciarti riscrivere i tag
    .body = Una collezione curata è una collezione che si modifica. Modifiche in blocco, scritture atomiche perché un crash non tronchi un file, e voti conservati nei file stessi invece che in un database che non puoi portarti via.

best-criterion-layout = Il layout deve essere il tuo
    .body = Il gusto qui è davvero personale, ed è proprio l'argomento a favore della composizione invece di un buon layout predefinito. Pannelli che disponi, duplichi con configurazioni proprie e stacchi in finestre vere battono qualsiasi singolo layout scelto da qualcun altro.

best-criterion-yours = Deve restare tuo
    .body = Alle librerie locali si torna quando un servizio toglie un album o cambia le condizioni. Un lettore che risponde a questo con un account, telemetria o un abbonamento non ha capito il senso di quello che sta suonando.

best-measured = Com'è il primo criterio, misurato
    .body = Undici lettori tra Linux e Windows, due librerie, una macchina, un banco di prova. Il tempo di avvio e il costo a riposo sono le parti che senti tutti i santi giorni.

best-shortlist = La rosa onesta
    .p1 = Se sei su Windows e usi già [foobar2000](/foobar2000-alternative), hai la risposta e ce l'hai da vent'anni. Niente in questa pagina batte un foobar2000 che funziona, sulla sua piattaforma.
    .p2 = Se vuoi qualcosa con un grande ecosistema di plugin e una lunga storia su Linux, Quod Libet e Strawberry sono entrambe risposte vere, ed entrambe sono più lente a caricare una libreria di queste dimensioni di quanto siano piacevoli una volta caricata. Se il criterio del tagging è quello che ti interessa davvero, è trattato a parte come [alternativa a Mp3tag](/mp3tag-alternative), e il lato volume del primo criterio è coperto in [ReplayGain](/replaygain).
    .p3 = rox è la risposta se vuoi la forma di foobar2000 in modo nativo su Linux o macOS: pannelli che componi, tagging approfondito, temi come singoli file condivisibili, e un lettore che mostra una finestra in meno di un secondo con una libreria di queste dimensioni. È nuovo, e i suoi [plugin](/plugins) si fermano a sorgenti, testi, ricerca dei tag e informazioni sugli artisti, con i renderer per la grafica e niente per il DSP. Sono due costi reali.
    .aside = I cinque criteri qui sopra sono la base, non il tetto. I voti finiscono nei file stessi tramite FMPS e POPM invece che in un database che non puoi portarti via, e i generi a valori multipli si uniscono come un parere della libreria invece di riscrivere i tuoi tag. Se è questo che volevi da una libreria, è questo il lettore da puntare sul tuo disco.

best-closer = Misuralo sulla tua collezione
    .body = Il benchmark che conta è quello sul tuo disco. Libero e open source, nessun account, e gira da una cartella se preferisci non installare niente.

## MusicBee

musicbee-breadcrumb = Alternativa a MusicBee
musicbee-title = Un'alternativa a MusicBee per Linux e macOS nel { $year }
    .description = MusicBee esiste solo per Windows. rox è un lettore nativo per grandi librerie locali su Linux, macOS e Windows, con tagging approfondito e un layout che componi tu. Compreso quello che MusicBee continua a fare meglio.
    .image-alt = Il logo rox sopra la frase in inglese: a MusicBee alternative that isn't Windows-only. Sotto, il lettore rox nello spazio di lavoro Metro, con una griglia di copertine e a destra la copertina dell'album in riproduzione

musicbee-h1 = Un'alternativa a MusicBee che non è solo per Windows
    .lede = Il problema di MusicBee, visto da una macchina Linux o Mac, è che è ottimo e non c'è. Questa pagina parla di cosa si trasferisce davvero e cosa no.

musicbee-good = Cosa fa bene MusicBee
    .p1 = L'ampiezza. Gestisce bene una libreria grande, si occupa di playlist automatiche e automazione della coda, sincronizza con lettori portatili, fa podcast e radio in streaming, converte formati, e con le skin diventa qualcosa che guardi volentieri. È gratuito, è rifinito, e per molte persone è l'ultimo lettore musicale che abbiano mai dovuto installare.
    .p2 = E gira su Windows, punto. Con Wine ne ottieni una versione, con la solita avvertenza che funziona finché un aggiornamento non decide altrimenti.

musicbee-gaps = Cosa non fa rox
    .body = Questo prima di tutto, perché è la parte che per molti decide la questione e seppellirla ti farebbe perdere tempo.
    .close = Quattro punti reali, e l'elenco non è stato gonfiato per sembrare onesto. Se due di questi fanno parte del tuo modo di usare un lettore, fermati qui.

musicbee-gap-sync = **Nessuna sincronizzazione con dispositivi.** Se la musica la sposti su un telefono o su un DAP passando dal lettore, rox non ha proprio una risposta.
musicbee-gap-radio = **Nessun podcast.** Le stazioni radio si ascoltano e si possono salvare mentre vanno, ma rox non si abbona a un feed di podcast.
musicbee-gap-plugins = **I plugin non cambiano il lettore.** Un [plugin](/plugins) aggiunge una sorgente da sfogliare e ascoltare, oppure testi, ricerca dei tag e informazioni sugli artisti per tutta la libreria, e un renderer disegna immagini. Un'estensione che cambiava il funzionamento del lettore stesso deve già esistere in rox.
musicbee-gap-ffmpeg = **La conversione richiede ffmpeg.** rox converte tra formati, ma pilota un ffmpeg che hai installato tu invece di portarsi dietro un encoder proprio, e non ricodifica in direzione di un dispositivo perché non c'è nessuna sincronizzazione per cui ricodificare.

musicbee-transfers = Cosa si trasferisce, e cosa è meglio
    .p1 = La libreria regge alle dimensioni che gli utenti di MusicBee tendono ad avere. Uno scanner parallelo legge tag completi, durate reali e il codec, la frequenza e la profondità di bit di ogni file invece di scorrere le intestazioni, e i file con tag illeggibili vengono indicizzati per nome file invece di sparire in silenzio. L'editing dei tag è un editor vero, con modifiche in blocco, una griglia per file, e un [percorso di scrittura che copia e verifica](/mp3tag-alternative) invece di modificare gli originali sul posto.
    .p2 = L'interfaccia è la differenza più grossa. MusicBee ti dà un buon layout e un po' di personalizzazione; rox ti dà una cinquantina di tipi di pannello che disponi tu, duplichi con configurazioni proprie e stacchi in vere finestre di sistema. Un look intero è un file con layout, palette e aspetto, il che significa che l'assetto su cui ti fermi lo puoi passare a qualcun altro, o portare sull'altra macchina, invece di lasciarlo vivere su una sola installazione.
    .p3 = Le playlist automatiche si trasferiscono. Una playlist intelligente in rox è una query salvata scritta nella stessa sintassi del campo di ricerca, con ordinamento e limite facoltativi, e si riesegue a ogni aggiornamento del pannello invece di conservare un'istantanea vecchia. L'editor accetta la query come testo o come righe di regole e ti mostra man mano cosa pesca, così scopri di aver scritto la regola sbagliata prima di salvarla con un nome.
    .p4 = C'è anche l'automazione della coda: rox la ricarica quando si svuota, dal tuo ordine di navigazione, dalle tracce a cui non arrivi mai, o da come suona la traccia in corso. Quest'ultima cosa nasce dall'analisi dei tuoi file sulla tua macchina, quindi funziona su una libreria di cui su internet nessuno ha mai sentito parlare.

musicbee-size = La questione delle dimensioni
    .body = MusicBee è nella tabella di Windows, misurato sulla stessa macchina con le stesse due librerie di tutti gli altri lettori qui. Passa da 10.000 a 60.000 tracce per vedere quanto costa la dimensione della tua libreria in ognuno.

musicbee-split = Il bivio onesto
    .p1 = Resti su Windows con un MusicBee che sincronizza il telefono e lo riempie di podcast? Niente qui lo sostituisce, e cambiare ti costerebbe due funzioni di cui rox non ha alcuna versione.
    .p2 = Passi a Linux o a un Mac, o ci sei già e guardi il vuoto lasciato da MusicBee? È tutta la ragione per cui questo esiste, e lo scambio è preciso: rinunci alla sincronizzazione e ai podcast, e ottieni un lettore nativo con un tagging più profondo, un layout che costruisci tu, e una libreria che resta veloce a sessantamila tracce.
    .aside = Staccare un pannello in una finestra di sistema tutta sua, o passare a qualcuno l'intero layout come un file, non sono righe di un confronto di funzioni perché dall'altra parte non c'è niente da confrontare. Se è questo che cercavi, l'hai trovato.

musicbee-closer = Mettilo alla prova sulla tua libreria
    .body = Libero e open source sotto AGPL, nessun account, e gira da una cartella se preferisci non installare niente. C'è anche un [confronto con foobar2000](/foobar2000-alternative), se è davvero quella la configurazione che stai lasciando.

## CaTRoX

catrox-title = CaTRoX, ricostruito come lettore nativo
    .description = Il tema CaTRoX per foobar2000, chi l'ha costruito, e cosa è servito per far girare quel look in modo nativo su Linux e macOS, senza Windows né Wine sotto.
    .image-alt = Il logo rox sopra la frase in inglese: CaTRoX, without Windows underneath it. Sotto, il lettore rox nello spazio di lavoro CaTRoX, con una copertina a forma di disco accanto a un elenco di tracce raggruppate per album

catrox-h1 = CaTRoX, senza Windows sotto
    .lede = rox include uno spazio di lavoro CaTRoX. Questa è la pagina sul perché, e sulle persone al cui lavoro si appoggia.

catrox-credit = Il merito a chi spetta
    .body = CaTRoX è un tema per foobar2000. Il design e la palette originali sono di eXtremeHunter1972, e l'edizione che la maggior parte delle persone ha davvero usato è [CaTRoX_QWR](https://theqwertiest.github.io/CaTRoX_QWR/), ricostruita e mantenuta da TheQwertiest. rox non è affiliato a nessuno dei due, e niente qui è codice loro. Lo spazio di lavoro qui sotto è la ricreazione di un look che hanno fatto loro.

catrox-was = Cos'era CaTRoX
    .p1 = Un layout denso, scuro e orientato all'informazione per foobar2000: la copertina resa come CD, un elenco di campi di metadati su un lato, tracce raggruppate per album con pallini di valutazione, e una barra dei menu esattamente dove va una barra dei menu. È quello che la gente intende quando dice che foobar2000 può essere bello, ed è gran parte del motivo per cui qualcuno si è mai sobbarcato la configurazione di foobar2000.
    .p2 = Non è mai stata una skin nel senso in cui la intende di solito un lettore musicale. CaTRoX è una pila di componenti, script di pannelli e configurazione, assemblata. È questo che lo rendeva potente, ed è anche questo che lo rende difficile da spostare, difficile da condividere e facile da rompere.

catrox-nekorox = Dove è entrato NekoRoX
    .p1 = L'autore di rox ne ha mantenuto un fork per anni. [NekoRoX](/nekorox) era CaTRoX con sopra un mucchio di pannelli, plugin e moduli di comodità: navigazione ad albero e a filtri, modalità mini e micro player, un pannello di testi sincronizzati, uno scorrimento di copertine, la presenza su Discord, strumenti Last.fm. Ora in cima al suo README c'è una nota che dice che non è più mantenuto, e che punta qui.
    .p2 = Il motivo di quella nota è il contenuto onesto di questa pagina. Passare a Linux a tempo pieno significava far girare l'intero assemblaggio sotto Wine, e una pila tenuta insieme da soluzioni di fortuna impilate, che in alcuni punti renderizza Internet Explorer dentro i pannelli, non gradisce uno strato di traduzione. Girava. Dava anche l'impressione che il prossimo aggiornamento potesse fermarlo per sempre, con dentro dieci anni di configurazione.

catrox-recreation = La ricreazione
    .body = Lo spazio di lavoro CaTRoX in rox è quel layout ricostruito con pannelli nativi: la resa circolare della copertina, l'elenco dei campi di metadati, l'elenco delle tracce raggruppato per album con i suoi pallini di valutazione, la barra dei menu. È un look, riprodotto, non il port di qualcosa. Nessun codice di CaTRoX esiste in rox e non potrebbe, dato che rox è Rust su [gpui](@gpui) e CaTRoX sono script di pannelli che girano dentro foobar2000. Il confronto più ampio con foobar2000, comprese le voci in cui è ancora avanti, sta su [una pagina sua](/foobar2000-alternative).
    .after = La parte che è cambiata è cosa serve per averlo. In rox un look intero è un singolo file che tiene insieme layout, palette e aspetto, quindi lo spazio di lavoro CaTRoX è a un clic dalla finestra di benvenuto, e quello che ci costruisci sopra è un file che puoi passare a qualcun altro. Nessun elenco di componenti, nessun ordine di installazione, nessuna configurazione che si rimonta solo sulla macchina su cui è stata costruita.

catrox-shot-alt = Lo spazio di lavoro CaTRoX in rox: una resa circolare della copertina a CD, un elenco di campi di metadati a sinistra con titolo, artista, album, codec e bitrate, e a destra tracce raggruppate per album con pallini di valutazione.

catrox-limits = Cosa non recuperi
    .aside = Quello che ottieni in cambio è un layout che si apre su Linux e macOS senza Wine nei paraggi, sopravvive a un aggiornamento di sistema e viaggia come un file. Dopo un decennio passato a mantenere l'originale, quello scambio è l'intera ragione per cui rox esiste.

catrox-limit-panels = Non ogni pannello di CaTRoX ha un equivalente. rox ha una cinquantina di tipi di pannello suoi e non sono gli stessi cinquanta.
catrox-limit-youtube = Nessuna riproduzione da YouTube. CaTRoX e NekoRoX ce l'avevano entrambi tramite componenti; rox riproduce quello che sta sul tuo disco.
catrox-limit-plugins = I plugin aggiungono sorgenti, testi, ricerca dei tag e informazioni sugli artisti, e i renderer disegnano immagini, ma nessuno dei due può elaborare l'audio o aggiungere un nuovo tipo di pannello. Quello che avresti risolto con quel genere di componente foobar2000 deve già esistere in rox, oppure non esiste affatto.
catrox-limit-fidelity = È una ricreazione fatta dall'esterno. I dettagli differiscono, e una corrispondenza al pixel non è mai stata l'obiettivo.

# $others è il numero degli spazi di lavoro inclusi meno questo. Prima
# c'era scritto "Cinque", che ha smesso di essere vero due spazi di lavoro
# fa.
catrox-closer = Provalo
    .body = Lo spazio di lavoro CaTRoX è incluso, a un clic dalla finestra di benvenuto. Ce ne sono altri { $others }, tra cui un [layout Foobar e uno a forma di WinAmp](/#looks).

## Cue sheet

cue-breadcrumb = Cue sheet
cue-title = Riprodurre i rip FLAC e CUE, una traccia alla volta
    .description = Un'immagine di disco intero accanto a un cue sheet, indicizzata come tracce vere: ogni segmento si scorre, si ordina, si scrobbla e passa senza stacchi al successivo, e le tue playlist non scoprono mai che tre righe condividono un file.

cue-h1 = I cue sheet, e i rip che si comportano da album
    .lede = Se hai rippato CD prima che dividere fosse la norma, una fetta della tua libreria è un FLAC per disco con accanto un file di testo. La maggior parte dei lettori o ignora lo sheet o tratta quello che descrive come roba di serie B. Ecco cosa ne fa rox.

cue-what = Cos'è davvero un rip cue
    .p1 = Un file audio che contiene un disco intero, e uno sheet `.cue` che elenca dove comincia ogni brano. È il modo accurato di conservare un CD, perché le pause tra i brani fanno parte del disco e dividere le butta via. È anche il formato che rompe l'assunto su cui è costruita ogni libreria musicale, cioè che un file è una traccia.
    .p2 = I lettori lo risolvono in uno di tre modi. Ignorare lo sheet e mostrare un brano da settanta minuti. Mostrare i brani dello sheet ma tenerli separati dalla libreria vera, così ricerca, ordinamento e playlist si comportano diversamente per loro. Oppure rendere la rottura reale e assorbirla una volta per tutte.

cue-rows = Righe vere, non frammenti
    .p1 = rox indicizza ogni segmento dello sheet come una normale riga della libreria, identificata dal suo file più il numero di traccia. Tutto quello che viene dopo la legge come una traccia, perché per tutto quello che viene dopo lo è. Le playlist la fotografano, gli ascolti ci si agganciano, la ricerca la trova, le colonne di ordinamento la ordinano, e nessuna di queste sa che undici righe puntano allo stesso FLAC.
    .p2 = L'alternativa che sceglie la maggior parte delle implementazioni è un percorso sintetico, `album.flac#3`, che tiene ordinato il database e sposta il problema su ogni pezzo di codice che aprirà quel percorso più tardi. Un suffisso non rimosso lì è un bug silenzioso che legge byte di tag dal nulla. Una libreria senza cue sheet non paga niente di tutto questo: i segmenti vivono in una tabella a parte, e sui percorsi caldi non li legge nessuno.

cue-playing = Riprodurre un segmento come un file
    .p1 = Il motore tratta un segmento come il mondo intero per quella traccia: un seek preciso al suo inizio, un taglio al campione su entrambi i bordi, e un confine di fine che prende la stessa strada di una vera fine di file. La riproduzione senza stacchi, la dissolvenza incrociata, lo stop dopo il brano corrente e la ripetizione funzionano tutti senza sapere che i segmenti esistano.
    .p2 = Il taglio in testa è il dettaglio che conta. Un seek preciso atterra su un confine di pacchetto invece che sul campione esatto, quindi senza scartare i frame tra l'atterraggio e l'inizio del segmento ogni brano si apre sulla coda di quello prima. È il suono di un'implementazione cue che nessuno ha finito.
    .p3 = I brani consecutivi di un rip condividono un gruppo album, ed è questo che impedisce alla dissolvenza incrociata di sfumare sopra gli attacchi senza stacchi del disco stesso. Un rip suona come il disco da cui è stato tratto.

cue-scanning = La scansione, e il diritto di cambiare idea
    .p1 = Lo sheet rivendica la sua immagine. Finché un cue elenca un file, quel file non ottiene una riga sua, quindi non ti ritrovi con undici tracce più un doppione da settanta minuti. L'aggiornamento si basa su quale dei due è stato modificato per ultimo, quindi modificare lo sheet o l'audio ritaglia il rip alla scansione successiva. Cancella lo sheet e l'immagine si richiude in una sola riga semplice.
    .p2 = I metadati preferiscono lo sheet e ricadono sui tag dell'immagine. Gli sheet scritti prima che esistesse la disciplina UTF-8 ottengono un ripiego cp1252, perché i vecchi rip sono esattamente la popolazione per cui questa funzione esiste.

cue-ratings = Voti che non timbrano tutto il disco
    .p1 = rox normalmente scrive i voti nei file stessi, che è la scelta giusta finché un file è una traccia. Su un rip cue non lo è: l'immagine appartiene a tutte e undici le tracce, quindi una scrittura per traccia timbrerebbe ognuna con le stesse stelle.
    .p2 = Per queste righe lo scrittore rifiuta la parte su file e il database tiene il valore. Le modifiche ai tag invece finiscono nel cue sheet stesso: titolo, artista e compositore sulle righe della traccia, i campi dell'album per tutto il foglio. Ottieni voti per traccia su un rip, e la tua immagine ne esce identica byte per byte.

cue-outstanding = Per ora restano fuori
    .body = I picchi della forma d'onda e il passaggio di analisi acustica leggono ancora l'immagine intera invece del segmento. I testi sono per file, quindi tutto il rip ne condivide uno. La misura ReplayGain per segmento e i blocchi CUESHEET incorporati nel FLAC non sono gestiti. Ognuno si aggiunge sopra al modo in cui i segmenti vengono identificati, e nessuno lo cambia.

cue-later = Le parti che noteresti solo dopo
    .aside = La misura di tutto questo non è se un rip si riproduce. È se, un mese dopo, qualcosa nella libreria si comporta ancora diversamente perché veniva da un'immagine.

cue-later-m3u = L'esportazione m3u scrive i segmenti come `path#N`, e l'importazione preferisce una corrispondenza esatta di percorso, quindi un elenco fa andata e ritorno attraverso altri software senza collassare sull'immagine.
cue-later-scrobble = Lo scrobbling e il brano in riproduzione deduplicano sulla coppia, quindi le undici tracce di un disco si scrobblano come undici tracce e non come una molto lunga.
cue-later-listens = Gli ascolti si riagganciano per segmento dopo una nuova scansione, quindi un disco conserva la sua cronologia di riproduzione per traccia anche quando ogni segmento porta tag identici.
cue-later-replaygain = Passa solo la coppia album dei valori ReplayGain. I valori per traccia scritti contro un'immagine di disco intero descrivono il disco, quindi vengono ignorati invece che creduti.

cue-closer = Puntalo sullo scaffale che non hai mai diviso
    .body = Lo scanner raccoglie gli sheet già alla prima passata, insieme a tutto il resto. Altro su [cosa si rompe alle dimensioni di una libreria](/best-music-player).

## foobar2000

fb-breadcrumb = Alternativa a foobar2000
fb-title = Un'alternativa a foobar2000 per Linux, macOS e Windows nel { $year }
    .description = foobar2000 ha azzeccato i layout a pannelli, il tagging approfondito e una scena di temi, e ne ha lasciato la maggior parte bloccata su Windows. rox è un lettore nativo e open source che porta tutte e tre su Linux e macOS.
    .image-alt = Il logo rox sopra la frase in inglese: a foobar2000 alternative that runs everywhere. Sotto, il lettore rox nello spazio di lavoro Foobar, con colonne di artisti e album accanto a un elenco di tracce raggruppate per album

fb-h1 = Un'alternativa a foobar2000 che gira ovunque
    .lede = foobar2000 ha azzeccato tre cose che quasi nient'altro azzecca insieme, e ne ha lasciate due bloccate su Windows. rox è il tentativo di portarle tutte e tre dall'altra parte.

fb-right = Cosa ha azzeccato foobar2000
    .p1 = Un'interfaccia che monti a partire da pannelli invece di accettare quello che lo sviluppatore ti ha consegnato. Sopra a quella, una scena di temi, ed è solo per questo che CaTRoX, [NekoRoX](/nekorox) e Georgia esistono. E una gestione di tag e libreria che non crolla quando la collezione arriva a decine di migliaia di file.
    .p2 = Molti lettori ne fanno una. Pochissimi ne fanno due. Lo stack che le fa tutte e tre è di fatto solo per Windows da vent'anni, e ogni tentativo di spostarlo ha significato rinunciare a una di esse.

fb-leaves = Dove ti lascia a piedi
    .p1 = Su Linux non c'è una build foobar2000 ufficiale, quindi le opzioni oneste sono Wine o qualcos'altro. Wine funziona finché non funziona più. Una skin come CaTRoX si appoggia a soluzioni di fortuna impilate e, in alcuni punti, a Internet Explorer che renderizza dentro i pannelli, e farlo passare per uno strato di traduzione mostra esattamente quanta parte sia tenuta insieme dalla fortuna. È sempre a un aggiornamento di sistema dal rompersi.
    .p2 = macOS sta meglio di prima. foobar2000 v2 include una vera build per Mac con un layout personalizzabile, e alcuni componenti ora la supportano. La maggior parte dell'ecosistema di componenti e skin che rendeva la versione Windows degna di un fine settimana di configurazione resta solo per Windows.
    .p3 = E su Windows stesso non c'è niente che non vada. Vale la pena dirlo chiaramente: se sei su Windows e il tuo foobar2000 funziona, rox non è un'emergenza.

fb-does = Cosa fa rox al riguardo
    .p1 = Nativo su tutte e tre le piattaforme, un binario ciascuna, scritto in Rust su [gpui](@gpui). Una cinquantina di tipi di pannello che disponi tu, duplichi con configurazioni indipendenti e stacchi in vere finestre di sistema. Lo scanner della libreria legge tag completi, durate reali e il codec, la frequenza e la profondità di bit di ogni file invece di scorrere le intestazioni, e regge a 60.000 tracce.
    .p2 = La risposta sul fronte dei temi è la parte che è cambiata di più. Uno spazio di lavoro è un singolo file che tiene insieme layout, palette e aspetto. Lo modifichi, lo rompi, lo passi a qualcuno e quella persona ottiene esattamente quello che avevi tu. Uno degli spazi di lavoro inclusi, { workspace-count } in tutto, è una [ricreazione di CaTRoX](/catrox), ed è l'onesta dichiarazione d'intenti.

fb-shot-alt = Lo spazio di lavoro CaTRoX in rox: la skin foobar2000 ricreata in modo nativo, con una resa circolare della copertina a CD, un elenco di campi di metadati a sinistra e tracce raggruppate per album con pallini di valutazione.

fb-table = Fianco a fianco
    .caption = foobar2000 e rox a confronto su supporto delle piattaforme, temi, licenza e maturità
    .area = Ambito
    .method = Tre righe vanno a foobar2000, e sono le tre dove ci vorrebbero anni per colmare il divario. Una tabella comparativa in cui una colonna vince tutto è pubblicità, non un confronto.

fb-row-linux = Nativo su Linux
    .fb = Nessuna build ufficiale. Solo Wine.
    .rox = A pieno titolo, x86_64.

fb-row-macos = Nativo su macOS
    .fb = Build ufficiale dalla v2.
    .rox = A pieno titolo, Apple Silicon.

fb-row-windows = Nativo su Windows
    .fb = Casa sua. Da oltre vent'anni.
    .rox = A pieno titolo, x86_64.

fb-row-panels = Pannelli da comporre
    .fb = Sì. L'interfaccia predefinita ha una modalità di modifica del layout, e Columns UI aggiunge i suoi pannelli.
    .rox = Una cinquantina di tipi di pannello, integrati, nessun componente da installare.

fb-row-sharing = Condividere un look
    .fb = Una skin è un mucchio di componenti, configurazioni e script. Notoriamente macchinosa.
    .rox = Un file solo, con layout, palette e aspetto.

fb-row-source = Sorgente disponibile
    .fb = Freeware a codice chiuso.
    .rox = AGPL-3.0, tutto quanto.

fb-row-components = Ecosistema di componenti
    .fb = Ognuno ha costruito su chi c'era prima. Qualsiasi cosa ti venga in mente.
    .rox = Plugin per sorgenti, testi, ricerca dei tag e informazioni sugli artisti, renderer per la grafica. Niente DSP, niente UI.

fb-row-maturity = Maturità
    .fb = Dal 2002. Non ti sorprende.
    .rox = Dal 2026. Ti sorprenderà, ogni tanto.

fb-row-footprint = Ingombro
    .fb = Notoriamente minuscolo.
    .rox = Un binario da 166 MB in un download da 56 MB, 164 MB residenti con 60.000 tracce su Linux.

fb-not = Chi non dovrebbe cambiare
    .p1 = Se sei su Windows, i tuoi componenti sono configurati e la cosa è stabile da un decennio, qui non c'è niente che valga il disturbo. Se dipendi da un componente foobar2000 per un DSP o un pannello di interfaccia tutto suo, rox non può sostituirlo: i suoi plugin aggiungono sorgenti, testi, ricerca dei tag e informazioni sugli artisti, i suoi renderer disegnano immagini, e si fermano lì. Se vuoi un software che ha già fatto tutti i suoi errori, rox è troppo giovane di due decenni.
    .p2 = Se sei passato a Linux lasciandoti dietro la configurazione, o sei su un Mac senza la maggior parte dei componenti su cui contavi, è quello il vuoto in cui questo è stato costruito.
    .p3 = Vale la pena dire anche l'altro lato dell'arrivare tardi. Niente in rox deve restare compatibile con una decisione presa nel 2002, ed è così che un look intero finisce per essere un file condivisibile invece di un grafo di componenti, che una sola base di codice copre tutte e tre le piattaforme, e che una quarantina di tipi di pannello arrivano inclusi invece di essere montati un download alla volta. È anche il motivo per cui l'identità di una traccia non è mai stata legata ai percorsi dei file, ed è questo che renderà possibile più avanti unire una libreria locale con qualcos'altro. Gran parte di quei 166 MB racconta la stessa storia.
    .aside = Pannelli che si staccano in vere finestre di sistema, o una palette che si ritinge dalla copertina in riproduzione, non sono mai entrati nella tabella qui sopra. Non c'era niente da mettere nell'altra colonna. Se è questo il genere di differenze che cerchi, rox è il posto giusto.

fb-closer = Mettilo alla prova sulla tua libreria
    .body = Libero, open source sotto AGPL, nessun account, e gira da una cartella se preferisci non installare niente. Puntalo sulla collezione che rompe gli altri lettori.
    .fine = Oppure leggi prima il [codice sorgente](@repo). È un modo ragionevole di valutare un lettore che vuole il permesso di scrivere i tuoi tag. Ancora indeciso? I [criteri che distinguono i lettori di libreria](/best-music-player) sono scritti a parte, benchmark compresi.

## Mp3tag

mp3tag-breadcrumb = Alternativa a Mp3tag
mp3tag-title = Un'alternativa a Mp3tag per Linux e macOS nel { $year }
    .description = Editing dei tag in blocco da MP3 e FLAC ad APE e Musepack, una griglia per file per le importazioni disordinate, voti scritti nei file stessi, e un percorso di scrittura che non modifica mai un originale sul posto.
    .image-alt = Il logo rox sopra la frase in inglese: a tag editor you can point at ten thousand files. Sotto, il lettore rox con otto tracce selezionate e accanto l'Editor dei tag aperto

mp3tag-h1 = Un editor di tag che puoi puntare su diecimila file
    .lede = Mp3tag è lo strumento a cui pensa la maggior parte delle persone quando dice editor di tag, e non ne esiste una build per Linux. rox ha dentro un editor completo, e un percorso di scrittura pensato per il caso in cui un blocco è così grande che «di solito funziona» non basta più.

mp3tag-isnt = Partiamo da cosa non è
    .p1 = rox è un lettore musicale che contiene un editor di tag serio. Mp3tag è un tagger dedicato, e come tagger dedicato è migliore: script, azioni, stringhe di formato componibili, e vent'anni di spigoli limati. Se quello che vuoi è uno strumento a sé da lanciare su una cartella e poi chiudere, su Windows, è quello.
    .p2 = L'argomento per farlo in rox è che taggare una libreria di solito non è un compito che si finisce. È una cosa che fai mentre ascolti, sul file che hai appena notato essere sbagliato, ed è per questo che avere l'editor attaccato al lettore e alla libreria è il punto e non un compromesso.

mp3tag-write = Il percorso di scrittura
    .p1 = È la parte che vale la lettura anche se rox non lo installi mai. La maggior parte degli scrittori di tag modifica il file sul posto: apre l'originale, riscrive l'area dei metadati, e spera. Fila liscio decine di migliaia di volte e una volta è una catastrofe, perché un crash, un disco pieno o un supporto staccato a metà lasciano un file che non si legge più, con dentro il tuo audio.
    .p2 = rox non scrive mai dentro un originale. Ogni modifica copia il file, applica il cambiamento alla copia, verifica il risultato rileggendo i metadati e calcolando l'hash del flusso audio per confermare che sia identico byte per byte a quello che è entrato, e solo allora rinomina atomicamente la copia sopra l'originale. Se un passaggio fallisce la copia viene rimossa e il tuo file resta intatto, perché non è mai stato aperto in scrittura.
    .p3 = Ogni file è anche isolato, quindi un file patologico in un blocco di quattromila fallisce da solo invece di far saltare tutto il lotto.

mp3tag-cost = Il costo
    .body = Copia, verifica, rinomina significa che ogni modifica ha bisogno per un attimo di spazio libero pari al file, ed è più lento che scrivere sul posto. Su un blocco di qualche migliaio di FLAC è tempo vero e disco vero. È lo scambio che rox fa apposta, ed è l'intera ragione per cui l'editor si può puntare senza timore su una libreria invece che su una cartella.

mp3tag-batch = Modificare un blocco senza appiattirlo
    .p1 = Seleziona quante tracce vuoi e l'editor si apre come un unico modulo condiviso. Un campo su cui tutti i file concordano mostra il suo valore; i campi in disaccordo restano vuoti sotto un segnaposto che indica più valori. Solo i campi che tocchi davvero scrivono qualcosa, quindi un campo intatto non riscrive nessun file, e quelli che sarebbe assurdo timbrare su una selezione, cioè titolo, numero di traccia e numero di disco, in una modifica in blocco si disattivano da soli.
    .p2 = Quando un file dentro il blocco è sbagliato, il modulo diventa una tabella: una riga per traccia, una colonna per campo, i campi per traccia bloccati modificabili sul posto. È la vista per l'importazione in cui ogni titolo e ogni numero è sbagliato in modo diverso, e batte l'entrare nei campi uno alla volta. Entrambe le viste confermano come un unico blocco attraverso lo stesso percorso di scrittura, e il risultato arriva nella libreria senza una nuova scansione.

mp3tag-specs = Cosa legge e cosa scrive
mp3tag-spec-formats = **Formati.** ID3v2, commenti Vorbis, atomi MP4 e APEv2 dietro un solo editor, quindi MP3, FLAC, Opus, M4A, WavPack, Monkey's Audio e Musepack sono la stessa schermata. I file Ogg Vorbis, WAV, AIFF, CAF, Matroska audio e AAC puro si riproducono e si indicizzano, ma rox non può scriverci i tag.
mp3tag-spec-ratings = **Voti.** Scritti nei file stessi tramite FMPS e POPM, non in un database che non puoi portarti via.
mp3tag-spec-genres = **Generi a valori multipli.** Elenchi veri, le cui unioni restano un parere della libreria invece di una riscrittura dei tuoi tag.
mp3tag-spec-art = **Copertine.** Copertine con più immagini, aggiunte e sostituite attraverso lo stesso percorso atomico.
mp3tag-spec-lookup = **Ricerca.** Tag e copertine da MusicBrainz, iTunes e Deezer, applicati con lo stesso diff, così vedi cosa cambia prima che scriva.
mp3tag-spec-repair = **Riparazione.** Un passaggio per i file i cui tag sono danneggiati in modi noti invece che semplicemente sbagliati, quelli che fanno mostrare agli altri tagger una traccia come nome di file con durata zero.
mp3tag-spec-patterns = **Schemi, in entrambe le direzioni.** Una stringa di formato come `%artist% - %title%` estrae i tag da un nome di file, e lo stesso schema al contrario rinomina i file a partire dai loro tag. Entrambi mostrano l'anteprima di ogni traccia prima che venga scritto qualcosa.
mp3tag-spec-replace = **Trova e sostituisci.** Qualsiasi campo i cui valori differiscono in un blocco prende un testo da trovare e uno con cui sostituirlo, letterale o regex con `$1`, e l'anteprima conta quante tracce cambiano prima che venga scritto qualcosa.
mp3tag-spec-sortnames = **Nomi per l'ordinamento e letture.** I tag di ordinamento che portano i tuoi file decidono dove finisce un nome. Dove mancano, MusicBrainz riempie i nomi per l'ordinamento degli artisti, e i nomi giapponesi, coreani e cinesi ricevono una lettura in lettere latine che alimenta la ricerca e gli indici a lettere. Entrambi vivono nel database di rox, e i tuoi file restano intatti.
mp3tag-spec-health = **Stato della libreria.** Una finestra di riquadri, uno per tag, ognuno apre la libreria filtrata sulle tracce a cui manca: genere, anno, voto, nomi per l'ordinamento, ReplayGain, più copertina, duplicati e buchi nei numeri di traccia.

mp3tag-stay = Chi dovrebbe restare con Mp3tag
    .p1 = Se sei su Windows e ti appoggi ad azioni, script o al lavoro più elaborato sulle stringhe di formato, rox non ha un equivalente e questo sarebbe un passo indietro. Se vuoi un tagger che non sia anche un lettore, questa è proprio la forma sbagliata.
    .p2 = Se sei su Linux o su un Mac, o se il tuo taggare avviene in mezzo all'ascolto invece che come lavoro separato, è quello il vuoto che questo riempie.
    .aside = Il percorso di scrittura è la parte che non ha una controparte con cui confrontarsi. Verificare l'hash di un flusso audio prima di rinominare sopra un originale non è una cosa che un tagger fa, a meno che non si aspetti di essere puntato su tutto quello che possiedi. Se è questo il tipo di prudenza che vuoi tra una modifica e i tuoi file, è quello che trovi qui.

mp3tag-closer = Puntalo sulla cartella che stai evitando
    .body = Libero e open source, nessun account, e gira da una cartella se preferisci non installare niente. Il [lato libreria](/best-music-player) è trattato a parte, e se vieni da una configurazione Windows ci sono anche un confronto con [MusicBee](/musicbee-alternative) e uno con [foobar2000](/foobar2000-alternative).

## La visualizzazione

viz-breadcrumb = Visualizzazione musicale
viz-title = Una visualizzazione musicale integrata nel lettore - rox
    .description = Pannelli di spettro, forma d'onda e VU, preset Milkdrop in un pannello o dietro l'intera app, e shader WGSL mossi da segnali con un nome che ricavi dall'audio in riproduzione e mandi dove vuoi con una route.
    .image-alt = Il logo rox sopra la frase in inglese: a visualizer that lives in the player. Sotto, un preset Milkdrop che disegna anelli color ambra attorno a una linea d'orizzonte luminosa

viz-h1 = Una visualizzazione che vive nel lettore
    .lede = La maggior parte dei lettori ti dà un analizzatore di spettro e si ferma lì. rox ha quei pannelli, un motore Milkdrop per vent'anni di preset e, sotto, uno strato di modulazione: segnali con un nome ricavati dall'audio, che una route porta dentro gli ingressi degli shader che scrivi tu, salvati nello stesso file in cui vive il resto del tuo tema.

viz-panels = Prima i pannelli normali
    .p1 = Un pannello di spettro con stili a barre, a blocchi o a linea, sfumature, picchi con una gravità propria, etichette di frequenza, e una zonizzazione divisa che analizza sopra e sotto una frequenza scelta con dimensioni di finestra diverse, così ciascun capo dell'intervallo baratta reattività e risoluzione per conto suo. Una striscia di forma d'onda che disegna l'intera traccia, per canale, e salta dove clicchi. Un VU. Una mensola di copertine che le ruota in vero 3D. Niente di tutto questo richiede una riga di codice ed è quello che userà la maggior parte delle persone.
    .p2 = Mettere in pausa congela le barre dov'erano, invece di lasciarle cadere a terra. Sembra una piccolezza finché non provi a guardare l'istante esatto in cui hai messo in pausa.

viz-milkdrop = Milkdrop, in un pannello e dietro a tutto
    .p1 = Un pannello Milkdrop renderizza i preset tramite libprojectM su un thread proprio e disegna il risultato attraverso la stessa catena di shader di tutto il resto: si aggancia, va in scheda e si stacca come qualsiasi altro pannello, e uno shader di superficie ci passa sopra allo stesso modo. rox include diciotto preset. Metti un pacchetto di preset nella cartella indicata nella pagina Preset, Cream of the Crop o il set MilkDrop originale, e premi Riscansiona. Le texture incluse in un pacchetto vengono trovate da sole.
    .p2 = Scegli preset apre un browser in una finestra propria: un albero di cartelle o una griglia di miniature, un filtro, un interruttore per i preferiti e la navigazione da tastiera. Cliccare un preset lo carica subito dietro la finestra, quindi quello che vedi è il render vero e non un'anteprima. La rotazione stabilisce cosa scorrono Avanti, Indietro e il cambio a tempo, e il blocco tiene fermo un preset da una traccia all'altra.
    .p3 = Lo stesso motore gira come sfondo dietro ogni finestra, composto sopra la copertina sfocata con l'intensità che imposti tu. Un preset può tenere i propri colori, invertirsi per il tema chiaro, dipingere nella palette o prendere il colore della copertina in riproduzione tenendo il proprio dettaglio, e una tinta album sposta le tonalità verso la copertina. Una coda ferma lo fa svanire e il thread di render si ferma, quindi un visual inattivo non costa nulla.

viz-shaders = Shader, su ogni superficie che rox ha
    .p1 = Uno shader di rox è un singolo stadio di frammento WGSL. Può girare sul corpo di un singolo pannello, come pannello Shader a sé, come sovrapposizione sull'intera finestra, come sfondo sopra la copertina e sotto tutti i pannelli, o come elemento su una tela. La sovrapposizione e lo sfondo hanno ciascuno un interruttore che li estende a ogni finestra aperta di rox. Stesso linguaggio, stesso blocco di uniform, stesse route in tutti i casi.
    .p2 = Ogni shader riceve l'orologio, la risoluzione, il puntatore, e otto float meta che descrivono l'istante: il volume, dove sta la testina nella traccia, se l'audio si sta davvero muovendo, la durata della traccia, e quanto scura risulta la palette attuale, così che un singolo shader possa vestirsi per il chiaro e per lo scuro invece di nascere legato al tema per cui è stato scritto.
    .p3 = Uno shader di pannello può anche leggere cosa ha davvero disegnato il pannello. Un binding di maschera gli passa il disegno del pannello riprodotto su trasparenza, e i pannelli pubblicano la forma del loro contenuto, così un'ombra o un bagliore segue una copertina in letterbox invece delle bande vuote ai suoi lati.
    .p4 = Oltre uno stadio, un commento `// @pass` divide il testo in una catena fino a otto, ognuno in grado di leggere per nome i passaggi precedenti. È quello che serve a una piramide di sfocatura o a un bloom a due stadi. Una riga `// @asset` nomina un'immagine da campionare, e `// @asset art: @cover` collega la copertina della traccia in riproduzione, ricollegandosi quando la traccia cambia. Con l'applicazione arrivano dieci esempi, ognuno dei quali dimostra una parte diversa di questo contratto invece di dieci variazioni su un plasma.
    .p5 = Punta il pannello su un file sul disco e rox lo sorveglia. Salva nel tuo editor e la finestra ce l'ha. Un salvataggio che non compila lascia sullo schermo l'ultima versione buona con l'errore nel pannello, perché perdere l'immagine è un brutto modo di scoprire di aver sbagliato a scrivere un punto e virgola.

viz-signals = I segnali sono la parte che cambia tutto
    .p1 = Uno shader con dentro un orologio è un salvaschermo. Quello che ne fa una visualizzazione è ciò con cui lo nutri, e in rox è un insieme di segnali con un nome, condiviso dall'intera applicazione. Li costruisci in una finestra a parte, sotto Applicazione, accanto all'equalizzatore, e quella finestra ha uno spettro e i controlli di riproduzione per lo stesso motivo per cui li ha l'equalizzatore: scegli una banda a occhio e a orecchio su quello che stai davvero ascoltando.
    .p2 = Sette tipi di sorgente. Una **banda** è l'energia tra due frequenze, il segnale su cui viaggia un crescendo. Il **livello** è l'intero mix. Un **attacco** pulsa quando una banda supera la propria media recente, il segnale su cui viaggia un colpo. Un **battito** pulsa a ogni battito in una banda, e continua a trovarli quando la musica è densa e forte. Un **trigger** pulsa quando una banda attraversa una linea che hai tracciato, per il materiale in cui la media mobile non torna mai giù e un attacco ammutolisce dopo la prima battuta. Un **totale** somma un altro segnale nel tempo e, arrivato a uno, riparte da zero, così uno shader può leggerlo come una fase che avanza finché la musica è forte e si ferma quando non lo è. Una **nuova traccia** pulsa quando ne inizia un'altra.
    .p3 = Ognuno porta con sé uno smorzamento della risposta e una soglia. La soglia è l'impostazione che si guadagna il posto: una banda che segue il rumore di fondo tiene per sempre ogni manopola collegata leggermente fuori dalla posizione di riposo, e una soglia con una curva sopra restituisce invece silenzio tra un colpo e l'altro. L'indicatore disegna il valore non filtrato con la soglia tracciata attraverso, dato che una barra sparita sotto la propria soglia non aiuterebbe per niente a posizionarla.
    .p4 = Una route lega un segnale a un parametro con un intervallo di uscita e una curva: questo segnale, questo parametro, da qui a lì, piegato come scegli tu. Le route raggiungono i sedici slot che ha ogni shader, e la posizione, la rotazione, la scala e l'opacità di un elemento della tela. Uno slot di shader rimasto libero riceve un semplice cursore, così un look può essere per metà suonato dalla musica e per metà regolato a mano.

viz-canvas = La tela
    .p1 = Un pannello Tela dispone elementi in profondità sotto un'unica camera: griglie che contengono pannelli normali, immagini, testo, shader, e gruppi di questi che si muovono e si inclinano insieme. Immagini, target di render e shader semplici prendono una prospettiva vera. Pannelli e testo restano piatti rispetto allo schermo e tengono comunque il loro ordine di profondità e la loro parallasse. Una tela può riempire tutta la finestra.
    .p2 = Una route muove la posizione, la rotazione, la scala o l'opacità di un elemento seguendo un segnale, o un ciclo di tempo che gira sull'orologio della tela stessa. Un clic su un elemento può eseguire un comando dalla lista di rox, la stessa da cui sceglie un pulsante di Controlli personalizzati. Il testo può mostrare cosa sta suonando con uno schema a segnaposto `%field%`, e un elemento può cambiare aspetto o nascondersi in base allo stato del lettore, scelto da liste. Un elemento può anche restare nascosto finché il puntatore non si muove o non ci passa sopra.
    .p3 = Esporta oggetto salva un elemento, spesso un gruppo, come file `.roxo` con le immagini, gli shader e i segnali che usa. Così un orologio o un badge dal look di qualcun altro può finire sulla tua tela senza sostituire il tuo.

viz-renderers = Renderer
    .body = Un renderer è un programma fuori da rox che disegna l'immagine per un pannello Renderer, un target di render su una tela o lo sfondo della finestra. È la divisione dei ruoli che Spout e Syphon hanno reso familiare nei software per VJ, un programma che disegna e un altro che mostra, portata qui su memoria condivisa che rox dà al renderer. rox gli manda i segnali della musica e la posizione di riproduzione e mostra i fotogrammi che riscrive, così può disegnare quello che un singolo stadio WGSL non può, come un video o una scena 3D, senza che il suo codice giri dentro rox. Si installa come pacchetto `.roxr`, si accende con una scheda e gira in una sandbox. [Come si installano e girano i renderer](/plugins#renderers).

viz-tap = Misurato prima della manopola del volume
    .body = Il punto di prelievo che le visualizzazioni leggono sta prima del volume di uscita. Abbassare la musica non la fa sembrare più debole di quello che è, e un segnale tarato a un volume resta giusto a qualsiasi altro. L'equalizzatore e ReplayGain si vedono comunque, dato che agiscono a monte e fanno parte di quello che stai ascoltando.

viz-critters = Critters, come argomento
    .body = Uno degli spazi di lavoro inclusi è l'intero lettore reso come stampa a 1 bit: un dithering ordinato su ogni superficie, toni che collassano con i bassi profondi, e un muro di rumore dietro i pannelli che si muove con il brano. Sono cinque segnali e quattro shader in un singolo file, e niente di tutto questo è un caso speciale nell'applicazione.
    .caption = Caricalo dalla finestra di benvenuto, poi apri le impostazioni e smontalo. [Tutti gli altri](/#looks).

viz-trust = Eseguire lo shader di uno sconosciuto
    .p1 = Gli shader viaggiano dentro i file degli spazi di lavoro e degli oggetti, quindi un look importato arriva portando il codice di qualcun altro.
    .p2 = Niente viene eseguito finché non lo dici tu. Il sorgente di ogni shader riceve un'impronta, e l'elenco degli approvati è locale alla macchina e viene scritto solo da un'azione diretta: hai scelto il file, hai ricaricato, hai scelto un preset, hai premuto Approva. Un look arrivato dentro un pacchetto resta lì inerte con un pulsante sotto fino ad allora. Gli esempi che arrivano con rox sono affidabili per costruzione, perché sono compilati dentro il binario.
    .p3 = Attivarne uno apre una finestra di conferma che aspetta una risposta invece di fare un conto alla rovescia, e su quella finestra non gira mai nessuno shader. Qualunque cosa lo shader faccia al resto dello schermo, la via d'uscita resta leggibile.

viz-limits = Cosa non è gestito
    .aside = La distanza tra «voglio che tutto il lettore lampeggi sulla cassa» e averlo sono una banda, una soglia e una route, e nessuna delle tre richiede di ricompilare.

viz-limit-routes = Le route raggiungono gli slot degli shader e gli elementi della tela. Le impostazioni proprie di un pannello, come l'intervallo di frequenze di uno spettro, restano manopole che imposti a mano, quindi un pannello che si muove con la musica è un pannello su una tela.
viz-limit-canvas = Su una tela, pannelli e testo restano piatti rispetto allo schermo. Anche uno shader che legge lo schermo, un'immagine o il proprio ultimo fotogramma, o che fa più di un passaggio, resta piatto.
viz-limit-avs = Preset Milkdrop, non AVS. Non c'è un importatore per l'AVS di Winamp. E un preset è un file sul tuo disco, quindi quello caricato resta per macchina invece di viaggiare dentro uno spazio di lavoro.
viz-limit-midi = Nessuna superficie di controllo MIDI o OSC. Quello che si muove lo muovono l'audio, il puntatore e l'orologio di una tela.
viz-limit-battery = Un passaggio su tutta la finestra è un vero passaggio GPU a ogni fotogramma, e uno sfondo renderer o una tela con una route di tempo tengono la finestra a disegnare anche a musica ferma. Su un portatile a batteria è una scelta tua.

viz-closer = Provalo sulla tua libreria
    .body = Qui niente chiama casa: l'analisi è sull'audio che sta già passando per il lettore. Altro su [cosa porta con sé uno spazio di lavoro](/#exchange).

## NekoRoX

neko-title = NekoRoX, il tema foobar2000, ricostruito nativo
    .description = NekoRoX era un fork di CaTRoX per foobar2000: pannelli su misura, testi sincronizzati, presenza su Discord, strumenti Last.fm. Ora è archiviato, e rox è il lettore nativo che il suo autore ha costruito al suo posto.
    .image-alt = Il logo rox sopra la frase in inglese: NekoRoX, the foobar2000 theme, and where it went. Sotto, il tema NekoRoX in foobar2000, con un carosello di copertine accanto a un elenco di tracce con valutazioni a stelle

neko-h1 = NekoRoX, il tema foobar2000, e dov'è finito
    .lede = NekoRoX era un tema foobar2000: un fork di CaTRoX con sopra dieci anni di pannelli, plugin e correzioni. L'ho mantenuto come [catlinman](https://github.com/catlinman) finché non è diventato impossibile da mantenere. rox è quello che ho costruito al suo posto, e il suo look predefinito è quel layout ricostruito da zero.

neko-shot-alt = Il tema foobar2000 NekoRoX: un layout scuro con le schede INF, BIO, LYR, ART e LIB, un muro di copertine a sinistra, tracce raggruppate per album con voti a stelle a destra, e in basso una forma d'onda ambrata con un analizzatore di spettro.
neko-shot-caption = NekoRoX dentro foobar2000, su Windows, nel 2022.

neko-was = Cos'era NekoRoX
    .p1 = Un foobar2000 pronto all'uso: lo estraevi in `%appdata%` e avevi un lettore finito. Scuro, denso, schede per info, biografia, testi, copertine e libreria, un muro di copertine su un lato, tracce raggruppate per album con pallini di valutazione, e in basso una forma d'onda ambrata con sotto uno spettro. Sotto c'erano Columns UI, un mucchio di pannelli JScript, un file di layout `.fcl` e una cartella di font da installare a mano.
    .p2 = È partito da [CaTRoX](/catrox), il tema di eXtremeHunter1972, poi portato avanti da TheQwertiest. NekoRoX ha aggiunto la navigazione ad albero e a filtri, le modalità mini player, un pannello di testi sincronizzati, uno scorrimento di copertine, la presenza su Discord e strumenti Last.fm, e strada facendo ha reintegrato molto del lavoro di TheQwertiest. Nessuno degli script sottostanti era mio e il README l'ha sempre detto.

neko-where = Dove trovarlo
    .body = Il repository è ancora online su [github.com/catlinman/foobar2000](https://github.com/catlinman/foobar2000) e i file funzionano ancora. Non è mantenuto, è solo per Windows, e diversi componenti da cui dipende sono invecchiati o spariti dai loro host originali. Se vuoi farlo girare, fallo girare. Sappi solo che non lo sistema più nessuno.

neko-alpha = AlphaRoX, quello chiaro
    .body = Lo stesso tema con la palette invertita, pubblicato sotto questo account come [AlphaRoX](https://github.com/zealsprince/foobar2000). È un fork di NekoRoX, che è un fork di CaTRoX, il che dice quasi tutto quello che non andava nel distribuire un look in questo modo. Stesso stato di NekoRoX oggi: online, funzionante, non mantenuto.
    .alt = Il tema foobar2000 AlphaRoX: la controparte chiara di NekoRoX, con sfondo bianco, un muro di copertine a sinistra, tracce raggruppate per album con voti a stelle, e in basso una forma d'onda blu con analizzatore di spettro.

neko-stopped = Perché si è fermato
    .p1 = Sono passato a Linux a tempo pieno, il che voleva dire far girare l'intero assemblaggio sotto Wine. Girava. Renderizzava anche Internet Explorer dentro i pannelli, e una pila tenuta insieme da soluzioni di fortuna impilate non gradisce uno strato di traduzione. Ogni aggiornamento di foobar2000, e ogni aggiornamento di Wine, era un testa o croce su dieci anni di configurazione.
    .p2 = Il problema più profondo era il formato. Un'installazione NekoRoX non è un file, è un elenco di componenti, un ordine di installazione e un insieme di percorsi che si rimontano solo sulla macchina su cui sono stati costruiti. È per questo che il README diceva di copiare quattro cartelle in due posti diversi. Condividere un look non dovrebbe richiedere una pagina di istruzioni.

# $others è il numero degli spazi di lavoro inclusi meno quello
# predefinito e CaTRoX, che nella frase sono già nominati. Prima diceva
# "altri quattro".
neko-rox = Cosa ne fa rox
    .body = rox è un lettore nativo scritto in Rust, su Linux, macOS e Windows, senza foobar2000 né Wine sotto. Il suo spazio di lavoro predefinito è il layout NekoRoX ricostruito con pannelli nativi, ed è per questo che i due screenshot si somigliano. C'è anche uno [spazio di lavoro CaTRoX](/catrox) incluso, più altri { $others }.

neko-default-alt = Lo spazio di lavoro predefinito di rox, una ricostruzione nativa del layout NekoRoX: una griglia di copertine accanto a una playlist con voti a stelle, una barra di scorrimento a forma d'onda ambrata in basso, e schede per biografia, testo e metadati.

neko-carried = L'elenco delle funzioni, riga per riga
    .after = Quello che NekoRoX non poteva fare è quello a cui tengo di più. In rox un look intero è un singolo file che tiene insieme layout, palette e aspetto, quindi passi uno spazio di lavoro a qualcuno e quella persona ha la tua configurazione. Nessun elenco di componenti, nessun ordine di installazione, nessuna cartella di font.

neko-had-nav = Navigazione ad albero e a filtri
    .now = Pannello albero delle cartelle, più un pannello di filtri a cascata su artista, album, genere e anno.
neko-had-mini = Modalità mini e micro player
    .now = Un layout mini per spazio di lavoro, attivabile dai controlli di riproduzione, con una sua dimensione di finestra.
neko-had-ontop = Sempre in primo piano
    .now = Un pulsante Fissa nei controlli della finestra la tiene sopra le altre, e Lettore mini in primo piano la fissa quando è attivo il layout mini. Su Wayland servono KWin e un'installazione fuori da Flatpak.
neko-had-ratings = Viste per voto e conteggio riproduzioni
    .now = Voti a cinque stelle o su dieci punti, scritti in POPM e FMPS, e una colonna riproduzioni ordinabile.
neko-had-youtube = Ricerca e riproduzione audio da YouTube
    .now = Niente. rox riproduce i file dal tuo disco.
neko-had-covers = Visualizzatore di copertine e cover flow
    .now = Un pannello Copertina e un carosello di album che rimpicciolisce e scurisce i vicini verso i bordi.
neko-had-lyrics = Testi sincronizzati in tempo reale
    .now = Fogli LRC evidenziati sulla testina, parola per parola se il foglio ha i tempi delle parole, clic su una riga per saltarci, presi da lrclib.
neko-had-viz = Visualizzazione e barra di scorrimento ad ampiezza
    .now = Una forma d'onda dell'intera traccia da scorrere a piacere, uno spettro FFT, un VU, e preset Milkdrop tramite projectM.
neko-had-discord = Rich Presence di Discord
    .now = Brano in riproduzione, stato e tempo trascorso tramite l'IPC di Discord.
neko-had-bio = Ricerca biografia in tempo reale
    .now = Biografia dell'artista con fanart, etichette, numero di ascoltatori e artisti simili.
neko-had-lastfm = Integrazione con Last.fm
    .now = Scrobbling, brano in riproduzione, cuori rispecchiati come love, e importazione dei brani preferiti.

neko-closer = Prendi rox
    .body = Libero, open source, un binario per piattaforma. La [pagina iniziale](/#looks) mostra i look inclusi, { workspace-count } in tutto, e il [confronto con foobar2000](/foobar2000-alternative) copre dove foobar2000 è ancora avanti.

## ReplayGain

rg-title = ReplayGain spiegato, e cosa costa accenderlo
    .description = Cosa fa davvero ReplayGain, guadagno per traccia contro guadagno per album, perché conta il valore di picco, come trattare i file che nessuno ha mai misurato, e perché ReplayGain e riproduzione bit-perfect si escludono a vicenda.

rg-h1 = ReplayGain, e cosa ti costa
    .lede = Perché un album suona il doppio più forte del successivo, cosa fa davvero la correzione al tuo audio, e perché non puoi averla insieme al bit-perfect.

rg-problem = Il problema che risolve
    .p1 = I dischi non sono masterizzati a un volume comune. Un CD del 1985 e un remaster dello stesso album del 2005 possono differire di dieci decibel o più, ed è la differenza tra stare comodi e allungare la mano verso il volume. Metti in riproduzione casuale una libreria che copre quattro decenni e regoli il volume una traccia su tre.
    .p2 = ReplayGain risolve questo senza toccare il tuo audio. Un passaggio di analisi misura quanto una traccia si discosta da un volume di riferimento e scrive quel numero, in decibel, nei tag del file. In riproduzione il lettore legge il numero e lo applica. Niente viene ricodificato e niente viene distrutto, perché la correzione vive in un tag e l'audio sotto è quello che avevi.

rg-modes = Guadagno per traccia e guadagno per album
    .p1 = Ogni file misurato porta due numeri, e scegliere tra loro è l'unica impostazione che cambia davvero la sensazione dell'ascolto.
    .track = Il **guadagno per traccia** pareggia ogni traccia in modo indipendente. Ogni brano arriva allo stesso volume, ed è quello che vuoi in riproduzione casuale. Appiattisce anche gli album costruiti apposta con dinamica: l'interludio silenzioso prima della chiusura potente viene tirato su per pareggiarla, e l'effetto voluto dalla produzione sparisce.
    .album = Il **guadagno per album** applica un unico valore a ogni traccia del disco, calcolato sull'album nel suo insieme. Le differenze relative dentro l'album sopravvivono esattamente come masterizzate, e l'album come unità si allinea agli altri album. È l'impostazione giusta se ascolti i dischi dall'inizio alla fine.
    .setting = rox lo prende come impostazione e applica il valore scelto per traccia all'apertura, quindi è una preferenza e non qualcosa di inciso nei file.

rg-peak = Il picco, e perché un'amplificazione può distorcere
    .p1 = Accanto al guadagno, un passaggio di misura registra il campione più forte della traccia. Quel numero conta perché le correzioni ReplayGain vanno in entrambe le direzioni: una registrazione bassa riceve un guadagno positivo, e moltiplicare campioni che già sfiorano il fondo scala li spinge oltre. Oltre il fondo scala non c'è più spazio, quindi la forma d'onda si appiattisce e senti una distorsione che nel file non c'era.
    .p2 = Il picco è ciò che lo impedisce. rox limita un'amplificazione in base al picco che il tag riporta, quindi una traccia bassa viene alzata solo fin dove può senza distorcere. Il risultato è che alcune tracce basse si fermano un po' sotto il volume obiettivo, ed è lo scambio corretto e il motivo stesso per cui i valori di picco vengono conservati.

rg-unmeasured = I file che nessuno ha mai misurato
    .p1 = ReplayGain funziona solo sui file che portano i tag, e in una libreria vera messa insieme in vent'anni una grossa fetta non li porterà. Storicamente questo voleva dire passare un tagger separato su tutto prima che il tuo lettore servisse a qualcosa.
    .p2 = rox legge i tag dove ci sono, sotto i nomi standard in ogni formato che indicizza: frame TXXX in ID3v2, commenti Vorbis in FLAC, atomi liberi in MP4, tag APEv2 in WavPack, Monkey's Audio e Musepack, e i tag di gain R128 che porta l'Opus, riportati al riferimento ReplayGain in lettura. Per tutto il resto misura i file da solo con un passaggio di volume EBU R128 e conserva il risultato nella libreria, marcato come misurato, così una scansione successiva può distinguere i numeri di rox da quello che ha scritto un tagger. Se preferisci che i numeri stiano nei file, un'impostazione li riscrive attraverso lo stesso percorso di scrittura verificato che usa l'editor dei tag.
    .p3 = Quel passaggio può partire da solo. Con la misura automatica attiva, i file vengono misurati una volta che il monitoraggio delle cartelle si è assestato dopo un'importazione, e una traccia aggiunta a un album già misurato rimanda l'intero disco a una nuova misura, dato che il guadagno per album è un numero sul disco e non sul file.

rg-skip = La parte che quasi tutte le pagine saltano
    .p1 = ReplayGain moltiplica i tuoi campioni per un numero. Quella è elaborazione. Non è senza perdita, non è un passaggio diretto, e qualsiasi lettore che rivendichi insieme ReplayGain e uscita bit-perfect sta descrivendo una cosa che non può esistere.
    .p2 = Questo conta se possiedi un DAC scelto con cura. Bit-perfect significa che i campioni che arrivano al convertitore sono quelli del file, non modificati, quindi tutto ciò che li scala, un volume sotto il massimo, un equalizzatore, ReplayGain, fa cadere la promessa. Non esiste una versione della normalizzazione del volume che lasci stare i bit, perché cambiare il volume è cambiare i bit.
    .choice = Quale dei due vuoi è una scelta vera e non una domanda trabocchetto. Il bit-perfect conta per l'ascolto critico di un album su hardware buono. ReplayGain conta per tutte le altre ore, quando la libreria gira in casuale e preferiresti non toccare il volume. La maggior parte delle persone dovrebbe tenere ReplayGain acceso e non pensarci più. Quello che conta è sapere quale dei due è attivo.

rg-bitperfect = Cosa significa bit-perfect in rox
    .body = Tre condizioni, nude e crude: la catena di elaborazione vuota o disattivata, il volume al 100%, e il dispositivo che gira alla frequenza propria del file sorgente. Soddisfale tutte e tre e il convertitore riceve campioni identici bit per bit. Mancane una e non li riceve, e rox lo dice invece di esibire un bollino. ReplayGain acceso è elaborazione accesa, e viene mostrato come elaborazione accesa.

rg-exclusive = L'uscita esclusiva, a parte
    .p1 = Il bit-perfect richiede anche che il sistema operativo si tolga di mezzo, ed è a questo che serve una modalità di uscita esclusiva. rox prende il dispositivo direttamente: il nome ALSA `hw:` su Linux, senza dmix, senza plug e senza server audio di mezzo; WASAPI exclusive su Windows; la modalità hog tramite CoreAudio su macOS. Segue la frequenza della sorgente dove il dispositivo lo consente, e riferisce cosa ha davvero accettato l'hardware invece di cosa era stato chiesto.
    .p2 = Lo scambio è quello che esclusiva significa ovunque: finché rox tiene il dispositivo, nient'altro sulla macchina ci suona attraverso. Se il dispositivo non può essere preso, rox ricade in modalità condivisa con lo stato visibile, invece di ammutolire e lasciarti lì a chiederti perché.

rg-limits = Cosa non è gestito
    .aside = Un lettore che ti dice quale tra bit-perfect e ReplayGain è vero in questo momento, e che misura i file a cui i tuoi tagger non sono mai arrivati, è un elenco corto. Se è questo il tipo di onestà che vuoi dalla cosa che sta tra la tua libreria e il tuo DAC, rox in quell'elenco c'è.

rg-limit-itunes = L'`iTunNORM` di iTunes è fuori ambito. Nient'altro lo scrive e i suoi valori per canale non sono un guadagno in decibel.
rg-limit-rate-switch = Seguire la frequenza della sorgente in modalità esclusiva costa uno stacco udibile tra due tracce a frequenze diverse, dato che il flusso si riapre. La riproduzione senza stacchi dentro una stessa frequenza non ne risente.

rg-closer = Puntalo sulla tua libreria
    .body = Il passaggio di misura gira in background su tutto quello a cui manca un guadagno, e continua anche con la finestra delle impostazioni chiusa. Altro su [cos'altro conta alle dimensioni di una libreria](/best-music-player).

## Control

ctl-title = Controlla rox dall'esterno: il socket, MCP e Icecast
    .description = L'interfaccia macchina di rox: un socket JSON-RPC locale con eventi push, una CLI inclusa, un proxy MCP per gli strumenti AI, e uno stream in uscita verso Icecast. Cosa fa ogni pezzo e cosa danno messi insieme.

ctl-h1 = Un lettore su cui costruire
    .lede = rox ha quello per cui gli altri lettori incorporano un web server: un socket JSON-RPC locale, eventi spinti man mano che le cose cambiano, un proxy MCP e uno stream in uscita verso Icecast.

ctl-refused = Il server che rox si rifiuta di essere
    .p1 = Il modo consueto in cui un lettore desktop si apre all'esterno è incorporare un web server. Compra il controllo remoto e paga tutto il resto: una porta sulla tua macchina, un problema di autenticazione, una web UI che abbandona il look del lettore, e una superficie d'attacco che un lettore musicale non ha motivo di avere. La pagano tutti gli utenti perché i pochi che scriptano il loro lettore possano farlo.
    .p2 = rox tiene la capacità e rifiuta il mezzo. La sua interfaccia macchina è un socket locale, un socket di dominio Unix su Linux e macOS e una named pipe su Windows, legato alla cartella dati così due istanze portatili non si incrociano mai. L'auth sono i permessi del filesystem: qualsiasi cosa possa leggere la tua musica può già fare ciò che il socket consente. Niente è in ascolto su una porta, e nessun server HTTP viaggia nel binario.

ctl-socket = Un socket, l'intero lettore
    .p1 = Il protocollo è JSON-RPC 2.0, un oggetto per riga, aperto con un handshake di versione. `transport.*` comanda il deck: toggle, seek, volume, la sezione A-B. `queue.*` modifica l'ordine di riproduzione per id di voce stabile, così la riga che hai spostato è ancora la riga che intendevi. `library.*` cerca, restituisce i tag completi della traccia in riproduzione e consegna le copertine. `library.rescan` e `tasks.*` avviano, seguono e fermano le riscansioni e i passaggi di analisi, e la risposta all'avvio porta il numero di tracce e la stima di durata che la finestra ti avrebbe mostrato. Ogni metodo legge e comanda lo stesso lettore e la stessa libreria dei pannelli, quindi il socket non può mai dire qualcosa che l'interfaccia non direbbe.
    .files = `library.add_folder` e `library.remove_folder` modificano le cartelle che la libreria legge. `settings.*` legge e imposta quello che impostano gli interruttori della finestra delle impostazioni, e lascia alla finestra gli account, le cartelle e i programmi che rox usa, il dispositivo audio e ogni approvazione. `workspace.import`, `plugins.install` e `renderers.install` fanno quello che fa un doppio clic sul file, e `workspace.export`, `objects.export` e i due verbi `pack` scrivono quello che scriverebbero Esporta e Impacchetta nella finestra. `plugins.browse`, `plugins.search` e `plugins.action` raggiungono la sorgente di un plugin come fa il suo pannello. Nessuno applica un look, approva uno shader o accende un plugin.
    .p2 = Il precedente sono il JSON IPC di mpv e il protocollo di mpd, e il costo è anche il loro: chi lo usa ha bisogno di un client socket dove un server avrebbe offerto curl. `rox ctl` copre il caso della shell dal binario del lettore stesso. È uno strumento per sviluppatori, spento finché non selezioni l'opzione Attiva rox ctl in Impostazioni > Applicazione. Da lì è una chiamata per invocazione, `--json` quando legge uno script, così `rox ctl next` e `rox ctl search miles davis` funzionano prima che tu abbia scritto una riga di qualsiasi cosa.

ctl-events = Push, così non fai mai polling
    .p1 = Un front end che non può sottoscrivere finirà per fare polling, quindi gli eventi sono nel contratto dalla prima versione. Chiama `subscribe` e il socket spinge frame man mano che le cose si muovono: `event.track` al cambio di traccia, `event.playback` quando cambiano stato di riproduzione, volume o muto, `event.queue` quando cambia l'ordine.
    .p2 = Un consumatore che resta indietro viene scollegato invece che atteso, così un client in stallo non può mai frenare la riproduzione. `rox ctl watch` stampa il flusso man mano che arriva, che è un display del brano in riproduzione per una barra di stato risolto in un loop di shell.

ctl-mcp = MCP, che nessun altro lettore ha
    .p1 = Accanto all'app c'è `rox-mcp`, un binario sottile che parla [MCP](@mcp-spec) su stdio da un lato e col socket dall'altro. Puntaci Claude o qualsiasi client MCP e il lettore diventa strumenti: cosa suona, cerca nella libreria, leggi la coda, comanda il trasporto, avvia una riscansione o un passaggio di analisi. "Metti in coda qualcosa di tranquillo dagli anni '70" smette di essere una funzione che rox dovrebbe farsi crescere e diventa una frase su cui il tuo assistente può agire.
    .p2 = Ogni strumento fa da proxy a un metodo del socket, quindi la superficie MCP è per costruzione un sottoinsieme di quello che il socket serve e non può correre più avanti. Ed è opt-in due volte: un interruttore delle funzioni AI, spento di default, rivela una pagina di impostazioni MCP con il suo interruttore, e ogni chiamata di strumento ricontrolla gli interruttori nell'app in esecuzione prima di rispondere. Spento significa un rifiuto chiaro, non un blocco.

ctl-broadcast = La metà audio
    .p1 = Il controllo è metà di un front end; l'altra metà è sentire qualcosa. rox si connette in uscita a un server [Icecast](@icecast) come client sorgente e spinge il flusso elaborato, codificato in MP3, sul mount che indichi. La presa viene dopo la catena di elaborazione, quindi la trasmissione è esattamente quello che arriva alle casse, equalizzatore compreso.
    .p2 = La direzione è il punto. rox si connette in uscita, non serve mai: il mount, gli ascoltatori e il lato rete appartengono tutti a Icecast. Un server irraggiungibile fa cadere i chunk a terra invece di toccare la riproduzione locale, e il sink si riconnette per conto suo finché la configurazione è al suo posto.

ctl-build = Cosa apre tutto questo
    .p1 = Ogni pezzo è utile da solo. Un demone per i tasti multimediali o un widget per la barra di stato sono il socket e poche righe. Un controller hardware, uno stream deck o una manopola su un microcontrollore, è `transport.*` da qualsiasi cosa raggiunga un socket. Il servizio da chiosco per una sala d'ascolto sono i metodi della coda e `event.track` che muove un display.
    .p2 = Mettili insieme e rox è il backend di un impianto di streaming personale: trasporto e coda sul socket, audio incorporato dal mount Icecast, e un front end scritto in quello che preferisci, con la tua libreria che suona sulla macchina che la conserva.

ctl-honest = Dove sta la linea
    .body = Il socket resta locale; è quello il modello di sicurezza. L'accesso remoto è tuo da aggiungere alle tue condizioni, un forward SSH o un reverse proxy davanti a Icecast. Due cose in più da mettere in conto: un rox in pausa lascia lo stream a secco finché la riproduzione non riprende, e Icecast è un'installazione a parte, il costo di un rox che non include un server.

ctl-closer = Porta un client socket
    .body = Il socket c'è ovunque giri rox, `rox-mcp` arriva insieme all'app, e la pagina MCP delle impostazioni ha la riga di configurazione per il tuo client. Anche `rox ctl` è nell'app, dietro un suo interruttore in Impostazioni > Applicazione.

## Plugins

plg-title = Plugin per rox: porta qualsiasi sorgente musicale nel tuo lettore
    .description = I plugin di rox portano sorgenti musicali esterne nel lettore, e i renderer ci disegnano immagini. Come si installano, cosa trattiene la sandbox, cosa approvi, e come scrivere il tuo.
    .image-alt = Il logo rox sopra la frase in inglese: bring the rest of your music in. Sotto, il lettore rox che sfoglia il plugin Internet Archive, con una fila delle sue uscite più scaricate
plg-breadcrumb = Plugin
plg-h1 = Porta dentro il resto della tua musica
    .lede = Un plugin porta dentro rox una sorgente musicale esterna. rox la sfoglia, la cerca, la riproduce senza stacchi e tiene quello che gli chiedi, negli stessi pannelli e nella stessa coda dei file sul tuo disco.

plg-what = Cos'è un plugin
    .p1 = Un plugin è un manifest e un programma, impacchettati in un solo file `.roxp`. Il programma può essere uno script con il suo interprete, come Python 3 o Node, o un binario nativo, e parla con rox attraverso il suo standard input e output. rox lo avvia la prima volta che serve e lo riavvia se va in crash. Cinque crash in dieci minuti lo fermano finché non lo spegni e lo riaccendi.
    .p2 = Quello che un plugin può fare è una lista breve: elencare e cercare in un catalogo, sincronizzare collezioni nella tua libreria, servire audio, far girare una radio, rimandare alle proprie pagine web, aggiungere voci ai menu dei suoi brani, e aggiungere pannelli preimpostati sotto il suo nome. Può anche fornire testi, ricerca dei tag e informazioni sugli artisti per qualsiasi brano della tua libreria, con o senza una sorgente sua. Non può eseguire codice nella finestra di rox, cambiare l'aspetto di rox né mettere mano ad altri pannelli. Disegnare immagini è compito di un renderer, più in basso in questa pagina.

plg-install = Installarne uno
    .p1 = Attiva Attiva i plugin in cima a Impostazioni > Plugin, premi Installa e scegli il `.roxp` del plugin. Aprire il file dal file manager o trascinarlo sulla finestra di rox fa lo stesso. Il plugin compare spento nella pagina Plugin, e installarlo non esegue niente.
    .p2 = Per aggiornare un plugin, installa il suo nuovo `.roxp`. Sostituisce quello vecchio, e il plugin si spegne finché non lo riaccendi. A quel punto la scheda mostra cosa è cambiato. Disinstalla, il cestino sulla sua riga, sposta il pacchetto nel cestino di sistema ed elimina i brani, le collezioni sincronizzate e le impostazioni del plugin. Quello che il plugin ha salvato nella sua cartella dati resta.
    .p3 = Un plugin può anche essere una semplice cartella dentro la cartella dei plugin, che si apre con Mostra cartella. È la strada per scriverne uno: rox carica una cartella come carica un pacchetto, e il pulsante per impacchettare ne fa un pacchetto quando è pronto da condividere.

plg-browse = Sfogliare una sorgente
    .p1 = Ogni plugin in esecuzione ottiene una voce sotto Aggiungi pannello > Plugin, che apre un pannello Sorgenti esterne sulla sua sorgente. Il pannello elenca le cartelle, le playlist e gli album del plugin, cerca, mostra le copertine e ne carica altre mentre scorri. La home di un servizio compare al primo livello del pannello, quindi è lì senza bisogno di un clic.
    .p2 = Cos'altro mostra il pannello dipende dal plugin. Dei chip sopra una lista passano tra le viste del plugin, come una ricerca ristretta agli album. Scaffali di copertine scorrono lateralmente, e una pagina fatta di sole copertine si ripiega in una griglia. Colonne che il servizio conosce e i tuoi tag no, come un conteggio dei download, si ordinano con un clic sull'intestazione. Mentre suona una delle tracce del plugin, il primo livello la mostra insieme a cosa viene dopo.
    .shot = Il plugin di esempio Internet Archive in un pannello Sorgenti esterne: un avviso in alto, righe da sfogliare, uno scaffale di copertine delle uscite, e colonne per download e anno.
    .caption = L'[esempio Internet Archive](@plugin-archive), mentre sfoglia pubblicazioni Creative Commons dalla collezione di netlabel dell'Archivio. È nel repository di rox, pronto da copiare.

plg-play = Riprodurre e tenere
    .p1 = Le tracce di un plugin vanno in coda, nelle playlist e nella cronologia come i tuoi file, e suonano senza stacchi una dietro l'altra. Una traccia che si interrompe a metà si riconnette e riprende dallo stesso punto. Uno stream live da un plugin ottiene la pausa e il buffer live, come una stazione radio.
    .p2 = Riprodurre una traccia non la aggiunge alla tua libreria, è Aggiungi alla libreria a tenerla. Passa sopra una collezione e clicca sul suo segno di spunta per tenerla tutta. Si sincronizza nella tua libreria, segue la collezione quando cambia, e si apre da lì anche con il plugin fermo o la rete assente.
    .p3 = Apri nel browser e Copia link portano alla pagina di una traccia o di un album sul servizio, da ovunque le sue tracce compaiano in rox. Lo scrobbling è spento a meno che il plugin non lo chieda, e allora è un interruttore sulla riga del plugin.

plg-radio = Radio
    .p1 = Un plugin con una radio aggiunge Riproduci brani simili alle sue tracce, album, playlist e artisti. Un album, una playlist o un artista suona prima le proprie tracce, mentre una traccia fa solo da punto di partenza alla stazione e non viene riprodotta. Poi le scelte del servizio tengono la coda in moto man mano che si assottiglia. La riproduzione casuale passa a Simili, e per le tracce del plugin funziona senza l'analisi acustica della tua libreria. Un album che riproduci dal pannello continua allo stesso modo alla fine, invece di passare alla tua libreria locale.
    .p2 = Le tracce della radio suonano attraverso il motore proprio di rox come qualsiasi altra traccia. Non entrano nella tua libreria, la stazione salta quello che è già suonato in questa sessione, e continua dopo un riavvio. Spegni Continua a suonare in Impostazioni > Riproduzione e la coda si ferma alla sua fine.

plg-trust = Cosa stai approvando
    .p1 = Un plugin nuovo compare spento. Accenderlo è l'approvazione, e la scheda che confermi dice cosa aggiunge il plugin a rox, quali programmi usa e se sono su questo computer, e come gira: in sandbox, con ogni cosa che chiede oltre la sandbox su una riga a sé, oppure con i tuoi permessi.
    .p2 = L'approvazione copre i file del pacchetto, tramite un hash di ognuno, e come la scheda ha detto che gira: il livello di sandbox, ogni richiesta e quello che il kernel di questo sistema può far rispettare. Una modifica a una qualsiasi di queste cose spegne il plugin finché non lo approvi di nuovo, e lo stesso fa una lista di host cambiata. Quando cambiano i suoi file, la sua riga mostra Cambiato sul disco, e la scheda a quel punto mostra cosa è cambiato nel manifest. L'approvazione è salvata per macchina, quindi un file di impostazioni copiato non si porta dietro la decisione di qualcun altro.
plg-sandbox = La sandbox
    .p1 = Un plugin gira in una sandbox, a meno che il suo manifest non chieda di girare fuori. Può leggere ed eseguire i propri file, tenere file in una cartella dati e in una cartella home che rox crea per lui, e usare le librerie e i programmi del sistema. Non può leggere i tuoi file o i dati di rox, usare la rete, raggiungere il tuo desktop né mandare segnali a rox. Su Linux lo fa rispettare il kernel con Landlock e un filtro seccomp, su macOS un profilo Seatbelt e su Windows un AppContainer tutto del plugin.
    .p2 = Tutto il resto il plugin lo chiede nel suo manifest, e ogni richiesta è una riga sulla sua scheda: la rete, le cartelle della tua libreria, le tue cartelle come Musica o Immagini, o una cartella che scegli nelle sue impostazioni. Le cartelle sono in sola lettura. Un plugin che ha bisogno della rete di solito nomina gli host con cui parla. rox allora gli lascia una sola uscita, un proxy dentro rox. Il proxy gli fa raggiungere quegli host e nient'altro, e rifiuta un nome in lista che punta a un indirizzo della tua rete. Cosa il plugin ha provato a raggiungere e perché è stato respinto si vede sulla sua riga.
    .p3 = Un plugin che chiede l'intera rete può raggiungere qualsiasi computer, e la sua scheda lo dice. Sotto la riga della rete, la scheda dice anche cosa il plugin potrebbe mandarci, in base a quello che rox gli passa, come ciò che cerchi e ascolti attraverso la sua sorgente, ciò che scrivi nelle sue impostazioni e i tag dei brani che gli si chiede di cercare.
    .p4 = Un plugin può invece chiedere di girare fuori dalla sandbox, con i tuoi permessi. La sua scheda lo dice con il suo avviso più forte, e la sua riga mostra Fuori sandbox. È pensato per quello che la sandbox non riesce a contenere, come un programma di supporto che ha bisogno del portachiavi o di un dispositivo.
    .p5 = Su Linux, un kernel troppo vecchio per una parte della sandbox fa comunque rispettare il resto, e la scheda nomina ogni cosa che non può impedire, compreso raggiungere host fuori dalla lista quando il kernel non può dare al plugin una rete sua. Un kernel senza Landlock non può isolare niente, e lì la scheda dice che il plugin girerà con i tuoi permessi. Su Windows rox non può isolare niente se la sua cartella dati è su un'unità FAT, exFAT o di rete, e anche lì la scheda lo dice.

plg-elsewhere = Su macOS e Windows
    .body = La sandbox tiene un plugin a quello che elenca la sua scheda su Linux, macOS e Windows allo stesso modo, e su nessuno dei tre raggiunge un host che non nomina. Windows ha due lacune, e la scheda le nomina entrambe: lì la sandbox non può impedire a un plugin di leggere il registro o qualsiasi cosa su un'unità FAT o exFAT. rox non include plugin per nessun servizio, e i quattro nel suo repository sono esempi.

plg-renderers = Renderer
    .p1 = Un renderer è un programma che disegna un'immagine dentro rox. L'idea viene da Spout su Windows e da Syphon su macOS, che i software per VJ usano per passare video dal vivo da un programma all'altro: un programma disegna i fotogrammi e un altro li mostra. rox porta quei fotogrammi su un canale tutto suo, quindi un renderer si scrive per rox. Riceve memoria condivisa in cui disegnare fotogrammi, i segnali della musica e la posizione di riproduzione, e rox mostra quello che disegna. Arriva come file `.roxr`, compare nella sua pagina Renderer nelle impostazioni, e ha un interruttore suo che Attiva i plugin non raggiunge. Non aggiunge niente alla tua libreria e non tocca mai l'audio.
    .p2 = Disegna in uno di tre posti. Un pannello Renderer si aggancia, va in schede e si stacca come qualsiasi pannello. Un target di render è un elemento su una [tela](/music-visualizer) che si muove, scala e si inclina con il resto. Sfondo renderer, in Impostazioni > Aspetto, ne mette uno dietro tutti i pannelli come sfondo della finestra. Ogni pannello e ogni target avvia la propria copia del renderer, solo finché è sullo schermo, e rox non ne avvia mai uno all'avvio.
    .p3 = Installare e accendere funzionano come per un plugin, con la stessa scheda. Un renderer gira nella stessa sandbox, con la scheda grafica e una cartella di cache sua, e può chiedere la rete o cartelle in sola lettura. La scheda elenca anche quello che rox gli darà: i segnali, la posizione di riproduzione e il tuo puntatore quando è sopra l'immagine, e su richiesta i colori del tuo tema, la copertina in riproduzione e lo spettro e il tempo della musica. Lo spettro è quanto è forte ogni frequenza, mai il suono stesso.
    .p4 = Due esempi sono nel [repository](@renderer-examples). bars è un solo file Python sulla libreria standard, e plasma è un programma Rust con impostazioni che puoi cambiare su un target di render. La [guida ai renderer](@renderer-guide) copre il manifest, il protocollo e la memoria condivisa.

plg-addons = Componenti aggiuntivi
    .p1 = Applicazione > Componenti aggiuntivi in rox sfoglia spazi di lavoro, renderer e plugin revisionati prima di essere elencati. Installa ne scarica uno, lo verifica con la dimensione e la somma SHA-256 indicate dall'elenco, e lo passa per la stessa strada di un file aperto dal disco, con la stessa scheda. Niente si applica o si accende finché non lo dici tu.
    .p2 = Le schede Renderer e Plugin elencano pacchetti in sandbox, con l'accesso alla rete indicato su ogni voce. Un pacchetto che gira con i tuoi permessi compare solo dietro un filtro che li conta, e il filtro è spento ogni volta che si apre la finestra.
    .p3 = Lo stesso elenco è sul web su [addons.rox.music](@addons), dove ogni pacchetto ha un link di installazione. Il link apre la finestra Componenti aggiuntivi in rox su quel pacchetto e lascia a te premere Installa. Con Cerca aggiornamenti attivo, rox controlla una volta al giorno se ci sono versioni più nuove di quello che hai installato da lì.

plg-write = Scrivi il tuo
    .p1 = Un plugin parla JSON-RPC, un messaggio per riga su standard input e output, quindi va bene qualsiasi linguaggio che legga e scriva righe. La [guida ai plugin](@plugin-guide) copre il manifest, la sandbox, ogni metodo, i timeout e come l'audio arriva al lettore. Il pulsante Guida ai plugin nella pagina Plugin la apre per la versione che stai usando.
    .p2 = Quattro esempi sono nel [repository](@plugin-examples), tutti in Python senza nulla oltre la libreria standard, e ognuno gira nella sandbox chiedendo solo quello che usa. tones genera toni sinusoidali e accordi, non chiede niente, ed è quello per imparare il protocollo. Internet Archive usa ogni parte opzionale del protocollo contro un catalogo vero, con scaffali home, viste, colonne, radio e link, ed elenca gli host che raggiunge. Lyrics Folder non ha brani suoi e fornisce i testi di qualsiasi brano della tua libreria da una cartella di file `.lrc`, quella che imposti nelle sue impostazioni. Tone Lists è una sorgente con playlist che puoi creare, rinominare e modificare, salvate in un file che fa le veci di un servizio.
    .p3 = Scrivi un plugin come cartella dentro la cartella dei plugin. La modalità sviluppatore sulla sua riga approva le tue modifiche finché non chiudi rox e riavvia il plugin a ogni salvataggio, anche se una modifica a ciò che il manifest dichiara lo spegne comunque. Il pulsante per impacchettare, accanto, scrive la cartella in un `.roxp` da condividere.
    .p4 = `rox --check` legge un pacchetto come fa l'installazione e stampa il suo livello di sandbox, le sue richieste e la sua scheda come testo, senza aprire finestre. Ogni parte più recente del protocollo è opt-in. rox elenca quelle che supporta all'avvio del plugin, quindi un plugin non deve mai mandare qualcosa che un rox più vecchio rifiuterebbe.

plg-limits = Dove si fermano i plugin
plg-limit-scope = I plugin portano dentro sorgenti, testi, ricerca dei tag, informazioni sugli artisti e azioni di menu, e i renderer disegnano immagini. Nessuno dei due elabora l'audio o esegue codice nella finestra di rox, quindi un componente foobar2000 che aggiungeva un DSP o un nuovo tipo di pannello non ha un equivalente.
plg-limit-signin = Un plugin in sandbox non può aprire un browser, usare il portachiavi o aspettare un login su una porta locale. rox apre i link di un plugin nel tuo browser quando ci clicchi, quindi accedere passa per un link, un codice dispositivo o un token che incolli nelle sue impostazioni.
plg-limit-python = I plugin a script hanno bisogno di Python 3 sulla macchina. La maggior parte delle installazioni Linux ce l'ha, Windows e macOS di solito no.
plg-limit-flatpak = Il Flatpak non vede i programmi installati sull'host. Include Python 3, quindi un plugin che ha bisogno solo della libreria standard gira così com'è. Tutto il resto deve viaggiare nella cartella `bin` propria del plugin.
plg-limit-macos = Un'app Mac avviata dal Finder o dal Dock non eredita il PATH della tua shell, quindi i programmi installati con Homebrew risultano mancanti finché non aggiungi la cartella di Homebrew a Cartelle dei programmi in Impostazioni > Plugin.
plg-limit-windows = Su Windows, i file di un plugin nativo tenuto come cartella non si possono sostituire mentre gira, quindi spegnilo prima di aggiornare la cartella. Un pacchetto non ne ha bisogno: la sua nuova versione viene estratta accanto alla copia in esecuzione.

plg-closer = Provane uno
    .body = Scarica rox, attiva Attiva i plugin in Impostazioni > Plugin, premi Mostra cartella e copiaci dentro la cartella dell'[esempio Internet Archive](@plugin-archive). Serve la rete e nessun account, e raggiunge solo gli host di Internet Archive.

## Stream

strm-title = Streaming in rox: Subsonic, radio e Icecast
    .description = Come rox riproduce un server Subsonic e le radio internet accanto ai tuoi file, riavvolge e salva quello che suona una stazione, lo scrobbla e trasmette il proprio output su Icecast.
    .image-alt = Il logo rox sopra la frase in inglese: music that isn't on your disk. Sotto, il buffer di una stazione radio disegnato come una fila di brani, con la testina di riproduzione 4 minuti e 48 secondi dietro la diretta

strm-h1 = Musica che non è sul tuo disco
    .lede = Un server Subsonic, una stazione radio e il catalogo di un plugin finiscono nella stessa libreria, coda e cronologia dei tuoi file. Quello che rox riproduce può anche ripartire verso un server Icecast.

strm-server = Un server Subsonic, nella libreria
    .p1 = Apri Impostazioni > Libreria, premi Aggiungi sotto Sorgenti e scegli Server Subsonic. Inserisci un indirizzo e un account, premi Connetti, e rox legge il catalogo del server nella tua libreria. I suoi album si ordinano, si filtrano e si cercano insieme a quelli locali. Va bene qualsiasi server che parli l'API Subsonic, come Navidrome, Gonic o Airsonic, e puoi aggiungerne più di uno.
    .p2 = Quando riproduci una traccia, rox chiede al server il file originale e mai una transcodifica, quindi quello che rox decodifica è il file che hai messo sul server.
    .p3 = Cuori e valutazioni si sincronizzano in entrambe le direzioni. Passa quello che è cambiato da una parte dopo l'ultima sincronizzazione, e se è cambiato da entrambe vince rox. Le playlist e le stazioni radio del server arrivano insieme al catalogo. Con Segnala gli ascolti attivo, il server sa cosa stai ascoltando e conta un ascolto alla stessa soglia che usano i tuoi scrobble.

strm-radio = Stazioni radio
    .p1 = Incolla l'URL di uno stream in Impostazioni > Radio e diventa una stazione. Trova stazioni cerca nella directory [radio-browser](https://www.radio-browser.info), e Importa stazioni legge un elenco da un file M3U, PLS o XSPF.
    .p2 = Le stazioni hanno un pannello tutto loro. Mentre una suona, il brano che annuncia compare nei controlli di riproduzione ed entra nella cronologia e negli scrobble.

strm-rewind = Riavvolgere una diretta
    .p1 = rox tiene in memoria gli ultimi quindici minuti di una stazione, così puoi tornare all'inizio di un brano che avevi preso a metà. Metti in pausa e la connessione resta aperta mentre il buffer continua a riempirsi. Riproduci riparte da dove ti eri fermato, e Torna alla diretta ti riporta al presente.
    .p2 = Buffer della diretta, sotto Impostazioni > Riproduzione, stabilisce quanto indietro si può andare, da trenta secondi a dodici ore, e non occupa mai più di un decimo della memoria del computer. Dopo trenta minuti in pausa rox chiude la connessione, e Riproduci rientra nella stazione in diretta.

strm-capture = Tieni i brani che suona una stazione
    .p1 = Attiva Salva i brani dalle sorgenti in streaming in Impostazioni > Radio. Ogni brano che una stazione suona dall'inizio alla fine viene scritto in una cartella così com'è arrivato, con il tag della stazione e con la copertina accanto quando se ne trova una. Aggiungi alla libreria fa di quella cartella una sorgente della libreria, così i brani compaiono insieme al resto.
    .p2 = I confini dei brani vengono dai titoli che la stazione annuncia, e questi sono sfasati di qualche secondo rispetto all'audio, quindi un brano salvato può portarsi dietro la coda del precedente. Un brano più lungo del buffer della diretta non viene mai salvato, quindi un mix o un podcast restano in onda.

strm-plugins = Tutto il resto, con i plugin
    .body = Un plugin porta una sorgente che rox da solo non conosce. Sfoglia e cerca in un catalogo, riproduce da lì e può tenere una collezione allineata alla tua libreria. Una diretta che arriva da un plugin ha la stessa pausa e lo stesso riavvolgimento di una stazione. [Come funzionano i plugin](/plugins).

strm-scrobble = Scrobbling
    .body = Last.fm, Libre.fm e ListenBrainz sono integrati e stanno sotto Impostazioni > Integrazioni. Condividono un'unica soglia, cioè quanta parte di una traccia deve essere suonata perché conti. I brani di una stazione vengono scrobblati come li annuncia la stazione. Le tracce di un plugin vengono scrobblate solo se il plugin lo dichiara e tu lasci acceso il suo interruttore.

strm-out = Mandalo fuori
    .p1 = Trasmetti su Icecast, in fondo a Impostazioni > Integrazioni, fa di rox un client sorgente. Si collega al tuo server [Icecast](@icecast) e gli spinge quello che sta suonando in MP3 da 96 a 320 kbps, con artista e titolo di ogni brano. Il mount, gli ascoltatori e tutta la parte di rete spettano a Icecast.
    .p2 = Lo stream viene prelevato dopo ReplayGain, dissolvenza incrociata ed equalizzatore e prima del cursore del volume, quindi chi ascolta riceve il suono elaborato a livello pieno, qualunque sia il tuo volume. Se il server non è raggiungibile, rox riprova ogni cinque secondi e la riproduzione locale non viene mai rallentata. La [pagina di controllo](/control) spiega il socket e gli eventi che un front end userebbe insieme a esso.

strm-limits = Cosa non è gestito

strm-limit-hls = Gli stream HLS non si riproducono. Una stazione deve essere un unico stream continuo su http o https.

strm-limit-offline = Le tracce di server e plugin non vengono salvate per l'ascolto offline. Il catalogo resta consultabile senza rete, e l'audio viene scaricato quando parte una traccia.

strm-limit-transcode = A un server Subsonic non viene mai chiesto di transcodificare, e non c'è nessuna impostazione di bitrate. Una connessione lenta riceve il file completo come tutte le altre.

strm-limit-out = Lo stream in uscita è MP3 verso Icecast, su TLS se attivi «Connessione cifrata». Non c'è uno stream Opus o FLAC e non c'è un'uscita AirPlay, Chromecast o DLNA.

strm-aside = Niente di tutto questo passa da un account di rox, perché non ce n'è uno. Ogni servizio qui è un server che hai scelto tu, con le credenziali conservate sul tuo computer.

strm-closer = Puntalo al tuo server
    .body = rox è libero e open source, con una build per Linux, una per macOS e una per Windows. [Com'è fatto rox](/how-rox-is-made) elenca tutto quello che invia in rete.

## Setups

setup-title = Configurazioni di rox: postazione tag, lettore mini, visual
    .description = Sei modi di configurare rox per un compito preciso: una postazione per i tag, una sala d'ascolto, un lettore mini, una postazione per i visual, un lettore telecomandato e una copia portatile, con i pannelli, le finestre e le impostazioni di ciascuno.
    .image-alt = Il logo rox sopra la frase in inglese: six ways to set it up. Sotto, il pannello Stato della libreria della postazione per i tag, con quanta parte della libreria ha i tag completi e cosa manca a ogni campo

setup-h1 = Sei modi di configurarlo
    .lede = rox si compone di pannelli, finestre e layout, e gli spazi di lavoro inclusi sono punti di partenza. Ognuna delle configurazioni qui sotto fa un lavoro solo, con i pannelli, le finestre e le impostazioni che servono.

setup-tag = Una postazione per i tag
    .p1 = Parti da Stato della libreria, nel menu Libreria. Conta cosa manca in tutta la collezione: titoli, artisti, album, generi e anni, copertine, buchi nei numeri di traccia di un album, duplicati, ReplayGain e nomi di ordinamento. Mostra questi su un riquadro elenca le tracce dietro il suo numero.
    .p2 = Selezionale e scegli Modifica i tag, oppure premi Alt+Invio. La vista Tabella mette ogni file su una riga. Indovina compila i campi dal nome del file con un modello come `%artist% - %title%`, trova e sostituisci accetta una regex, e Cerca confronta una traccia con [MusicBrainz](@musicbrainz) e ti fa confermare ogni campo prima che venga scritto. Ogni salvataggio va su una copia che viene riletta e verificata prima di sostituire il tuo file.
    .p3 = Rinomina i file chiude il lavoro. Il modello predefinito è `%albumartist%/%album%/%track% - %title%`, e una `/` in un modello crea cartelle a partire dalla radice della libreria.
    .tiles-alt = Stato della libreria. Un anello mostra il 30% delle tracce con i tag completi, le barre coprono titolo, artista, album, genere e anno, e le tessere contano le tracce senza genere, anno, valutazione, nome per l'ordinamento, ReplayGain o tempo, con pulsanti che elencano quelle tracce o colmano le lacune.
    .form-alt = Il modulo dell'Editor dei tag per le tracce di un album. Artista, Artista dell'album, Album e Anno hanno un valore ciascuno, e Titolo e N. traccia mostrano Valori multipli.

setup-listen = Una sala d'ascolto
    .p1 = Lo spazio di lavoro Default ha un layout Cinema dietro un pulsante tutto suo. Sostituisce i pannelli con una tela da 1920 per 1080 che contiene Milkdrop, il testo sincronizzato e la copertina, con la libreria in un cassetto che si apre quando il puntatore arriva al bordo inferiore. Lo stesso pulsante torna indietro.
    .p2 = Milkdrop riproduce preset `.milk` e rox ne include diciotto. La sua finestra dei preset indica tre pacchetti che vale la pena avere, e Cartelle dei preset accetta qualsiasi cartella in cui li tieni già. Diffuse è la stanza più tranquilla: l'album in riproduzione su una sfumatura della sua stessa copertina, con la libreria in un cassetto a destra.
    .alt = Il layout Cinema. Un preset Milkdrop riempie la finestra dietro la copertina dell'album in riproduzione, con la barra di scorrimento, lo spettro e la forma d'onda sotto.

setup-mini = Un angolo dello schermo
    .p1 = Sei degli spazi di lavoro inclusi hanno un layout mini, e il pulsante del lettore mini nella barra dei menu passa dall'uno a quello completo. Un layout ricorda la sua dimensione di finestra, quindi il mini torna com'era quando l'hai lasciato. Quello di Llama è una sottile finestra da 510 per 216, quello di Metro una copertina da 320 per 440 con i suoi controlli.
    .p2 = Lettore mini in primo piano, sotto Impostazioni > Applicazione, lo tiene sopra le altre finestre. Su Wayland serve KWin e un'installazione fuori da Flatpak.
    .metro-alt = Il layout mini di Metro: la copertina dell'album sopra il titolo del brano, una barra di scorrimento e tre pulsanti di trasporto.
    .llama-alt = Il layout mini di Llama: un titolo scorrevole, una piccola copertina accanto a uno spettro, una barra di scorrimento, i pulsanti di trasporto e un cursore del volume.

setup-stage = Una postazione per i visual
    .p1 = Metti un pannello Tela in un layout e costruiscici l'immagine con immagini, testo, shader, pannelli dal vivo e renderer, su un palco che parte da 1920 per 1080. Ricava segnali dall'audio, come una banda, un livello, un attacco o il battito, e instradali verso posizione, rotazione, scala od opacità di un elemento. Con Modalità progettazione attiva, Stacca dà al pannello una finestra sua. Disattiva Decorazioni di sistema e Barra del titolo delle finestre secondarie con Finestre secondarie senza cornice attivo, e quella finestra non ha nessuna cornice.
    .p2 = Su Windows e macOS un pannello può andare direttamente in un altro programma. Invia a Spout o Invia a Syphon, nelle impostazioni del pannello, lo mostra in OBS con uno sfondo trasparente e continua a inviarlo anche quando rox è ridotto a icona. Si possono inviare i pannelli Testo, Copertina, Info traccia, Spettro e Shader. Linux non ha niente di equivalente, quindi lì OBS cattura la finestra staccata.
    .alt = Modalità progettazione su un layout con tela. L'elemento della copertina è selezionato con le sue maniglie visibili, e l'ispettore della tela elenca ogni elemento sopra l'ancora, la posizione e la dimensione di quello selezionato.

setup-remote = Un lettore con il telecomando
    .p1 = rox ascolta su un socket locale fin dall'avvio, e qualsiasi cosa che sappia aprire un socket può pilotarlo: un widget della barra di stato, uno stream deck, uno script a intervalli. I tasti multimediali arrivano tramite MPRIS su Linux e tramite i controlli del sistema su Windows e macOS. Resta nell'area di notifica fa andare la musica con tutte le finestre chiuse.
    .p2 = La [pagina di controllo](/control) ha il protocollo, gli eventi che invia e il server MCP.

setup-portable = Un lettore su chiavetta
    .body = Attiva Modalità portatile sotto Impostazioni > Applicazione e rox copia impostazioni, libreria e cache in una cartella `rox-data` accanto all'eseguibile, poi al prossimo avvio parte da quella cartella. Un file vuoto chiamato `portable` accanto all'eseguibile fa lo stesso, e `--portable` lo fa per un solo avvio. La [pagina dei download](/download) ha le build che non richiedono un installer.

setup-share = Passalo a qualcuno
    .p1 = «Esporta spazio di lavoro», nel menu Spazio di lavoro, scrive il look che hai sullo schermo in un solo file `.roxw` con i suoi layout, palette, font, immagini, shader e segnali, e fino a sei screenshot per la sua scheda. Per uno salvato, usa Esporta sulla sua riga in Impostazioni > Spazio di lavoro. Un look nato da quello di qualcun altro esce come versione derivata che cita l'originale.
    .p2 = Alcune cose restano sul tuo computer: la libreria, la mappa dei tasti, le dimensioni delle finestre e i pin, e l'interruttore che invia un pannello a un altro programma. Plugin e renderer sono indicati per nome nel file, e rox si offre di trovarli quando qualcuno lo apre.

setup-closer = Parti da uno di quelli inclusi
    .body = rox include { workspace-count } spazi di lavoro, e la barra in fondo a questa pagina mette il sito in ognuno di essi.

## /benchmarks

benchmarks-title = I benchmark di rox contro altri lettori musicali
    .description = Tempo di avvio, memoria, CPU a riposo e prima importazione per rox e altri dieci lettori musicali su Linux e Windows, con 10.000 e 60.000 tracce. Ogni esecuzione si scarica in CSV.

benchmarks-h1 = Come si misura rox
    .lede = Sette lettori su Linux e cinque su Windows, con 10.000 e 60.000 tracce, su un SSD e su un disco rigido. Li ho eseguiti tutti io, su un solo PC, attraverso lo stesso banco di prova. Scegli il tuo sistema e una libreria, poi passa il puntatore su un lettore per vedere le sue esecuzioni.

# Le prossime cinque sono ciascuna la sezione di una misura. Il titolo è il nome della misura nel blocco qui sopra.
benchmarks-window = Dall'avvio del lettore alla sua prima finestra. La libreria è già importata, quindi è quello che costa ogni avvio normale.
benchmarks-loaded = Una finestra non è ancora un lettore che puoi usare. La misura va dall'avvio all'inizio dei primi tre secondi in cui il lettore usa meno del 5% di un core e legge meno di 1 MB dal disco.
benchmarks-memory = La memoria mezzo minuto dopo l'avvio, con la libreria caricata e niente in riproduzione. Su Linux è il PSS di tutti i processi che il lettore avvia. Su Windows è il working set privato. Sono misure diverse, quindi confronta i lettori all'interno di un solo sistema.
benchmarks-idle = La quota di un core che un lettore usa nell'arco di 30 secondi, con la finestra visibile e niente in riproduzione. Qui si vede un lettore che continua a ridisegnare o a fare polling mentre tu non fai nulla. Il mezzo minuto parte subito dopo il caricamento, quindi coglie anche il lavoro che un lettore rimanda fino ad allora. rox lo usa per controllare una miniatura salvata per ogni album, ed è per questo che il suo valore cresce con la libreria. Finito quello, usa lo 0,002% di un core con 60.000 tracce.
benchmarks-import = Il lettore viene puntato su una libreria che non ha mai visto. Il cronometro si ferma quando CPU e disco sono rimasti fermi per dieci secondi. I file musicali sono stati prima svuotati dalla memoria, così ogni lettore legge dal disco. Non leggono tutti le stesse cose: alcuni saltano le copertine, e alcuni non trovano tutte le tracce.

# Una riga sopra ogni grafico. $value è il valore di rox, $rank è benchmark-rank, $player il vicino e $other il suo valore.
benchmarks-verdict-first = rox: { $value }, { $rank }. Poi: { $player } con { $other }.
benchmarks-verdict-behind = rox: { $value }, { $rank }. Davanti: { $player } con { $other }.

benchmarks-reads = Cosa legge un'importazione
    .body = Un'importazione che finisce presto e perde delle tracce non è finita. Ecco di nuovo la prima importazione di ogni lettore, con quanto ha letto e quante tracce si è ritrovato alla fine. Linux legge più in anticipo su un disco rigido che su un SSD, quindi la stessa importazione legge di più da un disco rigido.
    .time = Importazione
    .cpu = Tempo CPU
    .read = Letto dal disco
    .tracks = Tracce trovate

benchmarks-method = Come è stato misurato
benchmarks-method-machine = **La macchina.** Un PC con Ryzen 9 5950X, con Linux e Windows 11. Su Linux i lettori giravano su uno schermo Wayland a 1920x1080, senza rete e senza server audio. Su Windows giravano su uno schermo a 5120x1440 a 240 Hz.
benchmarks-method-libraries = **Le librerie.** Quella grande ha 59.879 tracce. Quella piccola ha 10.000 tracce in 812 cartelle intere estratte a caso dalla grande. Sono 107 GB: 79,4% MP3, 13,6% M4A e 7,0% FLAC.
# La frase è seguita da uno tra .all, .both e .one, poi da .linux. $system è Linux o Windows.
benchmarks-method-drives = **I dischi.** Un SSD e un disco rigido, con gli stessi file.
    .linux = Su Linux l'SSD della libreria piccola e quello della grande sono due dischi NVMe, e il secondo è cifrato.
    .windows = Su Windows l'SSD è un disco esterno su USB.
    .all = Ogni lettore è stato misurato con entrambe le librerie su entrambi i dischi.
    .both = Su { $system }, ogni lettore è stato misurato con entrambe le librerie su entrambi i dischi.
    .one = Su { $system }, la libreria piccola era sull'SSD e quella grande sul disco rigido.
benchmarks-method-launches = **Gli avvii.** Ogni valore è la mediana di cinque avvii con la libreria già importata. Passa il puntatore su un lettore in un grafico qualsiasi per vederli tutti e cinque.
benchmarks-method-imports = **Le importazioni.** Un'esecuzione ciascuna, in un profilo nuovo. Su Linux il cronometro parte all'avvio. Su Windows il lettore è già aperto, e il cronometro parte quando parte la scansione.
# $versions è un elenco di nomi di lettori e numeri di versione.
benchmarks-method-versions = **Le versioni.** { $versions }.

benchmarks-data = I dati
    .summary = Una riga per lettore, sistema, libreria e disco: le mediane da cui è disegnato ogni grafico di questa pagina, con i valori di importazione e la versione di ogni lettore.
    .runs = Una riga per esecuzione: ciascuno dei cinque avvii e l'importazione, con la marca temporale.

## How rox is made

made-title = Com'è fatto rox
    .description = In cosa è scritto rox, come viene testato, misurato e rilasciato, cosa invia in rete e chi lo scrive.

made-h1 = Com'è fatto rox
    .lede = rox è un'unica base di codice Rust per Linux, macOS e Windows, rilasciata da un repository pubblico sotto AGPL. Questa pagina racconta cosa c'è dentro, come una build arriva a te, cosa invia in rete e chi lo scrive.

made-who = Una persona, con strumenti di IA
    .p1 = rox lo scrive una persona sola, e lo scrive con strumenti di IA. Lo sto costruendo come il lettore musicale che voglio usare io, ed è questo che permette a una persona sola di mantenere il ritmo dei rilasci e di rispondere in fretta ai feedback. Il prodotto e la UX sono miei, e tutto quello che entra gira prima sulla mia libreria.
    .p2 = Se per te è un problema, va bene così. Le pull request sono benvenute, scritte a mano o con il tuo agente, e la revisione le tratta allo stesso modo.

made-stack = Di cosa è fatto
    .p1 = L'interfaccia è [gpui](@gpui), il toolkit disegnato dalla GPU che sta dietro l'editor [Zed](@zed), fissato a una release e con patch nell'albero dove rox ha bisogno di qualcosa che upstream non ha ancora rilasciato. Dentro non c'è nessun motore di browser.
    .p2 = La decodifica è affidata a Symphonia, con decoder separati in puro Rust per Opus, WavPack, Monkey's Audio e Musepack. L'uscita passa da cpal, con le modalità esclusive scritte su ALSA, WASAPI e CoreAudio. La libreria è un file SQLite letto in colonne in memoria, quindi ordinare e cercare non toccano mai il disco. Lofty legge e scrive i tag. Milkdrop è libprojectM, compilato dai sorgenti e collegato.

made-measure = Misurato, poi messo per iscritto
    .p1 = I [benchmark](/benchmarks) sono miei: undici lettori sulla stessa macchina, sette su Linux e cinque su Windows, con le stesse due librerie e un solo banco di prova. Ogni esecuzione è su quella pagina in un file CSV.
    .p2 = Il repository ha un bench di scala tutto suo, che carica, cerca, filtra e ordina una libreria generata di un milione di tracce.

made-gates = Da un commit a un download
    .p1 = Ogni pull request e ogni push su main viene formattato, passato al linter con gli avvisi trattati come errori ed eseguito con la suite di test su Linux. Un rilascio parte da un main verde. Viene compilato per le tre piattaforme, firma le build per macOS e Windows, notarizza quella per macOS e pubblica un checksum per ogni file. L'updater dentro rox rifiuta un download che non corrisponde al suo checksum.
    .p2 = Una release candidate segue gli stessi passi e viene pubblicata come prerelease. Ti arriva solo con Includi le release candidate attivo.

made-sandbox = I componenti aggiuntivi girano in una sandbox
    .body = Un plugin o un renderer è un programma separato, e rox lo avvia dentro una sandbox: Landlock e seccomp su Linux, un profilo Seatbelt su macOS, un AppContainer su Windows. Non può leggere i tuoi file né raggiungere la rete a meno che la sua scheda non lo dichiari, e niente gira finché non lo attivi. Attivarlo approva esattamente i file che contiene, tramite hash, quindi un file modificato lo spegne di nuovo. [Plugin e cosa portano dentro](/plugins) spiega i dettagli, comprese le due lacune su Windows.

made-network = Cosa invia
    .p1 = rox non ha account, telemetria né report dei crash. Riprodurre e sfogliare i tuoi file non tocca mai la rete.
    .p2 = Chiede a GitHub una nuova release una volta al giorno, cosa che la finestra di benvenuto e le impostazioni possono disattivare, e non scarica nulla finché non glielo dici. Le ricerche di testi, copertine e tag partono solo quando ne chiedi una, a meno che tu non attivi «Cerca all'inizio di una traccia» per i testi o «Suggerisci le copertine mancanti». Lo scrobbling, un server Subsonic, una stazione e un plugin parlano ciascuno con il servizio che hai collegato.
    .p3 = L'analisi acustica dietro Simili gira sul tuo computer, e il socket di controllo è locale. Le funzioni di IA e il server MCP restano spenti finché non li attivi.

made-languages = Dieci lingue
    .body = L'app e questo sito escono in inglese, tedesco, francese, italiano, spagnolo, portoghese brasiliano, russo, ucraino, giapponese e cinese semplificato. I test falliscono quando a una traduzione manca una stringa, nomina una variabile diversa o non ha una forma plurale che la sua lingua richiede. Le traduzioni si modificano su [Weblate](https://hosted.weblate.org/projects/rox/app/) e arrivano come pull request.

made-licence = La licenza
    .body = rox è software libero sotto la [GNU AGPL, versione 3](@license). libprojectM è LGPL e collegato con i sorgenti disponibili, e i font e le icone inclusi portano le proprie licenze accanto a sé nel repository. [Il sorgente](@repo) c'è tutto, comprese le patch alle sue dipendenze.

made-closer = Leggilo, o eseguilo
    .body = Il [repository](@repo) ha il codice, le issue e le guide per plugin e renderer. La build è un unico download.
