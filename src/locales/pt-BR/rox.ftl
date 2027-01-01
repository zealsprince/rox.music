# rox.music, português do Brasil.
#
# Espelhado de en-CA. O que faltar aqui cai em silêncio para o inglês em tempo
# de execução, por isso scripts/check-locales.ts é o lugar onde as lacunas
# aparecem, e não a própria página.
#
# Nomes de produtos ficam como estão: rox, foobar2000, CaTRoX, NekoRoX,
# MusicBee, Mp3tag, ReplayGain, gpui. Traduz-se o que alguém lê, não o que
# alguém clica ou digita.
#
# "Workspace" aqui é espaço de trabalho, porque é assim que o próprio
# aplicativo chama (crates/rox-i18n/locales/pt-BR). Quem lê sobre espaços de
# trabalho no site precisa reencontrar a palavra nas configurações. Masculino,
# então "o espaço de trabalho CaTRoX", "um dos que já vêm com o rox". O nome do
# placeholder { workspace-count } continua como está.
#
# As aspas são as curvas, “assim”, e nunca as retas. Os números já estão
# localizados (50.000, 0,3 segundo, 100%); mantenha assim.

## Moldura

skip-to-content = Pular para o conteúdo

nav-home = página inicial do rox
nav-main = Principal
nav-download = Download
nav-workspaces = Espaços de trabalho
nav-addons = Complementos
nav-more = Mais
nav-github = rox no GitHub
    .stars = rox no GitHub, { $stars } estrelas

language-picker = Idioma
language-missing = Não achou seu idioma?
theme-toggle = Alternar tema
    .label = Alternar entre o tema claro e o escuro

# A barra fixa no pé da janela. Ela escolhe o espaço de trabalho que dá cor à
# página, e o modo claro ou escuro.
bar-group = Visual da página
bar-workspace = Espaço de trabalho
bar-previous = Espaço de trabalho anterior
bar-next = Próximo espaço de trabalho
bar-shuffle = Escolher um espaço de trabalho aleatório

# Read by a screen reader after the workspace's name on the button in the bar
# that opens the large view of all nine.
bar-browse = Ver os espaços de trabalho

# The button in the large view that puts the site in the workspace on show.
bar-apply = Usar este espaço de trabalho

# Shown in place of bar-apply, and on the hover card, when the workspace on
# show is the one the site is already in.
bar-applied = Em uso

bar-close = Fechar

# One line each on the card that appears over a workspace's colour chip in the
# bar. Short enough to sit under the name in a narrow card.
bar-line-default = O rox recém-instalado: superfícies translúcidas, tintura pela capa desligada.

bar-line-foobar = O layout clássico do foobar2000. Opaco, denso, barra de menus onde sempre esteve.

bar-line-catrox = O skin CaTRoX de foobar2000, recriado.

bar-line-llama = O Winamp do jeito que você lembra. Tahoma, escuro, sem moldura.

bar-line-metro = Painéis planos com tintura pela capa, então a paleta segue a capa.

bar-line-phosphor = Tudo monoespaçado, um terminal que por acaso toca música.

bar-line-critters = O aplicativo inteiro como uma impressão de 1 bit, com dither em cada superfície.

bar-line-diffuse = Só o álbum que está tocando, sobre um banho suave da própria capa.

bar-line-evergreen = Uma página inicial para a sua biblioteca, com o que está tocando à direita.

footer-credit = O rox é feito por [Andrew Lake (zealsprince)](@author) em Rust sobre [gpui](@gpui), o framework de interface por trás do [Zed](@zed). Livre e de código aberto sob a [AGPL-3.0](@license).
footer-nav = Rodapé
footer-source = Código
footer-irc = IRC
footer-irc-direct = Direto
footer-irc-web = Webchat
footer-discord = Discord
footer-bug = Relatar um bug
footer-translate = Ajude a traduzir

## O site em si

# O título que vai para a busca, e não a frase escrita para alguém ler. "Se o
# foobar2000 tivesse sido feito em pleno século XXI" é a frase melhor, e por
# isso fica como h1 e no cartão social, onde tem gente lendo. Ninguém digita
# isso no Google.
#
# O alvo aqui é "alternativa ao foobar2000", uma busca que o rox tem como
# ganhar. "player de música para linux" não se ganha contra vinte anos de
# listinha, e correr atrás disso custaria o único termo que converte. São 59
# caracteres em inglês, para o título caber inteiro na largura que o Google
# mostra. A tradução tem o mesmo orçamento, e largar o nome de uma plataforma é
# o jeito mais barato de abrir espaço.
site-tagline = rox - um player de música nativo para Linux, macOS e Windows

# Menos de 160 caracteres, senão o Google corta no meio da frase. As
# plataformas já estão no título, e é isso que sobra de espaço para dizer o que
# o título não diz.
site-description = Um player nativo para coleções locais grandes e bem etiquetadas. Monte seus painéis, compartilhe temas como arquivos, continue rápido com 60.000 faixas.

# As quatro social cards em static/social/ são o mesmo arquivo para todos os
# idiomas, e a frase está como texto em inglês dentro da imagem. O alt precisa
# dizer o que está escrito lá de verdade, e que está em inglês. Vale igual para
# download-title, workspaces-title e viz-title.
social-image-alt = O logo do rox acima da frase em inglês: the music player you want to use. Abaixo, o player rox com capas de álbuns e uma playlist

# A quantidade de espaços de trabalho que já vêm com o rox, escrita por
# extenso. Um algarismo abaixo de dez no meio de uma frase parece ficha
# técnica, e quais números se escrevem por extenso é decisão de cada idioma,
# então ela acontece aqui. Toda frase que cita a quantidade diz
# { workspace-count } e passa $count adiante.
workspace-count = { $count ->
    [1] um
    [2] dois
    [3] três
    [4] quatro
    [5] cinco
    [6] seis
    [7] sete
    [8] oito
    [9] nove
   *[other] { $count }
}

## Afirmações no grafo de dados estruturados

app-feature-panels = Interface de painéis que você monta, com janelas destacáveis
app-feature-workspaces = Espaços de trabalho compartilháveis que carregam layout, paleta e aparência
app-feature-tagging = Edição profunda de tags com escritas atômicas e edições em lote
app-feature-gapless = Reprodução sem intervalo
app-feature-dsp = Equalizador, crossfade e ReplayGain
app-feature-exclusive = Saída exclusiva bit-perfect
app-feature-lyrics = Letras sincronizadas
app-feature-scrobbling = Scrobbling no Last.fm, ListenBrainz e Libre.fm
app-feature-radio = Rádio pela internet com buffer ao vivo que rebobina
app-feature-subsonic = Sincronização de bibliotecas Subsonic e OpenSubsonic

## Início

# _..._ marca a frase que vai na cor do visual. Mantenha curta: ela fica numa
# linha só, num tamanho enorme.
home-hero = O player de música _que você quer usar._
    .lede = O rox é um player de música gratuito e de código aberto para grandes bibliotecas locais: o foobar2000, se fosse feito este ano. Monte a janela com painéis e compartilhe a configuração inteira num arquivo só.

# Foobar recreates the classic foobar2000 layout. For people coming from foobar2000.
home-hero-foobar = O player de música _com cara de casa._
    .lede = O layout clássico do foobar2000, reconstruído no rox: colunas de filtro por artista e álbum, uma tabela de faixas densa e a barra de menus onde ela sempre esteve. Roda nativamente no Linux, no macOS e no Windows, e o código é aberto.

# CaTRoX recreates a foobar2000 skin, ready to use as it comes.
home-hero-catrox = O player de música _com o skin embutido._
    .lede = O CaTRoX era o skin de foobar2000 que você descompactava para ter um player pronto. O rox traz esse layout reconstruído: a capa desenhada como um CD, os campos de tags à esquerda, os álbuns agrupados com pontos de avaliação. Não há mais nada para instalar.

# Llama is shaped like Winamp. For people who miss it.
home-hero-llama = O player de música _com que você cresceu._
    .lede = O Llama é o Winamp do rox: um deck desenhado em pixels com uma faixa de equalizador e a playlist encaixada embaixo. Ele abre tão pequeno quanto era, e uma tecla dobra o tamanho. Os seus presets do Milkdrop rodam também.

# Metro: flat panels whose palette follows the cover that's playing.
home-hero-metro = O player de música _nas cores do álbum._
    .lede = O Metro são painéis planos e linhas folgadas com a tintura pelas capas do rox ligada, então a paleta inteira segue a capa que estiver tocando. Os álbuns são uma parede de capas, com a biografia do artista que está tocando ao lado.

# Phosphor is a green terminal. Keep "20XX" as it is, a placeholder year.
home-hero-phosphor = O player de música _feito para 20XX._
    .lede = O Phosphor põe tudo em monoespaçado, verde sobre preto: um terminal que por acaso toca música. Por baixo, o rox é um aplicativo nativo em Rust que você controla de um script ou de uma barra de status por um socket local.

# Evergreen looks like the streaming app people already use, and plays your own library.
home-hero-evergreen = O player de música _sem assinatura._
    .lede = No Evergreen, o rox dá à sua própria biblioteca uma página inicial, organizada como um app de streaming: fileiras do que você andou ouvindo e do que acabou de chegar, com o que está tocando à direita. O verde assume o tom de cada capa.

# Critters runs shaders driven by the music over the whole window.
home-hero-critters = O player de música _com pulsação._
    .lede = O Critters imprime o player inteiro em 1 bit: um dither ordenado sobre cada superfície que esmaga com o sub-grave, e uma parede de ruído que se move com a música. Ele é feito com os shaders e os sinais de áudio do próprio rox, então você pode escrever um parecido.

# Diffuse shows only the playing album.
home-hero-diffuse = O player de música _que não perde o foco._
    .lede = O Diffuse reduz o rox ao álbum que está tocando, sobre um banho suave da própria capa dele. A biblioteca, a fila e as letras ficam numa gaveta na borda direita, e os botões somem enquanto o ponteiro está parado.

# A captura de tela ao lado da apresentação se separa nos seus painéis, e os
# botões redondos nas emendas trocam dois vizinhos de lugar.
home-stage = Um espaço de trabalho do rox que dá para desmontar
home-stage-edit = Mover painéis
home-stage-reset = Redefinir painéis
home-stage-swap =
    .x = Trocar esquerda e direita
    .y = Trocar cima e baixo

home-library = Rápido em qualquer tamanho.
    .lede = Medido numa máquina só, ao lado dos players que você escolheria no lugar dele.

home-queue = Uma fila para toda a sua música.
    .body = Comece com um FLAC do seu disco. Ponha na fila um álbum do seu servidor Subsonic. Ou use um plugin para tocar de qualquer outro lugar. No rox, eles tocam um atrás do outro.
    .next = Quando a fila acaba, o Continuar tocando escolhe algo que você deixou de lado. Ponha a ordem de reprodução em Similar e cada música é seguida por outra que soa parecido. A análise roda na sua máquina.
home-queue-plugins = Como os plugins funcionam
home-queue-addons = Encontrar complementos

# Five tabs, each pairing a short story with a real file, command or settings
# dialog from rox. The value of home-int names the section for screen readers.
# Names in code (plugin.json, rox-mcp, rox ctl, file paths) stay as they are.
home-int = Integração
    .tabs = Jeitos de conectar o rox

home-int-plugins = Plugins
    .title = Traga uma fonte sua.
    .body = Um plugin é um programinha que acrescenta ao rox uma fonte de fora, como o catálogo de um serviço e o rádio dele. Ele fala JSON pela entrada e pela saída padrão, então qualquer linguagem serve.
    .trust = Todo plugin é instalado desligado e roda numa sandbox. Este só alcança os hosts que ele nomeia, mais nada.
    .more = Como os plugins funcionam
    .file = O exemplo do Internet Archive, do repositório do rox

# The lettered notes beside the manifest. Play Similar, Open in Browser, Copy
# Link and Download Original are labels in rox's own menus.
home-int-plugins-note =
    .entry = O rox o inicia com python3 e conversa pela entrada e pela saída padrão
    .network = Os únicos hosts que a sandbox deixa ele alcançar
    .radio = Acrescenta a ação Reproduzir similares às faixas, aos álbuns e aos artistas dele
    .links = Acrescenta as ações Abrir no navegador e Copiar link
    .action = Acrescenta a ação Download Original aos menus das faixas dele
    .pack = Empacotado com o script num único arquivo .roxp

home-int-radio = Rádio
    .title = Ouça a música desde o início.
    .body = Cole a URL de um stream em Configurações > Rádio ou escolha uma estação no diretório. O rox guarda na memória o que a estação toca, então dá para pausar, voltar até onde a música começou e pular para o ao vivo quando quiser.
    .capture = Ligue a captura e cada música que a estação toca até o fim é salva numa pasta, com as tags.
    .more = Estações e o buffer do ao vivo
    .alt = O buffer ao vivo de quinze minutos de uma estação, desenhado como uma fita de músicas, com a estação chegando à borda do ao vivo, à direita. A posição atual fica no começo da música anterior à que está no ar, quatro minutos e cinquenta e oito segundos atrás do ao vivo, e as músicas que tocaram até o fim são salvas como arquivos embaixo.

home-radio-fig =
    .buffer = Buffer do ao vivo
    .live = AO VIVO
    .jump = Ir para o ao vivo
    .play = Reproduzir
    .pause = Pausar
    .capture = Captura de músicas
    .on = Ligado
    .off = Desligado
    .head = Posição atual

# Notes under the Radio figure. Live Buffer is rox's own label.
home-int-radio-note =
    .buffer = O Buffer do ao vivo guarda 15 minutos por padrão. Defina de 30 segundos a 12 horas em Configurações > Reprodução
    .marks = As marcas de música vêm do título que a estação anuncia, então uma pode ficar uns segundos fora do lugar
    .capture = A captura guarda os bytes da própria estação, então um stream MP3 salva arquivos MP3. A música em que você entrou é pulada

home-int-subsonic = Subsonic
    .title = Seu servidor, junto dos arquivos.
    .body = Adicione o Navidrome, o Gonic ou qualquer outro servidor Subsonic em Configurações > Biblioteca. Os álbuns dele entram na sua biblioteca, os corações e as avaliações voltam para ele, e o rox toca o arquivo original, nunca uma transcodificação.
    .more = Servidores na sua biblioteca

# rox's own Add a Subsonic Server dialog, redrawn. Every label and placeholder
# is the one rox shows, so match rox's translation where it has one.
home-int-dialog = Adicionar um servidor Subsonic
    .note = Funciona com qualquer servidor que fale a API Subsonic
    .name = Nome
    .name-hint = Casa
    .server = Servidor
    .login = Acesso
    .user = Usuário
    .password = Senha
    .connect = Conectar
    .cancel = Cancelar
    .add = Adicionar

home-int-dialog-note =
    .where = Configurações > Biblioteca, Adicionar em Fontes
    .rest = O endereço do servidor, sem o /rest no fim
    .vault = A senha fica em accounts.json, nunca em settings.json

home-int-mcp = MCP
    .title = Assistente no comando do player.
    .body = O `rox-mcp` vem junto com o app e dá ao Claude, ou a qualquer cliente MCP, o player como ferramentas: buscar na biblioteca, ler e preencher a fila, mexer no transporte. Ele fica desligado até você ativar a opção Ativar recursos de IA em Configurações > Aplicativo e depois a opção Ativar o servidor MCP.
    .more = O MCP e o socket de controle
    .config = Configurações > MCP > Configuração do cliente
    .path = O caminho do rox em Aplicativos no macOS. A página de configurações preenche o da sua instalação.
    .tools = Ferramentas
    .plugins = Esses quatro exigem a opção Deixar clientes MCP usarem plugins

home-int-ipc = IPC
    .title = Controle o player pelo terminal.
    .body = O rox escuta num socket local, um named pipe no Windows, e aceita JSON-RPC de qualquer coisa rodando como você. Nenhuma porta é aberta. `rox ctl` é a linha de comando para desenvolvedores feita para ele. Ela fica desligada até você ativar a opção Ativar o rox ctl em Configurações > Aplicativo. Depois disso cada chamada é um comando, e `--json` entrega a um script a resposta crua.
    .more = Controle e automação
    .file = rox ctl, com o plugin de exemplo Tones sincronizado com a biblioteca
    .method = Método do socket

# Notes under the IPC session. Enable rox ctl and Control Socket are rox's own
# labels.
home-int-ipc-note =
    .gate = Desligado por padrão. A opção Ativar o rox ctl fica em Socket de controle, em Configurações > Aplicativo
    .check = O rox confere a chave a cada comando, então desligá-la recusa o próximo
    .socket = O socket atende o rox-mcp e qualquer outro cliente JSON-RPC de qualquer jeito

# Três abas, cada uma com um desenho que o leitor pode mexer. Nenhuma delas
# toca som. O valor de home-sound também aparece grande na lateral da seção.
home-sound = Áudio
    .tabs = Recursos de áudio

# Link under the ReplayGain and Output tabs to the page about ReplayGain.
home-sound-page = ReplayGain e saída bit-perfect

home-eq = Equalizador
    .title = Acerte o som dos seus fones.
    .body = Ache o seu modelo no AutoEq e comece com uma correção medida para ele. Abaixe um agudo estridente ou dê um pouco mais de peso ao bumbo. Salve o resultado como predefinição.
    .bands = Dez bandas, cada uma com até 12 dB para cima ou para baixo. Arraste uma para qualquer frequência de 20 Hz a 20 kHz e role sobre ela para deixá-la mais larga ou mais estreita.
home-eq-presets = Curvas de EQ de exemplo
home-eq-preset =
    .loudness = Loudness
    .vocals = Vocais
    .flat = Plana
home-eq-plot = Resposta de frequência combinada das dez bandas
home-eq-hint = Arraste uma banda para ver a resposta. Ganhos em dB, frequências em Hz.

# Crossfeed and stereo width, from the Spatial part of the equalizer window.
home-space = Espacial
    .title = Ouça o palco à frente.
    .body = Os fones põem uma guitarra totalmente à esquerda num ouvido e nada no outro. O Crossfeed passa a cada lado um pouco do outro, 0,26 ms atrasado e com passa-baixas em 700 Hz, e o palco vai para a sua frente. A Largura estreita a mixagem em direção ao mono ou a abre além do que era.
    .surround = Para surround virtual, escolha um dos oito perfis HeSuVi embutidos na janela do equalizador ou carregue uma resposta ao impulso sua, de um arquivo WAV.

# A phase scope (goniometer) plots left against right. It heads the drawing.
home-space-scope = Escopo de fase

home-space-correlation = Correlação

home-space-crossfeed = Crossfeed

home-space-width = Largura

home-space-plot = Escopo de fase da mixagem de exemplo depois do crossfeed e da largura

home-space-hint = Uma mixagem de exemplo com uma parte toda à esquerda, outra toda à direita e outra no centro. O mono fica em pé, e uma correlação de +1 quer dizer que os dois lados levam o mesmo sinal.

home-fade = Crossfade
    .title = Emende um álbum no outro.
    .curve = A próxima música entra enquanto a anterior some, por até 12 segundos. É um fade de potência igual, então a emenda mantém o volume: as duas músicas ficam em -3 dB onde as curvas se cruzam.
    .album = Quando você toca faixas seguidas do mesmo álbum, o rox deixa a emenda como está. Um show toca direto, sem cortes.
home-fade-tracks =
    .out = Faixa que sai
    .in = Faixa que entra
home-fade-plot = Duas faixas se sobrepondo num crossfade

# Two buttons: where the next track in the queue comes from.
home-fade-next = Próxima faixa
    .other = De outro álbum
    .same = Mesmo álbum

# A switch named after the rox setting, showing its state.
home-fade-inside = Cruzar dentro dos álbuns
    .on = Ligado
    .off = Desligado

# Under the drawing, followed by a number of seconds.
home-fade-overlap = Sobreposição

home-fade-gapless = Emenda sem intervalo, sem sobreposição

home-gain = ReplayGain
    .heading = Ajuste o volume uma vez.
    .body = O ReplayGain por faixa mantém uma fila no aleatório num nível de audição constante. O modo álbum preserva a diferença entre uma intro baixinha e a faixa alta que vem logo depois.
    .measured = O rox lê as tags de ganho, inclusive os ganhos R128 do Opus, e mede ele mesmo os arquivos sem tag em relação a -18 LUFS. O ajuste Pré-amplificação levanta a biblioteca inteira de volta, e o pico marcado de cada faixa limita o aumento para que nunca sature.
home-gain-levels = Níveis das faixas de exemplo

# The rox setting and its three choices.
home-gain-mode = Nivelar por
    .off = Desligado
    .track = Faixa
    .album = Álbum

home-gain-preamp = Pré-amplificação

# Small tag beside the first two example tracks.
home-gain-album = Álbum

home-gain-hint = Quatro faixas de exemplo, as duas primeiras de um álbum medido em { $album } LUFS. As barras cheias são o que toca, a linha tracejada é a referência de { $reference } LUFS mais o ajuste Pré-amplificação, e um traço marca cada pico. Um valor pontilhado é contido pelo seu pico.

# Output device settings: Exclusive Mode and Sample Rate.
home-out = Saída
    .title = Pule o mixer do sistema.
    .body = A opção Modo exclusivo toma o dispositivo de saída só para o rox no ALSA, no WASAPI e no CoreAudio, e o roda na taxa do próprio arquivo onde o hardware aceitar. No Windows ele ainda está marcado como experimental. O modo Compartilhado toca pelo mixer da área de trabalho, junto com todo o resto.
    .status = O status da saída diz o que o dispositivo aceitou e se algo reamostrou o arquivo. Quando uma taxa precisa mesmo mudar, o rox a converte com um filtro sinc com janela de 128 taps.

home-out-path = Caminho do sinal

home-out-file = Arquivo

home-out-mode = Modo
    .shared = Compartilhado
    .exclusive = Exclusivo

home-out-rate = Taxa de amostragem
    .follow = Seguir o arquivo

# The four boxes of the signal path, after File.
home-out-node =
    .resampler = Reamostrador
    .mixer = Mixer do sistema
    .device = Dispositivo

# Shown in the resampler box when the rates match.
home-out-pass = Passagem direta

home-out-mixer =
    .in = No caminho
    .out = Ignorado

# Over a copy of the status line rox shows in its audio settings.
home-out-example = Status de exemplo

home-out-native = O arquivo em reprodução é de { $rate } Hz, então nada está reamostrando

home-out-resampled = O arquivo em reprodução é de { $rate } Hz, reamostrado para chegar ao dispositivo

home-out-plot = Caminho do sinal do arquivo até o dispositivo

# L is the default keyboard shortcut and stays as it is.
home-ab = Repetir A-B
    .title = Repita o trecho difícil.
    .body = Aperte L onde um trecho começa e de novo onde ele termina. O rox o repete sem intervalo na emenda pelo tempo que você precisar. Um terceiro toque limpa as marcas e a faixa segue tocando.
    .keys = O loop pode ter só um quarto de segundo, e o L pode ser remapeado como qualquer outro atalho do rox.

# Followed by the example track's length.
home-ab-track = Faixa de exemplo

home-ab-start = Início (A)

home-ab-end = Fim (B)

home-ab-loop = Duração do loop

home-ab-plot = A forma de onda de uma faixa de exemplo com o trecho em loop marcado

# Five tabs, each with a looping capture from rox beside it. The value of
# home-composition is also set large down the side of the section. Each tab's
# .title is set very large and should wrap to two lines like the others, so
# keep them about as short. Ember is a renderer and Rings, Mandala and Jets
# are its scenes; Critters is a workspace; Cream of the Crop is a preset pack.
# These names stay as they are. Renderer panel, Canvas panel, Shader panel,
# Rescan, Album Color and Song Theming are names in the rox app: use the app's
# own translation for them.
home-composition = Composição
    .tabs = Tipos de visuais
# O botão embaixo das quatro barras. `.on` aparece enquanto os níveis estão

home-visuals-more = Explore visuais e sinais

home-renderers = Renderizadores
    .title = Renderize a batida.
    .body = Use um programa externo para criar imagens que reagem à música. Mostre o resultado em um painel, em uma tela ou atrás do player.
    .alt = A cena Rings do Ember reagindo a Kosmonaut, da Meganeko
    .more = Como os renderizadores são instalados e rodam

home-canvas = Canvas
    .title = Um palco para a música.
    .body = Posicione painéis, imagens, texto e shaders em profundidades diferentes numa tela. Anime os elementos ao longo do tempo ou em resposta à música.
    .alt = Cinco itens do Canvas em profundidades diferentes sob uma câmera só, sobre um piso que se afasta: uma grade de painéis, uma imagem, um shader, um alvo de renderização e o texto %title%. Uma rota de tempo gira a imagem.

# Labels inside the Canvas figure. Each is the app's own name for the thing.
home-canvas-fig =
    .grid = Grade
    .image = Imagem
    .text = Texto
    .shader = Shader
    .target = Alvo de renderização
    .camera = Câmera
    .fov = Campo de visão
    .stage = Palco
    .time = Tempo
    .sine = Seno
    .rotation-y = Rotação Y

home-milkdrop = Milkdrop
    .title = Presets clássicos, fixados.
    .body = Um painel Milkdrop renderiza presets pela libprojectM, e ele acopla, vira aba e se solta como qualquer outro painel. O mesmo motor roda como fundo atrás de todas as janelas, sobre a capa desfocada.
    .packs = O rox traz dezoito presets próprios. Solte um pacote como o Cream of the Crop na pasta de presets e aperte Reescanear. A Cor do álbum desloca os tons de um preset em direção à capa.
    .alt = Um preset do Milkdrop desenhando cachos de luz dourada sobre um fundo escuro, em cores que seguem o espaço de trabalho que a página está usando

home-milkdrop-fig =
    .random = Preset aleatório
    .presets = Presets

home-shaders = Shaders
    .title = Shader em qualquer painel.
    .body = Use WGSL para mudar a aparência de um painel ou da janela inteira. Um shader pode ler os pixels de um painel e acrescentar brilho ou um efeito de vidro.
    .alt = Uma lente móvel distorce uma imagem ampliada do espaço de trabalho selecionado

# { workspace-count } renders the number of shipped workspaces as a word.
home-theming = Temas
    .title = Troque o visual ou crie.
    .body = Um espaço de trabalho é um visual inteiro num arquivo: layouts, paleta e aparência, com os shaders e os sinais que ele usa. O rox já vem com { workspace-count }, cada um em escuro e claro, e o Tema da música pode tingir a paleta em direção à capa que está tocando.
    .share = Mude um, depois exporte-o pela página Espaço de trabalho das Configurações como um arquivo `.roxw` para outra pessoa aplicar.
    .grid = Os espaços de trabalho que vêm com o rox
    .more = Seis jeitos de configurar o rox

# Os quatro arquivos que o rox cria e recebe, uma capa de disco para cada um.
# _..._ vai em itálico.
home-exchange = Faça. _Passe adiante._
    .body = Compartilhe um arquivo direto ou navegue pela janela Complementos dentro do app. Plugins e renderizadores começam desligados para você revisar o acesso deles antes.
home-exchange-workspace = Espaço de trabalho
    .body = Exporte o layout inteiro do player pelas Configurações. A paleta, as fontes, as imagens e os shaders vão junto.
    .link = Explore os espaços de trabalho
home-exchange-object = Objeto
    .body = Selecione um grupo no canvas e escolha Exportar objeto. Outra pessoa pode soltar a sua sobreposição de letra na cena dela.
    .link = Monte um canvas
home-exchange-plugin = Plugin
    .body = Traga um catálogo para a biblioteca. Comece pelo exemplo do Internet Archive e adapte as estantes e a busca dele.
    .link = Abra o exemplo
home-exchange-renderer = Renderizador
    .body = Transforme os sinais da música numa imagem em movimento. Use num painel, atrás da biblioteca ou num canvas.
    .link = Escreva um renderizador
home-exchange-browse = Navegar pelos complementos

# Oito tarefas em forma de pergunta. O valor é a tarefa, `.body` como o rox
# faz e `.link` a página que vai mais a fundo.
home-guides = Além do botão de play.
home-guides-more = Mais sobre o rox

# The four headings the eight tasks are paired under, set small in capitals.
home-guides-group =
    .library = Sua biblioteca
    .albums = Álbuns inteiros
    .sources = Outras fontes
    .programs = Outros programas
home-guide-tags = Corrigir as tags de um box set
    .body = Abra a Saúde da biblioteca para achar os discos sem ano ou com um buraco na numeração das faixas. Selecione o conjunto inteiro, veja a prévia de um localizar e substituir e grave as mudanças nos arquivos. Se você parte só dos nomes dos arquivos, deduza as tags pelo padrão do nome ou procure o lançamento no MusicBrainz.
    .link = Edição em lote e avaliações
home-guide-cue = Tocar faixa por faixa um FLAC de disco inteiro
    .body = Coloque um cue sheet ao lado do rip. Cada música ganha uma linha na sua biblioteca, então dá para pôr na fila só o bis ou tocar o show inteiro sem intervalo. O arquivo original fica intacto.
    .link = Como os cue sheets funcionam
home-guide-gapless = Manter um álbum ao vivo sem intervalo
    .body = Ligue o crossfade para a sua fila no aleatório. O rox deixa em paz as faixas seguidas do mesmo álbum. Use o ReplayGain por álbum para manter intacta a dinâmica do show, ou mude para a saída exclusiva e confira o formato que o seu DAC aceitou.
    .link = ReplayGain, EQ e saída bit-perfect
home-guide-ear = Montar uma fila de ouvido
    .body = Peça para o rox analisar o áudio da sua coleção. Ele mede o andamento e outras características na sua máquina e depois ordena as faixas por quanto elas soam parecidas. Para uma mixagem que se repete, escreva a busca como uma playlist inteligente. O que bater com ela aparece conforme você adiciona música.
    .link = Mais ferramentas da biblioteca
home-guide-server = Tocar música do seu servidor
    .body = Conecte um servidor Subsonic ou OpenSubsonic e navegue pelo catálogo dele junto com os seus arquivos. Para outras fontes, instale um plugin pelos Complementos. Revise as pastas e os hosts que ele pede antes de ligar. As faixas dele vão para a mesma fila.
    .link = Servidores, estações e plugins
home-guide-radio = Rebobinar uma rádio
    .body = Cole a URL de um stream ou escolha uma no Diretório de estações. Pause a transmissão, rebobine o buffer do ao vivo ou ligue a captura para salvar músicas inteiras no formato da estação, com tags e capa.
    .link = Estações e o buffer do ao vivo
home-guide-stream = Mandar a letra para uma live
    .body = Deixe a fila e a biblioteca na sua área de trabalho. Mande só a letra sincronizada, a capa ou o espectro com fundo transparente pelo Spout no Windows ou pelo Syphon no macOS. Para uma transmissão só de áudio, o rox pode alimentar um mount do Icecast.
    .link = Seis jeitos de montar o rox
home-guide-script = Controlar o rox por um script
    .body = Use o socket JSON-RPC local para buscar na biblioteca, pôr músicas na fila ou atualizar a sua barra de status quando a faixa muda. Um proxy MCP opcional expõe os mesmos controles a um cliente de IA. Ele vem desligado.
    .link = Controle e automação

## Os benchmarks: o painel da página inicial, as tabelas de outras páginas e /benchmarks

benchmark-system = Sistema
benchmark-size = Tamanho da coleção
benchmark-drive = Disco
benchmark-figure = Medida
# $tracks é o tamanho da coleção, já formatado. SSD e HDD ficam como estão.
benchmark-size-tracks = { $tracks } faixas
benchmark-ssd = SSD
benchmark-hdd = HDD
# Uma coleção e o disco em que ela estava, como expressão que entra nas frases abaixo como $library. Cada uma pode abrir uma frase, e como começa com um número não leva maiúscula própria.
benchmark-on-ssd = { $tracks } faixas num SSD
benchmark-on-hdd = { $tracks } faixas num HD
# $library é uma das duas acima e $system é Linux ou Windows.
benchmark-where = { $library }, { $system }.
benchmark-caption = Players de música no { $system } com { $library }
benchmark-player = Player
benchmark-site = Site de { $player }
benchmark-window-up = Janela na tela
    .sub = Do início até a primeira janela.
benchmark-loaded = Totalmente carregado
    .sub = Do início até o player parar de trabalhar.
benchmark-memory = Memória
    .sub = Meio minuto depois do início, sem nada tocando.
benchmark-idle-cpu = CPU em repouso
    .sub = Fatia de um núcleo, com a janela aberta e nada tocando.
benchmark-import = Primeira importação
    .sub = Uma pasta que ele nunca viu, até ele sossegar.
benchmark-all = Todas as medidas
    .sub = Quanto menor, melhor. Escolha uma medida para classificar os players por ela.
    .back = Todas as medidas
# A posição do rox entre os players numa medida: "2º de 5".
benchmark-rank = { $place }º de { $count }
# Seguido da medida de cada inicialização.
benchmark-launches = { $player }, { $count } inicializações
benchmark-cpu-time = Tempo de CPU
benchmark-read = Lido
benchmark-tracks = Faixas
benchmark-note-m4a = Deixou parte da coleção de fora. Os arquivos que faltam são m4a.
benchmark-note-partial = Deixou parte da coleção de fora.
benchmark-note-entries = Lista alguns arquivos como várias entradas, então a contagem de faixas dele não é comparável.
benchmark-note-restart = Mostrou uma coleção vazia depois da importação até ser reiniciado.
benchmark-note-busy = O PC estava fazendo outras coisas durante esta importação.
benchmark-note-rescan = Refaz a varredura da coleção a cada inicialização.
benchmark-ahead = À frente do rox
    .key = As medidas em negrito estão à frente do rox.
benchmark-how = Como foi medido
benchmark-more = Todos os benchmarks e os dados

# $system é Linux ou Windows. $library é benchmark-on-ssd ou benchmark-on-hdd.
benchmark-method = Medi todos eles eu mesmo, numa máquina só (Ryzen 9 5950X) rodando { $system }, com a mesma coleção: { $library }. Todo player passou pela mesma bancada. Janela na tela, totalmente carregado e memória são a mediana de cinco inicializações com a coleção já importada. “Totalmente carregado” é quando o uso de CPU estabiliza depois do início.
    .linux = Memória é PSS da árvore de processos inteira. CPU em repouso é um player com a janela visível e nada tocando, durante o meio minuto depois de carregar.
    .windows = Memória é o conjunto de trabalho privado de todos os processos do player.
    .import = A primeira importação é uma única execução, de um perfil vazio até o player sossegar.
    .left-out = Estes players deixaram parte da coleção de fora.
benchmark-sheet = Uma máquina só (Ryzen 9 5950X) rodando { $system }, com esta coleção: { $library }. Eu mesmo passei cada player pela mesma bancada.
    .launches = Mediana de cinco inicializações.
    .memory-linux = PSS da árvore de processos inteira.
    .memory-windows = O conjunto de trabalho privado de todos os processos do player.
    .idle = Medida durante o meio minuto depois de carregar.
    .import = Uma única execução, a partir de um perfil vazio.

## O botão de download, onde quer que ele apareça

download-cta = Baixar o rox
# %s é onde o enhance.js coloca o nome da plataforma detectada. Tem que ficar: o
# script não conhece idioma nenhum e só sabe substituir, então a ordem das
# palavras precisa estar certa aqui.
download-cta-detected = Baixar para %s
download-all = Todos os downloads
download-packaged = Está no Arch ou no NixOS? [Instale pelo AUR ou pelo flake do Nix](/download#packages).
download-meta = [todos os downloads](/download)
    .platforms = Linux, macOS, Windows

## Números de download, onde quer que apareçam

stats-all-time = Downloads no total: { $count }
stats-title = Downloads por versão
stats-title-week = Downloads por semana
stats-view-week = Semana
stats-view-release = Versão
stats-tip = v{ $version }, { $date }, { $count } downloads
stats-tip-week = semana de { $date }, { $count } downloads
stats-note = Contamos os arquivos das versões publicadas no GitHub, o mais antigo à esquerda. Isso inclui as instalações do rox-player-bin pelo AUR, que baixa o tarball de Linux. Cópias compiladas do código, pelo AUR ou pelo flake do Nix, não entram no total.
stats-note-week = As semanas vão de segunda a domingo. A que está em curso não aparece.

## Download

download-title = Baixar o rox para Linux, macOS ou Windows
    .description = Baixe o rox de graça para Linux, macOS ou Windows. Escolha plataforma e formato, sem conta. Código aberto sob a AGPL.
    .image-alt = O logo do rox acima da frase em inglês: download rox for Linux, macOS or Windows. Abaixo, o player rox com capas de álbuns e uma playlist

download-h1 = Baixar o rox
    .lede = Escolha plataforma e formato. Sem conta, e nada rodando em segundo plano quando ele está fechado.

download-released = lançado em { $date }
download-notes = notas da versão
download-missing = Nenhuma build para { $platform } nesta versão. [Veja a página de releases](@releases).
download-channel-stable = Mais recente
download-channel-candidate = Pré-lançamento
    .body = Uma prévia da próxima versão, publicada antes para que os últimos bugs apareçam antes do lançamento. Pegue esta se quiser ajudar a testar, e o rox atualiza você para a versão final quando ela sair.

install-linux-tarball = Descompacte em qualquer lugar e rode `./rox`.
install-linux-deb = Instale com `apt install ./rox_*.deb`.
install-linux-appimage = Dê `chmod +x` nele e rode. A primeira execução oferece um atalho no menu.
install-linux-flatpak = Instale o pacote com `flatpak install --user`. O runtime vem do Flathub.
install-linux-note = No Arch ou no Nix? Instale pelo [seu gerenciador de pacotes](/download#packages).
install-macos-1 = Abra o DMG.
install-macos-2 = Arraste o rox para Aplicativos.
install-windows-installer = Execute o instalador. O rox aparece no menu Iniciar.
install-windows-portable = Descompacte o zip em qualquer lugar e rode `rox.exe`.

download-btn-tarball = Baixar tarball
    .short = Tarball
download-btn-deb = Baixar .deb
    .short = .deb
download-btn-appimage = Baixar AppImage
    .short = AppImage
download-btn-flatpak = Baixar Flatpak
    .short = Flatpak
download-btn-dmg = Baixar DMG
download-btn-portable = Baixar versão portátil
    .short = Portátil
download-btn-installer = Baixar instalador
    .short = Instalador
# Under the cards while ARM64 is picked.
download-arm = As builds ARM64 para Linux e Windows não foram testadas em hardware ARM, então [conte o que encontrar](@issues).

download-packages = Gerenciadores de pacotes
    .body = Dois caminhos que mantêm o rox atualizado junto com o resto do seu sistema.

package-aur =
    .scope = AUR, do código ou pré-compilado
    .body = Três pacotes, todos comantidos pelo autor do rox: o `rox-player` compila a versão mais recente do código, o `rox-player-bin` instala essa versão pré-compilada e o `rox-player-git` compila o topo do main. Qualquer helper de AUR funciona, ou você clona o pacote e roda `makepkg -si` você mesmo.
    .link = rox-player no AUR

package-nix =
    .scope = direto do flake
    .body = O repositório é um flake. O primeiro comando roda o rox sem instalar nada, o segundo o coloca no seu perfil. No NixOS, adicione o flake como input e puxe `packages.default`, ou use o overlay que ele exporta.
    .link = flake.nix

download-cli = Rodando pelo terminal
    .body = Passe arquivos ou pastas para o rox e ele os toca na hora, substituindo o que estava carregado. As pastas se expandem para os arquivos de áudio direto dentro delas.
    .files = Passe um dos arquivos do próprio rox e ele abre esse arquivo: um espaço de trabalho `.roxw`, um objeto de canvas `.roxo`, um plugin `.roxp` ou um renderizador `.roxr`. Dar dois cliques no arquivo ou soltar ele na janela faz o mesmo. Abrir um nunca aplica, posiciona ou roda nada: um espaço de trabalho entra nos seus salvos e pergunta antes de trocar o visual, um objeto é oferecido ao canvas da frente, e um plugin ou renderizador aparece desligado na página de configurações dele.
    .flags = `--enqueue` (ou `-e`) acrescenta à fila em vez de tocar. `--portable` guarda a biblioteca, as configurações e os caches numa pasta `rox-data` ao lado do executável naquela execução. Para continuar portátil entre inícios, deixe um arquivo vazio chamado `portable` ao lado do executável, ou ligue Modo portátil em Configurações > Aplicativo.

download-build = Compilando você mesmo
    .body = Com Nix, `nix develop` e depois `cargo run` te dão um ambiente de desenvolvimento com a toolchain do Rust e as bibliotecas que o gpui carrega em tempo de execução. Sem Nix você precisa do Rust estável, do cmake e das bibliotecas de sistema do gpui pela sua distribuição, mais uma rodada dos dois scripts vendor. A [seção de desenvolvimento do README](@readme-dev) tem a lista completa.

## Espaços de trabalho

workspace-default = A cara do rox recém-instalado: superfícies translúcidas, tintura pelas capas desligada.
    .alt = O espaço de trabalho Default do rox: uma grade de capas ao lado de uma playlist com avaliações em estrelas, uma barra de posição em forma de onda âmbar embaixo e abas para biografia, letra e metadados.

workspace-foobar = O layout com que este projeto inteiro briga. Opaco, denso, decorações do sistema ligadas, barra de menus onde ela sempre esteve.
    .alt = O espaço de trabalho Foobar do rox: um layout clássico de foobar2000 com barra de menus, colunas de filtro por artista e álbum, uma tabela de faixas densa com contagens de reprodução e avaliações, e a capa no canto inferior esquerdo.

workspace-catrox = O skin CaTRoX de foobar2000 que todo mundo conhece de cor, o que começou tudo.
    .alt = O espaço de trabalho CaTRoX do rox: o skin de foobar2000 recriado, com uma renderização circular da capa como CD, uma lista de campos de metadados descendo à esquerda e faixas agrupadas por álbum com pontos de avaliação.

workspace-llama = O WinAmp, do jeito que você lembra e não do jeito que ele era. Tahoma, escuro, sem moldura.
    .alt = O espaço de trabalho Llama do rox: um analisador de espectro pontilhado no estilo Winamp no topo, controles de transporte verdes e uma lista de faixas densa embaixo, sem moldura de janela.

workspace-metro = Painéis planos e linhas folgadas com a tintura pelas capas ligada, então a paleta segue a capa que estiver tocando.
    .alt = O espaço de trabalho Metro do rox: uma grade de capas de álbum ocupando a largura inteira com os títulos embaixo, e à direita um painel de biografia do artista com foto, tags de gênero e contagem de ouvintes.

workspace-phosphor = Monoespaçado em tudo. Consolas, sem capa na busca, um terminal que por acaso toca música.
    .alt = O espaço de trabalho Phosphor do rox: verde no preto em monoespaçado do começo ao fim, uma árvore de pastas ao lado de uma tabela de faixas e uma forma de onda verde embaixo, como um terminal que toca música.

workspace-critters = O aplicativo inteiro como uma impressão de 1 bit. Um dither ordenado sobre cada superfície, tons que esmagam com o sub-grave, e uma parede de ruído atrás dos painéis que se move com a música.
    .alt = O espaço de trabalho Critters do rox: a janela inteira renderizada em dither ordenado preto e branco, com uma prateleira curva de capas sobre uma barra de posição, uma fileira de transporte, uma tira de forma de onda e uma tabela de faixas, tudo em cima de um campo de ruído que se desloca.

workspace-diffuse = Só o álbum que está tocando, sobre um banho suave da própria capa dele. Monocromático de propósito, para que a cor venha da imagem, e a biblioteca espera numa gaveta na borda direita. Os botões e o volume somem enquanto o ponteiro está parado.
    .alt = O espaço de trabalho Diffuse do rox: uma capa de álbum grande preenchendo a esquerda da janela contra um gradiente desfocado da mesma imagem, com o título, o artista e o álbum ao lado sobre uma linha fina de posição, uma fileira de botões de transporte e um controle de volume.

workspace-evergreen = Uma página inicial para a sua própria biblioteca: uma barra de navegação à esquerda, fileiras do que você andou ouvindo e do que acabou de chegar, e à direita o que está tocando. O verde de destaque assume a cor de cada capa.
    .alt = O espaço de trabalho Evergreen do rox: uma barra de navegação verde-escura com músicas, álbuns, artistas e playlists, uma página inicial com uma saudação, estatísticas de audição e fileiras de capas, e à direita a capa da faixa que está tocando sobre a fila.

## Mais

more-title = Mais sobre o rox
    .description = As páginas que ficam fora da navegação principal: a comparação com o foobar2000, o que olhar num player de música para uma coleção local, e como o rox funciona em cada um dos três: Linux, macOS e Windows.

more-lede = As páginas que não cabem na navegação, guardadas em algum lugar fácil de achar em vez de apagadas.

more-why = Por que elas estão aqui
    .p1 = Estas páginas existem para serem encontradas. Quem procura uma alternativa ao foobar2000 no Linux em { $year }, ou tenta descobrir qual player sobrevive a uma coleção deste tamanho, precisa cair em algum lugar que responda. Não numa página inicial escrita para quem já sabe o que o rox é.
    .p2 = Elas estão fora da navegação de propósito. O site principal são três páginas: o que o rox é, como conseguir, com que cara ele fica. Empilhar o resto no cabeçalho deixaria mais difícil achar aquilo que você veio buscar, e essa é uma troca ruim para todo mundo que chegou já sabendo.
    .p3 = Talvez você já saiba tudo isso sobre o rox e o foobar2000. Muita gente que chega aqui não sabe, e é para essas pessoas que estas páginas existem. Cada uma diz onde o rox perde, e não só onde ele ganha, e nenhuma repete o que você já leria na [página inicial](/).

more-pages = As páginas
more-closer = Se você preferir pular tudo isso, a [página de download](/download) está a dois cliques de um player rodando, e o [código](@repo) é a documentação mais honesta daqui.

## As páginas fora da navegação

page-foobar2000-alternative = A alternativa ao foobar2000
    .blurb = O que o foobar2000 acertou, onde ele te deixa na mão, e o que o rox faz a respeito. Inclui os pontos em que o foobar2000 ainda está na frente.

page-catrox = CaTRoX, reconstruído nativo
    .blurb = O tema de foobar2000 que começou isto tudo, quem o fez, e o que foi preciso para colocar aquele visual para rodar sem Windows por baixo.

page-nekorox = NekoRoX, e para onde ele foi
    .blurb = O fork do CaTRoX que mantive por uma década, por que parou, e quais painéis dele existem no rox hoje. Inclui o AlphaRoX, o claro.

page-music-visualizer = A visualização, e a camada por baixo dela
    .blurb = Painéis de espectro e forma de onda, presets do Milkdrop via projectM, shaders WGSL, um canvas que se move com a música, renderizadores, e os sinais nomeados tirados do áudio que movem tudo isso.

page-cue-sheets = Rips em FLAC e CUE
    .blurb = Uma imagem de disco inteiro e o sheet dela, indexados como faixas de verdade que buscam, ordenam, fazem scrobble e emendam sem intervalo umas nas outras.

page-mp3tag-alternative = Uma alternativa ao Mp3tag para Linux
    .blurb = Edições em lote, uma grade por arquivo, e um caminho de escrita que copia, verifica e renomeia em vez de mexer nos seus arquivos no lugar.

page-musicbee-alternative = Uma alternativa ao MusicBee
    .blurb = O que o MusicBee faz e o rox não faz, o que o rox faz e o MusicBee não consegue, e por que a resposta honesta depende do seu sistema operacional.

page-replaygain = ReplayGain, e o que ele custa
    .blurb = O que o ReplayGain realmente faz, ganho de faixa contra ganho de álbum, medir os arquivos que ninguém etiquetou, e por que ligar isso significa abrir mão do bit-perfect.

page-control = Um player para construir em cima
    .blurb = O socket de controle JSON-RPC, os eventos que ele empurra, o proxy MCP e o stream de saída para o Icecast, e como as peças somam no seu próprio front end.

page-plugins = Plugins, e o que eles trazem
    .blurb = Como plugins trazem música de fora para o rox e renderizadores desenham imagens nele: instalar um pacote, a sandbox, o que ligar um aprova, a janela Complementos, e como escrever o seu.

page-best-music-player = O melhor player de música para uma coleção local
    .blurb = O que de fato separa os players quando sua coleção é grande de verdade, e como o campo se sai numa coleção de 60.000 faixas.

page-linux = rox no Linux
    .blurb = AUR e Nix, Wayland e X11, saída exclusiva por ALSA, teclas de mídia via MPRIS, e benchmarks contra outros seis players de Linux.

page-windows = rox no Windows
    .blurb = Um instalador ou um zip portátil, saída exclusiva por WASAPI, e uma leitura honesta sobre competir com o foobar2000 no terreno dele.

page-macos = rox no macOS
    .blurb = Apple Silicon, assinado e notarizado, menus na barra do sistema, saída exclusiva por CoreAudio.

page-stream = Música que não está no seu disco
    .blurb = Um servidor Subsonic espelhado na biblioteca, estações de rádio com buffer de rebobinar e captura de músicas, scrobbling e a transmissão para o Icecast.

page-setups = Seis jeitos de montar
    .blurb = Uma mesa de tags, uma sala de audição, um player mini, uma plataforma de visuais, um player controlado à distância e uma cópia portátil, cada um com os painéis, as janelas e as configurações de que precisa.

page-benchmarks = Benchmarks
    .blurb = Início, memória, CPU em repouso e primeira importação do rox e de outros dez players no Linux e no Windows, com cada execução num arquivo CSV.

page-made = Como o rox é feito
    .blurb = Em que o rox é escrito, como é testado, medido e lançado, o que ele manda pela rede e quem o escreve.

## Não encontrado

notfound-title = Página não encontrada
    .description = Essa página não existe no rox.music.
notfound-h1 = Não tem nada aqui
notfound-nav = Por onde seguir

## As três páginas de plataforma, moldura comum

platform-breadcrumb = rox no { $platform }
platform-limits = O que ele não consegue fazer no { $platform }
platform-closer = Aponte para a sua coleção
    .body = Livre e de código aberto sob a AGPL. Sem conta, e nada rodando em segundo plano quando ele está fechado.
platform-more = Mais sobre [com que cara ele fica](/#looks), a [comparação completa com o foobar2000](/foobar2000-alternative), ou o que a saída exclusiva lá em cima realmente faz, em [ReplayGain e bit-perfect](/replaygain).

## Linux

linux = rox - um player de música nativo para Linux
    .description = Um player de música nativo de Linux para coleções locais grandes. No AUR e como flake do Nix, Wayland e X11, saída exclusiva por ALSA, teclas de mídia via MPRIS, e menos de um segundo até a janela abrir com 60.000 faixas.
    .image-alt = O logo do rox acima da frase em inglês: a music player for Linux that was built for Linux. Abaixo, o player rox no espaço de trabalho Phosphor, texto verde monoespaçado com uma lista de faixas acima de uma barra de posição e de uma forma de onda
    .h1 = Um player de música para Linux que foi feito para o Linux
    .lede = Não é um port, não é um empacotamento em Electron, e não é o foobar2000 no Wine. É um binário nativo que trata o Linux como alvo de primeira classe, e não como o terceiro da fila.
    .aside = Saída exclusiva que te diz com o que a placa de som realmente concordou, e não o que você pediu. E um visual que você monta aqui e entrega para alguém no Windows. Se é desse tipo de coisa que o Linux vinha te deixando sem, é aqui que ela mora.
    .siblings = O mesmo player no [Windows](/windows) e no [macOS](/macos).

linux-why = O problema para o qual ele foi escrito
linux-why-1 = Os bons players de Linux abrem mão de algo cada um. O tagging do Tauon é raso. O Strawberry não deixa você montar a interface. Ninguém montaria um tema para o Quod Libet. A combinação de painéis, tagging profundo e uma cultura de temas ao mesmo tempo está presa no Windows há vinte anos.
linux-why-2 = Rodar essa combinação pelo Wine funciona até parar de funcionar. Um skin como o CaTRoX se sustenta em gambiarras empilhadas e, em alguns pontos, no Internet Explorer renderizando dentro de painéis. Por uma camada de tradução fica óbvio o quanto disso é sorte, e cada atualização do sistema é uma chance de descobrir.
linux-why-3 = O rox é esse formato escrito de forma nativa: uns cinquenta tipos de painel que você mesmo arruma, edição de tags em que dá para confiar com uma coleção de verdade, e temas que viajam como um arquivo único.

linux-install = Instalando
linux-install-1 = No Arch, o AUR tem o `rox-player`, que compila a versão mais recente do código, o `rox-player-bin`, que a instala pré-compilada, e o `rox-player-git`, que compila o topo do main. O autor comantém os três. Qualquer helper funciona, ou você clona e roda `makepkg -si` você mesmo.
linux-install-2 = O repositório também é um flake, então Nix e NixOS o pegam sem passo de empacotamento. O primeiro comando roda o rox sem instalar nada, o segundo o coloca no seu perfil.
linux-install-3 = Em todo o resto, descompacte o tarball e rode `./rox`. Um binário, sem instalador, nada deixado para trás quando você apaga.

linux-display = Wayland e X11
linux-display-1 = Os dois, nativamente, pelo gpui. As decorações de janela são uma configuração por espaço de trabalho, e não uma decisão de tempo de compilação. Dá para rodar decorações do servidor num layout e um sem borda no seguinte, sem reiniciar em outra build.

linux-alsa = Saída exclusiva por ALSA
linux-alsa-1 = O modo exclusivo abre a placa de som direto como `hw:CARD=x,DEV=n`. Esse é o único nome de ALSA sem dmix, sem plug e sem servidor de som em lugar nenhum do caminho, e é isso que faz dele a única rota que recusa uma taxa que não consegue em vez de reamostrar caladinha para outra coisa.
linux-alsa-2 = A troca é a honesta: enquanto o rox segura a placa em modo exclusivo, ele a segura mesmo. Nada mais no sistema toca por aquele dispositivo até você parar. O rox te diz com o que o hardware realmente concordou, em vez do que você pediu, então uma divergência aparece como número e não como suspeita.
linux-alsa-3 = O modo compartilhado é o padrão e se comporta como qualquer outro programa na sua área de trabalho.

linux-desktop = Integração com a área de trabalho
linux-desktop-1 = As teclas de mídia e o aviso de faixa tocando passam por um serviço MPRIS de verdade. O playerctl, os widgets de mídia do GNOME e do KDE, e qualquer outra coisa que fale `org.mpris.MediaPlayer2` enxergam tudo sem configuração.
linux-desktop-2 = O ícone da bandeja vai para o barramento por StatusNotifierItem, e é isso que torna o fechar-para-a-bandeja seguro: se não houver nenhum host SNI rodando para recebê-lo, fechar a última janela encerra o programa em vez de deixar um processo sem interface do qual você não consegue voltar.

linux-benchmarks = Medido contra players de Linux
linux-benchmarks-1 = Seis dos players nos [benchmarks](/benchmarks) são software de Linux: Elisa, fooyin, Quod Libet, Strawberry, Museeks e Tauon. Todos rodaram numa máquina só com as mesmas duas coleções. Com 60.000 faixas num HD, o rox é o primeiro a colocar uma janela na tela, o primeiro a terminar de carregar e o que usa menos memória.

linux-limit-arch = Só x86_64. Não existe build de Linux para aarch64, então placas ARM e Asahi precisam compilar do código.
linux-limit-arm = As builds ARM64 não foram testadas em hardware ARM.
linux-limit-plugins = [Plugins](/plugins) acrescentam fontes de música, letras, busca de tags, informações de artistas e ações de menu, e renderizadores desenham imagens num painel, num canvas ou atrás da janela. No Linux, os dois rodam numa sandbox que limita cada um ao que o cartão dele lista. Nenhum dos dois processa áudio ou acrescenta um tipo novo de painel, então nada aqui substitui um componente do foobar2000 que faça uma dessas coisas.

## Windows

windows = rox - um player de música para Windows, instalado ou portátil
    .description = Um player de música nativo de Windows para coleções locais grandes. Um instalador ou um zip portátil, saída exclusiva por WASAPI, edição profunda de tags e painéis que você mesmo monta.
    .image-alt = O logo do rox acima da frase em inglês: a music player for Windows, from someone who left Windows. Abaixo, o player rox no espaço de trabalho Llama, com um analisador de espectro no estilo Winamp acima de uma lista de faixas verde
    .h1 = Um player de música para Windows, de alguém que saiu do Windows
    .lede = O Windows é a casa do foobar2000 e ele é muito bom lá. Esta página é honesta quanto a isso, e quanto aos motivos específicos pelos quais você ainda pode querer o rox.
    .aside = O que quer que você monte aqui é um arquivo só, e ele abre igual na máquina Linux ou Mac do lado. Se um setup em que você gastou um fim de semana já ficou preso num sistema operacional, essa é a parte que vale uma tarde.
    .siblings = O mesmo player no [Linux](/linux) e no [macOS](/macos).

windows-awkward = Vamos começar pela parte constrangedora
windows-awkward-1 = Se você usa Windows, seu foobar2000 está configurado do jeito que você gosta e está estável há anos, o rox não é uma melhoria. O foobar2000 tem duas décadas de componentes, uma pegada menor e nenhuma surpresa sobrando. Fingir o contrário numa página como esta seria um jeito fácil de desperdiçar a sua tarde.
windows-awkward-2 = Os motivos para olhar mesmo assim são poucos e reais. Você quer o mesmo player e o mesmo layout na máquina Linux ou Mac que também usa. Você quer que o código seja legível e a licença seja a AGPL, em vez de freeware fechado. Ou você quer um jeito de fazer temas em que um visual inteiro é um arquivo que dá para mandar para alguém, e não uma pasta de componentes, configurações e scripts que só se remonta na sua máquina.

windows-install = Instalando
windows-install-1 = Rode o instalador e o rox aparece no seu menu Iniciar, onde cada versão nova atualiza ele no lugar. Ou descompacte a versão portátil em qualquer lugar e rode `rox.exe`, sem nem uma entrada de desinstalação. Nos dois casos não tem serviço, e nada fica rodando em segundo plano depois de fechado.
windows-install-2 = O modo portátil guarda a biblioteca, as configurações e os caches numa pasta `rox-data` ao lado do executável, então a coisa toda cabe num pendrive. Passe `--portable` para uma execução, ou deixe um arquivo vazio chamado `portable` ao lado do executável para valer sempre.
windows-install-3 = O instalador é assinado, e `rox.exe` e `rox-mcp.exe` também, tanto no instalador quanto na versão portátil.

windows-wasapi = Saída exclusiva por WASAPI
windows-wasapi-1 = O modo exclusivo toma o endpoint em WASAPI exclusive, o que coloca a taxa e a profundidade de bits do próprio arquivo na frente do conversor, sem nada no meio. O rox informa de volta o que o dispositivo realmente aceitou, então, se o hardware recusou seus 192 kHz caladinho, você descobre por uma leitura na tela e não por uma discussão de fórum.
windows-wasapi-2 = Enquanto ele segura o endpoint, nada mais na máquina toca por aquele dispositivo. É isso que exclusivo quer dizer, e é por isso que não é o padrão.

windows-integration = O resto da integração com o Windows
windows-integration-1 = As teclas de mídia e a sobreposição com a faixa tocando passam pelo SMTC, a mesma superfície de sistema que os aplicativos internos usam, então o painel da tecla de volume mostra a faixa e os botões de transporte funcionam.
windows-integration-2 = Tem ícone de bandeja com fechar-para-a-bandeja, então fechar a última janela deixa a música tocando em vez de encerrá-la, e o ícone é o caminho de volta. Um espaço de trabalho também pode tirar a moldura da janela, ou manter a moldura e abrir mão só da borda de redimensionamento, o que deixa a sombra, os snap layouts e o Win+seta intactos e sacrifica apenas o arraste pela borda.

windows-renderers = Renderizadores, no espírito do Spout
windows-renderers-1 = No Windows, o Spout é o jeito como software de VJ passa quadros ao vivo de um programa para outro, e os renderizadores do rox pegam essa ideia: um programa desenha, o rox mostra. Um renderizador desenha um painel Renderizador, um alvo num [canvas](/music-visualizer) ou o fundo da janela, alimentado pelos sinais da música, então uma imagem que os shaders do rox não conseguem fazer, como uma cena 3D, pode vir de um programa feito para isso. Os quadros passam por um canal do próprio rox, um bloco de memória compartilhada que ele empresta ao renderizador, e o rox também pode emprestar uma textura Direct3D 11 para ele desenhar. Um renderizador roda num AppContainer só dele, e o cartão com que você o liga lista o que ele pede. O rox também fala Spout por conta própria. Um painel como a letra, a capa ou o espectro pode sair como um emissor Spout com fundo transparente para o OBS ou o Resolume pegarem, e um painel Renderizador, um alvo num canvas ou o fundo podem mostrar qualquer emissor Spout no mesmo computador. [Como os renderizadores funcionam](/plugins#renderers).

windows-limit-arch = Só x86_64. Não existe build de Windows para ARM64.
windows-limit-arm = As builds ARM64 não foram testadas em hardware ARM.
windows-limit-plugins = [Plugins](/plugins) acrescentam fontes de música, letras, busca de tags, informações de artistas e ações de menu, e renderizadores desenham imagens num painel, num canvas ou atrás da janela. Nenhum dos dois processa áudio ou acrescenta um tipo novo de painel, então um componente do foobar2000 que faça uma dessas coisas não tem equivalente aqui. Os dois rodam numa sandbox, um AppContainer só deles, que não consegue impedir que leiam o registro ou qualquer coisa num disco FAT ou exFAT. O cartão cita as duas coisas. Se a pasta de dados do rox estiver num disco FAT, exFAT ou de rede, o rox não consegue isolar nada, e o cartão diz que o plugin ou o renderizador roda com as suas permissões.

## macOS

macos = rox - um player de música nativo para macOS
    .description = Um player de música nativo de macOS para coleções locais grandes. Apple Silicon, assinado e notarizado, menus na barra do sistema, saída exclusiva por CoreAudio, e edição profunda de tags.
    .image-alt = O logo do rox acima da frase em inglês: a native music player for macOS. Abaixo, o player rox no espaço de trabalho Evergreen, com uma página inicial de capas e, à direita, a capa da faixa que está tocando
    .h1 = Um player de música nativo para macOS
    .lede = O foobar2000 tem uma build de Mac de verdade agora. O que ele não tem no Mac é o motivo pelo qual as pessoas o configuravam no Windows.
    .aside = Menus onde o macOS os coloca, uns cinquenta tipos de painel para arrumar como quiser, e { workspace-count } visuais completos a um clique na janela de boas-vindas. Se configurar o player é a parte de que você realmente gosta, é isso que tem aqui.
    .siblings = O mesmo player no [Linux](/linux) e no [Windows](/windows).

macos-gap = A lacuna especificamente no Mac
macos-gap-1 = O foobar2000 v2 traz uma versão oficial de macOS, e esta página não vai fingir que não. O detalhe é que o ecossistema de componentes e skins, aquilo que fez uma instalação de Windows valer um fim de semana de configuração, é do lado Windows. Num Mac você fica com o player sem o ecossistema que justificava escolhê-lo.
macos-gap-2 = O rox devolve a montagem e os temas: uns cinquenta tipos de painel arrumados como você quiser, duplicados com configurações próprias, destacados em janelas de verdade, e um visual inteiro guardado como um arquivo compartilhável. Um dos { workspace-count } espaços de trabalho que já vêm com o rox é uma recriação do CaTRoX, o que é uma declaração justa do que ele mira.

macos-install = Instalando
macos-install-1 = Abra o DMG e arraste o rox para Aplicativos. As versões são assinadas com um Apple Developer ID e notarizadas, então o Gatekeeper deixa abrir sem a dancinha do clique-direito-abrir nem uma ida ao painel de segurança.

macos-native = Ele se comporta como um aplicativo de Mac
macos-native-1 = Os menus ficam na barra de menus do sistema, onde o macOS espera encontrá-los, e não numa barra desenhada dentro da janela. O botão verde faz tela cheia nativa, e segurar Option te dá zoom no lugar.
macos-native-2 = Fechar a última janela deixa o rox no dock em vez de encerrá-lo, que é a convenção da plataforma e a metade macOS do comportamento de fechar-para-a-bandeja.

macos-coreaudio = Saída exclusiva por CoreAudio
macos-coreaudio-1 = O modo exclusivo dirige o dispositivo pelo CoreAudio na taxa do próprio arquivo, e informa com o que o hardware concordou em vez do que foi pedido. Útil principalmente se você tem um DAC que vale o trabalho, e desligado por padrão porque tirar um dispositivo do resto do sistema deveria ser uma decisão tomada de propósito.

macos-renderers = Renderizadores, no espírito do Syphon
macos-renderers-1 = O Syphon deu ao software de VJ no Mac um jeito de passar quadros ao vivo de um programa para outro, e os renderizadores trazem essa divisão para o rox. Um renderizador é um programa à parte que desenha um painel Renderizador, um alvo num [canvas](/music-visualizer) ou o fundo atrás de todos os painéis, com os sinais da música como entrada. Os quadros dele chegam ao rox por memória compartilhada que o rox empresta, um canal do próprio rox. Ele roda sob um perfil Seatbelt que deixa fora do alcance dele os seus arquivos, a área de transferência e os seus outros apps, e o cartão dele lista o que ele pede. O rox também fala Syphon por conta própria. Um painel como a letra, a capa ou o espectro pode sair como um servidor Syphon com fundo transparente para o OBS ou o Resolume pegarem, e um painel Renderizador, um alvo num canvas ou o fundo podem mostrar qualquer servidor Syphon no mesmo Mac. [Como os renderizadores funcionam](/plugins#renderers).

macos-limit-silicon = Só Apple Silicon. Não existe build para Intel, então um Mac Intel precisa compilar do código.
macos-limit-xcode = Compilar do código precisa do Xcode, com nix ou sem: o gpui compila shaders Metal em tempo de build e o nix não consegue distribuir a toolchain Metal da Apple.
macos-limit-plugins = [Plugins](/plugins) acrescentam fontes de música, letras, busca de tags, informações de artistas e ações de menu, e renderizadores desenham imagens num painel, num canvas ou atrás da janela. Nenhum dos dois processa áudio ou acrescenta um tipo novo de painel, então um componente do foobar2000 que faça uma dessas coisas não tem equivalente aqui. Os dois rodam numa sandbox, um perfil Seatbelt que os prende ao que o cartão deles lista, como no Linux.

## Melhor player de música para uma coleção local

best-breadcrumb = Melhor player de música
best-title = O melhor player de música para uma coleção local em { $year }
    .description = Aplicativos de streaming e players de biblioteca são julgados por coisas diferentes. Cinco critérios que de fato separam os players de desktop quando sua coleção é grande de verdade, medidos em 60.000 faixas.

best-lede = Não é o melhor aplicativo de música. Esses são clientes de streaming e são julgados por catálogo e preço. Aqui a pergunta é menor: qual player de desktop aguenta quando a música já está no seu disco e tem muita dela.

disclosure = Transparência
best-disclosure = O rox é um dos players desta comparação e este é o site dele, então leia os critérios primeiro e os números depois. Os cinco valem independentemente de você acabar baixando qualquer coisa.

best-criteria = Cinco coisas que de fato os separam

best-criterion-size = Ele tem que sobreviver ao tamanho da sua coleção
    .body = A maioria dos players é demonstrada com algumas centenas de álbuns. As falhas interessantes começam nas dezenas de milhares, onde escanear leva uma noite, a rolagem trava e a memória sobe até algo ceder. Este é o único critério que você não consegue avaliar por uma captura de tela, e é o que decide se daqui a um ano você ainda vai estar usando a coisa.

best-criterion-read = Ele tem que ler suas tags direito
    .body = Passar o olho no cabeçalho te dá um nome de faixa e uma duração errada. Ler fundo significa tags completas, durações reais, e o codec, a taxa de amostragem e a profundidade de bits de cada arquivo. Significa também que arquivos com tags quebradas são indexados em vez de sumirem em silêncio, porque uma biblioteca que perde 300 arquivos caladinha é pior que uma que admite.

best-criterion-write = Ele tem que deixar você escrever as tags de volta
    .body = Uma coleção que foi curada é uma coleção que é editada. Edições em lote, escritas atômicas para que uma queda não trunque um arquivo, e avaliações guardadas nos próprios arquivos, e não num banco de dados que você não consegue levar embora.

best-criterion-layout = O layout tem que ser seu
    .body = O gosto aqui é realmente pessoal, e é esse o argumento a favor da montagem em vez de um bom padrão. Painéis que você arruma, duplica com configurações próprias e destaca em janelas de verdade batem qualquer layout único que outra pessoa escolheu.

best-criterion-yours = Ele tem que continuar sendo seu
    .body = As coleções locais são aquilo para onde as pessoas voltam quando um serviço tira um álbum do ar ou muda os termos. Um player que responde a isso com conta, telemetria ou assinatura perdeu o sentido daquilo que está tocando.

best-measured = Como o primeiro fica quando medido
    .body = Onze players entre Linux e Windows, duas coleções, uma máquina, uma bancada. O tempo de início e o custo em repouso são as partes que você sente todo santo dia.

best-shortlist = A lista curta honesta
    .p1 = Se você está no Windows e já usa o [foobar2000](/foobar2000-alternative), você tem a resposta e a tem há vinte anos. Nada nesta página bate um foobar2000 que funciona na plataforma dele.
    .p2 = Se você quer algo com um grande ecossistema de plugins e um longo histórico no Linux, Quod Libet e Strawberry são respostas de verdade, e os dois demoram mais para carregar uma coleção deste tamanho do que são agradáveis depois de carregada. Se o critério de tagging é o que realmente te interessa, isso está escrito à parte como [alternativa ao Mp3tag](/mp3tag-alternative), e o lado da sonoridade do critério um está em [ReplayGain](/replaygain).
    .p3 = O rox é a resposta se você quer o formato do foobar2000 nativamente no Linux ou no macOS: painéis que você monta, tagging profundo, temas como arquivos únicos compartilháveis, e um player que coloca uma janela na tela em menos de um segundo com uma coleção deste tamanho. Ele é novo, e os [plugins](/plugins) dele param em fontes, letras, busca de tags e informações de artistas, com renderizadores para o visual e nada para DSP. Os dois são custos reais.
    .aside = Os cinco critérios acima são o piso, e não o teto. As avaliações vão para os próprios arquivos por FMPS e POPM, e não para um banco de dados que você não pode levar. Os gêneros com vários valores são unificados como uma opinião da biblioteca, sem reescrever as suas tags. Se é esse tipo de coisa que você vinha querendo de uma biblioteca, é este que você aponta para o seu disco.

best-closer = Ponha à prova na sua própria coleção
    .body = O benchmark que importa é o que está no seu disco. Livre e de código aberto, sem conta, e roda a partir de uma pasta se você preferir não instalar nada.

## MusicBee

musicbee-breadcrumb = Alternativa ao MusicBee
musicbee-title = Uma alternativa ao MusicBee para Linux e macOS em { $year }
    .description = O MusicBee só existe para Windows. O rox é um player nativo para coleções locais grandes em Linux, macOS e Windows, com tagging profundo e um layout que você mesmo monta. Inclui o que o MusicBee ainda faz melhor.
    .image-alt = O logo do rox acima da frase em inglês: a MusicBee alternative that isn't Windows-only. Abaixo, o player rox no espaço de trabalho Metro, com uma grade de capas e, à direita, a capa do álbum que está tocando

musicbee-h1 = Uma alternativa ao MusicBee que não é só de Windows
    .lede = De uma máquina Linux ou Mac, o problema do MusicBee é que ele é excelente e não está lá. Esta página é sobre o que realmente vem junto e o que não vem.

musicbee-good = No que o MusicBee é bom
    .p1 = Amplitude. Ele gerencia uma coleção grande direito, dá conta de playlists automáticas e automação de fila, sincroniza com aparelhos portáteis, faz podcasts e rádio pela internet, converte formatos, e dá para trocar o visual dele por algo que você goste de olhar. É gratuito, é polido, e para muita gente é o último player de música que precisou instalar.
    .p2 = Ele também roda no Windows e em lugar nenhum além. O Wine te dá uma versão dele, com a ressalva de sempre: funciona até uma atualização decidir o contrário.

musicbee-gaps = O que o rox não faz
    .body = Isto primeiro, porque é a parte que decide a questão para muita gente, e enterrar isso desperdiçaria seu tempo.
    .close = Quatro coisas reais, e a lista não foi enchida para parecer honesta. Se duas delas fazem parte de como você usa um player, pare por aqui.

musicbee-gap-sync = **Sem sincronização com aparelhos.** Se você passa música para um celular ou um DAP pelo seu player, o rox não tem resposta nenhuma.
musicbee-gap-radio = **Sem podcasts.** As rádios tocam e dá para salvar o que passa, mas o rox não assina um feed de podcast.
musicbee-gap-plugins = **Plugins não mudam o player.** Um [plugin](/plugins) acrescenta uma fonte para navegar e tocar, ou letras, busca de tags e informações de artistas para a biblioteca inteira, e um renderizador desenha imagens. Um complemento que mudasse como o próprio player funciona precisa já existir no rox.
musicbee-gap-ffmpeg = **A conversão precisa do ffmpeg.** O rox converte entre formatos, mas ele dirige um ffmpeg que você instalou em vez de trazer um codificador próprio, e não recodifica no caminho para um aparelho porque não existe sincronização para a qual recodificar.

musicbee-transfers = O que vem junto, e o que é melhor
    .p1 = A biblioteca aguenta o tamanho que os usuários de MusicBee costumam ter. Um scanner paralelo lê as tags completas, as durações reais e o codec, a taxa de amostragem e a profundidade de bits de cada arquivo, sem passar o olho nos cabeçalhos, e arquivos com tags ilegíveis são indexados pelo nome em vez de desaparecerem em silêncio. A edição de tags é um editor de verdade, com edições em lote, uma grade por arquivo, e um [caminho de escrita que copia e verifica](/mp3tag-alternative) em vez de modificar os originais no lugar.
    .p2 = A interface é a diferença maior. O MusicBee te dá um bom layout e alguma troca de visual; o rox te dá uns cinquenta tipos de painel que você mesmo arruma, duplica com configurações próprias e destaca em janelas de verdade do sistema. Um visual inteiro é um arquivo com layout, paleta e aparência, ou seja, o arranjo em que você parar é algo que dá para entregar a outra pessoa, ou levar para a sua outra máquina, em vez de algo que vive numa instalação só.
    .p3 = As playlists automáticas vêm junto. Uma playlist inteligente no rox é uma consulta salva escrita na mesma sintaxe que o campo de busca usa, com ordenação e limite opcionais, e ela roda de novo a cada atualização do painel em vez de segurar um retrato velho. O editor aceita a consulta como texto ou como linhas de regras e mostra na hora a prévia do que ela pega, então você descobre que escreveu a regra errada antes de salvá-la com um nome.
    .p4 = A automação de fila também está aqui: o rox reabastece a fila quando ela seca, a partir da sua ordem de navegação, das faixas que você nunca chega a ouvir, ou de como soa a faixa atual. Essa última vem da análise dos seus arquivos na sua própria máquina, então funciona numa coleção de que ninguém na internet nunca ouviu falar.

musicbee-size = A questão do tamanho
    .body = O MusicBee está na tabela do Windows, rodado na mesma máquina e com as mesmas duas coleções que todos os outros players daqui. Alterne entre 10.000 e 60.000 faixas para ver quanto o tamanho da sua coleção custa em cada um.

musicbee-split = Quem fica e quem muda
    .p1 = Vai ficar no Windows com um MusicBee que sincroniza seu celular e o alimenta com podcasts? Nada aqui substitui isso, e trocar te custaria dois recursos dos quais o rox não tem versão nenhuma.
    .p2 = Está indo para o Linux ou para um Mac, ou já está lá olhando a lacuna que o MusicBee deixou? É exatamente por isso que isto existe, e a troca é específica: você abre mão de sincronização e podcasts, e ganha um player nativo com tagging mais profundo, um layout que você mesmo monta, e uma biblioteca que continua rápida com sessenta mil faixas.
    .aside = Destacar um painel numa janela própria do sistema, ou entregar seu layout inteiro para alguém como um arquivo só, não são linhas numa comparação de recursos, porque não há nada do outro lado para comparar. Se é atrás disso que você estava, o rox é onde isso está.

musicbee-closer = Experimente na sua própria coleção
    .body = Livre e de código aberto sob a AGPL, sem conta, e roda a partir de uma pasta se você preferir não instalar nada. Tem uma [comparação com o foobar2000](/foobar2000-alternative) também, se é esse o setup que você está deixando de verdade.

## CaTRoX

catrox-title = CaTRoX, reconstruído como player nativo
    .description = O tema CaTRoX de foobar2000, quem o construiu, e o que foi preciso para colocar aquele visual rodando nativamente no Linux e no macOS sem Windows nem Wine por baixo.
    .image-alt = O logo do rox acima da frase em inglês: CaTRoX, without Windows underneath it. Abaixo, o player rox no espaço de trabalho CaTRoX, com uma capa em forma de disco ao lado de uma lista de faixas agrupada por álbum

catrox-h1 = CaTRoX, sem Windows por baixo
    .lede = O rox já vem com um espaço de trabalho CaTRoX. Esta é a página sobre o porquê, e sobre as pessoas em cujo trabalho ele se apoia.

catrox-credit = Crédito onde é devido
    .body = O CaTRoX é um tema de foobar2000. O design e o esquema de cores originais são do eXtremeHunter1972, e a edição que a maioria das pessoas realmente usou é o [CaTRoX_QWR](https://theqwertiest.github.io/CaTRoX_QWR/), reconstruído e mantido pelo TheQwertiest. O rox não tem ligação com nenhum dos dois, e nada aqui é código deles. O espaço de trabalho abaixo é uma recriação de um visual que eles fizeram.

catrox-was = O que o CaTRoX era
    .p1 = Um layout denso, escuro e voltado a informação para o foobar2000: a capa renderizada como um CD, uma lista de campos de metadados de um lado, faixas agrupadas por álbum com pontos de avaliação, e uma barra de menus exatamente onde uma barra de menus fica. É a coisa que as pessoas querem dizer quando falam que o foobar2000 pode ficar bonito, e é a maior parte do motivo pelo qual alguém aguentou configurar o foobar2000 para começar.
    .p2 = Ele nunca foi um skin no sentido que um player de música normalmente dá à palavra. O CaTRoX é uma pilha de componentes, scripts de painel e configuração, montada. Foi isso que o tornou poderoso, e é isso também que o torna difícil de mover, difícil de compartilhar e fácil de quebrar.

catrox-nekorox = Onde o NekoRoX entrou
    .p1 = O autor do rox manteve um fork dele por anos. O [NekoRoX](/nekorox) era o CaTRoX com um monte de painéis próprios, plugins e módulos de conveniência por cima: navegação por árvore e por filtros, modos mini e micro player, um painel de letra sincronizada, um cover flow, presença no Discord, ferramentas de Last.fm. Hoje tem um aviso no topo do README dizendo que não é mais mantido, e apontando para cá.
    .p2 = O motivo desse aviso é o conteúdo honesto desta página. Mudar para o Linux em tempo integral significou rodar a montagem inteira pelo Wine, e uma pilha sustentada por gambiarras empilhadas, em alguns pontos renderizando Internet Explorer dentro de painéis, não gosta nada de uma camada de tradução. Rodava. Também parecia estar a uma atualização de parar, para sempre, com uma década de configuração dentro.

catrox-recreation = A recriação
    .body = O espaço de trabalho CaTRoX no rox é aquele layout reconstruído a partir de painéis nativos: a renderização circular da capa, a lista de campos de metadados, a lista de faixas agrupada por álbum com os pontos de avaliação, a barra de menus. É um visual reproduzido, não um port de nada. Nada do código do CaTRoX existe no rox e nem poderia, já que o rox é Rust sobre [gpui](@gpui) e o CaTRoX são scripts de painel rodando dentro do foobar2000. A discussão maior com o foobar2000, inclusive as linhas em que ele ainda está na frente, está [na página dele](/foobar2000-alternative).
    .after = O que mudou foi o que custa ter isso. No rox um visual inteiro é um arquivo único guardando layout, paleta e aparência juntos, então o espaço de trabalho CaTRoX é um clique na janela de boas-vindas, e o que você constrói a partir dele é um arquivo que dá para entregar a outra pessoa. Sem lista de componentes, sem ordem de instalação, sem configuração que só se remonta na máquina em que foi construída.

catrox-shot-alt = O espaço de trabalho CaTRoX no rox: uma renderização circular da capa como CD, uma lista de campos de metadados à esquerda com título, artista, álbum, codec e bitrate, e faixas agrupadas por álbum com pontos de avaliação à direita.

catrox-limits = O que você não recupera
    .aside = O que você ganha no lugar é um layout que abre no Linux e no macOS sem Wine chegando perto, sobrevive a uma atualização do sistema, e viaja como um arquivo só. Depois de uma década mantendo o original, essa troca é o motivo inteiro de o rox existir.

catrox-limit-panels = Nem todo painel do CaTRoX tem equivalente. O rox tem uns cinquenta tipos de painel próprios e não são os mesmos cinquenta.
catrox-limit-youtube = Sem reprodução do YouTube. CaTRoX e NekoRoX tinham isso por componentes; o rox toca o que está no seu disco.
catrox-limit-plugins = Plugins trazem fontes, letras, busca de tags e informações de artistas, e renderizadores desenham imagens, mas nenhum dos dois processa áudio ou acrescenta um tipo novo de painel. O que você teria resolvido com esse tipo de componente do foobar2000 precisa já existir no rox, ou simplesmente não existe.
catrox-limit-fidelity = É uma recriação feita de fora. Os detalhes diferem, e uma correspondência pixel a pixel nunca foi o objetivo.

# $others é a quantidade de espaços de trabalho que vêm com o rox menos este
# aqui. Já foi o literal "Cinco", que deixou de ser verdade dois espaços de
# trabalho atrás.
catrox-closer = Experimente
    .body = O espaço de trabalho CaTRoX já vem com o rox, a um clique na janela de boas-vindas. Outros { $others } também, incluindo um [layout Foobar e um com cara de WinAmp](/#looks).

## Cue sheets

cue-breadcrumb = Cue sheets
cue-title = Tocando rips em FLAC e CUE, uma faixa por vez
    .description = Uma imagem de disco inteiro ao lado de um cue sheet, indexada como faixas de verdade: cada trecho busca, ordena, faz scrobble e emenda sem intervalo no seguinte, e suas playlists nunca ficam sabendo que três linhas dividem um arquivo.

cue-h1 = Cue sheets, e rips que se comportam como álbuns
    .lede = Se você ripou CDs antes de dividir virar o padrão, um pedaço da sua coleção é um FLAC por disco com um arquivo de texto ao lado. A maioria dos players ou ignora o sheet, ou trata o que ele descreve como coisa de segunda classe. Eis o que o rox faz com isso.

cue-what = O que um rip em cue realmente é
    .p1 = Um arquivo de áudio com um disco inteiro dentro, e um sheet `.cue` listando onde cada faixa começa. É o jeito fiel de preservar um CD, porque as pausas entre as faixas fazem parte do disco e dividir joga isso fora. É também o formato que quebra a premissa sobre a qual toda biblioteca de música é construída: a de que um arquivo é uma faixa.
    .p2 = Os players resolvem isso de uma entre três maneiras. Ignorar o sheet e mostrar uma faixa de setenta minutos. Mostrar as faixas do sheet, mas mantidas separadas da biblioteca de verdade, de modo que busca, ordenação e playlists se comportam diferente com elas. Ou levar a quebra a sério e absorvê-la de uma vez.

cue-rows = Linhas de verdade, não fragmentos
    .p1 = O rox indexa cada trecho do sheet como uma linha comum da biblioteca, identificada pelo arquivo dela mais o número da faixa. Tudo lá adiante lê aquilo como uma faixa, porque para tudo lá adiante é uma faixa. As playlists a registram, as audições grudam nela, a busca a encontra, as colunas de ordenação a ordenam, e nenhuma delas sabe que onze linhas apontam para o mesmo FLAC.
    .p2 = A alternativa que a maioria das implementações escolhe é um caminho sintético, `album.flac#3`, que mantém o banco de dados arrumado e passa o problema para cada pedaço de código que depois abrir aquele caminho. Um corte esquecido ali é um bug silencioso que lê bytes de tag do nada. Uma coleção sem cue sheet nenhum não paga nada por isso: os trechos vivem numa tabela lateral, e nada nos caminhos quentes os lê.

cue-playing = Tocando um trecho como um arquivo
    .p1 = A engine trata um trecho como o mundo inteiro daquela faixa: uma busca precisa até o começo dele, um corte com precisão de amostra nas duas pontas, e um limite de fim que toma o mesmo caminho de um fim de arquivo de verdade. Reprodução sem intervalo, crossfade, parar depois da atual e repetir funcionam todos sem saber que trechos existem.
    .p2 = O corte da cabeça é o detalhe que importa. Uma busca precisa cai num limite de pacote e não na amostra exata. Sem descartar os quadros entre a aterrissagem e o começo do trecho, toda faixa abre com o rabo da anterior. É esse o som de uma implementação de cue que ninguém terminou.
    .p3 = Faixas consecutivas de um rip dividem um grupo de álbum, e é isso que impede o crossfade de passar por cima das emendas sem intervalo do próprio disco. Um rip toca como o disco de onde foi cortado.

cue-scanning = Escaneando, e mudando de ideia
    .p1 = O sheet reivindica a imagem dele. Enquanto um cue lista um arquivo, aquele arquivo não ganha linha própria, então você não acaba com onze faixas mais uma duplicata de setenta minutos. A atualidade se guia por qual dos dois foi modificado por último, então editar o sheet ou o áudio recorta o rip na próxima varredura. Apague o sheet e a imagem volta a ser uma única linha comum.
    .p2 = Os metadados preferem o sheet e caem nas tags da própria imagem. Sheets escritos antes de a disciplina de UTF-8 existir ganham um fallback em cp1252, porque rips antigos são exatamente o público para o qual este recurso existe.

cue-ratings = Avaliações que não carimbam o disco inteiro
    .p1 = O rox normalmente escreve as avaliações nos próprios arquivos, o que é o certo quando um arquivo é uma faixa. Num rip em cue não é: a imagem pertence às onze faixas, então uma escrita por faixa carimbaria todas elas com as mesmas estrelas.
    .p2 = O escritor recusa a metade em arquivo para essas linhas e o banco de dados guarda o valor. Já as edições de tag vão para a própria folha: título, artista e compositor nas linhas da faixa, os campos do álbum para a folha inteira. Você fica com avaliações por faixa num rip, e sua imagem sai disso idêntica byte a byte.

cue-outstanding = De fora, por enquanto
    .body = Os picos da forma de onda e a passagem de análise acústica ainda leem a imagem inteira em vez do trecho. As letras são por arquivo, então um rip divide uma letra só. Medição de ReplayGain por trecho e blocos CUESHEET embutidos em FLAC seguem sem tratamento. Cada um deles é aditivo sobre a forma como os trechos são identificados, e nenhum muda isso.

cue-later = As partes que você só notaria depois
    .aside = A medida disto não é se um rip toca. É se, um mês depois, alguma coisa na biblioteca ainda se comporta diferente por ter vindo de uma imagem.

cue-later-m3u = A exportação m3u escreve os trechos como `path#N`, e a importação prefere uma correspondência exata de caminho, então uma lista faz a ida e volta por outro software sem colapsar na imagem.
cue-later-scrobble = O scrobbling e o aviso de faixa tocando deduplicam no par, então as onze faixas de um disco viram onze scrobbles em vez de um só, bem comprido.
cue-later-listens = As audições voltam a grudar no trecho certo depois de uma nova varredura, então um disco mantém o histórico de reprodução por faixa mesmo quando todos os trechos carregam tags idênticas.
cue-later-replaygain = Só o par de valores de álbum do ReplayGain é aproveitado. Valores de faixa escritos contra uma imagem de disco inteiro descrevem o disco, então são ignorados em vez de acreditados.

cue-closer = Aponte para a prateleira que você nunca dividiu
    .body = O scanner pega os sheets já na primeira passagem, junto com todo o resto. Mais sobre [o que quebra em escala de biblioteca](/best-music-player).

## foobar2000

fb-breadcrumb = Alternativa ao foobar2000
fb-title = Uma alternativa ao foobar2000 para Linux, macOS e Windows em { $year }
    .description = O foobar2000 acertou nos layouts de painéis, no tagging profundo e numa comunidade de temas, e deixou a maior parte disso presa no Windows. O rox é um player nativo e de código aberto que leva os três para o Linux e o macOS.
    .image-alt = O logo do rox acima da frase em inglês: a foobar2000 alternative that runs everywhere. Abaixo, o player rox no espaço de trabalho Foobar, com colunas de artistas e álbuns ao lado de uma lista de faixas agrupada por álbum

fb-h1 = Uma alternativa ao foobar2000 que roda em todo lugar
    .lede = O foobar2000 acertou em três coisas que quase nada mais acerta ao mesmo tempo, e deixou duas delas presas no Windows. O rox é a tentativa de levar as três para o outro lado.

fb-right = O que o foobar2000 acertou
    .p1 = Uma interface que você monta a partir de painéis, em vez de aceitar o que o desenvolvedor entregou. Uma comunidade de temas em cima disso, que é como CaTRoX, [NekoRoX](/nekorox) e Georgia existem. E gerenciamento de tags e de biblioteca que não cai quando a coleção tem dezenas de milhares de arquivos.
    .p2 = Muitos players fazem uma dessas. Bem poucos fazem duas. A combinação que faz as três é praticamente exclusiva do Windows há vinte anos, e toda tentativa de movê-la significou abrir mão de uma delas.

fb-leaves = Onde ele te deixa na mão
    .p1 = No Linux não existe build oficial do foobar2000, então as opções honestas são o Wine ou outra coisa. O Wine funciona bem até parar de funcionar. Um skin como o CaTRoX se apoia em gambiarras empilhadas e, em alguns pontos, no Internet Explorer renderizando dentro de painéis, e rodar isso por uma camada de tradução mostra exatamente o quanto se sustenta na sorte. Está sempre a uma atualização do sistema de quebrar.
    .p2 = O macOS está melhor do que era. O foobar2000 v2 traz uma build de Mac de verdade com um layout que dá para personalizar, e alguns componentes já a suportam. A maior parte do ecossistema de componentes e skins que fez a versão de Windows valer um fim de semana de configuração continua sendo só de Windows.
    .p3 = E no próprio Windows não tem nada errado. Isso merece ser dito com todas as letras: se você está no Windows e seu foobar2000 funciona, o rox não é uma emergência.

fb-does = O que o rox faz a respeito
    .p1 = Nativo nas três plataformas, um binário para cada, escrito em Rust sobre [gpui](@gpui). Uns cinquenta tipos de painel que você mesmo arruma, duplica com configurações independentes e destaca em janelas de verdade do sistema. O scanner da biblioteca lê tags completas, durações reais e o codec, a taxa de amostragem e a profundidade de bits de cada arquivo, sem passar o olho nos cabeçalhos, e ele aguenta 60.000 faixas.
    .p2 = A resposta para temas é a parte que mais mudou. Um espaço de trabalho é um arquivo único carregando layout, paleta e aparência juntos. Você edita, você quebra, você entrega para outra pessoa e ela recebe exatamente o que você tinha. Um dos { workspace-count } que já vêm com o rox é uma [recriação do CaTRoX](/catrox), que é a declaração honesta de intenção.

fb-shot-alt = O espaço de trabalho CaTRoX no rox: o skin de foobar2000 recriado nativamente, com uma renderização circular da capa como CD, uma lista de campos de metadados à esquerda e faixas agrupadas por álbum com pontos de avaliação.

fb-table = Lado a lado
    .caption = foobar2000 e rox comparados em suporte a plataformas, temas, licenciamento e maturidade
    .area = Área
    .method = Três linhas vão para o foobar2000, e são as três que levariam anos para fechar. Uma tabela de comparação em que uma coluna ganha tudo é anúncio, não comparação.

fb-row-linux = Nativo no Linux
    .fb = Sem build oficial. Só Wine.
    .rox = De primeira, x86_64.

fb-row-macos = Nativo no macOS
    .fb = Build oficial desde a v2.
    .rox = De primeira, Apple Silicon.

fb-row-windows = Nativo no Windows
    .fb = A casa dele. Vinte e tantos anos disso.
    .rox = De primeira, x86_64.

fb-row-panels = Painéis que você monta
    .fb = Sim. A interface padrão tem edição de layout, e o Columns UI acrescenta os próprios painéis.
    .rox = Uns cinquenta tipos de painel, embutidos, sem componentes para instalar.

fb-row-sharing = Compartilhar um visual
    .fb = Um skin é componentes, configurações e scripts. Um perrengue conhecido.
    .rox = Um arquivo com layout, paleta e aparência.

fb-row-source = Código disponível
    .fb = Freeware de código fechado.
    .rox = AGPL-3.0, tudo.

fb-row-components = Ecossistema de componentes
    .fb = Cada um construiu sobre o anterior. Qualquer coisa que você imaginar.
    .rox = Plugins para fontes, letras, busca de tags e informações de artistas, renderizadores para o visual. Sem DSP, sem UI.

fb-row-maturity = Maturidade
    .fb = Desde 2002. Ele não te surpreende.
    .rox = Desde 2026. Vai surpreender, de vez em quando.

fb-row-footprint = Pegada
    .fb = Famosamente minúscula.
    .rox = Um binário de 166 MB num download de 56 MB, 164 MB residentes com 60 mil faixas no Linux.

fb-not = Quem não deveria trocar
    .p1 = Se você está no Windows, seus componentes estão configurados e o setup está estável há uma década, não há nada aqui que valha a bagunça. Se você depende de um componente do foobar2000 para DSP ou para um painel de interface próprio, o rox não consegue substituí-lo: os plugins dele trazem fontes, letras, busca de tags e informações de artistas, os renderizadores dele desenham imagens, e param por aí. Se você quer um software que já cometeu todos os erros dele, o rox é duas décadas novo demais.
    .p2 = Se você mudou para o Linux e deixou o setup para trás, ou está num Mac sem a maioria dos componentes de que dependia, é essa a lacuna em que isto foi construído.
    .p3 = O outro lado de chegar tarde merece ser dito. Nada no rox precisa continuar compatível com uma decisão tomada em 2002, e é assim que um visual inteiro acaba sendo um arquivo compartilhável em vez de um grafo de componentes, que uma base de código cobre as três plataformas, e que uns quarenta tipos de painel já vêm junto em vez de serem montados um download por vez. É também por isso que a identidade de uma faixa nunca ficou presa a caminhos de arquivo, que é o que torna possível, mais adiante, juntar uma coleção local com qualquer outra coisa. A maior parte desses 166 MB é a mesma história.
    .aside = Painéis que se destacam em janelas de verdade do sistema, ou uma paleta que se retinge pela capa que estiver tocando, nunca entraram na tabela acima. Não havia o que colocar na outra coluna. Se são diferenças assim que você procura, o rox é o lugar.

fb-closer = Experimente na sua própria coleção
    .body = Livre, de código aberto sob a AGPL, sem conta, e roda a partir de uma pasta se você preferir não instalar nada. Aponte para a coleção que quebra outros players.
    .fine = Ou leia o [código](@repo) antes. É um jeito razoável de avaliar um player que quer acesso de escrita às suas tags. Ainda pesando? Os [critérios que separam os players de biblioteca](/best-music-player) estão escritos à parte, benchmarks incluídos.

## Mp3tag

mp3tag-breadcrumb = Alternativa ao Mp3tag
mp3tag-title = Uma alternativa ao Mp3tag para Linux e macOS em { $year }
    .description = Edição de tags em lote de MP3 e FLAC a APE e Musepack, uma grade por arquivo para as importações bagunçadas, avaliações escritas nos próprios arquivos, e um caminho de escrita que nunca edita um original no lugar.
    .image-alt = O logo do rox acima da frase em inglês: a tag editor you can point at ten thousand files. Abaixo, o player rox com oito faixas selecionadas e o Editor de tags aberto ao lado

mp3tag-h1 = Um editor de tags que você pode apontar para dez mil arquivos
    .lede = O Mp3tag é a ferramenta que a maioria das pessoas quer dizer quando fala editor de tags, e não existe build de Linux dele. O rox tem um editor completo dentro, e um caminho de escrita feito para o caso em que um lote é grande o bastante para “geralmente funciona” não bastar.

mp3tag-isnt = Comece pelo que isto não é
    .p1 = O rox é um player de música que contém um editor de tags sério. O Mp3tag é um tagger dedicado, e como tagger dedicado ele é melhor: scripting, ações, strings de formato que você compõe, e vinte anos de arestas aparadas. Se o que você quer é uma ferramenta separada para rodar sobre uma pasta e depois fechar, no Windows, é essa.
    .p2 = O argumento para fazer isso dentro do rox é que etiquetar uma coleção normalmente não é uma tarefa que se termina. É algo que você faz enquanto escuta, no arquivo que acabou de notar que estava errado. Por isso o editor estar preso ao player e à biblioteca é o ponto, e não um meio-termo.

mp3tag-write = O caminho de escrita
    .p1 = Esta é a parte que vale ler mesmo que você nunca instale o rox. A maioria dos escritores de tag modifica seu arquivo no lugar: abre o original, reescreve a região de metadados e torce. Isso dá certo dezenas de milhares de vezes e catastroficamente errado uma, porque uma queda, um disco cheio ou um drive arrancado no meio deixam um arquivo que não abre mais, com o seu áudio dentro.
    .p2 = O rox nunca escreve dentro de um original. Toda edição copia o arquivo, aplica a mudança na cópia, verifica o resultado lendo os metadados de volta e calculando o hash do fluxo de áudio para confirmar que ele é idêntico byte a byte ao que entrou, e só então renomeia a cópia atomicamente por cima do original. Se qualquer passo falhar, a cópia é apagada e seu arquivo fica intocado, porque ele nunca foi aberto para escrita.
    .p3 = Cada arquivo também é isolado, então um arquivo problemático num lote de quatro mil falha sozinho, sem derrubar a execução inteira.

mp3tag-cost = O custo
    .body = Copiar, verificar e renomear significa que toda edição precisa por um instante de espaço livre igual ao tamanho do arquivo, e é mais lento que escrever no lugar. Num lote de alguns milhares de FLACs isso é tempo real e disco real. É a troca que o rox faz de propósito, e é o motivo inteiro de o editor ser seguro de apontar para uma biblioteca em vez de para uma pasta.

mp3tag-batch = Editar um lote sem achatá-lo
    .p1 = Selecione quantas faixas quiser e o editor abre como um formulário compartilhado. Um campo em que todos os arquivos concordam mostra o valor; campos que discordam ficam vazios sob um marcador de vários valores. Só os campos que você realmente mexer escrevem alguma coisa, então um campo intocado nunca reescreve um arquivo. E aqueles que seriam sem sentido carimbar numa seleção, título e número da faixa e número do disco, se travam sozinhos num lote.
    .p2 = Quando um arquivo dentro do lote está errado, o formulário vira uma tabela: uma linha por faixa, uma coluna por campo, os campos travados por faixa editáveis ali mesmo. É a visão para aquela importação em que todo título e todo número está errado de um jeito diferente, e ela ganha de entrar campo por campo. As duas visões gravam como um lote só pelo mesmo caminho de escrita, e o resultado cai na biblioteca sem nova varredura.

mp3tag-specs = O que ele lê e escreve
mp3tag-spec-formats = **Formatos.** ID3v2, comentários Vorbis, átomos MP4 e APEv2 atrás de um editor só, então MP3, FLAC, Opus, M4A, WavPack, Monkey's Audio e Musepack são a mesma tela. Arquivos Ogg Vorbis, WAV, AIFF, CAF, Matroska de áudio e AAC puro tocam e são indexados, mas o rox não consegue escrever tags neles.
mp3tag-spec-ratings = **Avaliações.** Escritas nos próprios arquivos por FMPS e POPM, e não num banco de dados que você não pode levar.
mp3tag-spec-genres = **Gêneros com vários valores.** Listas de verdade, com as unificações guardadas como uma opinião da biblioteca em vez de uma reescrita das suas tags.
mp3tag-spec-art = **Capas.** Capas de álbum com várias imagens, adicionadas e substituídas pelo mesmo caminho atômico.
mp3tag-spec-lookup = **Consulta.** Tags e capas do MusicBrainz, do iTunes e do Deezer, aplicadas pelo mesmo diff, então você vê o que muda antes de escrever.
mp3tag-spec-repair = **Reparo.** Uma passagem para arquivos cujas tags estão danificadas de maneiras específicas e conhecidas em vez de meramente erradas, aquelas que fazem outros taggers mostrarem uma faixa como um nome de arquivo com duração zero.
mp3tag-spec-patterns = **Padrões, nos dois sentidos.** Uma string de formato como `%artist% - %title%` lê tags de um nome de arquivo, e o mesmo padrão ao contrário renomeia arquivos a partir das tags deles. Os dois mostram a prévia de cada faixa antes de escrever qualquer coisa.
mp3tag-spec-replace = **Localizar e substituir.** Qualquer campo cujos valores diferem dentro de um lote aceita um texto para localizar e outro para substituir, literal ou regex com `$1`, e a prévia conta quantas faixas mudam antes de escrever qualquer coisa.
mp3tag-spec-sortnames = **Nomes de ordenação e leituras.** As tags de ordenação que seus arquivos carregam decidem onde um nome é arquivado. Onde não há nenhuma, o MusicBrainz preenche os nomes de ordenação dos artistas, e nomes japoneses, coreanos e chineses ganham uma leitura em letras latinas que alimenta a busca e os índices de letras. Os dois moram no banco de dados do rox, e seus arquivos ficam intocados.
mp3tag-spec-health = **Saúde da biblioteca.** Uma janela de blocos, um por tag, cada um abre a biblioteca filtrada nas faixas em que ele falta: gênero, ano, avaliação, nomes de ordenação, ReplayGain, mais capa, duplicatas e buracos na numeração das faixas.

mp3tag-stay = Quem deveria ficar com o Mp3tag
    .p1 = Se você está no Windows e se apoia em ações, scripting ou no trabalho mais elaborado com strings de formato, o rox não tem equivalente e isto seria um retrocesso. Se você quer um tagger que não seja também um player, este é o formato completamente errado.
    .p2 = Se você está no Linux ou num Mac, ou se etiquetar acontece no meio da escuta em vez de como uma tarefa separada, é essa a lacuna que isto preenche.
    .aside = O caminho de escrita é a parte que não tem contraparte para comparar. Verificar o hash de um fluxo de áudio antes de renomear por cima de um original não é algo que um tagger faça, a menos que ele espere ser apontado para tudo que você tem. Se é esse tipo de cuidado que você quer entre uma edição e seus arquivos, é isso que isto é.

mp3tag-closer = Aponte para a pasta de que você vem fugindo
    .body = Livre e de código aberto, sem conta, e roda a partir de uma pasta se você preferir não instalar nada. O [lado biblioteca disso](/best-music-player) está escrito à parte, e se você vem de um setup de Windows tem uma comparação com o [MusicBee](/musicbee-alternative) e outra com o [foobar2000](/foobar2000-alternative) também.

## A visualização

viz-breadcrumb = Visualização de música
viz-title = Uma visualização de música embutida no player - rox
    .description = Painéis de espectro, forma de onda e VU, presets Milkdrop num painel ou atrás do app inteiro, e shaders WGSL movidos por sinais nomeados que você tira do áudio que está tocando e leva para onde quiser.
    .image-alt = O logo do rox acima da frase em inglês: a visualizer that lives in the player. Abaixo, um preset do Milkdrop que desenha anéis âmbar em volta de uma linha de horizonte brilhante

viz-h1 = Uma visualização que mora dentro do player
    .lede = A maioria dos players te dá um analisador de espectro e para por aí. O rox tem esses painéis, um motor Milkdrop para vinte anos de presets, e debaixo deles uma camada de modulação: sinais nomeados tirados do áudio, roteados para entradas de shader que você mesmo escreve, salvos no mesmo arquivo em que mora o resto do seu tema.

viz-panels = Primeiro os painéis comuns
    .p1 = Um painel de espectro com estilos de barra, bloco ou linha, gradientes, marcas de pico com gravidade própria, rótulos de frequência, e zoneamento dividido que analisa acima e abaixo de uma frequência escolhida com tamanhos de janela diferentes, de modo que cada ponta da faixa troca reatividade por resolução nos próprios termos. Uma tira de forma de onda que desenha a faixa inteira, por canal, e busca onde você clicar. Um medidor VU. Uma prateleira de capas que as gira em 3D de verdade. Nada disso precisa de uma linha de código, e é o que a maioria das pessoas vai usar.
    .p2 = Pausar congela as barras onde estavam, em vez de deixá-las cair até o chão. Isso soa pequeno até você querer olhar exatamente o instante em que pausou.

viz-milkdrop = Milkdrop, num painel e atrás de tudo
    .p1 = Um painel Milkdrop renderiza presets pelo libprojectM numa thread própria e desenha o resultado pela mesma cadeia de shaders que todo o resto: ele encaixa, vira aba e se solta como qualquer outro painel, e um shader de superfície passa por cima do mesmo jeito. O rox traz dezoito presets próprios. Solte um pacote de presets na pasta indicada na página Presets, o Cream of the Crop ou o conjunto original do MilkDrop, e aperte Reescanear. Texturas que vêm dentro de um pacote são encontradas sozinhas.
    .p2 = Escolher preset abre um navegador em janela própria: uma árvore de pastas ou uma grade de miniaturas, um filtro, uma chave de favoritos e navegação pelo teclado. Clicar num preset já o carrega atrás da janela, então o que você vê é o render de verdade e não uma prévia. A rotação define o que Próximo, Anterior e a troca por tempo percorrem, e a trava segura um preset de uma faixa para a outra.
    .p3 = O mesmo motor roda como fundo atrás de cada janela, composto sobre a capa desfocada na intensidade que você define. Um preset pode manter as próprias cores, inverter para o tema claro, pintar na paleta ou pegar a cor da capa que toca mantendo o próprio detalhe, e um tom de álbum puxa os matizes para a capa. Uma fila parada faz ele sumir num fade e a thread de render para, então um visual parado não custa nada.

viz-shaders = Shaders, em cada superfície que o rox tem
    .p1 = Um shader do rox é um estágio de fragmento WGSL. Ele pode rodar sobre o corpo de um único painel, como um painel de Shader próprio, como um overlay sobre a janela inteira, como um fundo por cima da capa e debaixo de todos os painéis, ou como um item num canvas. Overlay e fundo têm cada um uma chave que os estende para todas as janelas abertas do rox. Mesma linguagem, mesmo bloco de uniforms, mesmo roteamento em todos eles.
    .p2 = Todo shader recebe o relógio, a resolução, o ponteiro, e oito floats de metadados que descrevem o momento: volume, onde o cursor está dentro da faixa, se o áudio está de fato se movendo, a duração da faixa, e quão escura a paleta atual renderiza. Assim um shader consegue se vestir para claro e escuro, em vez de servir só ao tema contra o qual foi escrito.
    .p3 = Um shader de painel também pode ler o que o painel realmente desenhou. Um vínculo de máscara entrega a ele a própria pintura do painel reproduzida sobre transparência, e os painéis publicam a forma do conteúdo deles, então uma sombra ou um brilho segue uma capa em letterbox em vez das barras vazias dos dois lados.
    .p4 = Passando de um estágio, um comentário `// @pass` divide o texto numa cadeia de até oito, cada um capaz de ler pelo nome os passes anteriores. É disso que uma pirâmide de blur ou um bloom de dois estágios precisa. Uma linha `// @asset` nomeia uma imagem para amostrar, e `// @asset art: @cover` vincula a capa da faixa que toca, revinculando quando a faixa vira. Dez exemplos vêm com o aplicativo, cada um demonstrando uma parte diferente desse contrato em vez de dez variações de um plasma.
    .p5 = Aponte o painel para um arquivo no disco e o rox fica de olho nele. Salve no seu editor e a janela já tem. Um salvamento que não compila deixa a última versão boa na tela com o erro no painel, porque perder a imagem é um jeito ruim de descobrir que você digitou um ponto e vírgula errado.

viz-signals = Os sinais são a parte diferente
    .p1 = Um shader com um relógio dentro é um protetor de tela. O que o torna uma visualização é o que você dá de comer a ele, e no rox isso é um conjunto de sinais nomeados compartilhado pelo aplicativo inteiro. Você os monta numa janela própria, em Aplicativo, ao lado do equalizador, e ela traz um espectro e um transporte pelo mesmo motivo que o equalizador traz: você escolhe uma banda de olho e de ouvido, contra aquilo que está realmente tocando.
    .p2 = Sete tipos de fonte. Uma **banda** é a energia entre duas frequências, o sinal em que uma onda cavalga. **Nível** é a mistura inteira. Um **onset** pulsa quando uma banda salta acima da média recente dela, o sinal em que uma batida cavalga. Uma **batida** pulsa a cada batida numa banda, e continua achando as batidas quando a música é densa e alta. Um **gatilho** pulsa quando uma banda cruza uma linha que você desenhou, para material em que a média móvel nunca chega a cair e um onset silencia depois do primeiro compasso. Um **total** soma outro sinal ao longo do tempo e dá a volta em um, então um shader pode lê-lo como uma fase que avança enquanto a música está alta e empaca enquanto não está. Uma **nova faixa** pulsa quando outra faixa começa.
    .p3 = Cada um traz uma suavização de resposta e um gate. O gate é a configuração que merece o lugar dela: uma banda cavalgando no ruído da sala segura todo controle preso a ela ligeiramente fora do repouso para sempre, e um limiar com uma curva acima dele entrega silêncio entre as batidas no lugar disso. O medidor desenha o valor sem gate com o limiar marcado por cima, já que uma barra que sumiu debaixo do próprio gate não ajudaria em nada a posicionar o gate.
    .p4 = Uma rota liga um sinal a um parâmetro com um intervalo de saída e uma curva: este sinal, este alvo, daqui até ali, curvado como você escolher. As rotas chegam aos dezesseis slots que todo shader tem, e à posição, rotação, escala e opacidade de um item do canvas. Um slot de shader para o qual nada está roteado ganha um controle simples, então um visual pode ser metade regido pela música e metade ajustado na mão.

viz-canvas = O canvas
    .p1 = Um painel Canvas coloca itens em profundidade sob uma única câmera: grades que contêm painéis comuns, imagens, texto, shaders, e grupos deles que se movem e se inclinam juntos. Imagens, alvos de renderização e shaders simples ganham perspectiva de verdade. Painéis e texto ficam planos de frente para a tela e ainda assim mantêm a ordem de profundidade e a paralaxe. Um canvas pode preencher a janela inteira.
    .p2 = Uma rota move a posição, rotação, escala ou opacidade de um item conforme um sinal, ou conforme um ciclo de tempo que corre no relógio do próprio canvas. Um clique num item pode rodar um comando da lista do rox, a mesma de onde um botão de Controles personalizados escolhe. Texto pode mostrar o que está tocando com um padrão de marcadores `%field%`, e um item pode mudar de aparência ou sumir conforme o estado do player, escolhido em listas. Um item também pode ficar escondido até o ponteiro se mover ou passar por cima dele.
    .p3 = Exportar objeto salva um item, muitas vezes um grupo, como um arquivo `.roxo` com as imagens, shaders e sinais que ele usa. Assim, um relógio ou um selo do visual de outra pessoa pode ir para o seu canvas sem trocar o seu.

viz-renderers = Renderizadores
    .body = Um renderizador é um programa fora do rox que desenha a imagem de um painel Renderizador, de um alvo de renderização num canvas ou do fundo da janela. É a divisão que o Spout e o Syphon tornaram comum em software de VJ, um programa desenhando e outro mostrando, levada aqui por memória compartilhada que o rox entrega ao renderizador. O rox manda para ele os sinais da música e a posição de reprodução e mostra os quadros que ele devolve, então ele pode desenhar o que um único estágio WGSL não consegue, como vídeo ou uma cena 3D, sem que nada do código dele rode dentro do rox. Ele é instalado como um pacote `.roxr`, ligado por um cartão e roda numa sandbox. [Como renderizadores são instalados e rodam](/plugins#renderers).

viz-tap = Medido antes do controle de volume
    .body = O ponto de escuta que a visualização lê fica antes do volume de saída. Abaixar a música não faz ela parecer mais quieta do que é, e um sinal ajustado num volume continua certo em qualquer outro. O equalizador e o ReplayGain continuam aparecendo, já que rodam antes e fazem parte do que você está ouvindo.

viz-critters = Critters, como argumento
    .body = Um dos espaços de trabalho que já vêm com o rox é o player inteiro renderizado como uma impressão de 1 bit: um dither ordenado sobre cada superfície, tons que esmagam com o sub-grave, e uma parede de ruído atrás dos painéis que se move com a música. São cinco sinais e quatro shaders num arquivo só, e nada disso é um caso especial dentro do aplicativo.
    .caption = Carregue pela janela de boas-vindas, depois abra as configurações e desmonte. [O resto deles](/#looks).

viz-trust = Rodando o shader de um estranho
    .p1 = Os shaders viajam dentro dos arquivos de espaço de trabalho e de objeto, o que significa que um visual importado chega carregando código de outra pessoa.
    .p2 = Nada roda antes de você mandar. O código de cada shader recebe uma impressão digital, e a lista de aprovados é local da máquina e só é escrita por uma ação direta: você escolheu o arquivo, você recarregou, você escolheu uma predefinição, você apertou Aprovar. Um visual que chegou num pacote fica ali inerte, com um botão embaixo, até então. Os exemplos que vêm com o rox são confiáveis por construção, porque estão compilados dentro do binário.
    .p3 = Ligar um deles abre uma janela de confirmação que espera por uma resposta em vez de contar o tempo, e essa janela nunca é sombreada. Faça o shader o que fizer com o resto da tela, o caminho de volta continua legível.

viz-limits = O que não está coberto
    .aside = A distância entre “quero o player inteiro piscando no bumbo” e ter isso é uma banda, um gate e uma rota, e nenhum dos três precisa recompilar nada.

viz-limit-routes = As rotas alcançam os slots dos shaders e os itens do canvas. As configurações próprias de um painel, como a faixa de frequências de um espectro, continuam sendo controles que você ajusta na mão, então um painel que se move com a música é um painel num canvas.
viz-limit-canvas = Num canvas, painéis e texto ficam planos de frente para a tela. Um shader que lê a tela, uma imagem ou o próprio último quadro, ou que tem mais de um passe, também fica plano.
viz-limit-avs = Presets Milkdrop, não AVS. Não existe importador para o AVS do Winamp. E um preset é um arquivo no seu disco, então qual está carregado fica por máquina em vez de viajar dentro de um espaço de trabalho.
viz-limit-midi = Sem superfície de controle MIDI ou OSC. O que se move é movido pelo áudio, pelo ponteiro e pelo relógio próprio de um canvas.
viz-limit-battery = Um passe de janela inteira é um passe de GPU de verdade a cada quadro, e um fundo de renderizador ou um canvas com uma rota de tempo mantêm a janela desenhando com a música parada. Num laptop na bateria, isso é uma escolha que você está fazendo.

viz-closer = Experimente na sua própria coleção
    .body = Nada aqui liga para lugar nenhum: a análise é o áudio que já está passando pelo player. Mais sobre [o que um espaço de trabalho carrega](/#exchange).

## NekoRoX

neko-title = NekoRoX, o tema de foobar2000, reconstruído nativo
    .description = O NekoRoX era um fork do CaTRoX para foobar2000: painéis próprios, letras sincronizadas, presença no Discord, ferramentas de Last.fm. Está arquivado agora, e o rox é o player nativo que o autor dele construiu no lugar.
    .image-alt = O logo do rox acima da frase em inglês: NekoRoX, the foobar2000 theme, and where it went. Abaixo, o tema NekoRoX rodando no foobar2000, com um carrossel de capas ao lado de uma lista de faixas com avaliações em estrelas

neko-h1 = NekoRoX, o tema de foobar2000, e para onde ele foi
    .lede = O NekoRoX era um tema de foobar2000: um fork do CaTRoX com uma década de painéis, plugins e correções empilhados por cima. Eu o mantive como [catlinman](https://github.com/catlinman) até deixar de ser possível manter. O rox é o que eu construí no lugar, e o visual padrão dele é aquele layout reconstruído do zero.

neko-shot-alt = O tema NekoRoX de foobar2000: um layout escuro com abas INF, BIO, LYR, ART e LIB, um mural de capas à esquerda, faixas agrupadas por álbum com avaliações em estrelas à direita, e uma forma de onda âmbar com um analisador de espectro embaixo.
neko-shot-caption = O NekoRoX rodando no foobar2000, no Windows, em 2022.

neko-was = O que o NekoRoX era
    .p1 = Um setup pronto de foobar2000 que você descompactava em `%appdata%` e tinha um player acabado. Escuro, denso, abas para informações, biografia, letra, capa e biblioteca, um mural de capas de um lado, faixas agrupadas por álbum com pontos de avaliação, e uma forma de onda âmbar embaixo com um espectro sob ela. Por baixo havia o Columns UI, um monte de painéis em JScript, um arquivo de layout `.fcl` e uma pasta de fontes que você tinha que instalar na mão.
    .p2 = Começou como [CaTRoX](/catrox), o tema do eXtremeHunter1972, depois levado adiante pelo TheQwertiest. O NekoRoX acrescentou navegação por árvore e por filtros, modos de mini player, um painel de letra sincronizada, um cover flow, presença no Discord e ferramentas de Last.fm, e foi incorporando de volta boa parte do trabalho do TheQwertiest pelo caminho. Nenhum dos scripts por baixo era meu, e o README sempre disse isso.

neko-where = Onde encontrar
    .body = O repositório continua no ar em [github.com/catlinman/foobar2000](https://github.com/catlinman/foobar2000) e os arquivos ainda funcionam. Não é mantido, é só de Windows, e vários dos componentes de que ele depende ficaram parados ou sumiram dos servidores originais. Se você quiser rodar, rode. Só saiba que ninguém vai consertar.

neko-alpha = AlphaRoX, o claro
    .body = O mesmo tema com a paleta invertida, publicado nesta conta como [AlphaRoX](https://github.com/zealsprince/foobar2000). É um fork do NekoRoX, que é um fork do CaTRoX, o que já diz quase tudo sobre o que havia de errado em distribuir um visual desse jeito. Mesma situação do NekoRoX hoje: no ar, funcionando, sem manutenção.
    .alt = O tema AlphaRoX de foobar2000: a contraparte clara do NekoRoX, com fundo branco, um mural de capas à esquerda, faixas agrupadas por álbum com avaliações em estrelas, e uma forma de onda azul com analisador de espectro embaixo.

neko-stopped = Por que parou
    .p1 = Eu mudei para o Linux em tempo integral, o que significou que a montagem inteira passou a rodar pelo Wine. Rodava. Também renderizava Internet Explorer dentro de painéis, e uma pilha sustentada por gambiarras empilhadas não se dá bem com uma camada de tradução. Cada atualização do foobar2000, e cada atualização do Wine, era uma moeda jogada para o alto sobre uma década de configuração.
    .p2 = O problema mais fundo era o formato. Uma instalação do NekoRoX não é um arquivo, é uma lista de componentes, uma ordem de instalação e um conjunto de caminhos que só se remontam na máquina em que foram construídos. É por isso que o README mandava as pessoas copiarem quatro diretórios para dois lugares diferentes. Compartilhar um visual não deveria exigir uma página de instruções.

# $others é a quantidade de espaços de trabalho que vêm com o rox menos o
# padrão e o CaTRoX, os dois já citados na frase. Já foi "outros quatro".
neko-rox = O que o rox faz com isso
    .body = O rox é um player nativo escrito em Rust, no Linux, no macOS e no Windows, sem foobar2000 e sem Wine por baixo. O espaço de trabalho padrão dele é o layout do NekoRoX reconstruído a partir de painéis nativos, e é por isso que as duas capturas se parecem. Tem um [espaço de trabalho CaTRoX](/catrox) junto também, mais outros { $others }.

neko-default-alt = O espaço de trabalho padrão do rox, uma reconstrução nativa do layout do NekoRoX: uma grade de capas ao lado de uma playlist com avaliações em estrelas, uma barra de posição em forma de onda âmbar embaixo, e abas para biografia, letra e metadados.

neko-carried = A lista de recursos, linha por linha
    .after = A coisa que o NekoRoX não conseguia fazer é a que mais me importa. No rox um visual inteiro é um arquivo único carregando layout, paleta e aparência juntos, então você entrega um espaço de trabalho a alguém e a pessoa tem o seu setup. Sem lista de componentes, sem ordem de instalação, sem pasta de fontes.

neko-had-nav = Navegação por árvore e por filtros
    .now = Painel de Árvore de pastas, mais um painel de Filtro em cascata sobre artista, álbum, gênero e ano.
neko-had-mini = Modos mini e micro player
    .now = Um layout mini por espaço de trabalho, alternado pelo transporte, com tamanho de janela próprio.
neko-had-ontop = Sempre no topo
    .now = Um botão Fixar nos controles da janela mantém a janela acima das outras, e Player mini sempre no topo fixa ela sempre que o layout mini está ativo. No Wayland isso precisa do KWin e de uma instalação fora do Flatpak.
neko-had-ratings = Visões de avaliação e contagem de reproduções
    .now = Avaliações de cinco estrelas ou de dez pontos, escritas em POPM e FMPS, e uma coluna de reproduções ordenável.
neko-had-youtube = Busca e reprodução de áudio do YouTube
    .now = Nada. O rox toca arquivos do seu disco.
neko-had-covers = Visualizador de capas e cover flow
    .now = Um painel de Capa e um Carrossel de álbuns que reduz e escurece os vizinhos em direção às bordas.
neko-had-lyrics = Letras sincronizadas em tempo real
    .now = Arquivos LRC destacados no cursor, palavra por palavra quando o arquivo traz o tempo de cada uma, clique numa linha para pular até ela, buscados do lrclib.
neko-had-viz = Visualização e barra de posição por amplitude
    .now = Uma forma de onda da faixa inteira que dá para arrastar, um espectro FFT, um medidor VU, e presets Milkdrop pelo projectM.
neko-had-discord = Discord rich presence
    .now = Tocando agora, estado de reprodução e tempo decorrido pelo IPC do Discord.
neko-had-bio = Busca de biografia ao vivo
    .now = Biografia do artista com fanart, tags, contagem de ouvintes e artistas similares.
neko-had-lastfm = Integração com Last.fm
    .now = Scrobbling, faixa tocando, curtidas espelhadas como loves, e importação de faixas curtidas.

neko-closer = Baixe o rox
    .body = Livre, de código aberto, um binário por plataforma. A [página inicial](/#looks) mostra os { workspace-count } visuais que já vêm com o rox, e a [comparação com o foobar2000](/foobar2000-alternative) cobre onde o foobar2000 ainda está na frente.

## ReplayGain

rg-title = ReplayGain explicado, e o que custa ligá-lo
    .description = O que o ReplayGain realmente faz, ganho de faixa contra ganho de álbum, por que o valor de pico importa, como lidar com os arquivos que ninguém nunca mediu, e por que ReplayGain e reprodução bit-perfect são mutuamente exclusivos.

rg-h1 = ReplayGain, e o que ele te custa
    .lede = Por que um álbum é duas vezes mais alto que o próximo, o que a solução de fato faz com o seu áudio, e por que você não pode ter isso e reprodução bit-perfect ao mesmo tempo.

rg-problem = O problema que ele resolve
    .p1 = Os discos não são masterizados para uma sonoridade comum. Um CD de 1985 e uma remasterização de 2005 do mesmo álbum podem diferir em dez decibéis ou mais, que é a diferença entre confortável e correr para o controle de volume. Coloque uma coleção de quatro décadas no aleatório e você fica mexendo no volume a cada três faixas.
    .p2 = O ReplayGain resolve isso sem tocar no seu áudio. Uma passagem de análise mede a que distância uma faixa está de uma sonoridade de referência e escreve esse número, em decibéis, nas tags do arquivo. Na reprodução o player lê o número e o aplica. Nada é recodificado e nada é destruído, porque a correção mora numa tag e o áudio por baixo é o áudio que você tinha.

rg-modes = Ganho de faixa e ganho de álbum
    .p1 = Todo arquivo medido carrega dois números, e escolher entre eles é a única configuração que realmente muda a sensação de escutar.
    .track = **Ganho de faixa** nivela cada faixa de forma independente. Toda música chega na mesma sonoridade, que é o que você quer no aleatório. Também achata álbuns construídos com dinâmica de propósito: o interlúdio quieto antes do encerramento alto é puxado para cima até bater com ele, e o efeito que a produção pretendia se foi.
    .album = **Ganho de álbum** aplica um único número a todas as faixas do disco, calculado a partir do álbum como um todo. As diferenças relativas dentro do álbum sobrevivem exatamente como foram masterizadas, e o álbum como unidade fica no mesmo nível de outros álbuns. É o padrão certo se você escuta discos do começo ao fim.
    .setting = O rox trata isso como configuração e aplica o número escolhido por faixa conforme ela abre, então é uma preferência e não algo gravado nos arquivos.

rg-peak = O pico, e por que um reforço pode saturar
    .p1 = Junto com o ganho, uma passagem de medição registra a amostra mais alta da faixa. Esse número importa porque as correções do ReplayGain vão nos dois sentidos: uma gravação quieta ganha ganho positivo, e multiplicar amostras que já chegam perto da escala cheia as empurra além dela. Passando da escala cheia não há para onde ir, então a forma de onda achata e você ouve uma distorção que não estava no arquivo.
    .p2 = O pico é o que impede isso. O rox limita um reforço contra o pico que a tag informa, então uma faixa quieta é levantada só até onde dá sem saturar. O resultado é que algumas faixas quietas ficam um pouco abaixo da sonoridade alvo, que é a troca correta e o motivo pelo qual os valores de pico são guardados.

rg-unmeasured = Os arquivos que ninguém nunca mediu
    .p1 = O ReplayGain só funciona em arquivos que carregam as tags, e numa coleção real montada ao longo de vinte anos uma boa fatia não vai carregar. Historicamente isso significava rodar um tagger separado sobre tudo antes de o seu player servir para alguma coisa.
    .p2 = O rox lê as tags onde elas existem, sob os nomes padrão em todo formato que ele indexa: frames TXXX em ID3v2, comentários Vorbis em FLAC, átomos livres em MP4, tags APEv2 em WavPack, Monkey's Audio e Musepack, e as tags de ganho R128 que o Opus carrega, trazidas para a referência do ReplayGain na leitura. Para todo o resto ele mede os arquivos sozinho com uma passagem de sonoridade EBU R128 e guarda o resultado na biblioteca, marcado como medido, para que uma varredura futura consiga distinguir os números do próprio rox do que um tagger escreveu. Se você preferir que os números fiquem nos arquivos, uma configuração os escreve de volta pelo mesmo caminho de escrita verificado que o editor de tags usa.
    .p3 = Essa passagem pode se disparar sozinha. Com a medição automática ligada, os arquivos são medidos assim que a monitoração de pastas se aquieta depois de uma importação, e uma faixa jogada num álbum que já tinha sido medido manda o disco inteiro de volta para nova medição, já que o ganho de álbum é um número sobre o disco e não sobre o arquivo.

rg-skip = A parte que a maioria das páginas pula
    .p1 = O ReplayGain multiplica suas amostras por um número. Isso é processamento. Não é sem perdas, não é passagem direta, e qualquer player que afirme ReplayGain e saída bit-perfect ao mesmo tempo está descrevendo algo que não pode acontecer.
    .p2 = Isso importa se você tem um DAC escolhido com cuidado. Bit-perfect significa que as amostras que chegam ao conversor são as amostras do arquivo, sem modificação, então qualquer coisa que as escale, um controle de volume abaixo da unidade, um equalizador, o ReplayGain, encerra a afirmação. Não existe versão de normalização de sonoridade que deixe os bits em paz, porque mudar a sonoridade é mudar os bits.
    .choice = Qual dos dois você quer é uma escolha de verdade e não uma pegadinha. Bit-perfect importa na escuta crítica de um álbum em hardware bom. O ReplayGain importa em toda outra hora, quando a coleção está no aleatório e você prefere não encostar no volume. A maioria das pessoas deveria rodar o ReplayGain e parar de se preocupar. O ponto é saber qual dos dois está ligado.

rg-bitperfect = O que bit-perfect significa no rox
    .body = Três condições, ditas em vez de enfeitadas: a cadeia de processamento vazia ou desligada, o volume em 100%, e o dispositivo rodando na taxa do próprio arquivo de origem. Cumpra as três e o conversor recebe amostras idênticas bit a bit. Falhe em qualquer uma e ele não recebe, e o rox diz isso em vez de mostrar um selo. ReplayGain ligado é processamento ligado, e ele aparece como processamento ligado.

rg-exclusive = Saída exclusiva, à parte
    .p1 = Bit-perfect também precisa do sistema operacional fora do caminho, que é para isso que serve um modo de saída exclusiva. O rox toma o dispositivo direto: o nome `hw:` do ALSA no Linux, sem dmix, sem plug e sem servidor de som no meio; WASAPI exclusive no Windows; modo hog pelo CoreAudio no macOS. Ele segue a taxa da origem onde o dispositivo permite, e informa com o que o hardware realmente concordou em vez do que foi pedido.
    .p2 = A troca é o que exclusivo significa em todo lugar: enquanto o rox segura o dispositivo, nada mais na máquina toca por ele. Se o dispositivo não puder ser tomado, o rox cai para o modo compartilhado com o estado visível, em vez de ficar mudo e deixar você descobrir por quê.

rg-limits = O que não está coberto
    .aside = A lista de players que te dizem qual dos dois, bit-perfect ou ReplayGain, está valendo agora, e que medem os arquivos que seus taggers nunca alcançaram, é curta. Se é esse tipo de honestidade que você quer da coisa entre sua coleção e seu DAC, o rox está nela.

rg-limit-itunes = O `iTunNORM` do iTunes está fora de escopo. Nada mais o escreve e os valores por canal dele não são um ganho em decibéis.
rg-limit-rate-switch = Seguir a taxa da origem no modo exclusivo custa uma pausa audível entre duas faixas de taxas de amostragem diferentes, já que o stream reabre. A reprodução sem intervalo dentro de uma mesma taxa não é afetada.

rg-closer = Aponte para a sua coleção
    .body = A passagem de medição roda em segundo plano sobre tudo que está sem ganho, e continua rodando com a janela de configurações fechada. Mais sobre [o que mais importa em escala de biblioteca](/best-music-player).

## Control

ctl-title = Controle o rox de fora: o socket, MCP e Icecast
    .description = A interface de máquina do rox: um socket JSON-RPC local com eventos empurrados, uma CLI que vem junto, um proxy MCP para ferramentas de IA, e um stream de saída para o Icecast. O que cada peça faz e no que elas somam.

ctl-h1 = Um player para construir em cima
    .lede = O rox tem o que outros players embutem um servidor web para ganhar: um socket JSON-RPC local, eventos empurrados conforme as coisas mudam, um proxy MCP e um stream de saída para o Icecast.

ctl-refused = O servidor que o rox se recusa a ser
    .p1 = O jeito comum de um player de desktop se abrir é embutir um servidor web. Isso compra controle remoto e custa todo o resto: uma porta na sua máquina, uma história de autenticação, uma interface web que abandona a cara do próprio player, e uma superfície de ataque que um player de música não tem por que ter. Todo usuário paga por isso para que os poucos que scriptam o player possam.
    .p2 = O rox fica com a capacidade e recusa a entrega. A interface de máquina dele é um socket local, um socket de domínio Unix no Linux e no macOS e um named pipe no Windows, atrelado à pasta de dados para que duas instâncias portáteis nunca se cruzem. A autenticação são as permissões do sistema de arquivos: qualquer coisa que consiga ler sua música já pode fazer o que o socket permite. Nada escuta numa porta, e nenhum servidor HTTP vem no binário.

ctl-socket = Um socket, o player inteiro
    .p1 = O protocolo é JSON-RPC 2.0, um objeto por linha, aberto com um handshake de versão. `transport.*` comanda o deck: alternar, buscar posição, volume, o trecho A-B. `queue.*` edita a ordem de reprodução por id estável de entrada, então a linha que você moveu ainda é a linha que você quis mover. `library.*` busca, devolve as tags completas da faixa que toca e entrega a capa. `library.rescan` e `tasks.*` iniciam, acompanham e param as varreduras e as passagens de análise, e a resposta ao início traz a contagem de faixas e a estimativa de tempo que a janela teria mostrado. Todo método lê e comanda o mesmo player e a mesma biblioteca que os painéis, então o socket nunca pode dizer algo que a interface não diria.
    .files = `library.add_folder` e `library.remove_folder` editam as pastas que a biblioteca lê. `settings.*` lê e ajusta o que as chaves da janela de configurações ajustam, e deixa para a janela as contas, as pastas e programas que o rox usa, o dispositivo de áudio e cada aprovação. `workspace.import`, `plugins.install` e `renderers.install` fazem o que dois cliques no arquivo fazem, e `workspace.export`, `objects.export` e os dois verbos `pack` escrevem o que Exportar e Empacotar escreveriam na janela. `plugins.browse`, `plugins.search` e `plugins.action` alcançam a fonte de um plugin do jeito que o painel dele faz. Nenhum deles aplica um visual, aprova um shader ou liga um plugin.
    .p2 = O precedente é o IPC JSON do mpv e o protocolo do mpd, e o custo também é o deles: um consumidor precisa de um cliente de socket onde um servidor teria oferecido curl. O `rox ctl` cobre o caso do shell a partir do binário do próprio player. É uma ferramenta para desenvolvedores, desligada até você ativar a opção Ativar o rox ctl em Configurações > Aplicativo. Daí em diante é uma chamada por invocação, `--json` quando um script está lendo, então `rox ctl next` e `rox ctl search miles davis` funcionam antes de você ter escrito uma linha de qualquer coisa.

ctl-events = Empurrar, para você nunca fazer polling
    .p1 = Um front end que não pode assinar vai fazer polling, então os eventos estão no contrato desde a versão um. Chame `subscribe` e o socket empurra frames conforme as coisas se movem: `event.track` na virada de faixa, `event.playback` quando o estado de reprodução, o volume ou o mudo mudam, `event.queue` quando a ordem muda.
    .p2 = Um consumidor que fica para trás é cortado em vez de esperado, então um leitor travado nunca consegue represar a reprodução. `rox ctl watch` imprime o stream conforme chega, o que é um mostrador de faixa tocando para uma barra de status resolvido num loop de shell.

ctl-mcp = MCP, que nenhum outro player tem
    .p1 = Ao lado do app fica o `rox-mcp`, um binário fino que fala [MCP](@mcp-spec) por stdio de um lado e com o socket do outro. Aponte o Claude ou qualquer cliente MCP para ele e o player vira ferramentas: o que está tocando, buscar na biblioteca, ler a fila, operar o transporte, iniciar uma varredura ou uma passagem de análise. "Põe na fila algo quieto dos anos 70" deixa de ser um recurso que o rox teria que ganhar e vira uma frase que o seu assistente pode executar.
    .p2 = Toda ferramenta faz proxy de um método do socket, então a superfície MCP é por construção um subconjunto do que o socket serve e não pode andar na frente dele. E é opcional duas vezes: um interruptor de recursos de IA, desligado por padrão, revela uma página de configurações de MCP com o próprio interruptor, e toda chamada de ferramenta reverifica os dois no app rodando antes de responder. Desligado significa uma recusa clara, não um travamento.

ctl-broadcast = A metade do áudio
    .p1 = Controle é metade de um front end; a outra metade é ouvir alguma coisa. O rox conecta para fora num servidor [Icecast](@icecast) como cliente de origem e empurra o stream processado, codificado em MP3, no mount que você nomear. O desvio vem depois da cadeia de processamento, então a transmissão é exatamente o que as caixas recebem, equalizador e tudo.
    .p2 = A direção é o ponto. O rox conecta para fora, ele nunca serve: o mount, os ouvintes e a cara pública são todos do Icecast. Um servidor inalcançável faz os pedaços caírem no chão em vez de encostar na reprodução local, e o destino reconecta no próprio ritmo enquanto a configuração estiver no lugar.

ctl-build = O que isso abre
    .p1 = Cada peça é útil sozinha. Um daemon de teclas de mídia ou um widget de barra de status é o socket e umas poucas linhas. Um controlador de hardware, um stream deck ou um botão num microcontrolador, é `transport.*` a partir de qualquer coisa que alcance um socket. Serviço de quiosque numa sala de escuta é os métodos de fila e `event.track` movendo um display.
    .p2 = Junte tudo e o rox é o backend de um streaming pessoal: transporte e fila pelo socket, áudio embutido a partir do mount do Icecast, e um front end que você escreve no que quiser, com sua biblioteca tocando na máquina que a guarda.

ctl-honest = Onde fica a linha
    .body = O socket fica local; esse é o modelo de segurança. Acesso remoto é seu para adicionar nos seus termos, um túnel SSH ou um proxy reverso na frente do Icecast. Mais duas coisas para planejar: um rox pausado deixa o stream em jejum até a reprodução voltar, e o Icecast é uma instalação à parte, o custo de o rox não vir com um servidor.

ctl-closer = Traga um cliente de socket
    .body = O socket fica ligado onde o rox rodar, o `rox-mcp` vem junto com o app, e a página MCP das configurações tem a linha de configuração para o seu cliente. O `rox ctl` também está no app, atrás de uma chave própria em Configurações > Aplicativo.

## Plugins

plg-title = Plugins para o rox: traga qualquer fonte de música para o seu player
    .description = Plugins do rox trazem fontes de música de fora para o player, e renderizadores desenham imagens nele. Como os dois são instalados, o que a sandbox segura, o que você aprova, e como escrever o seu.
    .image-alt = O logo do rox acima da frase em inglês: bring the rest of your music in. Abaixo, o player rox navegando pelo plugin do Internet Archive, com uma fileira dos lançamentos mais baixados
plg-breadcrumb = Plugins
plg-h1 = Traga o resto da sua música para cá
    .lede = Um plugin traz uma fonte de música externa para o rox. O rox navega por essa fonte, busca nela, toca sem intervalo e guarda o que você pedir, nos mesmos painéis e na mesma fila dos arquivos do seu disco.

plg-what = O que é um plugin
    .p1 = Um plugin é um manifesto e um programa, empacotados num único arquivo `.roxp`. O programa pode ser um script com o interpretador dele, como Python 3 ou Node, ou um binário nativo, e ele conversa com o rox pela entrada e saída padrão. O rox inicia ele na primeira vez que algo precisa, e reinicia se ele cair. Cinco quedas em dez minutos param o plugin até você desligar e ligar de novo.
    .p2 = O que um plugin pode fazer é uma lista curta: listar e buscar num catálogo, sincronizar coleções para a sua biblioteca, servir áudio, rodar uma rádio, linkar para as próprias páginas na web, acrescentar itens aos menus das faixas dele, e acrescentar painéis prontos sob o nome dele. Ele também pode responder letras, busca de tags e informações de artistas para qualquer faixa da sua biblioteca, com ou sem uma fonte própria. Ele não pode rodar código na janela do rox, mudar a cara do rox ou mexer em outros painéis. Desenhar imagens é trabalho de um renderizador, mais abaixo nesta página.

plg-install = Instalando um
    .p1 = Ligue Ativar plugins no topo de Configurações > Plugins, aperte Instalar e escolha o `.roxp` do plugin. Abrir o arquivo pelo gerenciador de arquivos ou soltar ele na janela do rox faz o mesmo. O plugin aparece desligado na página de Plugins, e instalar não roda nada.
    .p2 = Para atualizar um plugin, instale o `.roxp` novo dele. Ele substitui o antigo, e o plugin desliga até você ligar de novo. Aí o cartão mostra o que mudou. Desinstalar, a lixeira na linha dele, move o pacote para a lixeira do sistema e apaga as faixas, coleções sincronizadas e configurações do plugin. O que o plugin guardou na própria pasta de dados fica.
    .p3 = Um plugin também pode ser uma pasta comum dentro da pasta de plugins, que Mostrar pasta abre. Esse é o caminho para escrever um: o rox carrega uma pasta do mesmo jeito que carrega um pacote, e o botão de empacotar transforma ela num pacote quando estiver pronta para compartilhar.

plg-browse = Navegando numa fonte
    .p1 = Cada plugin rodando ganha uma entrada em Adicionar painel > Plugins, que abre um painel de Fontes externas sobre a fonte dele. O painel lista as pastas, playlists e álbuns do plugin, busca, mostra a capa e carrega mais conforme você rola. A página inicial de um serviço entra no nível mais alto do painel, então ela já está ali sem precisar de um clique.
    .p2 = O resto que o painel mostra depende do plugin. Chips sobre uma lista trocam entre as visões do plugin, tipo uma busca restrita a álbuns. Estantes de capas rolam de lado, e uma página só de capas vira uma grade. Colunas que o serviço conhece e suas tags não, tipo uma contagem de downloads, ordenam com um clique no cabeçalho. Enquanto uma faixa do plugin toca, o nível mais alto mostra ela junto com o que vem a seguir.
    .shot = O plugin de exemplo do Internet Archive num painel Fontes externas: um aviso no topo, linhas para navegar, uma prateleira de capas de lançamentos e colunas de downloads e de ano.
    .caption = O [exemplo do Internet Archive](@plugin-archive), navegando por lançamentos Creative Commons da coleção de netlabels do Archive. Está no repositório do rox, pronto para copiar.

plg-play = Tocando e guardando
    .p1 = As faixas do plugin entram na fila, nas playlists e no histórico como os seus próprios arquivos, e tocam sem intervalo uma atrás da outra. Uma faixa que cai no meio reconecta e continua do mesmo ponto. Um stream ao vivo de um plugin tem pausa e o buffer de rebobinar, como uma rádio.
    .p2 = Tocar uma faixa não a adiciona à sua biblioteca; Adicionar à biblioteca é que guarda. Passe o mouse numa coleção e clique no check dela para guardar tudo. Ela sincroniza para a sua biblioteca, acompanha a coleção conforme ela muda, e abre a partir daí mesmo com o plugin parado ou sem rede.
    .p3 = Abrir no navegador e Copiar link levam para a página de uma faixa ou álbum no serviço, de qualquer lugar onde as faixas dele apareçam no rox. O scrobbling fica desligado a não ser que o plugin peça, e aí é um interruptor na linha do plugin.

plg-radio = Rádio
    .p1 = Um plugin com rádio acrescenta Reproduzir similares às faixas, álbuns, playlists e artistas dele. Um álbum, playlist ou artista toca primeiro as próprias faixas, enquanto uma faixa só serve de ponto de partida para a estação e não toca nela. Depois, as escolhas do serviço mantêm a fila rodando conforme ela esvazia. A ordem aleatória passa para Similar, e para as faixas do plugin funciona sem a análise acústica da sua biblioteca. Um álbum que você toca pelo painel continua do mesmo jeito quando acaba, em vez de cair na sua biblioteca local.
    .p2 = As faixas da rádio tocam pelo próprio motor do rox, como qualquer outra faixa. Elas não entram na sua biblioteca, a estação pula o que já tocou nesta sessão, e continua depois de reiniciar. Desligue Continuar tocando em Configurações > Reprodução e a fila para no final.

plg-trust = O que você está aprovando
    .p1 = Um plugin novo aparece desligado. Ligar ele é a aprovação, e o cartão que você confirma diz o que o plugin acrescenta ao rox, quais programas ele usa e se eles estão neste computador, e como ele roda: na sandbox, com cada coisa que pede além dela numa linha própria, ou com as suas permissões.
    .p2 = A aprovação cobre os arquivos do pacote, por um hash de cada um deles, e como o cartão disse que ele roda: o nível de sandbox, cada pedido e o que o kernel deste sistema consegue impor. Uma mudança em qualquer um deles desliga o plugin até você aprovar de novo, e uma lista de hosts alterada também. Quando os arquivos dele mudam, a linha dele mostra Alterado no disco, e aí o cartão mostra o que mudou no manifesto. A aprovação é guardada por máquina, então um arquivo de configurações copiado não traz a decisão de outra pessoa.
plg-sandbox = A sandbox
    .p1 = Um plugin roda numa sandbox, a não ser que o manifesto dele peça para rodar fora. Ele pode ler e executar os próprios arquivos, guardar arquivos numa pasta de dados e numa pasta pessoal que o rox cria para ele, e usar as bibliotecas e programas do sistema. Ele não pode ler os seus arquivos nem os dados do rox, usar a rede, alcançar o seu desktop nem mandar sinais para o rox. No Linux, o kernel impõe isso com Landlock e um filtro seccomp, no macOS um perfil Seatbelt e no Windows um AppContainer só do plugin.
    .p2 = Todo o resto o plugin pede no manifesto, e cada pedido é uma linha no cartão dele: a rede, as pastas da sua biblioteca, as suas próprias pastas como Música ou Imagens, ou uma pasta que você escolhe nas configurações dele. As pastas são só leitura. Um plugin que precisa da rede normalmente cita os hosts com que fala. O rox então deixa para ele uma única saída, um proxy dentro do rox. O proxy deixa ele alcançar esses hosts e nada mais, e recusa um nome da lista que aponte para um endereço da sua própria rede. O que o plugin tentou alcançar e por que foi recusado aparece na linha dele.
    .p3 = Um plugin que pede a rede inteira pode alcançar qualquer computador, e o cartão dele diz isso. Debaixo da linha da rede, o cartão também diz o que o plugin poderia mandar para lá, a partir do que o rox entrega a ele, como o que você busca e toca pela fonte dele, o que você digita nas configurações dele e as tags das faixas que ele é chamado para consultar.
    .p4 = Um plugin pode, em vez disso, pedir para rodar fora da sandbox, com as suas permissões. O cartão dele diz isso com o aviso mais forte, e a linha dele mostra Fora da sandbox. Isso é para o que a sandbox não consegue segurar, como um programa auxiliar que precisa do chaveiro ou de um dispositivo.
    .p5 = No Linux, um kernel velho demais para parte da sandbox ainda impõe o resto, e o cartão cita cada coisa que ele não consegue impedir, inclusive alcançar hosts fora da lista quando o kernel não consegue dar ao plugin uma rede própria. Um kernel sem Landlock não consegue isolar nada, e aí o cartão diz que o plugin vai rodar com as suas permissões. No Windows, o rox não consegue isolar nada se a pasta de dados dele estiver num disco FAT, exFAT ou de rede, e lá o cartão diz o mesmo.

plg-elsewhere = No macOS e no Windows
    .body = A sandbox prende um plugin ao que o cartão dele lista no Linux, no macOS e no Windows do mesmo jeito, e em nenhum dos três ele alcança um host que não cita. O Windows tem duas lacunas, e o cartão cita as duas: lá a sandbox não consegue impedir um plugin de ler o registro ou qualquer coisa num disco FAT ou exFAT. O rox não vem com plugins para nenhum serviço, e os quatro no repositório dele são exemplos.

plg-renderers = Renderizadores
    .p1 = Um renderizador é um programa que desenha uma imagem dentro do rox. A ideia vem do Spout no Windows e do Syphon no macOS, que software de VJ usa para passar vídeo ao vivo de um programa para outro: um programa desenha os quadros e outro os mostra. O rox leva esses quadros por um canal próprio, então um renderizador é escrito para o rox. Ele recebe memória compartilhada para desenhar quadros, os sinais da música e a posição de reprodução, e o rox mostra o que ele desenha. Ele vem como um arquivo `.roxr`, aparece na própria página Renderizadores nas configurações, e tem uma chave própria que Ativar plugins não alcança. Ele não acrescenta nada à sua biblioteca e nunca mexe no áudio.
    .p2 = Ele desenha em um de três lugares. Um painel Renderizador se encaixa, vira aba e se solta como qualquer painel. Um alvo de renderização é um item num [canvas](/music-visualizer) que se move, muda de escala e se inclina com o resto. Fundo de renderizador, em Configurações > Aparência, coloca um atrás de todos os painéis como fundo da janela. Cada painel e cada alvo roda a própria cópia do renderizador, só enquanto está na tela, e o rox nunca inicia um ao abrir.
    .p3 = Instalar e ligar funcionam como num plugin, com o mesmo cartão. Um renderizador roda na mesma sandbox, com a placa de vídeo e uma pasta de cache própria, e pode pedir a rede ou pastas só leitura. O cartão também lista o que o rox vai entregar a ele: os sinais, a posição de reprodução e o seu ponteiro enquanto está sobre a imagem, e se ele pedir, as cores do seu tema, a capa que está tocando e o espectro e o tempo da música. O espectro é o quão alta está cada frequência, nunca o som em si.
    .p4 = Tem dois exemplos no [repositório](@renderer-examples). O bars é um único arquivo Python na biblioteca padrão, e o plasma é um programa em Rust com configurações que você pode mudar num alvo de renderização. O [guia de renderizadores](@renderer-guide) cobre o manifesto, o protocolo e a memória compartilhada.

plg-addons = Complementos
    .p1 = Aplicativo > Complementos no rox navega por espaços de trabalho, renderizadores e plugins que foram revisados antes de entrar na lista. Instalar baixa um, confere com o tamanho e a soma SHA-256 que a lista informa, e passa pelo mesmo caminho de um arquivo aberto do disco, com o mesmo cartão. Nada é aplicado ou ligado até você mandar.
    .p2 = As abas Renderizadores e Plugins listam pacotes em sandbox, com o acesso à rede indicado em cada item. Um pacote que roda com as suas permissões só aparece atrás de um filtro que conta quantos são, e o filtro fica desligado toda vez que a janela abre.
    .p3 = A mesma lista está na web em [addons.rox.music](@addons), onde cada pacote tem um link de instalação. O link abre a janela Complementos no rox nesse pacote e deixa para você apertar Instalar. Com Verificar atualizações ligado, o rox procura uma vez por dia versões mais novas do que você instalou por ela.

plg-write = Escreva o seu
    .p1 = Um plugin fala JSON-RPC, uma mensagem por linha pela entrada e saída padrão, então serve qualquer linguagem que leia e escreva linhas. O [guia de plugins](@plugin-guide) cobre o manifesto, a sandbox, cada método, os tempos limite e como o áudio chega ao player. O botão Guia de plugins na página de Plugins abre ele para a versão que você está rodando.
    .p2 = Tem quatro exemplos no [repositório](@plugin-examples), todos em Python sem nada além da biblioteca padrão, e cada um roda na sandbox pedindo só o que usa. O tones gera tons e acordes senoidais, não pede nada, e é o exemplo para aprender o protocolo. O Internet Archive usa cada parte opcional do protocolo contra um catálogo de verdade, com estantes na home, visões, colunas, rádio e links, e lista os hosts que alcança. O Lyrics Folder não tem faixas próprias e responde letras para qualquer faixa da sua biblioteca a partir de uma pasta de arquivos `.lrc`, a pasta que você define nas configurações dele. O Tone Lists é uma fonte com playlists que você pode criar, renomear e editar, guardadas num arquivo que faz as vezes de serviço.
    .p3 = Escreva um plugin como uma pasta dentro da pasta de plugins. O modo desenvolvedor na linha dele aprova as suas próprias mudanças até você fechar o rox e reinicia o plugin toda vez que você salva, mas uma mudança no que o manifesto declara ainda desliga ele. O botão de empacotar, ao lado, grava a pasta num `.roxp` para compartilhar.
    .p4 = `rox --check` lê um pacote do jeito que a instalação lê e imprime o nível de sandbox, os pedidos e o cartão dele como texto, sem abrir janela. Cada parte mais nova do protocolo é opcional. O rox lista as que ele suporta quando o plugin inicia, então um plugin nunca precisa mandar algo que um rox mais antigo recusaria.

plg-limits = Onde os plugins param
plg-limit-scope = Plugins trazem fontes, letras, busca de tags, informações de artistas e ações de menu, e renderizadores desenham imagens. Nenhum dos dois processa áudio ou roda código na janela do rox, então um componente do foobar2000 que acrescentava um DSP ou um tipo novo de painel não tem equivalente.
plg-limit-signin = Um plugin em sandbox não pode abrir um navegador, usar o chaveiro ou esperar um login numa porta local. O rox abre os links de um plugin no seu navegador quando você clica neles, então entrar numa conta passa por um link, um código de dispositivo ou um token que você cola nas configurações dele.
plg-limit-python = Plugins em script precisam de Python 3 na máquina. A maioria das instalações de Linux tem, e Windows e macOS geralmente não.
plg-limit-flatpak = O Flatpak não enxerga programas instalados no sistema hospedeiro. Ele inclui Python 3, então um plugin que só precisa da biblioteca padrão roda do jeito que está. Qualquer outra coisa precisa vir na própria pasta `bin` do plugin.
plg-limit-macos = Um app de Mac aberto pelo Finder ou pelo Dock não pega o PATH do seu shell, então programas instalados com o Homebrew aparecem como ausentes até você adicionar a pasta do Homebrew em Pastas de programas nas Configurações > Plugins.
plg-limit-windows = No Windows, os arquivos de um plugin nativo guardado como pasta não podem ser substituídos enquanto ele roda, então desligue antes de atualizar a pasta. Um pacote não precisa disso: a versão nova é extraída ao lado da cópia em execução.

plg-closer = Experimente um
    .body = Baixe o rox, ligue Ativar plugins em Configurações > Plugins, aperte Mostrar pasta e copie para dentro a pasta do [exemplo do Internet Archive](@plugin-archive). Precisa de rede e nenhuma conta, e ele só alcança os hosts do próprio Internet Archive.

## Stream

strm-title = Streaming no rox: Subsonic, rádio e Icecast
    .description = Como o rox toca um servidor Subsonic e rádios da internet ao lado dos seus arquivos, rebobina e salva o que uma estação toca, faz scrobble disso e transmite a própria saída para o Icecast.
    .image-alt = O logo do rox acima da frase em inglês: music that isn't on your disk. Abaixo, o buffer de uma estação de rádio desenhado como uma fileira de músicas, com o cursor de reprodução 4 minutos e 48 segundos atrás do ao vivo

strm-h1 = Música que não está no seu disco
    .lede = Um servidor Subsonic, uma estação de rádio e o catálogo de um plugin caem na mesma biblioteca, na mesma fila e no mesmo histórico dos seus arquivos. O que o rox toca também pode sair para um servidor Icecast.

strm-server = Um servidor Subsonic, na biblioteca
    .p1 = Abra Configurações > Biblioteca, clique em Adicionar em Fontes e escolha Servidor Subsonic. Informe um endereço e uma conta, clique em Conectar, e o rox lê o catálogo do servidor para dentro da sua biblioteca. Os álbuns dele ordenam, filtram e buscam junto com os locais. Qualquer servidor que fale a API do Subsonic funciona, como Navidrome, Gonic ou Airsonic, e dá para adicionar mais de um.
    .p2 = Tocar uma faixa pede ao servidor o arquivo original, nunca uma transcodificação, então o que o rox decodifica é o arquivo que você pôs no servidor.
    .p3 = Corações e notas sincronizam nos dois sentidos. Vale o lado que mudou desde a última sincronização, e o rox ganha quando os dois mudaram. As playlists e as estações de rádio do servidor chegam com o catálogo. Com Informar reproduções ligado, o servidor fica sabendo o que está tocando e conta uma reprodução no mesmo limite que os seus scrobbles usam.

strm-radio = Estações de rádio
    .p1 = Cole a URL de um stream em Configurações > Rádio e ela vira uma estação. Buscar estações procura no diretório do [radio-browser](https://www.radio-browser.info), e Importar estações lê uma lista de um arquivo M3U, PLS ou XSPF.
    .p2 = As estações têm um painel próprio. Enquanto uma toca, a música que ela anuncia aparece no transporte e entra no seu histórico e nos seus scrobbles.

strm-rewind = Rebobinar um stream ao vivo
    .p1 = O rox guarda na memória os últimos quinze minutos de uma estação, então dá para voltar ao começo de uma música que você pegou no meio. Pause, e a conexão continua de pé enquanto o buffer segue enchendo. Reproduzir continua de onde você parou, e Ir para o ao vivo volta ao presente.
    .p2 = Buffer do ao vivo, em Configurações > Reprodução, define até onde ele alcança, de trinta segundos a doze horas, e nunca usa mais que um décimo da memória da máquina. Depois de trinta minutos em pausa o rox desliga, e Reproduzir volta à estação ao vivo.

strm-capture = Guardar as músicas que uma estação toca
    .p1 = Ligue Salvar músicas de fontes em streaming em Configurações > Rádio. Toda música que uma estação toca do começo ao fim é gravada numa pasta do jeito que chegou, com a tag da estação e a capa ao lado quando dá para achar uma. Adicionar à biblioteca faz dessa pasta uma fonte da biblioteca, e as músicas aparecem junto com o resto.
    .p2 = Os limites entre as músicas vêm dos títulos que a estação anuncia, e eles ficam alguns segundos fora do áudio, então uma música salva pode trazer o final da anterior. Uma música mais longa que o buffer do ao vivo nunca é salva, então um mix ou um podcast continua no ar.

strm-plugins = Todo o resto, por plugins
    .body = Um plugin traz uma fonte que o rox não conhece sozinho. Ele navega e busca num catálogo, toca a partir dele e pode manter uma coleção em sincronia com a sua biblioteca. Um stream ao vivo vindo de um plugin ganha a mesma pausa e o mesmo rebobinar de uma estação. [Como os plugins funcionam](/plugins).

strm-scrobble = Scrobbling
    .body = Last.fm, Libre.fm e ListenBrainz já vêm embutidos em Configurações > Integrações e dividem um único limite, que é quanto de uma faixa precisa tocar para contar. As músicas de uma estação fazem scrobble quando a estação as anuncia. As faixas de um plugin só fazem scrobble quando o plugin declara isso e você deixa o interruptor dele ligado.

strm-out = Mandar para fora
    .p1 = Transmitir para o Icecast, no fim de Configurações > Integrações, faz do rox um cliente de origem. Ele se conecta ao seu servidor [Icecast](@icecast) e empurra o que está tocando em MP3 de 96 a 320 kbps, com o artista e o título de cada música. O mount, os ouvintes e a parte de rede ficam todos por conta do Icecast.
    .p2 = O stream é tirado depois do ReplayGain, do crossfade e do equalizador e antes do controle de volume, então os ouvintes recebem o som processado em nível cheio, seja qual for o seu volume. Se o servidor não for alcançado, o rox tenta de novo a cada cinco segundos, e a reprodução local nunca fica esperando. A [página de controle](/control) cobre o socket e os eventos que um front end usaria ao lado dele.

strm-limits = O que não é tratado

strm-limit-hls = Streams HLS não tocam. Uma estação tem que ser um stream contínuo único em http ou https.

strm-limit-offline = Faixas de servidor e de plugin não são guardadas para tocar offline. O catálogo continua navegável sem rede, e o áudio é buscado quando a faixa começa.

strm-limit-transcode = Um servidor Subsonic nunca é solicitado a transcodificar, e não existe configuração de bitrate. Uma conexão lenta recebe o arquivo inteiro como qualquer outra.

strm-limit-out = A transmissão de saída é MP3 até o Icecast, por TLS se você ativar “Conexão criptografada”. Não há stream em Opus ou FLAC, e não há saída para AirPlay, Chromecast ou DLNA.

strm-aside = Nada disso passa por uma conta no rox, porque não existe nenhuma. Todo serviço aqui é um servidor que você escolheu, com as credenciais guardadas na sua máquina.

strm-closer = Aponte para o seu servidor
    .body = O rox é livre e de código aberto, com um build para cada um de Linux, macOS e Windows. [Como o rox é feito](/how-rox-is-made) lista tudo o que ele manda pela rede.

## Setups

setup-title = Setups do rox: mesa de tags, player mini, plataforma de visuais
    .description = Seis jeitos de montar o rox para uma tarefa: uma mesa de tags, uma sala de audição, um player mini, uma plataforma de visuais, um player controlado à distância e uma cópia portátil, com os painéis, as janelas e as configurações de cada um.
    .image-alt = O logo do rox acima da frase em inglês: six ways to set it up. Abaixo, o painel Saúde da biblioteca da mesa de tags, com quanto da biblioteca tem todas as tags e o que falta em cada campo

setup-h1 = Seis jeitos de montar
    .lede = O rox é montado com painéis, janelas e layouts, e os espaços de trabalho que já vêm com ele são pontos de partida. Cada setup abaixo faz uma tarefa, com os painéis, as janelas e as configurações que a compõem.

setup-tag = Uma mesa de tags
    .p1 = Comece em Saúde da biblioteca, no menu Biblioteca. Ela conta o que falta na coleção: títulos, artistas, álbuns, gêneros e anos, capas, lacunas na numeração das faixas de um álbum, duplicatas, ReplayGain e nomes de ordenação. Mostrar estes num bloco lista as faixas por trás do número dele.
    .p2 = Selecione-as e escolha Editar tags, ou aperte Alt+Enter. A visão Tabela põe cada arquivo numa linha. Deduzir preenche campos a partir do nome do arquivo com um padrão como `%artist% - %title%`, localizar e substituir aceita uma regex, e Consultar confere uma faixa no [MusicBrainz](@musicbrainz) e pede que você confirme cada campo antes de ele ser escrito. Todo salvamento vai para uma cópia que é relida e verificada antes de substituir o seu arquivo.
    .p3 = Renomear arquivos termina o serviço. O padrão dele é `%albumartist%/%album%/%track% - %title%`, e uma `/` num padrão cria pastas a partir da raiz da biblioteca.
    .tiles-alt = Saúde da biblioteca. Um anel mostra 30% das faixas com todas as tags, barras cobrem título, artista, álbum, gênero e ano, e blocos contam as faixas sem gênero, ano, avaliação, nome de ordenação, ReplayGain ou andamento, com botões que listam essas faixas ou preenchem o que falta.
    .form-alt = O formulário do Editor de tags para as faixas de um álbum. Artista, Artista do álbum, Álbum e Ano têm um valor cada, e Título e Nº da faixa mostram Vários valores.

setup-listen = Uma sala de audição
    .p1 = O espaço de trabalho Default tem um layout Cinema atrás de um botão próprio. Ele troca os painéis por um canvas de 1920 por 1080 com o Milkdrop, a letra sincronizada e a capa, e com a biblioteca numa gaveta que abre quando o ponteiro chega à borda de baixo. O mesmo botão volta.
    .p2 = O Milkdrop toca presets `.milk`, e o rox traz dezoito próprios. A janela de presets dele cita três pacotes que valem a pena, e Pastas de presets aceita qualquer pasta onde você já guarde os seus. O Diffuse é a sala mais calma: o álbum que está tocando sobre um borrão da própria capa, com a biblioteca numa gaveta à direita.
    .alt = O layout Cinema. Um preset do Milkdrop preenche a janela atrás da capa do álbum que está tocando, com a barra de posição, o espectro e a forma de onda embaixo.

setup-mini = Um canto da tela
    .p1 = Seis dos espaços de trabalho que já vêm com o rox têm um layout mini, e o botão de player mini na barra de menus alterna entre ele e o completo. Cada layout guarda o próprio tamanho de janela, então o mini volta do tamanho em que você o deixou. O do Llama é uma faixa de 510 por 216, e o do Metro é uma capa de 320 por 440 com os controles.
    .p2 = Player mini sempre no topo, em Configurações > Aplicativo, o mantém acima das outras janelas. No Wayland isso exige o KWin e uma instalação fora do Flatpak.
    .metro-alt = O layout mini do Metro: a capa do álbum sobre o título da faixa, uma barra de posição e três botões de transporte.
    .llama-alt = O layout mini do Llama: um título que rola, uma capa pequena ao lado de um espectro, uma barra de posição, os botões de transporte e um controle de volume.

setup-stage = Uma plataforma de visuais
    .p1 = Ponha um painel Canvas num layout e monte a imagem nele com imagens, texto, shaders, painéis ao vivo e renderizadores, num palco que começa em 1920 por 1080. Crie sinais a partir do áudio, como uma faixa de frequência, um nível, um ataque ou a batida, e ligue-os à posição, à rotação, à escala ou à opacidade de um item. Com o Modo de design ligado, Destacar dá ao painel uma janela própria. Desligue Decorações do sistema e Barra de título das janelas secundárias com Janelas secundárias sem moldura ligado, e essa janela fica sem moldura nenhuma.
    .p2 = No Windows e no macOS, um painel pode ir direto para outro programa. Enviar para o Spout ou Enviar para o Syphon, nas configurações do painel, mostra-o no OBS com fundo transparente e continua enviando enquanto o rox está minimizado. Letra, capa, info da faixa, espectro e painéis de shader podem ser enviados. O Linux não tem equivalente, então lá o OBS captura a janela destacada.
    .alt = O Modo de design num layout de canvas. O item da capa está selecionado, com as alças à mostra, e o inspetor do Canvas lista cada item acima da âncora, da posição e do tamanho do selecionado.

setup-remote = Um player com controle remoto
    .p1 = O rox escuta num socket local desde o instante em que inicia, e qualquer coisa que consiga abrir um socket pode controlá-lo: um widget de barra de status, um stream deck, um script num temporizador. As teclas de mídia chegam pelo MPRIS no Linux e pelos controles do próprio sistema no Windows e no macOS. Continuar na bandeja mantém a música tocando com todas as janelas fechadas.
    .p2 = A [página de controle](/control) tem o protocolo, os eventos que ele empurra e o servidor MCP.

setup-portable = Um player num pendrive
    .body = Ligue Modo portátil em Configurações > Aplicativo e o rox copia as configurações, a biblioteca e os caches para uma pasta `rox-data` ao lado do executável, e na próxima inicialização roda a partir dessa pasta. Um arquivo vazio chamado `portable` ao lado do executável faz o mesmo, e `--portable` faz isso por uma execução só. A [página de download](/download) tem os builds que não precisam de instalador.

setup-share = Passar para outra pessoa
    .p1 = “Exportar espaço de trabalho”, no menu Espaço de trabalho, grava o visual que está na tela em um único arquivo `.roxw` com os layouts, a paleta, as fontes, as imagens, os shaders e os sinais dele, e até seis capturas de tela para o cartão dele. Para um que já está salvo, use Exportar na linha dele em Configurações > Espaço de trabalho. Um visual que começou como o de outra pessoa sai como versão derivada, com crédito ao original.
    .p2 = Algumas coisas ficam na sua máquina: a biblioteca, o mapa de teclas, os tamanhos e as fixações de janela, e o interruptor que envia um painel para outro programa. Plugins e renderizadores são citados no arquivo, e o rox se oferece para procurá-los quando alguém o abre.

setup-closer = Comece por um dos que já vêm
    .body = O rox vem com { workspace-count } espaços de trabalho, e a barra no pé desta página põe o site em cada um deles.

## /benchmarks

benchmarks-title = Benchmarks do rox contra outros players de música
    .description = Tempo de início, memória, CPU em repouso e primeira importação do rox e de outros dez players de música no Linux e no Windows, com 10.000 e 60.000 faixas. Cada execução pode ser baixada em CSV.

benchmarks-h1 = Como o rox se sai na medição
    .lede = Sete players no Linux e cinco no Windows, com 10.000 e 60.000 faixas, num SSD e num HD. Rodei cada um deles eu mesmo, num PC só, pela mesma bancada. Escolha o seu sistema e uma coleção, depois aponte para qualquer player para ver as execuções dele.

# As próximas cinco são cada uma a seção de uma medida. O título é o nome da própria medida no bloco acima.
benchmarks-window = Do momento em que o player é iniciado até a primeira janela dele. A coleção já está importada, então este é o custo de todo início comum.
benchmarks-loaded = Uma janela ainda não é um player que dá para usar. Isto vai do início até o começo dos primeiros três segundos em que o player usa menos de 5% de um núcleo e lê menos de 1 MB do disco.
benchmarks-memory = Memória meio minuto depois do início, com a coleção carregada e nada tocando. No Linux é o PSS de todos os processos que o player inicia. No Windows é o conjunto de trabalho privado. São medidas diferentes, então compare os players dentro de um mesmo sistema.
benchmarks-idle = A fatia de um núcleo que um player usa ao longo de 30 segundos com a janela visível e nada tocando. Um player que fica redesenhando ou consultando enquanto você não faz nada aparece aqui. O meio minuto começa logo depois do carregamento, então também pega o trabalho que um player deixa para esse momento. O rox usa esse tempo para conferir a miniatura guardada de cada álbum, e é por isso que a medida dele cresce com a coleção. Feito isso, ele usa 0,002% de um núcleo com 60.000 faixas.
benchmarks-import = O player é apontado para uma coleção que ele nunca viu. O relógio para quando CPU e disco ficam quietos por dez segundos. Os arquivos de música foram tirados da memória antes, então todo player lê do disco. Nem todos leem as mesmas coisas: alguns pulam as capas, e alguns não encontram todas as faixas.

# Uma linha acima de cada gráfico. $value é a medida do rox, $rank é benchmark-rank, $player o vizinho e $other a medida dele.
benchmarks-verdict-first = rox: { $value }, { $rank }. Em seguida: { $player }, com { $other }.
benchmarks-verdict-behind = rox: { $value }, { $rank }. À frente dele: { $player }, com { $other }.

benchmarks-reads = O que uma importação lê
    .body = Uma importação que termina rápido e deixa faixas para trás não terminou. Aqui está de novo a primeira importação de cada player, com quanto ele leu e com quantas faixas acabou. O Linux faz uma leitura antecipada maior num HD do que num SSD, então a mesma importação lê mais de um HD.
    .time = Importação
    .cpu = Tempo de CPU
    .read = Lido do disco
    .tracks = Faixas encontradas

benchmarks-method = Como foi medido
benchmarks-method-machine = **A máquina.** Um PC com Ryzen 9 5950X, rodando Linux e Windows 11. No Linux, os players rodaram numa tela Wayland de 1920x1080, sem rede e sem servidor de som. No Windows, rodaram numa tela de 5120x1440 a 240 Hz.
benchmarks-method-libraries = **As coleções.** A grande são 59.879 faixas. A pequena são 10.000 faixas em 812 pastas inteiras sorteadas dela. São 107 GB: 79,4% MP3, 13,6% M4A e 7,0% FLAC.
# Depois da frase vem um entre .all, .both e .one, e em seguida .linux. $system é Linux ou Windows.
benchmarks-method-drives = **Os discos.** Um SSD e um HD, com os mesmos arquivos.
    .linux = No Linux, o SSD da coleção pequena e o da grande são dois discos NVMe, e o segundo é criptografado.
    .windows = No Windows, o SSD é um disco externo por USB.
    .all = Todo player foi medido com as duas coleções nos dois discos.
    .both = No { $system }, todo player foi medido com as duas coleções nos dois discos.
    .one = No { $system }, a coleção pequena ficou no SSD e a grande no HD.
benchmarks-method-launches = **Inicializações.** Cada medida é a mediana de cinco inicializações com a coleção já importada. Aponte para um player em qualquer gráfico para ver as cinco.
benchmarks-method-imports = **Importações.** Uma execução cada, num perfil novo. No Linux, o relógio começa na inicialização. No Windows, o player já está aberto, e o relógio começa quando a varredura dele começa.
# $versions é uma lista de nomes de players e números de versão.
benchmarks-method-versions = **Versões.** { $versions }.

benchmarks-data = Os dados
    .summary = Uma linha por player, sistema, coleção e disco: as medianas com que todos os gráficos desta página são desenhados, com os números da importação e a versão de cada player.
    .runs = Uma linha por execução: cada uma das cinco inicializações e a importação, com data e hora.

## How rox is made

made-title = Como o rox é feito
    .description = Em que o rox é escrito, como é testado, medido e lançado, o que ele manda pela rede e quem o escreve.

made-h1 = Como o rox é feito
    .lede = O rox é uma base de código em Rust para Linux, macOS e Windows, lançada de um repositório público sob a AGPL. Esta página cobre o que há nela, como um build chega até você, o que ele manda pela rede e quem o escreve.

made-who = Uma pessoa, com ferramentas de IA
    .p1 = O rox é escrito por uma pessoa, e é escrito com ferramentas de IA. Estou construindo o player de música que eu mesmo quero usar, e é isso que permite a uma pessoa só manter o ritmo de lançamentos e responder rápido ao feedback. O produto e a UX são meus, e tudo o que entra roda primeiro na minha própria biblioteca.
    .p2 = Se isso é um problema para você, tudo bem. Pull requests são bem-vindos, escritos à mão ou com o seu próprio agente, e a revisão trata os dois do mesmo jeito.

made-stack = Do que ele é feito
    .p1 = A interface é o [gpui](@gpui), o toolkit desenhado na GPU por trás do editor [Zed](@zed), fixado numa versão e remendado na própria árvore onde o rox precisa de algo que o upstream ainda não lançou. Não há motor de navegador nele.
    .p2 = A decodificação é do Symphonia, com decodificadores separados em Rust puro para Opus, WavPack, Monkey's Audio e Musepack. A saída passa pelo cpal, com modos exclusivos escritos para ALSA, WASAPI e CoreAudio. A biblioteca é um arquivo SQLite lido para colunas na memória, então ordenar e buscar nunca vão ao disco. As tags são lidas e escritas pelo Lofty. O Milkdrop é a libprojectM, compilada do código-fonte e ligada ao binário.

made-measure = Medido, depois escrito
    .p1 = Os [benchmarks](/benchmarks) são meus: onze players numa máquina só, sete no Linux e cinco no Windows, com as mesmas duas coleções e a mesma bancada. Cada execução está naquela página como arquivo CSV.
    .p2 = O repositório traz um bench de escala próprio, que carrega, busca, filtra e ordena uma biblioteca gerada de um milhão de faixas.

made-gates = De um commit até um download
    .p1 = Todo pull request e todo push na main é formatado, passa pelo lint com avisos tratados como erros e roda a suíte de testes no Linux. Um lançamento parte de uma main verde. Ele compila para as três plataformas, assina os builds de macOS e Windows, notariza o de macOS e publica um checksum para cada arquivo. O atualizador dentro do rox recusa um download que não bate com o checksum.
    .p2 = Uma versão candidata passa pelos mesmos passos e é publicada como pré-lançamento. Ela só chega até você com Incluir versões candidatas ligado.

made-sandbox = Complementos rodam numa sandbox
    .body = Um plugin ou um renderizador é um programa à parte, e o rox o inicia dentro de uma sandbox: Landlock e seccomp no Linux, um perfil Seatbelt no macOS, um AppContainer no Windows. Ele não consegue ler os seus arquivos nem alcançar a rede a menos que o cartão dele diga que sim, e nada roda até você ligar. Ligar aprova exatamente os arquivos que há nele, por hash, então um arquivo alterado o desliga de novo. [Plugins, e o que eles trazem](/plugins) tem os detalhes, incluindo as duas lacunas no Windows.

made-network = O que ele manda
    .p1 = O rox não tem conta, não tem telemetria e não tem relatório de falhas. Tocar e navegar pelos seus próprios arquivos nunca toca na rede.
    .p2 = Ele pergunta ao GitHub por uma versão nova uma vez por dia, o que a janela de boas-vindas e as configurações podem desligar, e não baixa nada até você mandar. Buscas de letras, capas e tags só rodam quando você pede, a menos que você ative “Buscar quando uma faixa começa” para as letras ou “Sugerir capas que faltam”. Scrobbling, um servidor Subsonic, uma estação e um plugin conversam, cada um, com o serviço que você conectou.
    .p3 = A análise acústica por trás de Similar roda na sua máquina, e o socket de controle é local. Os recursos de IA e o servidor MCP ficam desligados até você ligar.

made-languages = Dez idiomas
    .body = O app e este site saem em inglês, alemão, francês, italiano, espanhol, português do Brasil, russo, ucraniano, japonês e chinês simplificado. Os testes falham quando uma tradução perde uma string, cita outra variável ou não tem uma forma de plural que o idioma exige. As traduções são editadas no [Weblate](https://hosted.weblate.org/projects/rox/app/) e chegam como pull requests.

made-licence = A licença
    .body = O rox é software livre sob a [GNU AGPL, versão 3](@license). A libprojectM é LGPL e está ligada ao binário com o código-fonte disponível, e as fontes e os ícones incluídos trazem as licenças deles ao lado, no repositório. [O código-fonte](@repo) está todo lá, com os patches das dependências.

made-closer = Leia, ou rode
    .body = O [repositório](@repo) tem o código, as issues e os guias de plugins e renderizadores. O build é um download só.
