# rox.music, español.
#
# Reflejo de en-CA. Lo que falte aquí cae en silencio al inglés en tiempo de
# ejecución, así que scripts/check-locales.ts es el sitio donde se notan los
# huecos y no la propia página.
#
# Los nombres de producto se quedan como están: rox, foobar2000, CaTRoX,
# NekoRoX, MusicBee, Mp3tag, ReplayGain, gpui. Se traduce lo que alguien lee,
# no lo que alguien pulsa o escribe.
#
# Los sustantivos del núcleo salen de la propia aplicación
# (crates/rox-i18n/locales/es) y no se inventan aquí: espacio de trabajo,
# disposición, paleta, apariencia, panel, barra de posición. Quien lea la web
# sobre un espacio de trabajo tiene que reencontrar esa palabra en los ajustes.
#
# Español neutro, seguro en toda Latinoamérica: teléfono y no móvil, memoria
# USB y no pendrive. El pretérito perfecto compuesto tira a peninsular y se
# queda como está, porque reescribirlo entero costaría más de lo que arregla.
#
# Las comillas son rectas ("…"), como en la aplicación. Los números ya están
# localizados (50.000, 0,3 segundos); que siga siendo así.

## Estructura

skip-to-content = Saltar al contenido

nav-home = Inicio de rox
nav-main = Principal
nav-download = Descargar
nav-workspaces = Espacios de trabajo
nav-addons = Complementos
nav-more = Más
nav-github = rox en GitHub
    .stars = rox en GitHub, { $stars } estrellas

language-picker = Idioma
language-missing = ¿No encuentras tu idioma?
theme-toggle = Cambiar el tema
    .label = Cambiar entre el tema claro y el oscuro

# La barra fija al pie de la ventana. Elige el espacio de trabajo que da color
# a la página, y el modo claro u oscuro.
bar-group = Aspecto de la página
bar-workspace = Espacio de trabajo
bar-previous = Espacio de trabajo anterior
bar-next = Espacio de trabajo siguiente
bar-shuffle = Elegir un espacio de trabajo al azar

# Read by a screen reader after the workspace's name on the button in the bar
# that opens the large view of all nine.
bar-browse = Explorar los espacios de trabajo

# The button in the large view that puts the site in the workspace on show.
bar-apply = Usar este espacio de trabajo

# Shown in place of bar-apply, and on the hover card, when the workspace on
# show is the one the site is already in.
bar-applied = En uso

bar-close = Cerrar

# One line each on the card that appears over a workspace's colour chip in the
# bar. Short enough to sit under the name in a narrow card.
bar-line-default = rox recién instalado: superficies translúcidas, tinte de carátula apagado.

bar-line-foobar = La disposición clásica de foobar2000. Opaca, densa, con la barra de menús donde siempre.

bar-line-catrox = La skin CaTRoX de foobar2000, recreada.

bar-line-llama = Winamp como lo recuerdas. Tahoma, oscuro, sin marco.

bar-line-metro = Paneles planos con el tinte de carátula activado: la paleta sigue a la portada.

bar-line-phosphor = Todo monoespaciado, un terminal que resulta que reproduce música.

bar-line-critters = Toda la aplicación como una impresión de 1 bit, tramada sobre cada superficie.

bar-line-diffuse = Solo el álbum que suena, sobre un baño suave de su propia carátula.

bar-line-evergreen = Una página de inicio para tu biblioteca, con Sonando ahora a la derecha.

footer-credit = rox lo construye [Andrew Lake (zealsprince)](@author) en Rust sobre [gpui](@gpui), el framework de interfaz que hay detrás de [Zed](@zed). Libre y de código abierto bajo la [AGPL-3.0](@license).
footer-nav = Pie de página
footer-source = Código
footer-irc = IRC
footer-irc-direct = Directo
footer-irc-web = Chat web
footer-discord = Discord
footer-bug = Informar de un fallo
footer-translate = Ayuda a traducir

## La propia web

# El título que ve el buscador, no la frase que lee una persona. Apunta a
# "foobar2000 alternative", la única consulta que rox puede ganar de verdad. En
# inglés son 59 caracteres, para que Google lo muestre entero; aquí rige el
# mismo presupuesto, y dejar caer el nombre de una plataforma es la forma más
# barata de hacer sitio.
site-tagline = rox - reproductor de música nativo para Linux, macOS y Windows

# Por debajo de 160 caracteres, o Google corta a media frase.
site-description = Reproductor de música nativo para bibliotecas locales grandes y bien etiquetadas. Compón tus paneles, comparte temas como archivos, rápido con 60.000 pistas.

# Las cuatro tarjetas sociales de static/social/ son una sola imagen para todos
# los idiomas, y la frase va escrita en inglés dentro del dibujo. El texto
# alternativo tiene que decir lo que ahí pone de verdad, y que está en inglés.
# Lo mismo vale para download-title, workspaces-title y viz-title.
social-image-alt = El logo de rox sobre la frase en inglés: the music player you want to use. Debajo, el reproductor rox con carátulas de álbumes y una lista de reproducción

# El número de espacios de trabajo incluidos, escrito con letra. Una cifra en
# mitad de una frase suena a ficha técnica, y qué números se escriben con letra
# se decide idioma por idioma, así que se decide aquí. Toda frase que menciona
# la cuenta dice { workspace-count } y le pasa $count.
workspace-count = { $count ->
    [1] un
    [2] dos
    [3] tres
    [4] cuatro
    [5] cinco
    [6] seis
    [7] siete
    [8] ocho
    [9] nueve
   *[other] { $count }
}

## Afirmaciones del grafo de datos estructurados

app-feature-panels = Interfaz de paneles componible con ventanas independientes
app-feature-workspaces = Espacios de trabajo compartibles con disposición, paleta y apariencia
app-feature-tagging = Edición profunda de etiquetas con escrituras atómicas y por lotes
app-feature-gapless = Reproducción sin huecos
app-feature-dsp = Ecualizador, fundido encadenado y ReplayGain
app-feature-exclusive = Salida exclusiva bit a bit
app-feature-lyrics = Letras sincronizadas
app-feature-scrobbling = Scrobbling a Last.fm, ListenBrainz y Libre.fm
app-feature-radio = Radio por internet con búfer en directo que se rebobina
app-feature-subsonic = Sincronización con bibliotecas Subsonic y OpenSubsonic

## Inicio

# _..._ marca la frase que va en el color del aspecto. Que sea corta: ocupa
# una sola línea a un tamaño muy grande.
home-hero = El reproductor que _quieres usar._
    .lede = rox es un reproductor de música gratuito y de código abierto para bibliotecas locales grandes: foobar2000, si se hubiera hecho este año. Arma la ventana con paneles y comparte toda la configuración en un solo archivo.

# Foobar recreates the classic foobar2000 layout. For people coming from foobar2000.
home-hero-foobar = El reproductor _donde te sientes en casa._
    .lede = La disposición clásica de foobar2000, reconstruida en rox: columnas de filtro por artista y álbum, una tabla de pistas densa y la barra de menús donde estuvo siempre. Funciona de forma nativa en Linux, macOS y Windows, y el código es abierto.

# CaTRoX recreates a foobar2000 skin, ready to use as it comes.
home-hero-catrox = El reproductor _con la skin incluida._
    .lede = CaTRoX era la skin de foobar2000 que descomprimías para tener un reproductor terminado. rox trae esa disposición reconstruida: la carátula dibujada como un CD, los campos de etiquetas a la izquierda y los álbumes agrupados con puntos de valoración. No hay nada más que instalar.

# Llama is shaped like Winamp. For people who miss it.
home-hero-llama = El reproductor _con el que creciste._
    .lede = Llama es el Winamp de rox: una pletina dibujada en píxeles con una tira de ecualizador y la lista de reproducción acoplada debajo. Se abre tan pequeño como era entonces, y una tecla lo duplica. Tus presets de Milkdrop también funcionan.

# Metro: flat panels whose palette follows the cover that's playing.
home-hero-metro = El reproductor _con los colores del álbum._
    .lede = Metro son paneles planos y filas holgadas con el tinte de carátula de rox activado, así toda la paleta sigue a la carátula que esté sonando. Los álbumes son un muro de carátulas, con la biografía del artista que suena al lado.

# Phosphor is a green terminal. Keep "20XX" as it is, a placeholder year.
home-hero-phosphor = El reproductor _hecho para 20XX._
    .lede = Phosphor lo pone todo en monoespaciado, verde sobre negro: un terminal que resulta que reproduce música. Por debajo, rox es una aplicación nativa en Rust que puedes manejar desde un script o una barra de estado a través de un socket local.

# Evergreen looks like the streaming app people already use, and plays your own library.
home-hero-evergreen = El reproductor _sin suscripción._
    .lede = En Evergreen, rox le da a tu propia biblioteca una página de inicio, organizada como una app de streaming: filas con lo que has escuchado y lo que acaba de llegar, y Sonando ahora a la derecha. El verde toma el tono de cada carátula.

# Critters runs shaders driven by the music over the whole window.
home-hero-critters = El reproductor _con pulso._
    .lede = Critters imprime todo el reproductor en 1 bit: un tramado ordenado sobre cada superficie que se aplasta con los subgraves, y un muro de ruido que se mueve con la canción. Está hecho con los shaders y las señales de audio de rox, así que puedes escribir uno parecido.

# Diffuse shows only the playing album.
home-hero-diffuse = El reproductor _que no pierde el foco._
    .lede = Diffuse reduce rox al álbum que suena, sobre un baño suave de su propia carátula. La biblioteca, la cola y las letras están en un cajón del borde derecho, y los botones se desvanecen mientras el puntero está quieto.

# La captura junto a la presentación se separa en sus paneles, y los botones
# redondos de las uniones intercambian dos vecinos.
home-stage = Un espacio de trabajo de rox que puedes desarmar
home-stage-edit = Mover paneles
home-stage-reset = Restablecer paneles
home-stage-swap =
    .x = Intercambiar izquierda y derecha
    .y = Intercambiar arriba y abajo

home-library = Rápido a cualquier escala.
    .lede = Medido en una sola máquina, junto a los reproductores que elegirías en su lugar.

home-queue = Una cola para toda tu música.
    .body = Empieza con un FLAC de tu disco. Encola un álbum de tu servidor Subsonic. O usa un plugin para reproducir desde cualquier otro sitio. En rox suenan uno detrás de otro.
    .next = Cuando la cola se acaba, Seguir reproduciendo elige algo que tenías olvidado. Pon el orden de reproducción en Parecido y a cada canción la sigue otra que suena como ella. El análisis se hace en tu máquina.
home-queue-plugins = Cómo funcionan los plugins
home-queue-addons = Buscar complementos

# Five tabs, each pairing a short story with a real file, command or settings
# dialog from rox. The value of home-int names the section for screen readers.
# Names in code (plugin.json, rox-mcp, rox ctl, file paths) stay as they are.
home-int = Integración
    .tabs = Formas de conectar rox

home-int-plugins = Plugins
    .title = Trae una fuente propia.
    .body = Un plugin es un programa pequeño que añade a rox una fuente externa, como el catálogo de un servicio y su radio. Habla JSON por la entrada y la salida estándar, así que sirve cualquier lenguaje.
    .trust = Todo plugin se instala apagado y se ejecuta en un espacio aislado. Este solo puede llegar a los hosts que nombra y a nada más.
    .more = Cómo funcionan los plugins
    .file = El ejemplo de Internet Archive, del repositorio de rox

# The lettered notes beside the manifest. Play Similar, Open in Browser, Copy
# Link and Download Original are labels in rox's own menus.
home-int-plugins-note =
    .entry = rox lo inicia con python3 y habla por su entrada y salida estándar
    .network = Los únicos hosts a los que el espacio aislado le deja llegar
    .radio = Añade Reproducir algo parecido a sus pistas, álbumes y artistas
    .links = Añade Abrir en el navegador y Copiar enlace
    .action = Añade Download Original a los menús de sus pistas
    .pack = Empaquetado con su script en un solo archivo .roxp

home-int-radio = Radio
    .title = Oye la canción desde el inicio.
    .body = Pega la URL de un stream en Ajustes > Radio o elige una emisora del directorio. rox guarda en memoria lo que emite la emisora, así que puedes pausar, rebobinar hasta donde empezó la canción y saltar al directo cuando quieras.
    .capture = Activa la captura y cada canción que la emisora emita entera se guarda en una carpeta, con sus etiquetas.
    .more = Emisoras y el búfer del directo
    .alt = El búfer del directo de quince minutos de una emisora dibujado como una cinta de canciones, con la emisora llegando al borde del directo a la derecha. El cabezal está al inicio de la canción anterior a la que suena, a cuatro minutos cincuenta y ocho del directo, y las canciones que sonaron enteras se guardan como archivos debajo.

home-radio-fig =
    .buffer = Búfer del directo
    .live = EN VIVO
    .jump = Ir al directo
    .play = Reproducir
    .pause = Pausa
    .capture = Captura de canciones
    .on = Activado
    .off = Desactivado
    .head = Cabezal

# Notes under the Radio figure. Live Buffer is rox's own label.
home-int-radio-note =
    .buffer = El Búfer del directo guarda 15 minutos por defecto. Ajústalo de 30 segundos a 12 horas en Ajustes > Reproducción
    .marks = Las marcas de canción salen del título que anuncia la emisora, así que una puede quedar unos segundos desplazada
    .capture = La captura de canciones guarda los bytes de la propia emisora, así que un stream MP3 guarda archivos MP3. La canción con la que sintonizaste se omite

home-int-subsonic = Subsonic
    .title = Tu servidor junto a tus archivos.
    .body = Añade Navidrome, Gonic o cualquier otro servidor Subsonic en Ajustes > Biblioteca. Sus álbumes se unen a tu biblioteca, los corazones y las valoraciones se sincronizan de vuelta y rox reproduce el archivo original, nunca una transcodificación.
    .more = Servidores en tu biblioteca

# rox's own Add a Subsonic Server dialog, redrawn. Every label and placeholder
# is the one rox shows, so match rox's translation where it has one.
home-int-dialog = Añadir un servidor Subsonic
    .note = Funciona con cualquier servidor que hable la API de Subsonic
    .name = Nombre
    .name-hint = Casa
    .server = Servidor
    .login = Acceso
    .user = Usuario
    .password = Contraseña
    .connect = Conectar
    .cancel = Cancelar
    .add = Añadir

home-int-dialog-note =
    .where = Ajustes > Biblioteca, Añadir en Fuentes
    .rest = La dirección del servidor, sin /rest al final
    .vault = La contraseña se guarda en accounts.json, nunca en settings.json

home-int-mcp = MCP
    .title = Un asistente en tu reproductor.
    .body = `rox-mcp` viene junto a la aplicación y le da a Claude o a cualquier cliente MCP el reproductor como herramientas: buscar en la biblioteca, leer y llenar la cola, manejar el transporte. Sigue apagado hasta que actives Activar funciones de IA en Ajustes > Aplicación y luego Activar el servidor MCP.
    .more = MCP y el socket de control
    .config = Ajustes > MCP > Configuración del cliente
    .path = La ruta de rox en Aplicaciones en macOS. La página de ajustes rellena la de tu instalación.
    .tools = Herramientas
    .plugins = Estas cuatro necesitan Dejar que los clientes MCP usen plugins

home-int-ipc = IPC
    .title = Maneja el reproductor por shell.
    .body = rox escucha en un socket local, una tubería con nombre en Windows, y acepta JSON-RPC de cualquier cosa que se ejecute como tú. No se abre ningún puerto. `rox ctl` es la línea de comandos para desarrolladores. Sigue apagada hasta que actives Activar rox ctl en Ajustes > Aplicación. Entonces cada llamada es un comando, y `--json` le da a un script la respuesta tal cual.
    .more = Control y automatización
    .file = rox ctl, con el plugin de ejemplo Tones sincronizado con la biblioteca
    .method = Método del socket

# Notes under the IPC session. Enable rox ctl and Control Socket are rox's own
# labels.
home-int-ipc-note =
    .gate = Apagado por defecto. Activar rox ctl está en Socket de control, dentro de Ajustes > Aplicación
    .check = rox comprueba el interruptor en cada comando, así que al apagarlo se rechaza el siguiente
    .socket = El socket sirve a rox-mcp y a cualquier otro cliente JSON-RPC en ambos casos

# Tres pestañas, cada una con un dibujo que el lector puede mover. Ninguna
# suena. El valor de home-sound también va en grande a lo largo de la sección.
home-sound = Audio
    .tabs = Funciones de audio

# Link under the ReplayGain and Output tabs to the page about ReplayGain.
home-sound-page = ReplayGain y salida bit-perfect

home-eq = Ecualizador
    .title = Afina tus auriculares.
    .body = Busca tu modelo en AutoEq y parte de una corrección medida para esos auriculares. Rebaja unos agudos demasiado afilados o dale algo más de peso al bombo. Guarda el resultado como preajuste.
    .bands = Diez bandas, cada una hasta 12 dB en cualquier sentido. Arrastra una a cualquier frecuencia de 20 Hz a 20 kHz y desplázate sobre ella para hacerla más ancha o más estrecha.
home-eq-presets = Curvas de EQ de ejemplo
home-eq-preset =
    .loudness = Loudness
    .vocals = Voces
    .flat = Plana
home-eq-plot = Respuesta en frecuencia combinada de las diez bandas
home-eq-hint = Arrastra una banda para ver la respuesta. Ganancias en dB, frecuencias en Hz.

# Crossfeed and stereo width, from the Spatial part of the equalizer window.
home-space = Espacial
    .title = Escenario al frente.
    .body = Los auriculares ponen una guitarra panoramizada a un lado en un oído y nada en el otro. Crossfeed le pasa a cada lado un poco del otro, con 0,26 ms de retraso y filtrado paso bajo a 700 Hz, y así el escenario sale al frente. Ancho estrecha la mezcla hacia mono o la abre más allá de donde estaba.
    .surround = Para un surround virtual, elige uno de los ocho perfiles HeSuVi incluidos en la ventana del ecualizador, o carga una respuesta al impulso propia desde un archivo WAV.

# A phase scope (goniometer) plots left against right. It heads the drawing.
home-space-scope = Osciloscopio de fase

home-space-correlation = Correlación

home-space-crossfeed = Crossfeed

home-space-width = Ancho

home-space-plot = Osciloscopio de fase de la mezcla de ejemplo tras el crossfeed y el ancho

home-space-hint = Una mezcla de ejemplo con una parte a la izquierda del todo, otra a la derecha del todo y otra en el centro. Mono queda vertical, y una correlación de +1 significa que ambos lados llevan la misma señal.

home-fade = Fundido encadenado
    .title = Funde un álbum con otro.
    .curve = La canción siguiente entra mientras la anterior se apaga, hasta 12 segundos. Es un fundido de potencia constante, así que el empalme mantiene el volumen: las dos canciones quedan a -3 dB donde se cruzan las curvas.
    .album = Cuando suenan pistas seguidas del mismo álbum, rox deja el empalme como está. Un concierto suena de corrido.
home-fade-tracks =
    .out = Pista saliente
    .in = Pista entrante
home-fade-plot = Dos pistas que se solapan en un fundido encadenado

# Two buttons: where the next track in the queue comes from.
home-fade-next = Pista siguiente
    .other = De otro álbum
    .same = Mismo álbum

# A switch named after the rox setting, showing its state.
home-fade-inside = Fundir dentro de los álbumes
    .on = Activado
    .off = Desactivado

# Under the drawing, followed by a number of seconds.
home-fade-overlap = Solape

home-fade-gapless = Empalme sin pausa, sin solape

home-gain = ReplayGain
    .heading = Fija el volumen una vez.
    .body = La ganancia de pista de ReplayGain mantiene una cola en aleatorio a un nivel de escucha constante. La ganancia de álbum conserva la diferencia entre una intro tranquila y la pista fuerte que viene después.
    .measured = rox lee las etiquetas de ganancia, incluidas las ganancias R128 de Opus, y mide por su cuenta los archivos sin etiquetar contra -18 LUFS. Preamplificación sube de nuevo toda la biblioteca, y el pico etiquetado de cada pista limita el aumento para que nunca sature.
home-gain-levels = Niveles de las pistas de ejemplo

# The rox setting and its three choices.
home-gain-mode = Nivelar por
    .off = Desactivado
    .track = Pista
    .album = Álbum

home-gain-preamp = Preamplificación

# Small tag beside the first two example tracks.
home-gain-album = Álbum

home-gain-hint = Cuatro pistas de ejemplo, las dos primeras de un álbum medido a { $album } LUFS. Las barras sólidas son lo que suena, la línea discontinua es la referencia de { $reference } LUFS más Preamplificación, y una marca señala cada pico. Un valor punteado queda frenado por su pico.

# Output device settings: Exclusive Mode and Sample Rate.
home-out = Salida
    .title = Salta el mezclador.
    .body = Modo exclusivo reserva el dispositivo de salida solo para rox en ALSA, WASAPI y CoreAudio, y lo ejecuta a la frecuencia del propio archivo donde el hardware la admite. En Windows sigue marcado como experimental. Compartido reproduce por el mezclador del escritorio junto con todo lo demás.
    .status = El estado de la salida dice qué aceptó el dispositivo y si algo remuestreó el archivo. Cuando una frecuencia sí tiene que cambiar, rox la convierte con un filtro sinc con ventana de 128 coeficientes.

home-out-path = Ruta de la señal

home-out-file = Archivo

home-out-mode = Modo
    .shared = Compartido
    .exclusive = Exclusivo

home-out-rate = Frecuencia de muestreo
    .follow = Seguir el archivo

# The four boxes of the signal path, after File.
home-out-node =
    .resampler = Remuestreador
    .mixer = Mezclador del sistema
    .device = Dispositivo

# Shown in the resampler box when the rates match.
home-out-pass = Sin cambios

home-out-mixer =
    .in = En la ruta
    .out = Saltado

# Over a copy of the status line rox shows in its audio settings.
home-out-example = Estado de ejemplo

home-out-native = El archivo en reproducción es de { $rate } Hz, así que nada lo remuestrea

home-out-resampled = El archivo en reproducción es de { $rate } Hz, remuestreado para alcanzar el dispositivo

home-out-plot = Ruta de la señal del archivo al dispositivo

# L is the default keyboard shortcut and stays as it is.
home-ab = Repetir A-B
    .title = Repite lo difícil.
    .body = Pulsa L donde empieza un pasaje y otra vez donde termina. rox lo repite sin hueco en el empalme todo el tiempo que haga falta. Una tercera pulsación borra las marcas y la pista sigue.
    .keys = El bucle puede durar apenas un cuarto de segundo, y L se reasigna como cualquier otro atajo de rox.

# Followed by the example track's length.
home-ab-track = Pista de ejemplo

home-ab-start = Inicio (A)

home-ab-end = Fin (B)

home-ab-loop = Duración del bucle

home-ab-plot = Forma de onda de una pista de ejemplo con el pasaje en bucle marcado

# Five tabs, each with a looping capture from rox beside it. The value of
# home-composition is also set large down the side of the section. Each tab's
# .title is set very large and should wrap to two lines like the others, so
# keep them about as short. Ember is a renderer and Rings, Mandala and Jets
# are its scenes; Critters is a workspace; Cream of the Crop is a preset pack.
# These names stay as they are. Renderer panel, Canvas panel, Shader panel,
# Rescan, Album Color and Song Theming are names in the rox app: use the app's
# own translation for them.
home-composition = Composición
    .tabs = Tipos de visuales
# El botón bajo las cuatro barras. `.on` se muestra mientras los niveles están

home-visuals-more = Explora visuales y señales

home-renderers = Renderizadores
    .title = Ritmo para un renderizador.
    .body = Usa un programa externo para generar imágenes que reaccionen a la música. Muestra el resultado en un panel, en un lienzo o detrás del reproductor.
    .alt = La escena Rings de Ember respondiendo a Kosmonaut de Meganeko
    .more = Cómo se instalan y ejecutan los renderizadores

home-canvas = Lienzo
    .title = Escenario para la canción.
    .body = Coloca paneles, imágenes, texto y shaders a distintas profundidades en un lienzo. Anímalos con el tiempo o al ritmo de la música.
    .alt = Cinco elementos del Lienzo a distintas profundidades bajo una misma cámara, sobre un suelo que se aleja: una cuadrícula de paneles, una imagen, un shader, un destino de render y el texto %title%. Una ruta de tiempo hace girar la imagen.

# Labels inside the Canvas figure. Each is the app's own name for the thing.
home-canvas-fig =
    .grid = Cuadrícula
    .image = Imagen
    .text = Texto
    .shader = Shader
    .target = Destino de render
    .camera = Cámara
    .fov = Campo de visión
    .stage = Escenario
    .time = Tiempo
    .sine = Seno
    .rotation-y = Rotación Y

home-milkdrop = Milkdrop
    .title = Presets clásicos acoplados.
    .body = Un panel Milkdrop renderiza presets con libprojectM, y se acopla, se agrupa en pestañas y se separa en ventana como cualquier otro panel. El mismo motor funciona como fondo detrás de toda la ventana, sobre la carátula desenfocada.
    .packs = rox incluye dieciocho presets propios. Suelta un pack como Cream of the Crop en la carpeta de presets y pulsa Volver a escanear. Color del álbum desplaza los tonos de un preset hacia la carátula.
    .alt = Un preset de Milkdrop dibujando rizos de luz dorada sobre un fondo oscuro, en colores que siguen al espacio de trabajo que lleva la página

home-milkdrop-fig =
    .random = Preset al azar
    .presets = Presets

home-shaders = Shaders
    .title = Shader en cualquier panel.
    .body = Usa WGSL para cambiar el aspecto de un panel o de toda la ventana. Un shader puede leer los píxeles de un panel y añadir efectos de resplandor o cristal.
    .alt = Una lente móvil distorsiona un primer plano del espacio de trabajo seleccionado

# { workspace-count } renders the number of shipped workspaces as a word.
home-theming = Aspectos
    .title = Ponte un aspecto o haz uno.
    .body = Un espacio de trabajo es un aspecto entero en un solo archivo: disposiciones, paleta y apariencia, con los shaders y las señales que usa. rox incluye { workspace-count } espacios de trabajo, cada uno en oscuro y claro, y Color de la canción puede teñir la paleta hacia la carátula que suena.
    .share = Cambia uno y expórtalo desde la página de ajustes de Espacio de trabajo como un archivo `.roxw` para que otra persona lo aplique.
    .grid = Los espacios de trabajo que incluye rox
    .more = Seis formas de configurar rox

# Los cuatro archivos que rox crea y acepta, una funda de disco cada uno.
# _..._ va en cursiva.
home-exchange = Créalo. _Pásalo._
    .body = Comparte un archivo directamente o explora la ventana Complementos dentro de la aplicación. Los plugins y los renderizadores empiezan apagados para que revises antes a qué acceden.
home-exchange-workspace = Espacio de trabajo
    .body = Exporta la disposición entera del reproductor desde Ajustes. Su paleta, sus fuentes, sus imágenes y sus shaders viajan con ella.
    .link = Explora los espacios de trabajo
home-exchange-object = Objeto
    .body = Selecciona un grupo del lienzo y elige Exportar objeto. Otra persona puede soltar tu capa de letras en su propia escena.
    .link = Monta un lienzo
home-exchange-plugin = Plugin
    .body = Trae un catálogo a la biblioteca. Empieza por el ejemplo de Internet Archive y adapta sus estantes y su búsqueda.
    .link = Abre el ejemplo
home-exchange-renderer = Renderizador
    .body = Convierte las señales de la música en una imagen en movimiento. Úsalo en un panel, detrás de la biblioteca o en un lienzo.
    .link = Escribe un renderizador
home-exchange-browse = Explorar complementos

# Ocho tareas como preguntas. El valor es la tarea, `.body` cómo lo hace rox y
# `.link` la página que va más allá.
home-guides = Más allá del botón de play.
home-guides-more = Más sobre rox

# The four headings the eight tasks are paired under, set small in capitals.
home-guides-group =
    .library = Tu biblioteca
    .albums = Álbumes enteros
    .sources = Otras fuentes
    .programs = Otros programas
home-guide-tags = Arreglar las etiquetas de un box set
    .body = Abre Salud de la biblioteca para encontrar los discos sin año o con un hueco en la numeración de pistas. Selecciona el conjunto entero, previsualiza un buscar y reemplazar y escribe los cambios en los archivos. Si solo tienes los nombres de archivo, deduce las etiquetas a partir del patrón del nombre o busca la publicación en MusicBrainz.
    .link = Edición por lotes y valoraciones
home-guide-cue = Reproducir pista a pista un FLAC de disco entero
    .body = Pon un cue sheet junto al rip. Cada canción tiene su propia fila en la biblioteca, así que puedes encolar solo el bis o escuchar el concierto entero sin huecos. El archivo original queda intacto.
    .link = Cómo funcionan los cue sheets
home-guide-gapless = Mantener sin huecos un álbum en directo
    .body = Activa el fundido encadenado para tu cola en aleatorio. rox deja en paz las pistas seguidas del mismo álbum. Usa la ganancia de álbum de ReplayGain para que la dinámica del concierto quede intacta, o pasa a la salida exclusiva y comprueba el formato que aceptó tu DAC.
    .link = ReplayGain, EQ y salida bit a bit
home-guide-ear = Armar una cola de oído
    .body = Pide a rox que analice el audio de tu colección. Mide el tempo y otras cualidades en tu máquina y después ordena las pistas por lo mucho que se parecen. Para una mezcla que repites, escribe la búsqueda como lista inteligente. Lo nuevo que encaje aparece a medida que añades música.
    .link = Más herramientas de biblioteca
home-guide-server = Escuchar la música de tu servidor
    .body = Conecta un servidor Subsonic u OpenSubsonic y explora su catálogo junto a tus archivos. Para otras fuentes, instala un plugin desde Complementos. Revisa las carpetas y los hosts que pide antes de activarlo. Sus pistas entran en la misma cola.
    .link = Servidores, emisoras y plugins
home-guide-radio = Rebobinar una emisora de radio
    .body = Pega la URL de un stream o elige una del Directorio de emisoras. Pausa la emisión, rebobina el búfer del directo o activa la captura para guardar canciones enteras en el formato de la emisora, con etiquetas y carátula.
    .link = Emisoras y el búfer del directo
home-guide-stream = Mandar la letra a un stream
    .body = Deja la cola y la biblioteca en tu escritorio. Envía solo la letra sincronizada, la carátula o el espectro sobre fondo transparente, con Spout en Windows o Syphon en macOS. Para una emisión solo de audio, rox puede alimentar un punto de montaje de Icecast.
    .link = Seis formas de configurar rox
home-guide-script = Controlar rox desde un script
    .body = Usa el socket JSON-RPC local para buscar en la biblioteca, añadir canciones a la cola o actualizar tu barra de estado cuando cambia la pista. Un proxy MCP opcional ofrece los mismos controles a un cliente de IA. Viene desactivado.
    .link = Control y automatización

## Los benchmarks: el panel de la portada, las tablas de otras páginas y /benchmarks

benchmark-system = Sistema
benchmark-size = Tamaño de la biblioteca
benchmark-drive = Disco
benchmark-figure = Cifra
# $tracks es el tamaño de la biblioteca, ya formateado. SSD y HDD se quedan como están.
benchmark-size-tracks = { $tracks } pistas
benchmark-ssd = SSD
benchmark-hdd = HDD
# Una biblioteca y el disco en el que estaba, como expresión que entra en las frases de abajo como $library. Cada una puede abrir una frase, y como empieza con un número no lleva mayúscula propia.
benchmark-on-ssd = { $tracks } pistas en un SSD
benchmark-on-hdd = { $tracks } pistas en un disco duro
# $library es una de las dos de arriba y $system es Linux o Windows.
benchmark-where = { $library }, { $system }.
benchmark-caption = Reproductores de música en { $system } con { $library }
benchmark-player = Reproductor
benchmark-site = Sitio de { $player }
benchmark-window-up = Ventana abierta
    .sub = Desde el arranque hasta la primera ventana.
benchmark-loaded = Carga completa
    .sub = Desde el arranque hasta que el reproductor deja de trabajar.
benchmark-memory = Memoria
    .sub = Medio minuto después del arranque, sin nada sonando.
benchmark-idle-cpu = CPU en reposo
    .sub = Parte de un núcleo, con la ventana abierta y nada sonando.
benchmark-import = Primera importación
    .sub = Una carpeta que nunca ha visto, hasta que se queda quieto.
benchmark-all = Todas las cifras
    .sub = Cuanto más bajo, mejor. Elige una cifra para ordenar los reproductores por ella.
    .back = Todas las cifras
# El puesto de rox entre los reproductores en una cifra: "2.º de 5".
benchmark-rank = { $place }.º de { $count }
# Le sigue la cifra de cada arranque.
benchmark-launches = { $player }, { $count } arranques
benchmark-cpu-time = Tiempo de CPU
benchmark-read = Leído
benchmark-tracks = Pistas
benchmark-note-m4a = Dejó fuera parte de la biblioteca. Los archivos que faltan son m4a.
benchmark-note-partial = Dejó fuera parte de la biblioteca.
benchmark-note-entries = Lista algunos archivos como varias entradas, así que su número de pistas no es comparable.
benchmark-note-restart = Mostró una biblioteca vacía después de la importación hasta que se reinició.
benchmark-note-busy = El PC estaba haciendo otras cosas durante esta importación.
benchmark-note-rescan = Vuelve a escanear la biblioteca en cada arranque.
benchmark-ahead = Por delante de rox
    .key = Las cifras en negrita van por delante de rox.
benchmark-how = Cómo se midió
benchmark-more = Todos los benchmarks y los datos

# $system es Linux o Windows. $library es benchmark-on-ssd o benchmark-on-hdd.
benchmark-method = Todo esto lo medí yo en una sola máquina (Ryzen 9 5950X) con { $system } y la misma biblioteca: { $library }. Cada reproductor pasó por el mismo montaje. Ventana abierta, carga completa y memoria son la mediana de cinco arranques con la biblioteca ya importada. "Carga completa" es cuando el uso de CPU se estabiliza tras el arranque.
    .linux = La memoria es PSS de todo el árbol de procesos. La CPU en reposo es un reproductor con la ventana visible y nada sonando, durante el medio minuto posterior a la carga.
    .windows = La memoria es el conjunto de trabajo privado de todos los procesos del reproductor.
    .import = La primera importación es una sola ejecución, desde un perfil vacío hasta que el reproductor se queda quieto.
    .left-out = Estos reproductores dejaron fuera parte de la biblioteca.
benchmark-sheet = Una sola máquina (Ryzen 9 5950X) con { $system } y esta biblioteca: { $library }. Pasé yo mismo cada reproductor por el mismo montaje.
    .launches = Mediana de cinco arranques.
    .memory-linux = PSS de todo el árbol de procesos.
    .memory-windows = El conjunto de trabajo privado de todos los procesos del reproductor.
    .idle = Medida durante el medio minuto posterior a la carga.
    .import = Una sola ejecución, desde un perfil vacío.

## El botón de descarga, allá donde aparezca

download-cta = Descargar rox
# En %s pone enhance.js el nombre de la plataforma que detectó. Se queda: el
# script no sabe de idiomas y solo sabe sustituir, así que el orden de las
# palabras tiene que estar bien aquí.
download-cta-detected = Descargar para %s
download-all = Todas las descargas
download-packaged = ¿En Arch o NixOS? [Instálalo desde el AUR o el flake de Nix](/download#packages) en su lugar.
download-meta = [todas las descargas](/download)
    .platforms = Linux, macOS, Windows

## Cifras de descargas, allá donde aparezcan

stats-all-time = Descargas totales: { $count }
stats-title = Descargas por versión
stats-title-week = Descargas por semana
stats-view-week = Semana
stats-view-release = Versión
stats-tip = v{ $version }, { $date }, { $count } descargas
stats-tip-week = semana del { $date }, { $count } descargas
stats-note = Se cuentan los archivos de las versiones publicadas en GitHub, lo más antiguo a la izquierda. Eso incluye las instalaciones de rox-player-bin desde el AUR, que descarga el tarball de Linux. Las copias compiladas desde el código, por el AUR o el flake de Nix, no entran en el total.
stats-note-week = Las semanas van de lunes a domingo. La que está en curso no aparece.

## Descargar

download-title = Descargar rox para Linux, macOS o Windows
    .description = Descarga rox gratis para Linux, macOS o Windows. Elige plataforma y formato, sin cuenta. Código abierto bajo la AGPL.
    .image-alt = El logo de rox sobre la frase en inglés: download rox for Linux, macOS or Windows. Debajo, el reproductor rox con carátulas de álbumes y una lista de reproducción

download-h1 = Descargar rox
    .lede = Elige plataforma y formato. Sin cuenta, y nada ejecutándose en segundo plano cuando está cerrado.

download-released = publicado el { $date }
download-notes = notas de la versión
download-missing = Esta versión no trae compilación para { $platform }. [Mira en la página de publicaciones](@releases).
download-channel-stable = Última
download-channel-candidate = Prelanzamiento
    .body = Un adelanto de la próxima versión, publicado antes para que los últimos fallos aparezcan antes de que salga. Llévatelo si quieres ayudar a probar, y rox te actualizará a la versión final cuando llegue.

install-linux-tarball = Descomprímelo donde quieras y ejecuta `./rox`.
install-linux-deb = Instálalo con `apt install ./rox_*.deb`.
install-linux-appimage = Dale `chmod +x` y ejecútalo. El primer arranque ofrece una entrada de menú.
install-linux-flatpak = Instala el paquete con `flatpak install --user`. El runtime viene de Flathub.
install-linux-note = ¿En Arch o Nix? Instálalo desde [tu gestor de paquetes](/download#packages).
install-macos-1 = Abre el DMG.
install-macos-2 = Arrastra rox a Aplicaciones.
install-windows-installer = Ejecuta el instalador. rox queda en el menú Inicio.
install-windows-portable = Descomprime el zip donde quieras y ejecuta `rox.exe`.

download-btn-tarball = Descargar tarball
    .short = Tarball
download-btn-deb = Descargar .deb
    .short = .deb
download-btn-appimage = Descargar AppImage
    .short = AppImage
download-btn-flatpak = Descargar Flatpak
    .short = Flatpak
download-btn-dmg = Descargar DMG
download-btn-portable = Descargar versión portátil
    .short = Portátil
download-btn-installer = Descargar instalador
    .short = Instalador
# Under the cards while ARM64 is picked.
download-arm = Las compilaciones ARM64 para Linux y Windows no se han probado en hardware ARM, así que [cuéntanos qué encuentras](@issues).

download-packages = Gestores de paquetes
    .body = Dos vías para que rox se mantenga al día junto con el resto de tu sistema.

package-aur =
    .scope = AUR, desde el código o precompilado
    .body = Tres paquetes, todos comantenidos por el autor de rox: `rox-player` compila la última versión desde el código, `rox-player-bin` instala esa versión precompilada y `rox-player-git` compila lo último de main. Sirve cualquier ayudante del AUR, o clona el paquete y ejecuta `makepkg -si` tú mismo.
    .link = rox-player en el AUR

package-nix =
    .scope = directo desde el flake
    .body = El repositorio es un flake. El primer comando ejecuta rox sin instalar nada, el segundo lo deja en tu perfil. En NixOS, añade el flake como entrada y trae `packages.default`, o usa el overlay que exporta.
    .link = flake.nix

download-cli = Ejecutarlo desde una terminal
    .body = Pásale a rox archivos o carpetas y los reproduce al momento, reemplazando lo que estuviera cargado. Las carpetas se expanden a los archivos de audio que hay dentro.
    .files = Pásale uno de sus propios archivos y rox lo abre en su lugar: un espacio de trabajo `.roxw`, un objeto de lienzo `.roxo`, un plugin `.roxp` o un renderizador `.roxr`. Hacer doble clic en el archivo o soltarlo en la ventana hace lo mismo. Abrir uno nunca aplica, coloca ni ejecuta nada: un espacio de trabajo se une a los que tienes guardados y pregunta antes de reemplazar el aspecto, un objeto se ofrece al lienzo que está delante, y un plugin o un renderizador aparece apagado en su página de ajustes.
    .flags = `--enqueue` (o `-e`) añade a la cola en vez de reproducir. `--portable` guarda la biblioteca, los ajustes y las cachés en una carpeta `rox-data` junto al ejecutable durante esa ejecución. Para que siga siendo portátil entre arranques, deja un archivo vacío llamado `portable` junto al ejecutable, o activa Modo portátil en Ajustes > Aplicación.

download-build = Compilarlo tú mismo
    .body = Con Nix, `nix develop` y luego `cargo run` te da un entorno de desarrollo con la toolchain de Rust y las bibliotecas que gpui carga en tiempo de ejecución. Sin Nix necesitas Rust estable, cmake y las bibliotecas de sistema de gpui desde tu distribución, más una pasada de los dos scripts vendor. La [sección de desarrollo del README](@readme-dev) tiene la lista completa.

## Espacios de trabajo

workspace-default = Cómo se ve rox recién instalado: superficies translúcidas, tinte de carátula desactivado.
    .alt = El espacio de trabajo Default de rox: una cuadrícula de carátulas junto a una lista con valoraciones por estrellas, una barra de posición con forma de onda ámbar abajo y pestañas de biografía, letras y metadatos.

workspace-foobar = La disposición con la que discute todo este proyecto. Opaca, densa, decoraciones del sistema activadas, barra de menús donde estuvo siempre.
    .alt = El espacio de trabajo Foobar de rox: una disposición clásica de foobar2000 con barra de menús, columnas de filtro de artista y álbum, una tabla de pistas densa con contadores de reproducción y valoraciones, y la carátula abajo a la izquierda.

workspace-catrox = La skin CaTRoX de foobar2000 que conoces y adoras, la que empezó todo.
    .alt = El espacio de trabajo CaTRoX de rox: la skin de foobar2000 recreada, con una representación circular de la carátula como CD, una lista de campos de metadatos a la izquierda y pistas agrupadas por álbum con puntos de valoración.

workspace-llama = WinAmp, tal como lo recuerdas y no tal como era. Tahoma, oscuro, sin marco.
    .alt = El espacio de trabajo Llama de rox: un analizador de espectro punteado al estilo Winamp arriba, controles de transporte verdes y debajo una lista de pistas densa, sin marco de ventana.

workspace-metro = Paneles planos y filas holgadas con el tinte de carátula activado, así la paleta sigue a la carátula que esté sonando.
    .alt = El espacio de trabajo Metro de rox: una cuadrícula de carátulas a todo lo ancho con los títulos debajo, y a la derecha un panel de biografía del artista con foto, etiquetas de género y número de oyentes.

workspace-phosphor = Todo monoespaciado. Consolas, sin carátula en la búsqueda, un terminal que resulta que reproduce música.
    .alt = El espacio de trabajo Phosphor de rox: verde sobre negro en monoespaciada de principio a fin, un árbol de carpetas junto a una tabla de pistas y una forma de onda verde abajo, como un terminal que reproduce música.

workspace-critters = La aplicación entera como una impresión de 1 bit. Un tramado ordenado sobre cada superficie, tonos que se aplastan con los subgraves, y un muro de ruido detrás de los paneles que se mueve con la canción.
    .alt = El espacio de trabajo Critters de rox: la ventana entera renderizada en tramado ordenado en blanco y negro, con un estante curvo de carátulas sobre una barra de posición, una fila de transporte, una tira de forma de onda y una tabla de pistas, todo sobre un campo de ruido en movimiento.

workspace-diffuse = Solo el álbum que suena, sobre un baño suave de su propia carátula. Monocromo a propósito, para que el color lo ponga la imagen, y la biblioteca espera en un cajón del borde derecho. Los botones y el volumen se desvanecen mientras el puntero está quieto.
    .alt = El espacio de trabajo Diffuse de rox: una carátula grande llenando la parte izquierda de la ventana sobre un degradado desenfocado de la misma imagen, con el título, el artista y el álbum al lado sobre una línea de posición fina, una fila de botones de transporte y un deslizador de volumen.

workspace-evergreen = Una página de inicio para tu propia biblioteca: una barra de navegación a la izquierda, filas con lo que has escuchado y lo que acaba de llegar, y a la derecha lo que está sonando. El acento verde toma el color de cada carátula.
    .alt = El espacio de trabajo Evergreen de rox: una barra de navegación verde oscuro con canciones, álbumes, artistas y listas, una página de inicio con un saludo, estadísticas de escucha y filas de carátulas, y a la derecha la carátula de lo que suena sobre la cola.

## Más

more-title = Más sobre rox
    .description = Las páginas que quedan fuera de la navegación principal: la comparación con foobar2000, qué buscar en un reproductor para una biblioteca local, y cómo funciona rox en Linux, macOS y Windows.

more-lede = Las páginas que no pintan nada en la navegación, guardadas en algún sitio localizable en vez de borradas.

more-why = Por qué están aquí
    .p1 = Estas existen para que las encuentren. Quien busque una alternativa a foobar2000 en Linux en { $year }, o esté averiguando qué reproductor sobrevive a una biblioteca de este tamaño, debería aterrizar en algo que le responda y no en una portada escrita para quien ya sabe qué es rox.
    .p2 = Están fuera de la navegación a propósito. La web principal son tres páginas: qué es rox, cómo conseguirlo, cómo se ve. Amontonar el resto en la cabecera haría más difícil encontrar aquello a lo que viniste, y ese es un mal trato para todo el que llegó sabiendo ya lo que buscaba.
    .p3 = Puede que ya sepas todo esto sobre rox y foobar2000. Mucha gente que aterriza aquí no, y para esa gente son estas páginas. Cada una dice dónde pierde rox además de dónde gana, y no repite nada de lo que hay en la [portada](/).

more-pages = Las páginas
more-closer = Si prefieres saltártelo todo, la [página de descarga](/download) está a dos clics de un reproductor funcionando, y el [código](@repo) es la documentación más honesta que hay aquí.

## Las páginas fuera de la navegación, tal como las listan el índice y el sitemap

page-foobar2000-alternative = La alternativa a foobar2000
    .blurb = Qué hizo bien foobar2000, dónde te deja tirado y qué hace rox al respecto. Incluye dónde foobar2000 sigue por delante.

page-catrox = CaTRoX, reconstruido nativo
    .blurb = El tema de foobar2000 con el que empezó esto, quién lo hizo, y qué hizo falta para que ese aspecto funcione sin Windows debajo.

page-nekorox = NekoRoX, y adónde fue a parar
    .blurb = El fork de CaTRoX que mantuve durante una década, por qué se paró, y cuáles de sus paneles existen hoy en rox. Incluye AlphaRoX, el claro.

page-music-visualizer = El visualizador, y la capa que hay debajo
    .blurb = Paneles de espectro y forma de onda, presets de Milkdrop a través de projectM, shaders WGSL, un lienzo que se mueve con la música, renderizadores, y las señales con nombre sacadas del audio que los mueven.

page-cue-sheets = Rips en FLAC y CUE
    .blurb = Una imagen de disco entero y su sheet, indexadas como pistas de verdad que se recorren, se ordenan, se scrobblean y entran una en otra sin huecos.

page-mp3tag-alternative = Una alternativa a Mp3tag para Linux
    .blurb = Edición por lotes, una rejilla por archivo, y una ruta de escritura que copia, verifica y renombra en vez de editar tus archivos en el sitio.

page-musicbee-alternative = Una alternativa a MusicBee
    .blurb = Qué hace MusicBee que rox no hace, qué hace rox que MusicBee no puede, y por qué la respuesta honesta depende de tu sistema operativo.

page-replaygain = ReplayGain, y lo que cuesta
    .blurb = Qué hace ReplayGain en realidad, ganancia de pista frente a ganancia de álbum, medir los archivos que nadie etiquetó, y por qué activarlo significa renunciar al bit a bit.

page-control = Un reproductor sobre el que construir
    .blurb = El socket de control JSON-RPC, los eventos que empuja, el proxy MCP y la emisión a Icecast, y cómo las piezas acaban sumando tu propio front end.

page-plugins = Plugins, y lo que traen
    .blurb = Cómo los plugins traen música de fuera a rox y los renderizadores dibujan imágenes en él: instalar un paquete, el espacio aislado, qué aprueba activar uno, la ventana Complementos, y cómo escribir el tuyo.

page-best-music-player = El mejor reproductor de música para una biblioteca local
    .blurb = Qué separa de verdad a los reproductores cuando tu biblioteca es real, y cómo queda el campo con una colección de 60.000 pistas.

page-linux = rox en Linux
    .blurb = AUR y Nix, Wayland y X11, salida exclusiva por ALSA, teclas multimedia por MPRIS, y benchmarks frente a otros seis reproductores de Linux.

page-windows = rox en Windows
    .blurb = Un instalador o un zip portátil, salida exclusiva por WASAPI, y una lectura honesta de lo que es competir con foobar2000 en su propia casa.

page-macos = rox en macOS
    .blurb = Apple Silicon, firmado y notarizado, menús en la barra del sistema, salida exclusiva por CoreAudio.

page-stream = Música que no está en tu disco
    .blurb = Un servidor Subsonic reflejado en la biblioteca, emisoras de radio con búfer para rebobinar y captura de canciones, scrobbling y la emisión a Icecast.

page-setups = Seis formas de configurarlo
    .blurb = Un puesto de etiquetado, una sala de escucha, un reproductor mini, un equipo de visuales, un reproductor con mando a distancia y una copia portátil, con los paneles, las ventanas y los ajustes que cada uno necesita.

page-benchmarks = Benchmarks
    .blurb = Arranque, memoria, CPU en reposo y primera importación de rox y otros diez reproductores en Linux y Windows, con cada ejecución en un archivo CSV.

page-made = Cómo se hace rox
    .blurb = En qué está escrito rox, cómo se prueba, se mide y se publica, qué envía por la red y quién lo escribe.

## No encontrado

notfound-title = Página no encontrada
    .description = Esa página no existe en rox.music.
notfound-h1 = Nada por aquí
notfound-nav = Volver al camino

## Las tres páginas de plataforma, marco común

platform-breadcrumb = rox en { $platform }
platform-limits = Qué no puede hacer en { $platform }
platform-closer = Apúntalo a tu biblioteca
    .body = Libre y de código abierto bajo la AGPL. Sin cuenta, y nada ejecutándose en segundo plano cuando está cerrado.
platform-more = Más sobre [cómo se ve](/#looks), la [comparación completa con foobar2000](/foobar2000-alternative), o qué está haciendo en realidad la salida exclusiva de arriba, en [ReplayGain y bit a bit](/replaygain).

## Linux

linux = rox - un reproductor de música nativo para Linux
    .description = Un reproductor de música nativo de Linux para bibliotecas locales grandes. En el AUR y como flake de Nix, Wayland y X11, salida exclusiva por ALSA, teclas multimedia por MPRIS, y menos de un segundo hasta la ventana con 60.000 pistas.
    .image-alt = El logo de rox sobre la frase en inglés: a music player for Linux that was built for Linux. Debajo, el reproductor rox con el espacio de trabajo Phosphor, texto verde monoespaciado con una lista de pistas sobre una barra de posición y una forma de onda
    .h1 = Un reproductor de música para Linux hecho para Linux
    .lede = No es un port, ni un envoltorio de Electron, ni foobar2000 bajo Wine. Un binario nativo que trata Linux como objetivo de primera y no como el tercero.
    .aside = Salida exclusiva que informa de a qué accedió la tarjeta de sonido en vez de lo que le pediste, y un aspecto que puedes construir aquí y pasarle a alguien con Windows. Si eso es lo que echabas de menos en Linux, pues aquí está.
    .siblings = El mismo reproductor en [Windows](/windows) y [macOS](/macos).

linux-why = El problema para el que se escribió
linux-why-1 = Los buenos reproductores de Linux renuncian a algo cada uno. El etiquetado de Tauon es superficial. Strawberry no es componible. A Quod Libet no hay quien le ponga un tema. El conjunto que hace paneles, etiquetado profundo y una historia de temas al mismo tiempo lleva veinte años atrapado en Windows.
linux-why-2 = Pasar ese conjunto por Wine funciona hasta que deja de funcionar. Una skin como CaTRoX se sostiene con apaños apilados y, en algunos sitios, con Internet Explorer renderizando dentro de los paneles. A través de una capa de traducción se hace evidente cuánto de aquello es suerte, y cada actualización del sistema es una oportunidad de comprobarlo.
linux-why-3 = rox es esa forma escrita de forma nativa: unos cincuenta tipos de panel que colocas tú, edición de etiquetas en la que puedes confiar con una colección de verdad, y temas que viajan como un solo archivo.

linux-install = Instalarlo
linux-install-1 = En Arch, el AUR tiene `rox-player`, que compila la última versión desde el código, `rox-player-bin`, que la instala precompilada, y `rox-player-git`, que compila lo último de main. El autor comantiene los tres. Sirve cualquier ayudante, o clona y ejecuta `makepkg -si` tú mismo.
linux-install-2 = El repositorio también es un flake, así que Nix y NixOS lo tienen sin pasar por un paquete. El primer comando ejecuta rox sin instalar nada, el segundo lo deja en tu perfil.
linux-install-3 = En cualquier otro sitio, descomprime el tarball y ejecuta `./rox`. Un binario, sin instalador, y nada que se quede atrás cuando lo borres.

linux-display = Wayland y X11
linux-display-1 = Los dos, de forma nativa, a través de gpui. Las decoraciones de ventana son un ajuste por espacio de trabajo y no una decisión de compilación, así que puedes usar decoraciones del servidor en una disposición y otra sin bordes en la siguiente sin reiniciar en una compilación distinta.

linux-alsa = Salida exclusiva a través de ALSA
linux-alsa-1 = El modo exclusivo abre la tarjeta de sonido directamente como `hw:CARD=x,DEV=n`. Ese es el único nombre de ALSA sin dmix, sin plug y sin ningún servidor de sonido por el camino. Por eso es también la única vía que rechaza una frecuencia que no puede dar, en lugar de remuestrear a otra cosa sin avisar.
linux-alsa-2 = El trato es el honesto: mientras rox tiene la tarjeta en modo exclusivo, la tiene. Nada más del sistema suena por ese dispositivo hasta que pares. rox te dice a qué accedió el hardware en realidad y no lo que pediste, así que un desajuste aparece como un número en vez de como una sospecha.
linux-alsa-3 = El modo compartido es el predeterminado y se comporta como cualquier otra aplicación de tu escritorio.

linux-desktop = Integración con el escritorio
linux-desktop-1 = Las teclas multimedia y el "sonando ahora" llegan por un servicio MPRIS de verdad, así que playerctl, los widgets multimedia de GNOME y KDE, y cualquier otra cosa que hable `org.mpris.MediaPlayer2` lo ven sin configurar nada.
linux-desktop-2 = El icono de la bandeja entra en el bus por StatusNotifierItem, que es lo que hace seguro el salir a la bandeja: si no hay ningún host SNI escuchando, cerrar la última ventana cierra el programa en vez de dejar colgado un proceso sin interfaz al que no puedes volver.

linux-benchmarks = Medido frente a reproductores de Linux
linux-benchmarks-1 = Seis de los reproductores de los [benchmarks](/benchmarks) son software de Linux: Elisa, fooyin, Quod Libet, Strawberry, Museeks y Tauon. Todos corrieron en una máquina con las mismas dos bibliotecas. Con 60.000 pistas en un disco duro, rox es el primero en abrir una ventana, el primero en terminar de cargar y el que menos memoria usa.

linux-limit-arch = Solo x86_64. No hay compilación de Linux para aarch64, así que las placas ARM y Asahi necesitan compilar desde el código.
linux-limit-arm = Las compilaciones ARM64 no se han probado en hardware ARM.
linux-limit-plugins = Los [plugins](/plugins) añaden fuentes de música, letras, búsqueda de etiquetas, información de artistas y acciones de menú, y los renderizadores dibujan imágenes en un panel, en un lienzo o detrás de la ventana. En Linux los dos se ejecutan en un espacio aislado que los limita a lo que dice su tarjeta. Ninguno puede procesar audio ni añadir un tipo nuevo de panel, así que nada de esto sustituye a un componente de foobar2000 que haga cualquiera de las dos cosas.

## Windows

windows = rox - un reproductor de música para Windows, instalado o portátil
    .description = Un reproductor de música nativo de Windows para bibliotecas locales grandes. Un instalador o un zip portátil, salida exclusiva por WASAPI, edición profunda de etiquetas, y paneles que compones tú.
    .image-alt = El logo de rox sobre la frase en inglés: a music player for Windows, from someone who left Windows. Debajo, el reproductor rox con el espacio de trabajo Llama, con un analizador de espectro al estilo Winamp sobre una lista de pistas verde
    .h1 = Un reproductor de música para Windows, de alguien que dejó Windows
    .lede = Windows es la casa de foobar2000 y ahí es muy bueno. Esta página es honesta sobre eso, y sobre los motivos concretos por los que aun así podrías querer rox.
    .aside = Lo que montes aquí es un archivo, y se abre igual en la máquina con Linux o Mac que tienes al lado. Si alguna vez una configuración a la que le dedicaste un fin de semana se te quedó atrapada en un sistema operativo, esa es la parte que merece una tarde.
    .siblings = El mismo reproductor en [Linux](/linux) y [macOS](/macos).

windows-awkward = Empecemos por la parte incómoda
windows-awkward-1 = Si usas Windows, tienes foobar2000 configurado a tu gusto y lleva años estable, rox no es una mejora. foobar2000 tiene dos décadas de componentes, una huella menor y ninguna sorpresa pendiente. Fingir lo contrario en una página como esta sería una forma fácil de hacerte perder la tarde.
windows-awkward-2 = Los motivos para mirar de todas formas son estrechos y reales. Quieres el mismo reproductor y la misma disposición en la máquina con Linux o Mac que también usas. Quieres que el código se pueda leer y que la licencia sea la AGPL en vez de freeware cerrado. O quieres una historia de temas donde un aspecto entero es un archivo que le puedes mandar a alguien, en lugar de una carpeta de componentes, configuraciones y scripts que solo se vuelve a montar en tu máquina.

windows-install = Instalarlo
windows-install-1 = Ejecuta el instalador y rox aparece en tu menú Inicio, donde cada versión nueva se actualiza en el sitio. O descomprime la versión portátil donde quieras y ejecuta `rox.exe`, sin ninguna entrada de desinstalación. En los dos casos no hay servicio, y nada sigue ejecutándose en segundo plano una vez cerrado.
windows-install-2 = El modo portátil guarda la biblioteca, los ajustes y las cachés en una carpeta `rox-data` junto al ejecutable, así que todo cabe en una memoria USB. Pasa `--portable` para una ejecución, o deja un archivo vacío llamado `portable` junto al ejecutable para que sea permanente.
windows-install-3 = El instalador está firmado, y también `rox.exe` y `rox-mcp.exe`, tanto en el instalador como en la versión portátil.

windows-wasapi = Salida exclusiva a través de WASAPI
windows-wasapi-1 = El modo exclusivo toma el endpoint en WASAPI exclusivo, lo que pone la frecuencia y la profundidad de bits del propio archivo delante del conversor sin nada en medio. rox informa de lo que aceptó el dispositivo en realidad, así que si el hardware rechazó tus 192 kHz sin decir nada te enteras por una lectura y no por una discusión de foro.
windows-wasapi-2 = Mientras tiene el endpoint, nada más de la máquina suena por ese dispositivo. Eso es lo que significa exclusivo y es la razón de que no sea el modo predeterminado.

windows-integration = El resto de la integración con Windows
windows-integration-1 = Las teclas multimedia y el aviso de "sonando ahora" llegan por SMTC, la misma superficie del sistema que usan las aplicaciones integradas, así que el panel de las teclas de volumen muestra la pista y los botones de transporte funcionan.
windows-integration-2 = Hay un icono de bandeja con salida a la bandeja, así que cerrar la última ventana deja la música sonando en vez de terminarla, y el icono es la forma de volver. Un espacio de trabajo también puede quitar el marco de la ventana, o mantener el marco y quitar solo el borde de redimensión, lo que deja intactas la sombra, los diseños de anclaje y Win+flecha y renuncia únicamente al arrastre del borde.

windows-renderers = Renderizadores, a la manera de Spout
windows-renderers-1 = En Windows, Spout es la forma en que el software de VJ pasa fotogramas en directo de un programa a otro, y los renderizadores de rox toman esa idea: un programa dibuja y rox muestra. Un renderizador dibuja un panel Renderizador, un destino en un [lienzo](/music-visualizer) o el fondo de la ventana, alimentado con las señales de la música, así que una imagen que los shaders de rox no pueden hacer, como una escena 3D, puede venir de un programa hecho para eso. Los fotogramas viajan por un canal propio de rox, un bloque de memoria compartida que le presta al renderizador, y rox también puede prestarle una textura de Direct3D 11 para dibujar en ella. Un renderizador se ejecuta en un AppContainer propio, y la tarjeta con la que lo activas lista lo que pide. rox también habla Spout por sí mismo. Un panel como la letra, la portada o el espectro puede salir como un emisor de Spout con fondo transparente para que OBS o Resolume lo recojan, y un panel Renderizador, un destino en un lienzo o el fondo pueden mostrar cualquier emisor de Spout del mismo ordenador. [Cómo funcionan los renderizadores](/plugins#renderers).

windows-limit-arch = Solo x86_64. No hay compilación de Windows para ARM64.
windows-limit-arm = Las compilaciones ARM64 no se han probado en hardware ARM.
windows-limit-plugins = Los [plugins](/plugins) añaden fuentes de música, letras, búsqueda de etiquetas, información de artistas y acciones de menú, y los renderizadores dibujan imágenes en un panel, en un lienzo o detrás de la ventana. Ninguno puede procesar audio ni añadir un tipo nuevo de panel, así que un componente de foobar2000 que haga cualquiera de las dos cosas no tiene equivalente aquí. Los dos se ejecutan en un espacio aislado, un AppContainer propio, que no puede impedir que lean el registro o cualquier cosa en una unidad FAT o exFAT. La tarjeta nombra las dos cosas. Si la carpeta de datos de rox está en una unidad FAT, exFAT o de red, rox no puede aislar nada, y la tarjeta dice que el plugin o el renderizador se ejecuta con tus permisos.

## macOS

macos = rox - un reproductor de música nativo para macOS
    .description = Un reproductor de música nativo de macOS para bibliotecas locales grandes. Apple Silicon, firmado y notarizado, menús en la barra del sistema, salida exclusiva por CoreAudio, y edición profunda de etiquetas.
    .image-alt = El logo de rox sobre la frase en inglés: a native music player for macOS. Debajo, el reproductor rox con el espacio de trabajo Evergreen, con una página de inicio llena de carátulas y a la derecha la carátula de la pista que suena
    .h1 = Un reproductor de música nativo para macOS
    .lede = foobar2000 ya tiene una compilación de Mac de verdad. Lo que no tiene en el Mac es el motivo por el que la gente lo configuraba en Windows.
    .aside = Menús donde macOS los pone, unos cincuenta tipos de panel para colocarlos como quieras, y { workspace-count } aspectos completos a un clic en la ventana de bienvenida. Si configurar el reproductor es la parte que de verdad disfrutas, eso es lo que hay aquí.
    .siblings = El mismo reproductor en [Linux](/linux) y [Windows](/windows).

macos-gap = En el Mac, el hueco es otro
macos-gap-1 = foobar2000 v2 trae una versión oficial de macOS, y esta página no va a fingir que no. El problema es que el ecosistema de componentes y skins, lo que hacía que una instalación de Windows valiera un fin de semana de configuración, está del lado de Windows. En un Mac tienes el reproductor sin el ecosistema que justificaba elegirlo.
macos-gap-2 = rox devuelve la composición y los temas: unos cincuenta tipos de panel colocados como quieras, duplicados con sus propias configuraciones, sacados a ventanas de verdad, y un aspecto entero guardado como un solo archivo que se comparte. Uno de los { workspace-count } espacios de trabajo incluidos es una recreación de CaTRoX, que es una declaración justa de a qué apunta.

macos-install = Instalarlo
macos-install-1 = Abre el DMG y arrastra rox a Aplicaciones. Las publicaciones van firmadas con un Apple Developer ID y notarizadas, así que Gatekeeper lo deja abrir sin el baile del clic derecho ni un viaje al panel de seguridad.

macos-native = Se comporta como una aplicación de Mac
macos-native-1 = Los menús viven en la barra de menús del sistema, donde macOS espera encontrarlos, no en una barra dibujada dentro de la ventana. El botón verde hace pantalla completa nativa, y con Option te da zoom.
macos-native-2 = Cerrar la última ventana deja rox en el dock en vez de salir, que es la convención de la plataforma y la mitad macOS del comportamiento de salir a la bandeja.

macos-coreaudio = Salida exclusiva a través de CoreAudio
macos-coreaudio-1 = El modo exclusivo maneja el dispositivo por CoreAudio a la frecuencia del propio archivo, e informa de a qué accedió el hardware en vez de lo que se pidió. Útil sobre todo si tienes un DAC que merezca la molestia, y desactivado por defecto porque quitarle un dispositivo al resto del sistema debería ser una decisión que tomas a propósito.

macos-renderers = Renderizadores, a la manera de Syphon
macos-renderers-1 = Syphon le dio al software de VJ en Mac una forma de pasar fotogramas en directo de un programa a otro, y los renderizadores traen ese reparto a rox. Un renderizador es un programa aparte que dibuja un panel Renderizador, un destino en un [lienzo](/music-visualizer) o el fondo detrás de todos los paneles, con las señales de la música como entrada. Sus fotogramas llegan a rox por memoria compartida que rox le presta, un canal propio de rox. Se ejecuta bajo un perfil de Seatbelt que deja fuera de su alcance tus archivos, el portapapeles y tus otras apps, y su tarjeta lista lo que pide. rox también habla Syphon por sí mismo. Un panel como la letra, la portada o el espectro puede salir como un servidor de Syphon con fondo transparente para que OBS o Resolume lo recojan, y un panel Renderizador, un destino en un lienzo o el fondo pueden mostrar cualquier servidor de Syphon del mismo Mac. [Cómo funcionan los renderizadores](/plugins#renderers).

macos-limit-silicon = Solo Apple Silicon. No hay compilación para Intel, así que un Mac con Intel necesita compilar desde el código.
macos-limit-xcode = Compilar desde el código necesita Xcode, con nix o sin él: gpui compila shaders de Metal al compilar y nix no puede distribuir la toolchain de Metal de Apple.
macos-limit-plugins = Los [plugins](/plugins) añaden fuentes de música, letras, búsqueda de etiquetas, información de artistas y acciones de menú, y los renderizadores dibujan imágenes en un panel, en un lienzo o detrás de la ventana. Ninguno puede procesar audio ni añadir un tipo nuevo de panel, así que un componente de foobar2000 que haga cualquiera de las dos cosas no tiene equivalente aquí. Los dos se ejecutan en un espacio aislado, un perfil de Seatbelt que los limita a lo que lista su tarjeta, igual que en Linux.

## El mejor reproductor de música para una biblioteca local

best-breadcrumb = Mejor reproductor de música
best-title = El mejor reproductor de música para una biblioteca local en { $year }
    .description = Las aplicaciones de streaming y los reproductores de biblioteca se juzgan por cosas distintas. Cinco criterios que de verdad separan a los reproductores de escritorio cuando tu colección es real, medidos con 60.000 pistas.

best-lede = No la mejor aplicación de música. Esas son clientes de streaming y se juzgan por catálogo y precio. Esto va de la pregunta más pequeña: qué reproductor de escritorio aguanta cuando la música ya está en tu disco y hay mucha.

disclosure = Transparencia
best-disclosure = rox es uno de los reproductores de esta comparación y esta es su propia web, así que lee primero los criterios y después los números. Los cinco se sostienen acabes descargando algo o no.

best-criteria = Cinco cosas que de verdad los separan

best-criterion-size = Tiene que sobrevivir al tamaño de tu biblioteca
    .body = A casi todos los reproductores se les hace la demo con unos cientos de álbumes. Los fallos interesantes empiezan en las decenas de miles, donde escanear se lleva una tarde, el desplazamiento se atasca y la memoria sube hasta que algo cede. Este es el único criterio que no puedes evaluar desde una captura, y es el que decide si dentro de un año sigues usando la cosa.

best-criterion-read = Tiene que leer tus etiquetas como es debido
    .body = Un vistazo a la cabecera te da un nombre de pista y una duración equivocada. Leer a fondo significa etiquetas completas, duraciones reales, y el códec, la frecuencia de muestreo y la profundidad de bits propios de cada archivo. También significa que los archivos con etiquetas rotas se indexan en vez de desaparecer en silencio, porque una biblioteca que pierde 300 archivos sin decir nada es peor que una que lo admite.

best-criterion-write = Tiene que dejarte escribir las etiquetas de vuelta
    .body = Una colección cuidada es una colección que se edita. Edición por lotes, escrituras atómicas para que un cuelgue no trunque un archivo, y valoraciones guardadas en los propios archivos en vez de en una base de datos que no te puedes llevar.

best-criterion-layout = La disposición tiene que ser tuya
    .body = Las preferencias aquí son genuinamente personales, y ese es el argumento a favor de la composición frente a un buen valor predeterminado. Paneles que colocas, duplicas con sus propias configuraciones y sacas a ventanas de verdad le ganan a cualquier disposición única que haya elegido otra persona.

best-criterion-yours = Tiene que ser tuyo y seguir siéndolo
    .body = Las bibliotecas locales son a lo que vuelve la gente cuando un servicio quita un álbum o cambia sus condiciones. Un reproductor que responda a eso con una cuenta, telemetría o una suscripción no ha entendido de qué va lo que está reproduciendo.

best-measured = Cómo queda el primero al medirlo
    .body = Once reproductores entre Linux y Windows, dos bibliotecas, una máquina, un montaje. El arranque y el coste en reposo son la parte que notas todos los días.

best-shortlist = La lista corta honesta
    .p1 = Si usas Windows y ya tienes [foobar2000](/foobar2000-alternative), tienes la respuesta y la tienes desde hace veinte años. Nada de esta página le gana a un foobar2000 que funciona en su propia plataforma.
    .p2 = Si quieres algo con un ecosistema grande de plugins y un largo historial en Linux, Quod Libet y Strawberry son respuestas de verdad. A los dos les cuesta cargar una biblioteca de este tamaño más de lo agradables que resultan luego. Si el criterio del etiquetado es el que de verdad te importa, eso está escrito aparte como [alternativa a Mp3tag](/mp3tag-alternative), y el lado de la sonoridad del primer criterio está cubierto en [ReplayGain](/replaygain).
    .p3 = rox es la respuesta si quieres la forma de foobar2000 de manera nativa en Linux o macOS: paneles que compones tú, etiquetado a fondo, temas como archivos únicos que se pueden compartir, y un reproductor que abre una ventana en menos de un segundo con una biblioteca de este tamaño. Es nuevo, y sus [plugins](/plugins) se quedan en fuentes, letras, búsqueda de etiquetas e información de artistas, con renderizadores para lo visual y nada para DSP. Las dos cosas son costes reales.
    .aside = Los cinco criterios de arriba son el suelo, no el techo. Las valoraciones van en los propios archivos a través de FMPS y POPM y no en una base de datos que no te puedes llevar, y los géneros de valores múltiples se unifican como una opinión de la biblioteca en vez de como una reescritura de tus etiquetas. Si eso es lo que llevas tiempo queriendo de una biblioteca, este es el que hay que apuntar a tu disco.

best-closer = Mídelo con tu propia colección
    .body = El benchmark que importa es el que está en tu disco. Libre y de código abierto, sin cuenta, y funciona desde una carpeta si prefieres no instalar nada.

## MusicBee

musicbee-breadcrumb = Alternativa a MusicBee
musicbee-title = Una alternativa a MusicBee para Linux y macOS en { $year }
    .description = MusicBee es solo para Windows. rox es un reproductor nativo para bibliotecas locales grandes en Linux, macOS y Windows, con etiquetado profundo y una disposición que compones tú. Incluye lo que MusicBee sigue haciendo mejor.
    .image-alt = El logo de rox sobre la frase en inglés: a MusicBee alternative that isn't Windows-only. Debajo, el reproductor rox con el espacio de trabajo Metro, con una cuadrícula de carátulas y a la derecha la carátula del álbum que suena

musicbee-h1 = Una alternativa a MusicBee que no es solo para Windows
    .lede = El problema de MusicBee, desde una máquina con Linux o Mac, es que es excelente y no está ahí. Esta página va de qué se traslada de verdad y qué no.

musicbee-good = En qué es bueno MusicBee
    .p1 = Amplitud. Gestiona bien una biblioteca grande, se apaña con las listas automáticas y la automatización de la cola, sincroniza con dispositivos portátiles, hace podcasts y radio por internet, convierte formatos, y se puede vestir con algo que dé gusto mirar. Es gratis, está pulido, y para mucha gente es el último reproductor de música que necesitó instalar.
    .p2 = También se ejecuta en Windows y en ningún otro sitio. Con Wine consigues una versión de él, con la advertencia de siempre: funciona hasta que una actualización decide lo contrario.

musicbee-gaps = Lo que rox no hace
    .body = Lo pongo primero, porque es la parte que decide la cuestión para mucha gente y enterrarlo te haría perder el tiempo.
    .close = Cuatro cosas reales, y la lista no está inflada para parecer honesta. Si dos de ellas forman parte de cómo usas un reproductor, para aquí.

musicbee-gap-sync = **Sin sincronización con dispositivos.** Si mueves música a un teléfono o a un DAP desde tu reproductor, rox no tiene ninguna respuesta.
musicbee-gap-radio = **Sin podcasts.** Las emisoras de radio suenan y se pueden guardar sobre la marcha, pero rox no se suscribe a un feed de podcast.
musicbee-gap-plugins = **Los plugins no cambian el reproductor.** Un [plugin](/plugins) añade una fuente para explorar y reproducir, o letras, búsqueda de etiquetas e información de artistas para toda la biblioteca, y un renderizador dibuja imágenes. Un complemento que cambiara cómo funciona el propio reproductor tiene que existir ya en rox.
musicbee-gap-ffmpeg = **La conversión necesita ffmpeg.** rox convierte entre formatos, pero maneja un ffmpeg que instalaste tú en vez de llevar un codificador propio, y no recodifica de camino a un dispositivo porque no hay sincronización para la que recodificar.

musicbee-transfers = Qué se traslada, y qué es mejor
    .p1 = La biblioteca aguanta al tamaño que suelen tener los usuarios de MusicBee. Un escáner paralelo saca de cada archivo las etiquetas completas, la duración real y su códec, frecuencia de muestreo y profundidad de bits, en lugar de quedarse en la cabecera. Los archivos con etiquetas ilegibles se indexan por nombre de archivo y no desaparecen sin más. La edición de etiquetas es un editor de verdad: edición por lotes, una rejilla por archivo, y una [ruta de escritura que copia y verifica](/mp3tag-alternative) en lugar de modificar los originales en el sitio.
    .p2 = La interfaz es la diferencia mayor. MusicBee te da una buena disposición y algo de personalización; rox te da unos cincuenta tipos de panel que colocas tú, duplicas con sus propias configuraciones y sacas a ventanas del sistema de verdad. Un aspecto entero es un archivo con la disposición, la paleta y la apariencia. Así que la organización con la que te quedes se la puedes pasar a otra persona, o llevártela a tu otra máquina, en lugar de dejarla viviendo dentro de una instalación.
    .p3 = Las listas automáticas se trasladan. Una lista inteligente en rox es una consulta guardada escrita en la misma sintaxis que usa el campo de búsqueda, con un orden y un tope opcionales, y se vuelve a ejecutar cada vez que el panel se refresca en lugar de guardar una foto vieja. El editor admite la consulta como texto o como filas de reglas y te muestra qué recoge sobre la marcha, así que te enteras de que escribiste mal la regla antes de guardarla con un nombre.
    .p4 = La automatización de la cola también está aquí: rox rellena la cola cuando se queda seca, a partir de tu orden de navegación, de las pistas a las que nunca llegas, o de a qué suena la pista actual. Esto último sale de analizar tus archivos en tu propia máquina, así que funciona con una biblioteca de la que nada en internet ha oído hablar.

musicbee-size = La cuestión del tamaño
    .body = MusicBee está en la tabla de Windows, ejecutado en la misma máquina y con las mismas dos bibliotecas que todos los demás reproductores de aquí. Cambia entre 10.000 y 60.000 pistas para ver lo que cuesta el tamaño de tu biblioteca en cada uno.

musicbee-split = A quién le sirve esto y a quién no
    .p1 = ¿Te quedas en Windows con una configuración de MusicBee que sincroniza tu teléfono y le mete podcasts? Nada de aquí sustituye eso, y cambiar te costaría dos funciones de las que rox no tiene versión.
    .p2 = ¿Te mudas a Linux o a un Mac, o ya estás ahí mirando el hueco que dejó MusicBee? Esa es la razón entera de que esto exista, y el trato es concreto: renuncias a la sincronización y a los podcasts, y consigues un reproductor nativo con etiquetado más profundo, una disposición que montas tú, y una biblioteca que sigue ágil con sesenta mil pistas.
    .aside = Sacar un panel a su propia ventana del sistema, o pasarle a alguien tu disposición entera como un solo archivo, no son filas de una comparación de funciones porque no hay nada al otro lado con lo que compararlas. Si eso es lo que llevas buscando, está en rox.

musicbee-closer = Ponlo a prueba con tu propia biblioteca
    .body = Libre y de código abierto bajo la AGPL, sin cuenta, y funciona desde una carpeta si prefieres no instalar nada. También hay una [comparación con foobar2000](/foobar2000-alternative), por si esa es la configuración que estás dejando de verdad.

## CaTRoX

catrox-title = CaTRoX, reconstruido como reproductor nativo
    .description = El tema CaTRoX de foobar2000, quién lo construyó, y qué hizo falta para que ese aspecto funcione de forma nativa en Linux y macOS sin Windows ni Wine debajo.
    .image-alt = El logo de rox sobre la frase en inglés: CaTRoX, without Windows underneath it. Debajo, el reproductor rox con el espacio de trabajo CaTRoX, con una carátula en forma de disco junto a una lista de pistas agrupada por álbum

catrox-h1 = CaTRoX, sin Windows debajo
    .lede = rox trae un espacio de trabajo CaTRoX de serie. Esta es la página sobre por qué, y sobre la gente cuyo trabajo lo sostiene.

catrox-credit = El crédito donde corresponde
    .body = CaTRoX es un tema de foobar2000. El diseño y la paleta originales son de eXtremeHunter1972, y la edición que casi todo el mundo ha usado de verdad es [CaTRoX_QWR](https://theqwertiest.github.io/CaTRoX_QWR/), reconstruida y mantenida por TheQwertiest. rox no está afiliado a ninguno de los dos, y nada de aquí es su código. El espacio de trabajo de abajo es una recreación de un aspecto que hicieron ellos.

catrox-was = Qué era CaTRoX
    .p1 = Una disposición densa, oscura y con la información por delante para foobar2000: la carátula representada como un CD, una lista de campos de metadatos a un lado, pistas agrupadas por álbum con puntos de valoración, y una barra de menús exactamente donde va una barra de menús. Es a lo que se refiere la gente cuando dice que foobar2000 puede verse bien, y es casi toda la razón de que alguien aguantara configurar foobar2000 en primer lugar.
    .p2 = Nunca fue una skin en el sentido en que suele decirlo un reproductor de música. CaTRoX es un montón de componentes, scripts de panel y configuración, ensamblados. Eso es lo que lo hacía potente, y también lo que lo hace difícil de mover, difícil de compartir y fácil de romper.

catrox-nekorox = Dónde entró NekoRoX
    .p1 = El autor de rox mantuvo un fork durante años. [NekoRoX](/nekorox) era CaTRoX con una pila de paneles, plugins y módulos de comodidad encima: navegación por árbol y filtros, modos de reproductor mini y micro, un panel de letras sincronizadas, un cover flow, presencia en Discord, herramientas de Last.fm. Ahora tiene una nota arriba del README que dice que ya no se mantiene, y que apunta aquí.
    .p2 = El motivo de esa nota es el contenido honesto de esta página. Mudarse a Linux a tiempo completo significaba pasar el ensamblaje entero por Wine, y una pila sostenida con apaños apilados, en algunos sitios renderizando Internet Explorer dentro de los paneles, no le hace ninguna gracia una capa de traducción. Funcionaba. También daba la sensación de estar a una actualización de pararse para siempre, con una década de configuración dentro.

catrox-recreation = La recreación
    .body = El espacio de trabajo CaTRoX de rox es esa disposición reconstruida con paneles nativos: la carátula circular, la lista de campos de metadatos, la lista de pistas agrupada por álbum con sus puntos de valoración, la barra de menús. Es un aspecto, reproducido, no un port de nada. Nada del código de CaTRoX existe en rox y nada podría, porque rox es Rust sobre [gpui](@gpui) y CaTRoX son scripts de panel ejecutándose dentro de foobar2000. La discusión más amplia con foobar2000, incluidas las filas donde sigue por delante, está en [su propia página](/foobar2000-alternative).
    .after = Lo que cambió es lo que cuesta tenerlo. En rox un aspecto entero es un solo archivo con la disposición, la paleta y la apariencia juntas, así que el espacio de trabajo CaTRoX está a un clic en la ventana de bienvenida, y lo que construyas a partir de él es un archivo que le puedes pasar a alguien. Sin lista de componentes, sin orden de instalación, sin una configuración que solo se vuelve a montar en la máquina donde se hizo.

catrox-shot-alt = El espacio de trabajo CaTRoX de rox: una representación circular de la carátula como CD, una lista de campos de metadatos a la izquierda con título, artista, álbum, códec y tasa de bits, y pistas agrupadas por álbum con puntos de valoración a la derecha.

catrox-limits = Lo que no recuperas
    .aside = Lo que consigues a cambio es una disposición que se abre en Linux y macOS sin Wine por ninguna parte, sobrevive a una actualización del sistema, y viaja como un solo archivo. Después de una década manteniendo el original, ese trato es la razón entera de que rox exista.

catrox-limit-panels = No todos los paneles de CaTRoX tienen equivalente. rox tiene unos cincuenta tipos de panel propios y no son los mismos cincuenta.
catrox-limit-youtube = Sin reproducción de YouTube. CaTRoX y NekoRoX la tenían por componentes; rox reproduce lo que hay en tu disco.
catrox-limit-plugins = Los plugins añaden fuentes, letras, búsqueda de etiquetas e información de artistas, y los renderizadores dibujan imágenes, pero ninguno puede procesar audio ni añadir un tipo nuevo de panel. Lo que habrías resuelto con ese tipo de componente de foobar2000 tiene que existir ya en rox o no existir en absoluto.
catrox-limit-fidelity = Es una recreación hecha desde fuera. Los detalles difieren, y una coincidencia exacta al píxel nunca fue el objetivo.

# $others es la cuenta de espacios de trabajo incluidos menos este.
catrox-closer = Pruébalo
    .body = El espacio de trabajo CaTRoX viene de serie, a un clic en la ventana de bienvenida. Y con él otros { $others }, entre ellos una [disposición Foobar y otra con forma de WinAmp](/#looks).

## Cue sheets

cue-breadcrumb = Cue sheets
cue-title = Reproducir rips en FLAC y CUE, una pista a la vez
    .description = Una imagen de disco entero junto a un cue sheet, indexada como pistas de verdad: cada tramo se recorre, se ordena, se scrobblea y entra sin huecos en el siguiente, y tus listas nunca se enteran de que tres filas comparten un archivo.

cue-h1 = Cue sheets, y rips que se comportan como álbumes
    .lede = Si copiaste CD antes de que partirlos fuera lo normal, un buen trozo de tu biblioteca es un FLAC por disco con un archivo de texto al lado. Casi todos los reproductores o ignoran el sheet o tratan lo que describe como material de segunda. Esto es lo que hace rox con ello.

cue-what = Qué es en realidad un rip con cue
    .p1 = Un archivo de audio con un disco entero dentro, y un sheet `.cue` que lista dónde empieza cada pista. Es la forma exacta de conservar un CD, porque los huecos entre pistas son parte del disco y partirlo los tira. También es el formato que rompe la suposición sobre la que se construye cualquier biblioteca de música: que un archivo es una pista.
    .p2 = Los reproductores lo resuelven de una de tres formas. Ignorar el sheet y mostrar una pista de setenta minutos. Mostrar las pistas del sheet pero mantenerlas aparte de la biblioteca real, de modo que la búsqueda, el orden y las listas se comporten distinto con ellas. O hacer real la ruptura y absorberla de una vez.

cue-rows = Filas de verdad, no fragmentos
    .p1 = rox indexa cada tramo del sheet como una fila normal de la biblioteca, identificada por su archivo más su número de pista. Todo lo que viene después la lee como una pista, porque para todo lo que viene después lo es. Las listas la congelan, las escuchas se le enganchan, la búsqueda la encuentra y las columnas de orden la ordenan. Ninguna sabe que once filas apuntan al mismo FLAC.
    .p2 = La alternativa que elige la mayoría de implementaciones es una ruta sintética, `album.flac#3`, que mantiene la base de datos ordenada y traslada el problema a cada trozo de código que abra esa ruta más tarde. Un recorte que se olvide ahí es un fallo silencioso que lee bytes de etiqueta de la nada. Una biblioteca sin cue sheets no paga nada por todo esto: los tramos viven en una tabla aparte, y nada de las rutas calientes los lee.

cue-playing = Reproducir un tramo como un archivo
    .p1 = El motor toma un tramo como el mundo entero de esa pista: un posicionamiento exacto hasta su inicio, un recorte con precisión de muestra en los dos extremos, y un límite final que sigue el mismo camino que un final de archivo real. La reproducción sin huecos, el fundido encadenado, el parar tras la actual y la repetición funcionan todos sin saber que existen los tramos.
    .p2 = El recorte de cabeza es el detalle que importa. Un posicionamiento exacto aterriza en un límite de paquete y no en la muestra exacta, así que sin descartar los fotogramas entre el aterrizaje y el inicio del tramo, cada pista empieza con la cola de la anterior. Ese es el sonido de una implementación de cue que nadie terminó.
    .p3 = Las pistas consecutivas de un rip comparten grupo de álbum, que es lo que evita que el fundido encadenado se coma los empalmes sin huecos del propio disco. Un rip suena como el disco del que se sacó.

cue-scanning = Escanear, y cambiar de idea
    .p1 = El sheet reclama su imagen. Mientras un cue lista un archivo, ese archivo no tiene fila propia, así que no acabas con once pistas más un duplicado de setenta minutos. La frescura se calcula con el que se modificó más tarde de los dos, así que editar el sheet o el audio vuelve a cortar el rip en el siguiente escaneo. Borra el sheet y la imagen se pliega de vuelta a una fila normal.
    .p2 = Los metadatos prefieren el sheet y recurren a las etiquetas de la propia imagen. Los sheets escritos antes de que la disciplina UTF-8 fuera una cosa reciben un respaldo en cp1252, porque los rips antiguos son exactamente la población para la que existe esta función.

cue-ratings = Valoraciones que no marcan el disco entero
    .p1 = rox normalmente escribe las valoraciones en los propios archivos, que es lo correcto cuando un archivo es una pista. En un rip con cue no lo es: la imagen pertenece a las once pistas, así que una escritura por pista marcaría a todas con las mismas estrellas.
    .p2 = El escritor rechaza la mitad de archivo para estas filas y la base de datos guarda el valor. Las ediciones de etiquetas, en cambio, van a la propia hoja: título, artista y compositor en las líneas de la pista, los campos del álbum para toda la hoja. Consigues valoraciones por pista en un rip, y tu imagen sale de ahí idéntica byte a byte.

cue-outstanding = Fuera, por ahora
    .body = Los picos de la forma de onda y el análisis acústico siguen leyendo la imagen entera en vez del tramo. Las letras son por archivo, así que un rip comparte una sola. La medición de ReplayGain por tramo y los bloques CUESHEET incrustados en FLAC siguen sin resolver. Cada uno es aditivo sobre cómo se identifican los tramos, y ninguno lo cambia.

cue-later = Las partes que solo notarías más adelante
    .aside = La medida de esto no es si un rip suena. Es si, un mes después, algo de la biblioteca sigue comportándose distinto por haber salido de una imagen.

cue-later-m3u = La exportación a m3u escribe los tramos como `path#N`, y la importación prefiere una coincidencia exacta de ruta, así que una lista va y vuelve por otro programa sin colapsar en la imagen.
cue-later-scrobble = El scrobbling y el "sonando ahora" deduplican sobre el par, así que las once pistas de un disco se scrobblean como once pistas y no como una muy larga.
cue-later-listens = Las escuchas se vuelven a enganchar por tramo tras un reescaneo, así que un disco mantiene su historial de reproducción por pista incluso cuando todos los tramos llevan etiquetas idénticas.
cue-later-replaygain = Solo se traslada el par de valores de álbum de ReplayGain. Los valores de pista escritos contra una imagen de disco entero describen el disco, así que se ignoran en vez de darlos por buenos.

cue-closer = Apúntalo al estante que nunca partiste
    .body = El escáner recoge los sheets en su primera pasada, junto con todo lo demás. Más sobre [qué se rompe a escala de biblioteca](/best-music-player).

## foobar2000

fb-breadcrumb = Alternativa a foobar2000
fb-title = Una alternativa a foobar2000 para Linux, macOS y Windows en { $year }
    .description = foobar2000 acertó con las disposiciones por paneles, el etiquetado profundo y una comunidad de temas, y dejó casi todo eso atrapado en Windows. rox es un reproductor nativo y de código abierto que lleva las tres cosas a Linux y macOS.
    .image-alt = El logo de rox sobre la frase en inglés: a foobar2000 alternative that runs everywhere. Debajo, el reproductor rox con el espacio de trabajo Foobar, con columnas de artistas y álbumes junto a una lista de pistas agrupada por álbum

fb-h1 = Una alternativa a foobar2000 que funciona en todas partes
    .lede = foobar2000 acertó en tres cosas que casi nada más hace a la vez, y dejó dos de ellas atrapadas en Windows. rox es el intento de llevar las tres al otro lado.

fb-right = Qué hizo bien foobar2000
    .p1 = Una interfaz que montas con paneles en vez de aceptar lo que haya enviado quien la desarrolló. Una comunidad de temas encima de eso, que es la razón de que CaTRoX, [NekoRoX](/nekorox) y Georgia existan siquiera. Y una gestión de etiquetas y biblioteca que no se cae cuando la colección tiene decenas de miles de archivos.
    .p2 = Muchos reproductores hacen una. Muy pocos hacen dos. El conjunto que hace las tres lleva veinte años siendo prácticamente solo para Windows, y cada intento de moverlo ha significado renunciar a una.

fb-leaves = Dónde te deja tirado
    .p1 = En Linux no hay compilación oficial de foobar2000, así que las opciones honestas son Wine u otra cosa. Wine funciona justo hasta que deja de funcionar. Una skin como CaTRoX se apoya en apaños apilados y, en algunos sitios, en Internet Explorer renderizando dentro de los paneles, y pasar eso por una capa de traducción deja bien a la vista cuánto se sostiene por suerte. Está a una actualización del sistema de romperse, siempre.
    .p2 = macOS está mejor que antes. foobar2000 v2 trae una compilación de Mac de verdad con una disposición que puedes personalizar, y algunos componentes ya la admiten. La mayor parte del ecosistema de componentes y skins que hacía que la versión de Windows mereciera un fin de semana de configuración sigue siendo solo para Windows.
    .p3 = Y en el propio Windows no hay nada que esté mal. Merece decirse claro: si usas Windows y tu configuración de foobar2000 funciona, rox no es ninguna emergencia.

fb-does = Qué hace rox al respecto
    .p1 = Nativo en las tres plataformas, un binario en cada una, escrito en Rust sobre [gpui](@gpui). Unos cincuenta tipos de panel que colocas tú, duplicas con configuraciones independientes y sacas a ventanas del sistema de verdad. El escáner de la biblioteca va a las etiquetas completas, las duraciones reales y el códec, la frecuencia de muestreo y la profundidad de bits propios de cada archivo, en lugar de quedarse en las cabeceras. Y aguanta con 60.000 pistas.
    .p2 = La respuesta en temas es la parte que más cambió. Un espacio de trabajo es un solo archivo con la disposición, la paleta y la apariencia juntas. Lo editas, lo rompes, se lo pasas a alguien y esa persona recibe exactamente lo que tenías tú. Uno de los { workspace-count } que vienen de serie es una [recreación de CaTRoX](/catrox), que es la declaración honesta de intenciones.

fb-shot-alt = El espacio de trabajo CaTRoX de rox: la skin de foobar2000 recreada de forma nativa, con una representación circular de la carátula como CD, una lista de campos de metadatos a la izquierda y pistas agrupadas por álbum con puntos de valoración.

fb-table = Lado a lado
    .caption = foobar2000 y rox comparados en soporte de plataformas, temas, licencia y madurez
    .area = Área
    .method = Tres filas se las lleva foobar2000, y son las tres que costarían años cerrar. Una tabla comparativa donde una columna lo gana todo es un anuncio, no una comparación.

fb-row-linux = Nativo en Linux
    .fb = Sin compilación oficial. Solo Wine.
    .rox = De primera, x86_64.

fb-row-macos = Nativo en macOS
    .fb = Compilación oficial desde la v2.
    .rox = De primera, Apple Silicon.

fb-row-windows = Nativo en Windows
    .fb = Su casa. Veintitantos años de ella.
    .rox = De primera, x86_64.

fb-row-panels = Paneles que compones
    .fb = Sí. La interfaz predeterminada tiene edición de disposición, y Columns UI añade sus propios paneles.
    .rox = Unos cincuenta tipos de panel, de serie, sin componentes que instalar.

fb-row-sharing = Compartir un aspecto
    .fb = Una skin son componentes, configuraciones y scripts. Un lío, y con fama de serlo.
    .rox = Un archivo con la disposición, la paleta y la apariencia.

fb-row-source = Código disponible
    .fb = Freeware de código cerrado.
    .rox = AGPL-3.0, todo él.

fb-row-components = Ecosistema de componentes
    .fb = Cada uno construyó sobre el anterior. Lo que se te ocurra, ya existe.
    .rox = Plugins para fuentes, letras, búsqueda de etiquetas e información de artistas, renderizadores para lo visual. Sin DSP, sin UI.

fb-row-maturity = Madurez
    .fb = Desde 2002. No te da sorpresas.
    .rox = Desde 2026. Te las dará, de vez en cuando.

fb-row-footprint = Huella
    .fb = Minúscula, y famosa por serlo.
    .rox = Un binario de 166 MB en una descarga de 56 MB, 164 MB residentes con 60.000 pistas en Linux.

fb-not = Quién no debería cambiar
    .p1 = Si estás en Windows, tus componentes están configurados y la instalación lleva una década estable, aquí no hay nada que compense el trastorno. Si dependes de un componente de foobar2000 para DSP o para un panel de interfaz propio, rox no puede sustituirlo: sus plugins añaden fuentes, letras, búsqueda de etiquetas e información de artistas, sus renderizadores dibujan imágenes, y ahí se acaban. Si quieres software que ya haya cometido todos sus errores, a rox le faltan dos décadas.
    .p2 = Si te mudaste a Linux y dejaste la configuración atrás, o estás en un Mac sin la mayoría de los componentes de los que dependías, ese es el hueco en el que se construyó esto.
    .p3 = El otro lado de llegar tarde merece decirse. Nada en rox tiene que seguir siendo compatible con una decisión tomada en 2002, que es cómo un aspecto entero acaba siendo un solo archivo que se comparte en vez de un grafo de componentes, cómo una sola base de código cubre las tres plataformas, y cómo cuarenta y pico tipos de panel vienen de serie en vez de montarse una descarga cada vez. También es por lo que la identidad de una pista nunca se ató a las rutas de archivo, que es lo que hace posible fusionar más adelante una biblioteca local con cualquier otra cosa. La mayor parte de esos 166 MB es la misma historia.
    .aside = Los paneles que salen a ventanas del sistema de verdad, o una paleta que se retiñe con la carátula que esté sonando, nunca llegaron a la tabla de arriba. No había nada que poner en la otra columna. Si diferencias así son lo que buscas, rox es tu sitio.

fb-closer = Ponlo a prueba con tu propia biblioteca
    .body = Libre, de código abierto bajo la AGPL, sin cuenta, y funciona desde una carpeta si prefieres no instalar nada. Apúntalo a la colección que rompe otros reproductores.
    .fine = O lee antes el [código](@repo). Es una forma razonable de evaluar un reproductor que quiere permiso de escritura sobre tus etiquetas. ¿Sigues dándole vueltas? Los [criterios que separan a los reproductores de biblioteca](/best-music-player) están escritos aparte, benchmarks incluidos.

## Mp3tag

mp3tag-breadcrumb = Alternativa a Mp3tag
mp3tag-title = Una alternativa a Mp3tag para Linux y macOS en { $year }
    .description = Edición de etiquetas por lotes de MP3 y FLAC a APE y Musepack, una rejilla por archivo para las importaciones hechas un desastre, valoraciones escritas en los propios archivos, y una ruta de escritura que nunca edita un original en el sitio.
    .image-alt = El logo de rox sobre la frase en inglés: a tag editor you can point at ten thousand files. Debajo, el reproductor rox con ocho pistas seleccionadas y el editor de etiquetas abierto a su lado

mp3tag-h1 = Un editor de etiquetas que puedes apuntar a diez mil archivos
    .lede = Mp3tag es la herramienta a la que se refiere casi todo el mundo cuando dice editor de etiquetas, y no hay compilación de Linux. rox lleva un editor completo dentro, y una ruta de escritura pensada para el caso en que un lote es lo bastante grande como para que "normalmente funciona" no baste.

mp3tag-isnt = Empecemos por lo que esto no es
    .p1 = rox es un reproductor de música que contiene un editor de etiquetas serio. Mp3tag es un etiquetador dedicado, y como etiquetador dedicado es mejor: scripting, acciones, cadenas de formato que puedes componer, y veinte años de aristas limadas. Si lo que quieres es una herramienta independiente para pasarla por una carpeta y cerrarla, en Windows, esa es la buena.
    .p2 = El argumento para hacerlo en rox es que etiquetar una biblioteca no suele ser una tarea que termines. Es algo que haces mientras escuchas, sobre el archivo que acabas de ver mal, y eso hace que el editor esté pegado al reproductor y a la biblioteca por diseño y no como concesión.

mp3tag-write = La ruta de escritura
    .p1 = Esta es la parte que merece leerse aunque nunca instales rox. Casi todos los escritores de etiquetas modifican tu archivo en el sitio: abren el original, reescriben la zona de metadatos y cruzan los dedos. Eso va bien decenas de miles de veces y es catastrófico una, porque un cuelgue, un disco lleno o un disco desenchufado a medio camino dejan un archivo que ya no se puede leer, con tu audio dentro.
    .p2 = rox nunca escribe dentro de un original. Cada edición copia el archivo y aplica el cambio a la copia. Después verifica el resultado: relee los metadatos y calcula el hash del flujo de audio para confirmar que es idéntico byte a byte al que entró. Solo entonces renombra la copia sobre el original, de forma atómica. Si algún paso falla, la copia se borra y tu archivo queda intacto, porque nunca llegó a abrirse para escritura.
    .p3 = Cada archivo va además aislado, así que un archivo patológico dentro de un lote de cuatro mil falla por su cuenta en vez de llevarse por delante toda la ejecución.

mp3tag-cost = El coste
    .body = Copiar, verificar y renombrar significa que cada edición necesita brevemente espacio libre igual al archivo, y es más lento que escribir en el sitio. En un lote de unos miles de FLAC eso es tiempo real y disco real. Es el trato que rox hace a propósito, y es la razón entera de que el editor sea seguro de apuntar a una biblioteca en vez de a una carpeta.

mp3tag-batch = Editar un lote sin aplanarlo
    .p1 = Selecciona el número de pistas que quieras y el editor se abre como un único formulario compartido. Un campo en el que todos los archivos coinciden muestra su valor; los campos que discrepan salen vacíos bajo un texto de "varios valores". Solo escribe algo lo que de verdad muevas, así que un campo intacto nunca reescribe un archivo. Y los que serían un disparate estampados sobre una selección se bloquean solos en un lote: el título, el número de pista y el de disco.
    .p2 = Cuando un archivo del lote está mal, el formulario se cambia por una tabla: una fila por pista, una columna por campo, y los campos bloqueados por pista editables ahí mismo. Esa es la vista para la importación donde cada título y cada número está mal de una forma distinta, y le gana a ir entrando campo por campo. Las dos vistas confirman como un solo lote por la misma ruta de escritura, y el resultado aterriza en la biblioteca sin reescanear.

mp3tag-specs = Qué lee y qué escribe
mp3tag-spec-formats = **Formatos.** ID3v2, comentarios Vorbis, átomos MP4 y APEv2 tras un solo editor, así que MP3, FLAC, Opus, M4A, WavPack, Monkey's Audio y Musepack son la misma pantalla. Los archivos Ogg Vorbis, WAV, AIFF, CAF, Matroska de audio y AAC sin contenedor se reproducen y se indexan, pero rox no puede escribirles etiquetas.
mp3tag-spec-ratings = **Valoraciones.** Escritas en los propios archivos con FMPS y POPM, no en una base de datos que no te puedes llevar.
mp3tag-spec-genres = **Géneros de valores múltiples.** Listas de verdad, con las unificaciones guardadas como una opinión de la biblioteca en vez de como una reescritura de tus etiquetas.
mp3tag-spec-art = **Carátulas.** Portadas de varias imágenes, añadidas y reemplazadas por la misma ruta atómica.
mp3tag-spec-lookup = **Consultas.** Etiquetas y carátulas de MusicBrainz, iTunes y Deezer, aplicadas por el mismo diff para que veas qué cambia antes de que escriba.
mp3tag-spec-repair = **Reparación.** Una pasada para archivos cuyas etiquetas están dañadas de formas concretas y conocidas en vez de simplemente mal, las que hacen que otros etiquetadores muestren una pista como un nombre de archivo y una duración de cero.
mp3tag-spec-patterns = **Patrones, en los dos sentidos.** Una cadena de formato como `%artist% - %title%` saca etiquetas de un nombre de archivo, y el mismo patrón al revés renombra archivos a partir de sus etiquetas. Los dos muestran una vista previa de cada pista antes de escribir nada.
mp3tag-spec-replace = **Buscar y reemplazar.** Cualquier campo cuyos valores difieran dentro de un lote acepta un texto a buscar y otro de reemplazo, literal o regex con `$1`, y la vista previa cuenta cuántas pistas cambian antes de escribir nada.
mp3tag-spec-sortnames = **Nombres de ordenación y lecturas.** Las etiquetas de ordenación que llevan tus archivos deciden dónde se archiva un nombre. Donde no las hay, MusicBrainz rellena los nombres de ordenación de los artistas, y los nombres japoneses, coreanos y chinos reciben una lectura en letras latinas que alimenta la búsqueda y los índices de letras. Ambos viven en la base de datos de rox, y tus archivos quedan intactos.
mp3tag-spec-health = **Salud de la biblioteca.** Una ventana de mosaicos, uno por etiqueta, cada uno abre la biblioteca filtrada a las pistas a las que le falta: género, año, valoración, nombres de ordenación, ReplayGain, más carátula, duplicados y huecos en los números de pista.

mp3tag-stay = Quién debería quedarse con Mp3tag
    .p1 = Si usas Windows y te apoyas en acciones, scripting o en el trabajo más elaborado con cadenas de formato, rox no tiene equivalente y esto sería un paso atrás. Si quieres un etiquetador que no sea además un reproductor, esta es la forma equivocada por completo.
    .p2 = Si usas Linux o un Mac, o tu etiquetado ocurre en mitad de la escucha en vez de como tarea aparte, ese es el hueco que esto llena.
    .aside = La ruta de escritura es la parte que no tiene contraparte con la que compararse. Verificar el hash del flujo de audio antes de renombrar sobre un original no es algo que haga un etiquetador salvo que espere que lo apunten a todo lo que tienes. Si esa es la clase de cautela que quieres entre una edición y tus archivos, aquí la tienes.

mp3tag-closer = Apúntalo a la carpeta que llevas evitando
    .body = Libre y de código abierto, sin cuenta, y funciona desde una carpeta si prefieres no instalar nada. El [lado de la biblioteca](/best-music-player) está escrito aparte, y si vienes de una configuración de Windows también hay una comparación con [MusicBee](/musicbee-alternative) y otra con [foobar2000](/foobar2000-alternative).

## El visualizador

viz-breadcrumb = Visualizador de música
viz-title = Un visualizador de música integrado en el reproductor - rox
    .description = Paneles de espectro, forma de onda y VU, presets de Milkdrop en un panel o detrás de toda la aplicación, y shaders WGSL movidos por señales con nombre que sacas del audio que suena y enrutas adonde quieras.
    .image-alt = El logo de rox sobre la frase en inglés: a visualizer that lives in the player. Debajo, un preset de Milkdrop que dibuja anillos ámbar alrededor de una línea de horizonte brillante

viz-h1 = Un visualizador que vive dentro del reproductor
    .lede = Casi todos los reproductores te dan un analizador de espectro y ahí se quedan. rox tiene esos paneles, un motor Milkdrop para veinte años de presets, y debajo una capa de modulación: señales con nombre sacadas del audio, enrutadas a entradas de shader que escribes tú, guardadas en el mismo archivo donde vive el resto de tu tema.

viz-panels = Primero, los paneles normales
    .p1 = Un panel de espectro con estilos de barra, de bloque o de línea, degradados, marcas de pico con su propia gravedad, etiquetas de frecuencia, y zonas partidas que analizan por encima y por debajo de una frecuencia elegida con ventanas de distinto tamaño, así que cada extremo del rango cambia reactividad por resolución en sus propios términos. Una tira de forma de onda que dibuja la pista entera, por canal, y que va adonde hagas clic. Un medidor VU. Un estante de carátulas que las gira en 3D de verdad. Nada de esto necesita una línea de código y es lo que usará la mayoría.
    .p2 = Pausar congela las barras donde estaban, en vez de dejarlas caer al suelo. Suena a poco hasta que intentas mirar el momento exacto en el que pausaste.

viz-milkdrop = Milkdrop, en un panel y detrás de todo
    .p1 = Un panel Milkdrop renderiza presets a través de libprojectM en su propio hilo y dibuja el resultado por la misma cadena de shaders que todo lo demás: se acopla, se pone en pestaña y se desprende como cualquier otro panel, y un shader de superficie pasa por encima igual. rox incluye dieciocho presets propios. Suelta un paquete de presets en la carpeta que indica la página Presets, Cream of the Crop o el juego original de MilkDrop, y pulsa Reescanear. Las texturas que vienen dentro de un paquete se encuentran solas.
    .p2 = Elegir preset abre un explorador en su propia ventana: un árbol de carpetas o una cuadrícula de miniaturas, un filtro, un interruptor de favoritos y navegación con teclado. Hacer clic en un preset lo carga al momento detrás de la ventana, así que lo que ves es el render real y no una vista previa. La rotación decide qué recorren Siguiente, Anterior y el cambio temporizado, y el bloqueo mantiene un preset de una pista a otra.
    .p3 = El mismo motor corre como fondo detrás de cada ventana, compuesto sobre la carátula desenfocada con la intensidad que tú fijes. Un preset puede conservar sus propios colores, invertirse para el tema claro, pintar en la paleta o tomar el color de la carátula que suena conservando su propio detalle, y un tinte de álbum desplaza los tonos hacia la carátula. Una cola detenida lo funde a negro y el hilo de render se para, así que un visual parado no cuesta nada.

viz-shaders = Shaders, en cada superficie que tiene rox
    .p1 = Un shader de rox es una etapa de fragmento WGSL. Puede ejecutarse sobre el cuerpo de un solo panel, como un panel Shader propio, como una capa sobre toda la ventana, como fondo sobre la portada y bajo todos los paneles, o como un elemento en un lienzo. La capa y el fondo tienen cada uno un interruptor que los extiende a todas las ventanas que rox tiene abiertas. El mismo lenguaje, el mismo bloque de uniforms, el mismo enrutado en todos.
    .p2 = Cada shader recibe el reloj, la resolución, el puntero y ocho floats meta que describen el momento: volumen, dónde está el cabezal dentro de la pista, si el audio se está moviendo de verdad, la duración de la pista, y cuán oscura se dibuja la paleta actual, así que un mismo shader puede vestirse para claro y oscuro en vez de estar hecho solo para el tema contra el que se escribió.
    .p3 = Un shader de panel también puede leer lo que el panel dibujó en realidad. Un enlace de máscara le entrega la pintura del propio panel repetida sobre transparencia, y los paneles publican la forma de su contenido, así que una sombra o un resplandor sigue a una carátula con bandas y no a las franjas vacías de los lados.
    .p4 = Pasada una etapa, un comentario `// @pass` parte el texto en una cadena de hasta ocho, cada una capaz de leer por nombre las pasadas anteriores. Eso es lo que necesita una pirámide de desenfoque o un bloom en dos etapas. Una línea `// @asset` nombra una imagen que muestrear, y `// @asset art: @cover` enlaza la carátula de la pista que suena, reenlazándola cuando la pista cambia. Vienen diez ejemplos con la aplicación, cada uno demostrando una parte distinta de ese contrato en vez de diez variaciones sobre un plasma.
    .p5 = Apunta el panel a un archivo del disco y rox lo vigila. Guarda en tu editor y la ventana ya lo tiene. Un guardado que no compila deja la última versión buena en pantalla con el error en el panel, porque perder la imagen es una mala forma de enterarte de que has escrito mal un punto y coma.

viz-signals = Las señales son la parte diferente
    .p1 = Un shader con un reloj dentro es un salvapantallas. Lo que lo convierte en visualizador es lo que le des de comer, y en rox eso es un conjunto de señales con nombre compartido por toda la aplicación. Las construyes en una ventana propia, dentro de Aplicación, junto al ecualizador, y lleva un espectro y un transporte por la misma razón que el ecualizador: eliges una banda a ojo y de oído contra lo que estás reproduciendo de verdad.
    .p2 = Siete clases de origen. Una **banda** es la energía entre dos frecuencias, que es la señal sobre la que cabalga un crescendo. **Nivel** es toda la mezcla. Un **ataque** pulsa cuando una banda salta por encima de su propia media reciente, que es la señal sobre la que cabalga un golpe. Un **beat** pulsa en cada pulso de una banda y los sigue encontrando cuando la música es densa y fuerte. Un **disparo** pulsa cuando una banda cruza una línea que dibujaste tú, para material donde la media móvil nunca llega a bajar y un ataque se queda callado tras el primer compás. Un **total** suma otra señal a lo largo del tiempo y da la vuelta en uno, así que un shader puede leerlo como una fase que avanza mientras la música está fuerte y se estanca mientras no lo está. Una **pista nueva** pulsa cuando empieza otra pista.
    .p3 = Cada una lleva suavizado de respuesta y una puerta. La puerta es el ajuste que se gana su sitio: una banda cabalgando el ruido de sala mantiene para siempre todos los mandos que cuelgan de ella ligeramente fuera de su reposo, y un umbral con una curva encima entrega silencio entre los golpes. El medidor dibuja el valor sin puerta con el umbral marcado encima, porque una barra que desapareciera bajo su propia puerta no ayudaría nada a colocar la puerta.
    .p4 = Una ruta une una señal con un parámetro, con un tramo de salida y una curva: esta señal, este destino, de aquí hasta allá, curvado como elijas. Las rutas llegan a los dieciséis slots que tiene cada shader, y a la posición, rotación, escala y opacidad de un elemento del lienzo. Un slot de shader al que no se enruta nada recibe un deslizador normal, así que un aspecto puede estar medio interpretado y medio puesto a mano.

viz-canvas = El lienzo
    .p1 = Un panel Lienzo coloca elementos en profundidad bajo una sola cámara: cuadrículas que contienen paneles normales, imágenes, texto, shaders, y grupos de ellos que se mueven y se inclinan juntos. Las imágenes, los destinos de render y los shaders sencillos toman perspectiva real. Los paneles y el texto quedan planos frente a la pantalla y aun así mantienen su orden de profundidad y su paralaje. Un lienzo puede llenar toda la ventana.
    .p2 = Una ruta mueve la posición, rotación, escala u opacidad de un elemento según una señal, o según un ciclo de tiempo que corre en el reloj propio del lienzo. Un clic en un elemento puede ejecutar un comando de la lista de rox, la misma de la que elige un botón de Controles propios. El texto puede mostrar lo que suena mediante un patrón con marcadores `%field%`, y un elemento puede cambiar de aspecto u ocultarse según el estado del reproductor, elegido de listas. Un elemento también puede quedarse oculto hasta que el puntero se mueva o pase por encima.
    .p3 = Exportar objeto guarda un elemento, a menudo un grupo, como un archivo `.roxo` con las imágenes, shaders y señales que usa. Así, un reloj o una insignia del aspecto de otra persona puede ir a tu lienzo sin reemplazar el tuyo.

viz-renderers = Renderizadores
    .body = Un renderizador es un programa fuera de rox que dibuja la imagen de un panel Renderizador, de un destino de render en un lienzo o del fondo de la ventana. Es el reparto que Spout y Syphon hicieron habitual en el software de VJ, un programa que dibuja y otro que muestra, llevado aquí por memoria compartida que rox le da al renderizador. rox le envía las señales de la música y la posición de reproducción y muestra los fotogramas que le devuelve, así que puede dibujar lo que una etapa WGSL no puede, como vídeo o una escena 3D, sin que nada de su código se ejecute dentro de rox. Se instala como un paquete `.roxr`, se activa con una tarjeta y se ejecuta en un espacio aislado. [Cómo se instalan y se ejecutan los renderizadores](/plugins#renderers).

viz-tap = Medido antes del mando de volumen
    .body = La toma que leen las visuales está por delante del volumen de salida. Bajar la música no la hace parecer más floja de lo que es, y una señal ajustada a un volumen sigue valiendo a cualquier otro. El ecualizador y ReplayGain sí se ven, porque van aguas arriba y son parte de lo que estás oyendo.

viz-critters = Critters, como argumento
    .body = Uno de los espacios de trabajo incluidos es el reproductor entero renderizado como una impresión de 1 bit: un tramado ordenado sobre cada superficie, tonos que se aplastan con los subgraves, y un muro de ruido detrás de los paneles que se mueve con la canción. Son cinco señales y cuatro shaders en un solo archivo, y nada de eso es un caso especial dentro de la aplicación.
    .caption = Cárgalo desde la ventana de bienvenida, luego abre los ajustes y destrípalo. [El resto de ellos](/#looks).

viz-trust = Ejecutar el shader de un desconocido
    .p1 = Los shaders viajan dentro de los archivos de espacios de trabajo y de objetos, lo que significa que un aspecto importado llega con código de otra persona.
    .p2 = Nada se ejecuta hasta que tú lo dices. El código de cada shader lleva una huella, y la lista de aprobados es local a la máquina y solo se escribe por una acción directa: elegiste el archivo, pulsaste recargar, elegiste un preajuste, pulsaste Aprobar. Un aspecto que llegó en un paquete se queda ahí inerte con un botón debajo hasta entonces. Los ejemplos que vienen con rox son de confianza por construcción, porque están compilados dentro del binario.
    .p3 = Encender uno abre una ventana de confirmación que espera una respuesta en vez de contar atrás, y esa ventana nunca se sombrea. Haga lo que haga el shader con el resto de la pantalla, el camino de vuelta sigue siendo legible.

viz-limits = Qué no está resuelto
    .aside = La distancia entre "quiero que el reproductor entero destelle con el bombo" y tenerlo son una banda, una puerta y una ruta, y ninguna de las tres necesita recompilar nada.

viz-limit-routes = Las rutas llegan a los slots de shader y a los elementos del lienzo. Los ajustes propios de un panel, como el rango de frecuencias de un espectro, siguen siendo mandos que pones a mano, así que un panel que se mueve con la música es un panel en un lienzo.
viz-limit-canvas = En un lienzo, los paneles y el texto quedan planos frente a la pantalla. Un shader que lee la pantalla, una imagen o su propio último fotograma, o que tiene más de una pasada, también queda plano.
viz-limit-avs = Presets de Milkdrop, no AVS. No hay importador para el AVS de Winamp. Y un preset es un archivo en tu disco, así que cuál está cargado se queda por máquina en vez de viajar dentro de un espacio de trabajo.
viz-limit-midi = Sin superficie de control MIDI ni OSC. Lo que se mueve lo mueven el audio, el puntero y el reloj propio de un lienzo.
viz-limit-battery = Una pasada sobre toda la ventana es una pasada de GPU real en cada fotograma, y un fondo de renderizador o un lienzo con una ruta de tiempo mantienen la ventana dibujando con la música parada. En un portátil con batería, es una decisión que tomas tú.

viz-closer = Pruébalo con tu propia biblioteca
    .body = Aquí nada llama a ningún sitio: el análisis es el audio que ya está pasando por el reproductor. Más sobre [qué lleva un espacio de trabajo](/#exchange).

## NekoRoX

neko-title = NekoRoX, el tema de foobar2000, reconstruido nativo
    .description = NekoRoX era un fork de CaTRoX para foobar2000: paneles propios, letras sincronizadas, presencia en Discord, herramientas de Last.fm. Ahora está archivado, y rox es el reproductor nativo que su autor construyó en su lugar.
    .image-alt = El logo de rox sobre la frase en inglés: NekoRoX, the foobar2000 theme, and where it went. Debajo, el tema NekoRoX funcionando en foobar2000, con un carrusel de carátulas junto a una lista de pistas con valoraciones en estrellas

neko-h1 = NekoRoX, el tema de foobar2000, y adónde fue a parar
    .lede = NekoRoX era un tema de foobar2000: un fork de CaTRoX con una década de paneles, plugins y arreglos apilados encima. Lo mantuve como [catlinman](https://github.com/catlinman) hasta que dejó de ser mantenible. rox es lo que construí en su lugar, y su aspecto predeterminado es esa disposición reconstruida desde cero.

neko-shot-alt = El tema NekoRoX de foobar2000: una disposición oscura con pestañas INF, BIO, LYR, ART y LIB, un muro de carátulas a la izquierda, pistas agrupadas por álbum con valoraciones por estrellas a la derecha, y una forma de onda ámbar con un analizador de espectro abajo.
neko-shot-caption = NekoRoX ejecutándose en foobar2000, en Windows, en 2022.

neko-was = Qué era NekoRoX
    .p1 = Una configuración de foobar2000 lista para usar que descomprimías en `%appdata%` y ya tenías un reproductor terminado. Oscuro, denso, pestañas para info, biografía, letras, carátulas y biblioteca, un muro de carátulas en un lado, pistas agrupadas por álbum con puntos de valoración, y una forma de onda ámbar abajo. Debajo había Columns UI, un montón de paneles en JScript, un archivo de disposición `.fcl` y una carpeta de fuentes que tenías que instalar a mano.
    .p2 = Empezó como [CaTRoX](/catrox), el tema de eXtremeHunter1972, luego llevado adelante por TheQwertiest. NekoRoX añadió navegación por árbol y filtros, modos de reproductor mini, un panel de letras sincronizadas, un cover flow, presencia en Discord y herramientas de Last.fm, y fue reincorporando buena parte del trabajo de TheQwertiest sobre la marcha. Ninguno de los scripts de base era mío y el README siempre lo ha dicho.

neko-where = Dónde encontrarlo
    .body = El repositorio sigue en pie en [github.com/catlinman/foobar2000](https://github.com/catlinman/foobar2000) y los archivos siguen funcionando. No se mantiene, es solo para Windows, y varios de los componentes de los que depende se han quedado obsoletos o han desaparecido de donde estaban. Si quieres usarlo, úsalo. Solo ten claro que no lo va a arreglar nadie.

neko-alpha = AlphaRoX, el claro
    .body = El mismo tema con la paleta invertida, publicado en esta cuenta como [AlphaRoX](https://github.com/zealsprince/foobar2000). Es un fork de NekoRoX, que es un fork de CaTRoX, lo que te dice casi todo lo que estaba mal en distribuir un aspecto de esta manera. El mismo estado que NekoRoX ahora: en pie, funcionando, sin mantenimiento.
    .alt = El tema AlphaRoX de foobar2000: la contraparte clara de NekoRoX, con fondo blanco, un muro de carátulas a la izquierda, pistas agrupadas por álbum con valoraciones por estrellas, y una forma de onda azul con analizador de espectro abajo.

neko-stopped = Por qué se paró
    .p1 = Me mudé a Linux a tiempo completo, lo que significaba pasar el ensamblaje entero por Wine. Funcionaba. También renderizaba Internet Explorer dentro de los paneles, y una pila sostenida con apaños apilados no se lleva nada bien con una capa de traducción. Cada actualización de foobar2000, y cada actualización de Wine, era una moneda al aire sobre una década de configuración.
    .p2 = El problema más de fondo era el formato. Una instalación de NekoRoX no es un archivo, es una lista de componentes, un orden de instalación y un conjunto de rutas que solo se vuelven a montar en la máquina donde se hicieron. Por eso el README le decía a la gente que copiara cuatro directorios en dos sitios distintos. Compartir un aspecto no debería llevar una página de instrucciones.

# $others es la cuenta de espacios de trabajo incluidos menos el
# predeterminado y CaTRoX, que ya salen nombrados en la frase.
neko-rox = Qué hace rox con ello
    .body = rox es un reproductor nativo escrito en Rust, en Linux, macOS y Windows, sin foobar2000 y sin Wine debajo. Su espacio de trabajo predeterminado es la disposición de NekoRoX reconstruida con paneles nativos, y por eso las dos capturas se parecen. De serie viene también un [espacio de trabajo CaTRoX](/catrox), y otros { $others } con él.

neko-default-alt = El espacio de trabajo predeterminado de rox, una reconstrucción nativa de la disposición de NekoRoX: una cuadrícula de carátulas junto a una lista con valoraciones por estrellas, una barra de posición con forma de onda ámbar abajo, y pestañas de biografía, letras y metadatos.

neko-carried = La lista de funciones, línea por línea
    .after = Lo que NekoRoX no podía hacer es lo que más me importa. En rox un aspecto entero es un solo archivo con la disposición, la paleta y la apariencia juntas, así que le pasas a alguien un espacio de trabajo y ya tiene tu configuración. Sin lista de componentes, sin orden de instalación, sin carpeta de fuentes.

neko-had-nav = Navegación por árbol y por filtros
    .now = Panel de árbol de carpetas, más un panel de filtro en cascada por artista, álbum, género y año.
neko-had-mini = Modos de reproductor mini y micro
    .now = Una disposición mini por espacio de trabajo, conmutada desde el transporte, con su propio tamaño de ventana.
neko-had-ontop = Siempre encima
    .now = Un botón Fijar en los controles de ventana mantiene la ventana por encima de las demás, y Reproductor mini siempre encima la fija cuando está el diseño mini. En Wayland hace falta KWin y una instalación fuera de Flatpak.
neko-had-ratings = Vistas de valoración y de reproducciones
    .now = Valoraciones de cinco estrellas o de diez puntos, escritas en POPM y FMPS, y una columna de reproducciones ordenable.
neko-had-youtube = Búsqueda y reproducción de audio de YouTube
    .now = Nada. rox reproduce archivos de tu disco.
neko-had-covers = Visor de carátulas y cover flow
    .now = Un panel de carátula y un carrusel de álbumes que escala y atenúa a sus vecinos hacia los bordes.
neko-had-lyrics = Letras sincronizadas en tiempo real
    .now = Letras LRC resaltadas sobre el cabezal, palabra por palabra si traen los tiempos de cada una, clic en una línea para ir ahí, descargadas de lrclib.
neko-had-viz = Visualización y barra de posición con amplitud
    .now = Una forma de onda de la pista entera que puedes recorrer, un espectro FFT, un medidor VU, y presets de Milkdrop a través de projectM.
neko-had-discord = Rich presence de Discord
    .now = Lo que suena, el estado de reproducción y el tiempo transcurrido por IPC de Discord.
neko-had-bio = Búsqueda de biografía en vivo
    .now = Biografía del artista con fanart, etiquetas, número de oyentes y artistas parecidos.
neko-had-lastfm = Integración con Last.fm
    .now = Scrobbling, "sonando ahora", corazones reflejados como favoritos, e importación de pistas favoritas.

neko-closer = Consigue rox
    .body = Libre, de código abierto, un binario por plataforma. La [página de inicio](/#looks) enseña los { workspace-count } aspectos incluidos, y la [comparación con foobar2000](/foobar2000-alternative) cubre dónde foobar2000 sigue por delante.

## ReplayGain

rg-title = ReplayGain explicado, y lo que cuesta activarlo
    .description = Qué hace ReplayGain en realidad, ganancia de pista frente a ganancia de álbum, por qué importa el valor de pico, cómo tratar los archivos que nadie midió nunca, y por qué ReplayGain y la reproducción bit a bit se excluyen mutuamente.

rg-h1 = ReplayGain, y lo que te cuesta
    .lede = Por qué un álbum suena el doble de fuerte que el siguiente, qué le hace el arreglo a tu audio en realidad, y por qué no puedes tenerlo a la vez que la reproducción bit a bit.

rg-problem = El problema que resuelve
    .p1 = Los discos no se masterizan a una sonoridad común. Un CD de 1985 y una remasterización de 2005 del mismo álbum pueden diferir en diez decibelios o más, que es la diferencia entre estar cómodo y buscar el mando del volumen. Pon en aleatorio una biblioteca de cuatro décadas y estarás ajustando el volumen cada tres pistas.
    .p2 = ReplayGain lo arregla sin tocar tu audio. Una pasada de análisis mide cuánto se aleja una pista de una sonoridad de referencia y escribe ese número, en decibelios, en las etiquetas del archivo. Al reproducir, el reproductor lee el número y lo aplica. No se recodifica nada y no se destruye nada, porque la corrección vive en una etiqueta y el audio de debajo es el audio que tenías.

rg-modes = Ganancia de pista y ganancia de álbum
    .p1 = Cada archivo medido lleva dos números, y elegir entre ellos es el único ajuste que de verdad cambia cómo se siente escuchar.
    .track = **Ganancia de pista** nivela cada pista por separado. Cada canción llega a la misma sonoridad, que es lo que quieres en aleatorio. También aplana los álbumes construidos con dinámica a propósito: el interludio suave antes del cierre potente sube hasta igualarlo, y el efecto que buscaba el productor desaparece.
    .album = **Ganancia de álbum** aplica una sola cifra a todas las pistas del disco, calculada a partir del álbum entero. Las diferencias relativas dentro del álbum sobreviven exactamente como se masterizaron, y el álbum como unidad queda al nivel de otros álbumes. Este es el valor correcto si escuchas discos de principio a fin.
    .setting = rox lo toma como un ajuste y aplica la cifra elegida por pista según la abre, así que es una preferencia y no algo grabado a fuego en los archivos.

rg-peak = El pico, y por qué un realce puede saturar
    .p1 = Junto a la ganancia, una pasada de medición anota la muestra más alta de la pista. Ese número importa porque las correcciones de ReplayGain van en los dos sentidos: una grabación floja recibe una ganancia positiva, y multiplicar muestras que ya llegan cerca de la escala completa las empuja más allá. Pasada la escala completa no hay adónde ir, así que la onda se aplana y oyes una distorsión que no estaba en el archivo.
    .p2 = El pico es lo que lo evita. rox limita un realce contra el pico que declara la etiqueta, así que una pista floja se sube solo hasta donde puede llegar sin saturar. El resultado es que algunas pistas flojas se quedan algo por debajo de la sonoridad objetivo, que es el intercambio correcto y la razón de que se guarden los valores de pico.

rg-unmeasured = Los archivos que nadie midió nunca
    .p1 = ReplayGain solo funciona con archivos que llevan las etiquetas, y en una biblioteca real reunida a lo largo de veinte años una buena parte no las lleva. Históricamente eso significaba pasar un etiquetador aparte por todo antes de que tu reproductor sirviera de algo.
    .p2 = rox lee las etiquetas donde existen, bajo los nombres estándar de cada formato que indexa: marcos TXXX en ID3v2, comentarios Vorbis en FLAC, átomos libres en MP4, etiquetas APEv2 en WavPack, Monkey's Audio y Musepack, y las etiquetas de ganancia R128 que lleva Opus, llevadas a la referencia de ReplayGain al leerlas. Para todo lo demás mide los archivos él mismo con una pasada de sonoridad EBU R128 y guarda el resultado contra la biblioteca, marcado como medido para que un reescaneo posterior pueda distinguir los números propios de rox de lo que escribió un etiquetador. Si prefieres que los números vivan en los archivos, un ajuste los escribe de vuelta por la misma ruta de escritura verificada que usa el editor de etiquetas.
    .p3 = Esa pasada puede ejecutarse sola. Con la medición automática activada, los archivos se miden en cuanto el vigilante de carpetas se calma tras una importación, y una pista soltada en un álbum ya medido manda el disco entero de vuelta a medir, porque la ganancia de álbum es una cifra sobre el disco y no sobre el archivo.

rg-skip = La parte que casi todas las páginas se saltan
    .p1 = ReplayGain multiplica tus muestras por un número. Eso es procesado. No es sin pérdidas, no es un paso directo, y cualquier reproductor que afirme tener ReplayGain y salida bit a bit al mismo tiempo está describiendo algo que no puede pasar.
    .p2 = Esto importa si tienes un DAC que elegiste con cuidado. Bit a bit significa que las muestras que llegan al conversor son las muestras del archivo, sin modificar, así que cualquier cosa que las escale acaba con esa afirmación: un control de volumen por debajo de la unidad, un ecualizador, ReplayGain. No hay ninguna versión de la normalización de sonoridad que deje los bits en paz, porque cambiar la sonoridad es cambiar los bits.
    .choice = Cuál de las dos quieres es una elección real y no una pregunta trampa. El bit a bit importa para escuchar con atención un álbum en buen equipo. ReplayGain importa el resto de las horas, cuando la biblioteca va en aleatorio y prefieres no tocar el volumen. Casi todo el mundo debería usar ReplayGain y dejar de preocuparse. La cuestión es saber cuál de los dos está activo.

rg-bitperfect = Qué significa bit a bit en rox
    .body = Tres condiciones, dichas en vez de adornadas: la cadena de procesado vacía o desactivada, el volumen al 100%, y el dispositivo funcionando a la frecuencia propia del archivo de origen. Cumple las tres y el conversor recibe muestras idénticas bit a bit. Falla una y no las recibe, y rox lo dice en vez de mostrar un distintivo. ReplayGain activado es procesado activado, y se lee como procesado activado.

rg-exclusive = Salida exclusiva, aparte
    .p1 = El bit a bit también necesita al sistema operativo fuera del camino, que es para lo que sirve un modo de salida exclusiva. rox toma el dispositivo directamente: el nombre `hw:` de ALSA en Linux, sin dmix, sin plug y sin servidor de sonido en medio; WASAPI exclusivo en Windows; modo hog por CoreAudio en macOS. Sigue la frecuencia de origen donde el dispositivo lo permite, e informa de a qué accedió el hardware en realidad y no de lo que se pidió.
    .p2 = El trato es lo que significa exclusivo en todas partes: mientras rox tiene el dispositivo, nada más de la máquina suena por él. Si no puede tomarlo, rox vuelve al modo compartido con el estado a la vista, en vez de quedarse callado y dejarte averiguar por qué.

rg-limits = Qué no está resuelto
    .aside = Un reproductor que te diga cuál de los dos, bit a bit o ReplayGain, está activo ahora mismo, y que mida los archivos a los que tus etiquetadores nunca llegaron, es una lista corta. Si esa es la clase de honestidad que quieres de lo que hay entre tu biblioteca y tu DAC, rox está en ella.

rg-limit-itunes = El `iTunNORM` de iTunes queda fuera del alcance. No lo escribe nada más y sus cifras por canal no son una ganancia en decibelios.
rg-limit-rate-switch = Seguir la frecuencia de origen en modo exclusivo cuesta un hueco audible entre dos pistas de frecuencias distintas, porque el flujo se reabre. La reproducción sin huecos dentro de una misma frecuencia no se ve afectada.

rg-closer = Apúntalo a tu biblioteca
    .body = La pasada de medición se ejecuta en segundo plano sobre todo lo que no tenga ganancia, y sigue en marcha con la ventana de ajustes cerrada. Más sobre [qué más importa a escala de biblioteca](/best-music-player).

## Control

ctl-title = Controla rox desde fuera: el socket, MCP e Icecast
    .description = La interfaz de máquina de rox: un socket JSON-RPC local con eventos empujados, una CLI incluida, un proxy MCP para herramientas de IA y una emisión a Icecast. Qué hace cada pieza y qué suman juntas.

ctl-h1 = Un reproductor sobre el que construir
    .lede = rox tiene lo que otros reproductores empaquetan un servidor web para conseguir: un socket JSON-RPC local, eventos empujados cuando algo cambia, un proxy MCP y una emisión a Icecast.

ctl-refused = El servidor que rox se niega a ser
    .p1 = La forma habitual de que un reproductor de escritorio se abra al exterior es incrustar un servidor web. Eso compra el control remoto y cuesta todo lo demás: un puerto en tu máquina, una historia de autenticación, una interfaz web que abandona el aspecto del propio reproductor, y una superficie de ataque que un reproductor de música no tiene por qué tener. Lo pagan todos los usuarios para que puedan los pocos que programan sobre su reproductor.
    .p2 = rox se queda con la capacidad y rechaza el envoltorio. Su interfaz de máquina es un socket local, un socket de dominio Unix en Linux y macOS y una tubería con nombre en Windows, atado a la carpeta de datos para que dos instancias portátiles nunca se crucen. La autenticación son los permisos del sistema de archivos: cualquier cosa que pudiera leer tu música ya puede hacer lo que el socket permite. Nada escucha en un puerto, y en el binario no viaja ningún servidor HTTP.

ctl-socket = Un socket, el reproductor entero
    .p1 = El protocolo es JSON-RPC 2.0, un objeto por línea, abierto con un saludo de versión. `transport.*` maneja el transporte: alternar, saltar, volumen, la sección A-B. `queue.*` edita el orden de reproducción por id estable de entrada, así que la fila que moviste sigue siendo la fila que querías decir. `library.*` busca, devuelve las etiquetas completas de la pista que suena y entrega la carátula. `library.rescan` y `tasks.*` inician, siguen y detienen los reescaneos y las pasadas de análisis, y la respuesta al inicio lleva el número de pistas y la estimación de tiempo que te habría mostrado la ventana. Cada método lee y maneja el mismo reproductor y la misma biblioteca que los paneles, así que el socket nunca puede decir algo que la interfaz no diría.
    .files = `library.add_folder` y `library.remove_folder` editan las carpetas que lee la biblioteca. `settings.*` lee y cambia lo que cambian los interruptores de la ventana de ajustes, y deja a la ventana las cuentas, las carpetas y programas que usa rox, el dispositivo de audio y cada aprobación. `workspace.import`, `plugins.install` y `renderers.install` hacen lo que hace un doble clic en el archivo, y `workspace.export`, `objects.export` y los dos verbos `pack` escriben lo que escribirían Exportar y Empaquetar en la ventana. `plugins.browse`, `plugins.search` y `plugins.action` llegan a la fuente de un plugin como lo hace su panel. Ninguno aplica un aspecto, aprueba un shader ni activa un plugin.
    .p2 = El precedente son el IPC JSON de mpv y el protocolo de mpd, y el coste también es el suyo: un consumidor necesita un cliente de socket donde un servidor habría ofrecido curl. `rox ctl` cubre el caso de la shell desde el propio binario del reproductor. Es una herramienta para desarrolladores, apagada hasta que actives Activar rox ctl en Ajustes > Aplicación. Desde ahí es una llamada por invocación, `--json` cuando lee un script, así que `rox ctl next` y `rox ctl search miles davis` funcionan antes de que hayas escrito una línea de nada.

ctl-events = Empuje, para no sondear nunca
    .p1 = Un front end que no puede suscribirse acabará sondeando, así que los eventos están en el contrato desde la versión uno. Llama a `subscribe` y el socket empuja tramas según se mueven las cosas: `event.track` al cambiar de pista, `event.playback` cuando cambian el estado de reproducción, el volumen o el silencio, `event.queue` cuando cambia el orden.
    .p2 = A un consumidor que se queda atrás se le corta en vez de esperarlo, así que un lector atascado nunca puede atragantar la reproducción. `rox ctl watch` imprime el flujo según llega, que es un "sonando ahora" para una barra de estado resuelto en un bucle de shell.

ctl-mcp = MCP, que ningún otro reproductor tiene
    .p1 = Junto a la aplicación va `rox-mcp`, un binario fino que habla [MCP](@mcp-spec) sobre stdio por un lado y con el socket por el otro. Apúntale Claude o cualquier cliente MCP y el reproductor se convierte en herramientas: qué suena, buscar en la biblioteca, leer la cola, manejar el transporte, iniciar un reescaneo o una pasada de análisis. "Pon en cola algo tranquilo de los 70" deja de ser una función que rox tendría que criar y pasa a ser una frase sobre la que tu asistente puede actuar.
    .p2 = Cada herramienta pasa por un método del socket, así que la superficie MCP es por construcción un subconjunto de lo que sirve el socket y no puede adelantársele. Y se activa dos veces: un interruptor de funciones de IA, apagado por defecto, revela una página de ajustes de MCP con su propio interruptor, y cada llamada de herramienta vuelve a comprobar los interruptores en la aplicación en marcha antes de responder. Apagado significa un rechazo claro, no un cuelgue.

ctl-broadcast = La mitad del audio
    .p1 = El control es la mitad de un front end; la otra mitad es oír algo. rox conecta hacia fuera con un servidor [Icecast](@icecast) como cliente de origen y empuja el flujo procesado, codificado a MP3, al punto de montaje que le indiques. La toma viene después de la cadena de procesado, así que la emisión es exactamente lo que reciben los altavoces, ecualizador incluido.
    .p2 = La dirección es la gracia. rox conecta hacia fuera, nunca sirve: el punto de montaje, los oyentes y la cara de red son todos de Icecast. Un servidor inalcanzable tira los trozos al suelo antes que tocar la reproducción local, y el emisor se reconecta a su propio ritmo mientras la configuración siga ahí.

ctl-build = Lo que eso abre
    .p1 = Cada pieza es útil por sí sola. Un demonio de teclas multimedia o un widget de barra de estado son el socket y unas pocas líneas. Un controlador físico, un stream deck o una rueda en un microcontrolador, es `transport.*` desde cualquier cosa que alcance un socket. El modo quiosco para una sala de escucha son los métodos de cola y `event.track` moviendo una pantalla.
    .p2 = Júntalas y rox es el backend de un montaje de streaming personal: transporte y cola por el socket, el audio incrustado desde el punto de montaje de Icecast, y un front end que escribes en lo que quieras, con tu biblioteca sonando en la máquina que la guarda.

ctl-honest = Dónde está la línea
    .body = El socket se queda en local; ese es el modelo de seguridad. El acceso remoto lo añades tú en tus propios términos, un reenvío SSH o un proxy inverso delante de Icecast. Dos cosas más con las que contar: un rox en pausa deja la emisión sin datos hasta que vuelve la reproducción, e Icecast se instala aparte, el coste de que rox no traiga un servidor.

ctl-closer = Trae un cliente de socket
    .body = El socket está encendido allá donde corra rox, `rox-mcp` viaja junto a la aplicación, y la página de MCP en los ajustes tiene la línea de configuración para tu cliente. `rox ctl` también va en la aplicación, tras su propio interruptor en Ajustes > Aplicación.

## Plugins

plg-title = Plugins para rox: trae cualquier fuente de música a tu reproductor
    .description = Los plugins de rox traen fuentes de música de fuera al reproductor, y los renderizadores dibujan imágenes dentro. Cómo se instalan los dos, qué retiene el espacio aislado, qué apruebas, y cómo escribir el tuyo.
    .image-alt = El logo de rox sobre la frase en inglés: bring the rest of your music in. Debajo, el reproductor rox explorando el plugin de Internet Archive, con una fila de sus lanzamientos más descargados
plg-breadcrumb = Plugins
plg-h1 = Trae el resto de tu música
    .lede = Un plugin trae una fuente de música externa a rox. rox la explora, la busca, la reproduce sin huecos y conserva lo que le pidas, en los mismos paneles y la misma cola que los archivos de tu disco.

plg-what = Qué es un plugin
    .p1 = Un plugin es un manifiesto y un programa, empaquetados en un solo archivo `.roxp`. El programa puede ser un script con su intérprete, como Python 3 o Node, o un binario nativo, y habla con rox por su entrada y salida estándar. rox lo arranca la primera vez que algo lo necesita y lo reinicia si se cae. Cinco caídas en diez minutos lo detienen hasta que lo apagas y lo vuelves a activar.
    .p2 = Lo que puede hacer un plugin es una lista corta: listar y buscar en un catálogo, sincronizar colecciones con tu biblioteca, servir audio, llevar una radio, enlazar a sus propias páginas web, añadir entradas a los menús de sus pistas y añadir paneles predefinidos con su nombre. También puede dar letras, búsqueda de etiquetas e información de artistas para cualquier pista de tu biblioteca, con o sin fuente propia. No puede ejecutar código en la ventana de rox, cambiar el aspecto de rox ni meterse en otros paneles. Dibujar imágenes es cosa de un renderizador, más abajo en esta página.

plg-install = Instalar uno
    .p1 = Activa Activar plugins arriba en Ajustes > Plugins, pulsa Instalar y elige el `.roxp` del plugin. Abrir el archivo desde tu gestor de archivos o soltarlo en la ventana de rox hace lo mismo. El plugin aparece apagado en la página de Plugins, e instalar no ejecuta nada.
    .p2 = Para actualizar un plugin, instala su `.roxp` nuevo. Sustituye al anterior y se apaga hasta que lo vuelves a activar, y entonces la tarjeta muestra qué cambió. Desinstalar, la papelera de su fila, mueve el paquete a la papelera del sistema y borra las pistas, colecciones sincronizadas y ajustes del plugin. Lo que el plugin guardó en su propia carpeta de datos se queda.
    .p3 = Un plugin también puede ser una carpeta normal dentro de la carpeta de plugins, que abre Mostrar carpeta. Es el camino para escribirlo: rox carga una carpeta igual que carga un paquete, y el botón de empaquetar la convierte en uno cuando está lista para compartir.

plg-browse = Explorar una fuente
    .p1 = Cada plugin en marcha tiene una entrada en Añadir panel > Plugins, que abre un panel de Fuentes externas sobre su fuente. El panel lista las carpetas, listas y álbumes del plugin, busca, muestra carátulas y carga más según te desplazas. La página de inicio de un servicio aparece en el nivel superior del panel, así que está ahí sin necesidad de un clic.
    .p2 = Lo demás que muestre el panel depende del plugin. Unas fichas sobre una lista cambian entre las vistas del plugin, como una búsqueda reducida a álbumes. Los estantes de carátulas se desplazan de lado, y una página que solo tiene carátulas se pliega en una cuadrícula. Las columnas que el servicio conoce y tus etiquetas no, como un número de descargas, se ordenan con un clic en su cabecera. Mientras suena una de las pistas del plugin, el nivel superior la muestra junto con lo que viene después.
    .shot = El plugin de ejemplo de Internet Archive en un panel de Fuentes externas: un aviso arriba, filas para explorar, un estante de carátulas de publicaciones, y columnas de descargas y año.
    .caption = El [ejemplo de Internet Archive](@plugin-archive), explorando publicaciones con Creative Commons de la colección de netlabels del Archive. Está en el repositorio de rox, listo para copiar.

plg-play = Reproducir y conservar
    .p1 = Las pistas de un plugin entran en la cola, las listas y el historial como tus propios archivos, y suenan sin huecos una tras otra. Una pista que se corta a medias se reconecta y sigue por el mismo punto. Un flujo en directo de un plugin tiene pausa y búfer de rebobinado, como una emisora de radio.
    .p2 = Reproducir una pista no la añade a tu biblioteca; Añadir a la biblioteca sí la conserva. Pasa el ratón por una colección y pulsa su marca de verificación para conservarla entera. Se sincroniza en tu biblioteca, sigue a la colección según cambia, y se abre desde ahí aunque el plugin esté parado o no haya red.
    .p3 = Abrir en el navegador y Copiar enlace llevan a la página de una pista o un álbum en el servicio, desde cualquier sitio donde sus pistas aparezcan en rox. El scrobbling está apagado a menos que el plugin lo pida, y entonces es un interruptor en la fila del plugin.

plg-radio = Radio
    .p1 = Un plugin con radio añade Reproducir algo parecido a sus pistas, álbumes, listas y artistas. Un álbum, una lista o un artista suena primero con sus propias pistas, mientras que una pista solo sirve de punto de partida para la emisora y no suena en ella. Luego las elecciones del servicio siguen la cola a medida que se agota. El orden aleatorio pasa a Parecido, y para las pistas del plugin funciona sin el análisis acústico de tu biblioteca. Un álbum que reproduces desde el panel continúa igual al terminar, en vez de pasar a tu biblioteca local.
    .p2 = Las pistas de la radio suenan por el propio motor de rox como cualquier otra pista. No se unen a tu biblioteca, la emisora se salta lo que ya sonó en esta sesión, y sigue tras reiniciar. Apaga Seguir reproduciendo en Ajustes > Reproducción y la cola se para al final.

plg-trust = Qué estás aprobando
    .p1 = Un plugin nuevo aparece apagado. Activarlo es la aprobación, y la tarjeta que confirmas dice qué añade el plugin a rox, qué programas usa y si están en este ordenador, y cómo se ejecuta: aislado, con cada cosa que pide más allá del aislamiento como una fila propia, o con tus permisos.
    .p2 = La aprobación cubre los archivos del paquete, mediante un hash de cada uno de ellos, y cómo dijo la tarjeta que se ejecuta: el nivel de aislamiento, cada petición y lo que el núcleo de este sistema puede imponer. Un cambio en cualquiera de esas cosas apaga el plugin hasta que lo apruebas de nuevo, y también una lista de hosts cambiada. Cuando cambian sus archivos, su fila muestra Cambiado en el disco, y entonces la tarjeta muestra qué cambió en el manifiesto. La aprobación se guarda por máquina, así que un archivo de ajustes copiado no trae la decisión de otra persona.
plg-sandbox = El espacio aislado
    .p1 = Un plugin se ejecuta en un espacio aislado salvo que su manifiesto pida ejecutarse fuera. Puede leer y ejecutar sus propios archivos, guardar archivos en una carpeta de datos y una carpeta personal que rox le crea, y usar las bibliotecas y programas del sistema. No puede leer tus archivos ni los datos de rox, usar la red, llegar a tu escritorio ni enviar señales a rox. En Linux lo impone el núcleo mediante Landlock y un filtro seccomp, en macOS un perfil de Seatbelt y en Windows un AppContainer propio del plugin.
    .p2 = Todo lo demás, el plugin lo pide en su manifiesto, y cada petición es una fila en su tarjeta: la red, las carpetas de tu biblioteca, tus propias carpetas como Música o Imágenes, o una carpeta que eliges en sus ajustes. Las carpetas son de solo lectura. Un plugin que necesita la red suele nombrar los hosts con los que habla. rox le deja entonces una sola salida, un proxy dentro de rox. El proxy le deja llegar a esos hosts y a nada más, y rechaza un nombre de la lista que apunte a una dirección de tu propia red. Lo que el plugin intentó alcanzar y por qué se rechazó aparece en su fila.
    .p3 = Un plugin que pide toda la red puede llegar a cualquier ordenador, y su tarjeta lo dice. Bajo la fila de la red, la tarjeta también dice qué podría enviar el plugin allí, a partir de lo que rox le da, como lo que buscas y reproduces a través de su fuente, lo que escribes en sus ajustes y las etiquetas de las pistas que se le pide consultar.
    .p4 = Un plugin puede pedir en cambio ejecutarse sin aislar, con tus permisos. Su tarjeta lo dice con su aviso más fuerte y su fila muestra Sin aislar. Eso está pensado para lo que el espacio aislado no puede contener, como un programa auxiliar que necesita el llavero o un dispositivo.
    .p5 = En Linux, un núcleo demasiado antiguo para parte del espacio aislado sigue imponiendo el resto, y la tarjeta nombra cada cosa que no puede impedir, incluido llegar a hosts fuera de la lista cuando el núcleo no puede darle al plugin una red propia. Un núcleo sin Landlock no puede aislar nada, y ahí la tarjeta dice que el plugin se ejecutará con tus permisos. En Windows, rox no puede aislar nada si su carpeta de datos está en una unidad FAT, exFAT o de red, y ahí la tarjeta dice lo mismo.

plg-elsewhere = En macOS y Windows
    .body = El espacio aislado limita un plugin a lo que lista su tarjeta en Linux, macOS y Windows por igual, y en ninguno de los tres llega a un host que no nombra. Windows tiene dos huecos, y la tarjeta nombra los dos: ahí el espacio aislado no puede impedir que un plugin lea el registro o cualquier cosa en una unidad FAT o exFAT. rox no trae plugins para ningún servicio, y los cuatro de su repositorio son ejemplos.

plg-renderers = Renderizadores
    .p1 = Un renderizador es un programa que dibuja una imagen dentro de rox. La idea viene de Spout en Windows y Syphon en macOS, que el software de VJ usa para pasar vídeo en directo de un programa a otro: un programa dibuja los fotogramas y otro los muestra. rox lleva esos fotogramas por un canal propio, así que un renderizador se escribe para rox. Recibe memoria compartida donde dibujar fotogramas, las señales de la música y la posición de reproducción, y rox muestra lo que dibuja. Viene como un archivo `.roxr`, aparece en su propia página de Renderizadores en los ajustes, y tiene un interruptor propio al que no llega Activar plugins. No añade nada a tu biblioteca y nunca toca el audio.
    .p2 = Dibuja en uno de tres sitios. Un panel Renderizador se acopla, va en pestañas y se separa como cualquier panel. Un destino de render es un elemento en un [lienzo](/music-visualizer) que se mueve, se escala y se inclina con el resto. Fondo de renderizador, en Ajustes > Apariencia, pone uno detrás de todos los paneles como fondo de la ventana. Cada panel y cada destino ejecuta su propia copia del renderizador, solo mientras está en pantalla, y rox nunca arranca uno al iniciarse.
    .p3 = Instalar y activar funcionan como con un plugin, con la misma tarjeta. Un renderizador se ejecuta en el mismo espacio aislado, con la tarjeta gráfica y una carpeta de caché propia, y puede pedir la red o carpetas de solo lectura. La tarjeta también lista lo que rox le dará: las señales, la posición de reproducción y tu puntero mientras está sobre la imagen, y si lo pide, los colores de tu tema, la portada que suena y el espectro y el tempo de la música. El espectro es lo fuerte que suena cada frecuencia, nunca el sonido en sí.
    .p4 = Hay dos ejemplos en el [repositorio](@renderer-examples). bars es un solo archivo de Python con la biblioteca estándar, y plasma es un programa en Rust con ajustes que puedes cambiar en un destino de render. La [guía de renderizadores](@renderer-guide) cubre el manifiesto, el protocolo y la memoria compartida.

plg-addons = Complementos
    .p1 = Aplicación > Complementos en rox explora espacios de trabajo, renderizadores y plugins que se revisaron antes de listarse. Instalar descarga uno, lo comprueba contra el tamaño y la suma SHA-256 que indica el listado, y lo pasa por el mismo camino que un archivo abierto desde el disco, con la misma tarjeta. Nada se aplica ni se activa hasta que lo dices.
    .p2 = Las pestañas Renderizadores y Plugins listan paquetes aislados, con el acceso a la red indicado en cada entrada. Un paquete que se ejecuta con tus permisos solo aparece tras un filtro que los cuenta, y el filtro está apagado cada vez que se abre la ventana.
    .p3 = El mismo listado está en la web en [addons.rox.music](@addons), donde cada paquete tiene un enlace de instalación. El enlace abre la ventana Complementos en rox en ese paquete y te deja a ti pulsar Instalar. Con Buscar actualizaciones activado, rox mira una vez al día si hay versiones nuevas de lo que instalaste desde ahí.

plg-write = Escribe el tuyo
    .p1 = Un plugin habla JSON-RPC, un mensaje por línea por la entrada y salida estándar, así que vale cualquier lenguaje que lea y escriba líneas. La [guía de plugins](@plugin-guide) cubre el manifiesto, el espacio aislado, cada método, los tiempos de espera y cómo llega el audio al reproductor. El botón Guía de plugins de la página de Plugins la abre para la versión que estás usando.
    .p2 = Hay cuatro ejemplos en el [repositorio](@plugin-examples), todos en Python sin nada más allá de la biblioteca estándar, y cada uno se ejecuta en el espacio aislado pidiendo solo lo que usa. tones genera tonos senoidales y acordes, no pide nada, y es el ejemplo para aprender el protocolo. Internet Archive usa todas sus partes opcionales contra un catálogo real, con estanterías de inicio, vistas, columnas, radio y enlaces, y lista los hosts a los que llega. Lyrics Folder no tiene pistas propias y responde con letras para cualquier pista de tu biblioteca desde una carpeta de archivos `.lrc`, la carpeta que fijas en sus ajustes. Tone Lists es una fuente con listas que puedes crear, renombrar y editar, guardadas en un archivo que hace las veces de servicio.
    .p3 = Escribe un plugin como una carpeta dentro de la carpeta de plugins. El modo desarrollador en su fila aprueba tus propios cambios hasta que cierras rox y reinicia el plugin cada vez que guardas, aunque un cambio en lo que declara el manifiesto lo sigue apagando. El botón de empaquetar, a su lado, escribe la carpeta en un `.roxp` para compartir.
    .p4 = `rox --check` lee un paquete igual que al instalarlo e imprime su nivel de aislamiento, lo que pide y su tarjeta como texto, sin abrir ninguna ventana. Cada parte más reciente del protocolo es opcional. rox lista las que admite cuando el plugin arranca, así que un plugin nunca tiene que mandar algo que un rox más antiguo rechazaría.

plg-limits = Dónde se paran los plugins
plg-limit-scope = Los plugins traen fuentes, letras, búsqueda de etiquetas, información de artistas y acciones de menú, y los renderizadores dibujan imágenes. Ninguno procesa audio ni ejecuta código en la ventana de rox, así que un componente de foobar2000 que añadía un DSP o un tipo nuevo de panel no tiene equivalente.
plg-limit-signin = Un plugin aislado no puede abrir un navegador, usar el llavero ni esperar un inicio de sesión en un puerto local. rox abre los enlaces de un plugin en tu navegador cuando los pulsas, así que iniciar sesión pasa por un enlace, un código de dispositivo o un token que pegas en sus ajustes.
plg-limit-python = Los plugins con script necesitan Python 3 en la máquina. La mayoría de instalaciones de Linux lo tienen, y Windows y macOS normalmente no.
plg-limit-flatpak = El Flatpak no ve los programas instalados en el sistema anfitrión. Incluye Python 3, así que un plugin que solo necesite la biblioteca estándar funciona tal cual. Cualquier otra cosa tiene que venir en la propia carpeta `bin` del plugin.
plg-limit-macos = Una app de Mac abierta desde Finder o el Dock no recibe el PATH de tu shell, así que los programas instalados con Homebrew aparecen como ausentes hasta que añadas la carpeta de Homebrew a Carpetas de programas en Ajustes > Plugins.
plg-limit-windows = En Windows, a un plugin nativo guardado como carpeta no se le pueden sustituir los archivos mientras se ejecuta, así que apágalo antes de actualizar la carpeta. Un paquete no lo necesita: su versión nueva se desempaqueta junto a la copia en marcha.

plg-closer = Prueba uno
    .body = Descarga rox, activa Activar plugins en Ajustes > Plugins, pulsa Mostrar carpeta y copia dentro la carpeta del [ejemplo de Internet Archive](@plugin-archive). Necesita red y ninguna cuenta, y solo llega a los hosts propios de Internet Archive.

## Stream

strm-title = Streaming en rox: Subsonic, radio e Icecast
    .description = Cómo rox reproduce un servidor Subsonic y la radio por internet junto a tus archivos, rebobina y guarda lo que suena en una emisora, lo scrobblea y emite su propia salida a Icecast.
    .image-alt = El logo de rox sobre la frase en inglés: music that isn't on your disk. Debajo, el búfer de una emisora de radio dibujado como una fila de canciones, con el cabezal de reproducción 4 minutos y 48 segundos por detrás del directo

strm-h1 = Música que no está en tu disco
    .lede = Un servidor Subsonic, una emisora de radio y el catálogo de un plugin llegan a la misma biblioteca, cola e historial que tus archivos. Lo que rox reproduce también puede salir a un servidor Icecast.

strm-server = Un servidor Subsonic, en la biblioteca
    .p1 = Abre Ajustes > Biblioteca, pulsa Añadir en Fuentes y elige Servidor Subsonic. Pon una dirección y una cuenta, pulsa Conectar y rox lee el catálogo del servidor en tu biblioteca. Sus álbumes se ordenan, se filtran y se buscan junto a los locales. Sirve cualquier servidor que hable la API de Subsonic, como Navidrome, Gonic o Airsonic, y puedes añadir más de uno.
    .p2 = Al reproducir una pista se le pide al servidor el archivo original y nunca una transcodificación, así que lo que rox decodifica es el archivo que subiste al servidor.
    .p3 = Los corazones y las valoraciones se sincronizan en los dos sentidos. Pasa lo que haya cambiado en cada lado desde la última sincronización, y si cambiaron los dos gana rox. Las listas y las emisoras de radio del servidor llegan con el catálogo. Con Informar de reproducciones activado, el servidor se entera de lo que suena y cuenta una reproducción con el mismo umbral que tus scrobbles.

strm-radio = Emisoras de radio
    .p1 = Pega la URL de un stream en Ajustes > Radio y se convierte en una emisora. Buscar emisoras consulta el directorio de [radio-browser](https://www.radio-browser.info), e Importar emisoras lee una lista desde un archivo M3U, PLS o XSPF.
    .p2 = Las emisoras tienen un panel propio. Mientras suena una, la canción que anuncia aparece en el transporte y entra en tu historial y en tus scrobbles.

strm-rewind = Rebobinar un directo
    .p1 = rox guarda en memoria los últimos quince minutos de una emisora, así que puedes volver al principio de una canción que ya había empezado. Si pausas, la conexión sigue abierta y el búfer sigue llenándose. Reproducir continúa donde lo dejaste e Ir al directo te devuelve al presente.
    .p2 = Búfer del directo, en Ajustes > Reproducción, fija hasta dónde se puede retroceder, de treinta segundos a doce horas, y nunca ocupa más de una décima parte de la memoria del equipo. Tras treinta minutos en pausa rox cuelga, y Reproducir vuelve a entrar en la emisora en directo.

strm-capture = Guardar las canciones que suenan en una emisora
    .p1 = Activa Guardar canciones de fuentes en streaming en Ajustes > Radio. Cada canción que una emisora reproduce de principio a fin se escribe en una carpeta tal como llegó, con la emisora en las etiquetas y con su carátula al lado cuando se encuentra una. Añadir a la biblioteca convierte esa carpeta en una fuente de la biblioteca, y las canciones aparecen con el resto.
    .p2 = Los límites entre canciones salen de los títulos que anuncia la emisora, que llegan unos segundos desfasados respecto al audio, así que una canción guardada puede llevar el final de la anterior. Una canción más larga que el búfer del directo nunca se guarda, de modo que un mix o un podcast se quedan en el aire.

strm-plugins = Todo lo demás, con plugins
    .body = Un plugin trae una fuente que rox no conoce por sí solo. Explora y busca en un catálogo, reproduce de él y puede mantener una colección al día con tu biblioteca. Un directo que venga de un plugin tiene la misma pausa y el mismo rebobinado que una emisora. [Cómo funcionan los plugins](/plugins).

strm-scrobble = Scrobbling
    .body = Last.fm, Libre.fm y ListenBrainz vienen incluidos en Ajustes > Integraciones y comparten un umbral, que es cuánto de una pista tiene que sonar para que cuente. Las canciones de una emisora se scrobblean tal como las anuncia la emisora. Las pistas de un plugin se scrobblean solo si el plugin lo declara y dejas su interruptor activado.

strm-out = Mandarlo al exterior
    .p1 = Emitir a Icecast, al final de Ajustes > Integraciones, convierte a rox en un cliente fuente. Se conecta a tu servidor [Icecast](@icecast) y le envía lo que suena como MP3 de 96 a 320 kbps, con el artista y el título de cada canción. El punto de montaje, los oyentes y todo lo de la red corresponden a Icecast.
    .p2 = La emisión se toma después de ReplayGain, el fundido encadenado y el ecualizador y antes del control de volumen, así que los oyentes reciben el sonido procesado a nivel completo sea cual sea tu volumen. Si no se puede llegar al servidor, rox reintenta cada cinco segundos y la reproducción local nunca se retrasa. La [página de control](/control) explica el socket y los eventos que usaría una interfaz a su lado.

strm-limits = Lo que no se cubre

strm-limit-hls = Los streams HLS no se reproducen. Una emisora tiene que ser un único stream continuo por http o https.

strm-limit-offline = Las pistas de un servidor o de un plugin no se guardan para escucharlas sin conexión. El catálogo se puede explorar sin red, y el audio se descarga cuando empieza una pista.

strm-limit-transcode = A un servidor Subsonic nunca se le pide que transcodifique, y no hay ajuste de tasa de bits. Una conexión lenta recibe el archivo completo como cualquier otra.

strm-limit-out = La emisión de salida es MP3 hacia Icecast, por TLS si activas «Conexión cifrada». No hay stream en Opus ni en FLAC, ni salida a AirPlay, Chromecast o DLNA.

strm-aside = Nada de esto pasa por una cuenta de rox, porque no existe. Cada servicio de aquí es un servidor que elegiste tú, con sus credenciales guardadas en tu equipo.

strm-closer = Apúntalo a tu servidor
    .body = rox es libre y de código abierto, con una compilación para Linux, otra para macOS y otra para Windows. [Cómo se hace rox](/how-rox-is-made) enumera todo lo que envía por la red.

## Setups

setup-title = Configuraciones de rox: puesto de etiquetado, reproductor mini, equipo de visuales
    .description = Seis formas de configurar rox para una tarea: un puesto de etiquetado, una sala de escucha, un reproductor mini, un equipo de visuales, un reproductor con mando a distancia y una copia portátil, con los paneles, las ventanas y los ajustes que cada una necesita.
    .image-alt = El logo de rox sobre la frase en inglés: six ways to set it up. Debajo, el panel Salud de la biblioteca del puesto de etiquetado, con cuánto de la biblioteca está etiquetado y qué le falta a cada campo

setup-h1 = Seis formas de configurarlo
    .lede = rox se arma con paneles, ventanas y disposiciones, y los espacios de trabajo que vienen incluidos son puntos de partida. Cada configuración de abajo sirve para una tarea, con los paneles, las ventanas y los ajustes que la forman.

setup-tag = Un puesto de etiquetado
    .p1 = Empieza por Salud de la biblioteca, en el menú Biblioteca. Cuenta lo que falta en toda la colección: títulos, artistas, álbumes, géneros y años, carátulas, huecos en la numeración de pistas de un álbum, duplicados, ReplayGain y nombres de ordenación. Mostrar estos, en una ficha, lista las pistas que hay detrás de su número.
    .p2 = Selecciónalas y elige Editar etiquetas, o pulsa Alt+Enter. La vista Tabla pone cada archivo en una fila. Deducir rellena campos a partir del nombre del archivo con un patrón como `%artist% - %title%`, buscar y reemplazar admite una expresión regular, y Consultar compara una pista con [MusicBrainz](@musicbrainz) y te hace confirmar cada campo antes de escribirlo. Cada guardado va a una copia que se vuelve a leer y se verifica antes de que sustituya tu archivo.
    .p3 = Renombrar archivos remata el trabajo. Su patrón predeterminado es `%albumartist%/%album%/%track% - %title%`, y una `/` en un patrón crea carpetas desde la raíz de la biblioteca.
    .tiles-alt = Salud de la biblioteca. Un anillo muestra un 30% de las pistas con todas las etiquetas, unas barras cubren título, artista, álbum, género y año, y unas fichas cuentan las pistas sin género, año, valoración, nombre de ordenación, ReplayGain o tempo, con botones que listan esas pistas o rellenan los huecos.
    .form-alt = El formulario del editor de etiquetas para las pistas de un álbum. Artista, Artista del álbum, Álbum y Año tienen un valor cada uno, y Título y N.º de pista dicen Varios valores.

setup-listen = Una sala de escucha
    .p1 = El espacio de trabajo Default tiene una disposición Cinema tras un botón propio. Cambia los paneles por un lienzo de 1920 por 1080 con Milkdrop, la letra sincronizada y la carátula, y la biblioteca en un cajón que se abre cuando el puntero llega al borde inferior. El mismo botón vuelve atrás.
    .p2 = Milkdrop reproduce presets `.milk` y rox incluye dieciocho propios. Su ventana de presets nombra tres paquetes que merecen la pena, y Carpetas de presets acepta cualquier carpeta donde ya los tengas. Diffuse es la sala más tranquila: el álbum que suena sobre un baño de su propia carátula, con la biblioteca en un cajón a la derecha.
    .alt = La disposición Cinema. Un preset de Milkdrop llena la ventana detrás de la carátula del álbum que suena, con la barra de posición, el espectro y la forma de onda debajo.

setup-mini = Una esquina de la pantalla
    .p1 = Seis de los espacios de trabajo incluidos traen una disposición mini, y el botón de reproductor mini de la barra de menús alterna entre ella y la completa. Cada disposición recuerda el tamaño de su ventana, así que la mini vuelve con el tamaño en que la dejaste. La de Llama es una franja de 510 por 216 y la de Metro es una carátula de 320 por 440 con sus controles.
    .p2 = Reproductor mini siempre encima, en Ajustes > Aplicación, lo mantiene sobre las demás ventanas. En Wayland eso necesita KWin y una instalación fuera de Flatpak.
    .metro-alt = La disposición mini de Metro: la carátula del álbum sobre el título de la pista, una barra de posición y tres botones de transporte.
    .llama-alt = La disposición mini de Llama: un título que se desplaza, una carátula pequeña junto a un espectro, una barra de posición, los botones de transporte y un control de volumen.

setup-stage = Un equipo de visuales
    .p1 = Pon un panel Lienzo en una disposición y construye en él la imagen con imágenes, texto, shaders, paneles en vivo y renderizadores, sobre un escenario que empieza en 1920 por 1080. Saca señales del audio, como una banda, un nivel, un ataque o el pulso, y envíalas a la posición, la rotación, la escala o la opacidad de un elemento. Con el Modo de diseño activado, Sacar a ventana le da al panel una ventana propia. Desactiva Decoraciones del sistema y Barra de título de las ventanas secundarias con Ventanas secundarias sin marco activado, y esa ventana no tiene ningún marco.
    .p2 = En Windows y macOS un panel puede ir directo a otro programa. Enviar a Spout o Enviar a Syphon, en los ajustes del panel, lo muestra en OBS con fondo transparente y sigue enviando mientras rox está minimizado. Se pueden enviar los paneles de letra, carátula, info de la pista, espectro y shader. Linux no tiene nada equivalente, así que allí OBS captura la ventana sacada.
    .alt = El Modo de diseño en una disposición de lienzo. El elemento de la carátula está seleccionado con sus tiradores a la vista, y el inspector del lienzo lista todos los elementos por encima del ancla, la posición y el tamaño del seleccionado.

setup-remote = Un reproductor con mando a distancia
    .p1 = rox escucha en un socket local desde que arranca, y cualquier cosa que pueda abrir un socket puede manejarlo: un widget de barra de estado, un stream deck, un script con temporizador. Las teclas multimedia llegan por MPRIS en Linux y por los controles del propio sistema en Windows y macOS. Quedarse en la bandeja mantiene la música sonando con todas las ventanas cerradas.
    .p2 = La [página de control](/control) tiene el protocolo, los eventos que envía y el servidor MCP.

setup-portable = Un reproductor en una memoria USB
    .body = Activa Modo portátil en Ajustes > Aplicación y rox copia sus ajustes, su biblioteca y sus cachés en una carpeta `rox-data` junto al ejecutable, y en el siguiente arranque funciona desde esa carpeta. Un archivo vacío llamado `portable` junto al ejecutable hace lo mismo, y `--portable` lo hace para una sola ejecución. La [página de descarga](/download) tiene las compilaciones que no necesitan instalador.

setup-share = Pasárselo a alguien
    .p1 = «Exportar espacio de trabajo», en el menú Espacio de trabajo, escribe el aspecto que tienes en pantalla en un único archivo `.roxw` con sus disposiciones, su paleta, sus fuentes, sus imágenes, sus shaders y sus señales, y hasta seis capturas para su ficha. Para uno guardado, usa Exportar en su fila de Ajustes > Espacio de trabajo. Un aspecto que empezó siendo de otra persona sale como versión propia que cita el original.
    .p2 = Algunas cosas se quedan en tu equipo: la biblioteca, el mapa de teclas, los tamaños y las posiciones fijadas de las ventanas, y el interruptor que envía un panel a otro programa. Los plugins y los renderizadores se nombran en el archivo, y rox se ofrece a buscarlos cuando alguien lo abre.

setup-closer = Empieza por uno de los incluidos
    .body = rox trae { workspace-count } espacios de trabajo, y la barra al pie de esta página pone el sitio con el aspecto de cada uno.

## /benchmarks

benchmarks-title = Benchmarks de rox frente a otros reproductores de música
    .description = Tiempo de arranque, memoria, CPU en reposo y primera importación de rox y otros diez reproductores de música en Linux y Windows, con 10.000 y 60.000 pistas. Cada ejecución se puede descargar en CSV.

benchmarks-h1 = Cómo queda rox al medirlo
    .lede = Siete reproductores en Linux y cinco en Windows, con 10.000 y 60.000 pistas, en un SSD y en un disco duro. Los ejecuté todos yo, en un solo PC, con el mismo montaje. Elige tu sistema y una biblioteca, y después señala cualquier reproductor para ver sus ejecuciones.

# Las cinco siguientes son cada una la sección de una cifra. El título es el nombre de la cifra en el bloque de arriba.
benchmarks-window = Desde que se inicia el reproductor hasta su primera ventana. La biblioteca ya está importada, así que esto es lo que cuesta cada arranque normal.
benchmarks-loaded = Una ventana todavía no es un reproductor que puedas usar. Esto va desde el arranque hasta el comienzo de los primeros tres segundos en los que el reproductor usa menos del 5% de un núcleo y lee menos de 1 MB del disco.
benchmarks-memory = Memoria medio minuto después del arranque, con la biblioteca cargada y nada sonando. En Linux es PSS de todos los procesos que inicia el reproductor. En Windows es el conjunto de trabajo privado. Son medidas distintas, así que compara los reproductores dentro de un mismo sistema.
benchmarks-idle = La parte de un núcleo que usa un reproductor durante 30 segundos con la ventana visible y nada sonando. Un reproductor que sigue redibujando o sondeando mientras no haces nada se nota aquí. El medio minuto empieza justo después de cargar, así que también recoge el trabajo que un reproductor deja para entonces. rox lo aprovecha para revisar la miniatura guardada de cada álbum, y por eso su cifra crece con la biblioteca. Una vez hecho eso, usa el 0,002% de un núcleo con 60.000 pistas.
benchmarks-import = El reproductor se apunta a una biblioteca que nunca ha visto. El reloj se para cuando la CPU y el disco llevan diez segundos quietos. Antes se vaciaron de la memoria los archivos de música, así que todos los reproductores leen del disco. No todos leen lo mismo: algunos se saltan las carátulas y algunos no encuentran todas las pistas.

# Una línea sobre cada gráfico. $value es la cifra de rox, $rank es benchmark-rank, $player el vecino y $other su cifra.
benchmarks-verdict-first = rox: { $value }, { $rank }. Le sigue: { $player } con { $other }.
benchmarks-verdict-behind = rox: { $value }, { $rank }. Por delante: { $player } con { $other }.

benchmarks-reads = Lo que lee una importación
    .body = Una importación que termina rápido y se deja pistas no ha terminado. Esta es otra vez la primera importación de cada reproductor, con cuánto leyó y cuántas pistas acabó teniendo. Linux lee más por adelantado en un disco duro que en un SSD, así que la misma importación lee más de un disco duro.
    .time = Importación
    .cpu = Tiempo de CPU
    .read = Leído del disco
    .tracks = Pistas encontradas

benchmarks-method = Cómo se midió
benchmarks-method-machine = **La máquina.** Un PC con Ryzen 9 5950X, con Linux y Windows 11. En Linux los reproductores corrieron en una pantalla Wayland de 1920x1080, sin red y sin servidor de sonido. En Windows corrieron en una pantalla de 5120x1440 a 240 Hz.
benchmarks-method-libraries = **Las bibliotecas.** La grande son 59.879 pistas. La pequeña son 10.000 pistas en 812 carpetas enteras sacadas de ella al azar. Ocupa 107 GB: 79,4% MP3, 13,6% M4A y 7,0% FLAC.
# Después de la frase va uno de .all, .both y .one, y luego .linux. $system es Linux o Windows.
benchmarks-method-drives = **Los discos.** Un SSD y un disco duro, con los mismos archivos.
    .linux = En Linux, el SSD de la biblioteca pequeña y el de la grande son dos discos NVMe, y el segundo está cifrado.
    .windows = En Windows, el SSD es un disco externo por USB.
    .all = Cada reproductor se midió con las dos bibliotecas en los dos discos.
    .both = En { $system }, cada reproductor se midió con las dos bibliotecas en los dos discos.
    .one = En { $system }, la biblioteca pequeña estaba en el SSD y la grande en el disco duro.
benchmarks-method-launches = **Arranques.** Cada cifra es la mediana de cinco arranques con la biblioteca ya importada. Señala un reproductor en cualquier gráfico para ver los cinco.
benchmarks-method-imports = **Importaciones.** Una ejecución cada una, sobre un perfil nuevo. En Linux el reloj empieza al arrancar. En Windows el reproductor ya está abierto, y el reloj empieza cuando empieza su escaneo.
# $versions es una lista de nombres de reproductores y números de versión.
benchmarks-method-versions = **Versiones.** { $versions }.

benchmarks-data = Los datos
    .summary = Una fila por reproductor, sistema, biblioteca y disco: las medianas con las que se dibuja cada gráfico de esta página, con las cifras de importación y la versión de cada reproductor.
    .runs = Una fila por ejecución: cada uno de los cinco arranques y la importación, con su marca de tiempo.

## How rox is made

made-title = Cómo se hace rox
    .description = En qué está escrito rox, cómo se prueba, se mide y se publica, qué envía por la red y quién lo escribe.

made-h1 = Cómo se hace rox
    .lede = rox es una sola base de código en Rust para Linux, macOS y Windows, publicada desde un repositorio público bajo la AGPL. Esta página cuenta qué lleva dentro, cómo llega una compilación hasta ti, qué envía por la red y quién lo escribe.

made-who = Una persona, con herramientas de IA
    .p1 = rox lo escribe una sola persona, y lo escribe con herramientas de IA. Lo estoy haciendo como el reproductor que yo mismo quiero usar, y eso es lo que permite que una persona mantenga el ritmo de versiones y responda rápido a los comentarios. El producto y la experiencia de uso son míos, y todo lo que entra corre primero con mi propia biblioteca.
    .p2 = Si eso te echa para atrás, no pasa nada. Los pull requests son bienvenidos, escritos a mano o con tu propio agente, y la revisión trata los dos igual.

made-stack = De qué está hecho
    .p1 = La interfaz es [gpui](@gpui), el toolkit dibujado por GPU que hay detrás del editor [Zed](@zed), fijado a una versión y parcheado en el propio árbol donde rox necesita algo que upstream no ha publicado. No lleva ningún motor de navegador dentro.
    .p2 = La decodificación es Symphonia, con decodificadores aparte en Rust puro para Opus, WavPack, Monkey's Audio y Musepack. La salida pasa por cpal, con modos exclusivos escritos contra ALSA, WASAPI y CoreAudio. La biblioteca es un archivo SQLite que se lee a columnas en memoria, así que ordenar y buscar nunca van a disco. Las etiquetas las leen y las escriben con Lofty. Milkdrop es libprojectM, compilado desde el código fuente y enlazado.

made-measure = Medido, y luego apuntado
    .p1 = Los [benchmarks](/benchmarks) son míos: once reproductores en una máquina, siete en Linux y cinco en Windows, con las mismas dos bibliotecas y el mismo montaje. Cada ejecución está en esa página como archivo CSV.
    .p2 = El repositorio lleva un banco de escala propio, que carga, busca, filtra y ordena una biblioteca generada de un millón de pistas.

made-gates = De un commit a una descarga
    .p1 = Cada pull request y cada push a main se formatea, se pasa por el linter con las advertencias como errores y se ejecuta por la batería de pruebas en Linux. Una versión parte de un main en verde. Se compila para las tres plataformas, firma las compilaciones de macOS y Windows, notariza la de macOS y publica una suma de comprobación para cada archivo. El actualizador de rox rechaza una descarga que no coincide con su suma de comprobación.
    .p2 = Una versión candidata pasa por los mismos pasos y se publica como prelanzamiento. Solo te llega con Incluir versiones candidatas activado.

made-sandbox = Los complementos se ejecutan en un espacio aislado
    .body = Un plugin o un renderizador es un programa aparte, y rox lo arranca dentro de un espacio aislado: Landlock y seccomp en Linux, un perfil de Seatbelt en macOS, un AppContainer en Windows. No puede leer tus archivos ni llegar a la red salvo que su tarjeta lo diga, y nada se ejecuta hasta que lo activas. Activarlo aprueba exactamente los archivos que contiene, por su hash, así que un archivo cambiado lo vuelve a desactivar. [Plugins y lo que traen](/plugins) tiene el detalle, con las dos lagunas de Windows incluidas.

made-network = Lo que envía
    .p1 = rox no tiene cuentas, ni telemetría, ni informes de fallos. Reproducir y explorar tus propios archivos nunca toca la red.
    .p2 = Le pregunta a GitHub una vez al día si hay una versión nueva, algo que se puede desactivar desde la ventana de bienvenida y desde los ajustes, y no descarga nada hasta que se lo dices. Las búsquedas de letras, carátulas y etiquetas solo se hacen cuando las pides, salvo que actives «Buscar al empezar una pista» para las letras o «Sugerir carátulas que faltan». El scrobbling, un servidor Subsonic, una emisora y un plugin hablan cada uno con el servicio que conectaste.
    .p3 = El análisis acústico que hay detrás de Parecido se hace en tu equipo, y el socket de control es local. Las funciones de IA y el servidor MCP están apagados hasta que los activas.

made-languages = Diez idiomas
    .body = La aplicación y esta web vienen en inglés, alemán, francés, italiano, español, portugués de Brasil, ruso, ucraniano, japonés y chino simplificado. Las pruebas fallan cuando a una traducción le falta una cadena, nombra una variable distinta o no tiene una forma de plural que su idioma necesita. Las traducciones se editan en [Weblate](https://hosted.weblate.org/projects/rox/app/) y llegan como pull requests.

made-licence = La licencia
    .body = rox es software libre bajo la [GNU AGPL, versión 3](@license). libprojectM es LGPL y va enlazada con su código fuente disponible, y las fuentes y los iconos incluidos llevan sus licencias al lado en el repositorio. [El código fuente](@repo) está completo, con los parches a sus dependencias incluidos.

made-closer = Léelo, o ejecútalo
    .body = El [repositorio](@repo) tiene el código, las incidencias y las guías de plugins y renderizadores. La compilación es una sola descarga.
