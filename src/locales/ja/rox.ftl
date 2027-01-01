# rox.music、日本語。
#
# en-CA を写したもの。ここに無いものは実行時に静かに英語へ戻るので、抜けに
# 気づくのはページ自体ではなく scripts/check-locales.ts。
#
# 製品名はそのまま: rox、foobar2000、CaTRoX、NekoRoX、MusicBee、Mp3tag、
# ReplayGain、gpui。訳すのは読まれるものであって、クリックしたり打ち込んだり
# するものではない。
#
# ワークスペース、パネル、ライブラリ、キュー、レイアウト、パレット、テーマ、
# シェーダー、シグナル、タグ、外観、排他、ようこそウィンドウ、ポータブルモード、
# アルバムカルーセル、フォルダーツリー、スマートプレイリストは、アプリの日本語
# (crates/rox-i18n/locales/ja) と同じ語で通す。サイトで読んだ言葉が、設定画面で
# そのまま見つかるように。
#
# 決めた用語:
# - シグナルの gate は「しきい値」。アプリの signal-threshold がその名前で、
#   「ゲート」はアプリに一度も出てこない。
# - route は「ルート」、routing は「ルーティング」。アプリの route-header が
#   「ルート」。「配線」は使わない。
# - first-class は「本命」または「完全対応」。「一級」は等級の話に読める。
# - 動詞の index は「ライブラリに取り込む」など。索引は名詞で、アプリでも
#   名詞としてしか出てこない。
# - trade-off は「引き換え」。「取引」は商取引に読める。

## 共通の枠

skip-to-content = 本文へスキップ

nav-home = rox ホーム
nav-main = メイン
nav-download = ダウンロード
nav-workspaces = ワークスペース
nav-addons = アドオン
nav-more = その他
nav-github = GitHub の rox
    .stars = GitHub の rox、スター { $stars } 件

language-picker = 言語
language-missing = 使いたい言語がありませんか?
theme-toggle = テーマを切り替え
    .label = ライトテーマとダークテーマを切り替え

# ウィンドウの下端に固定されたバー。ページに色を付けるワークスペースと、
# ライトかダークかを選ぶ。
bar-group = ページの見た目
bar-workspace = ワークスペース
bar-previous = 前のワークスペース
bar-next = 次のワークスペース
bar-shuffle = ワークスペースをランダムに選択

# Read by a screen reader after the workspace's name on the button in the bar
# that opens the large view of all nine.
bar-browse = ワークスペース一覧を開く

# The button in the large view that puts the site in the workspace on show.
bar-apply = このワークスペースを使う

# Shown in place of bar-apply, and on the hover card, when the workspace on
# show is the one the site is already in.
bar-applied = 使用中

bar-close = 閉じる

# One line each on the card that appears over a workspace's colour chip in the
# bar. Short enough to sit under the name in a narrow card.
bar-line-default = 素の rox。半透明の面、アートによる色づけはオフ。

bar-line-foobar = 古典的な foobar2000 のレイアウト。不透明で詰まっていて、メニューバーは昔の場所に。

bar-line-catrox = CaTRoX foobar2000 スキンの再現。

bar-line-llama = 記憶の中の Winamp。Tahoma、ダーク、枠なし。

bar-line-metro = フラットなパネルでアートによる色づけがオン。パレットはカバーに従います。

bar-line-phosphor = すべて等幅。たまたま音楽を鳴らす端末。

bar-line-critters = アプリ全体を 1 ビットの印刷物に。すべての面にディザ。

bar-line-diffuse = 再生中のアルバムだけを、そのカバーの柔らかいにじみの上に。

bar-line-evergreen = ライブラリのホーム。右に「再生中」。

footer-credit = rox は [Andrew Lake (zealsprince)](@author) が Rust で、[Zed](@zed) を支える UI フレームワーク [gpui](@gpui) の上に作っています。[AGPL-3.0](@license) のもとで自由に使えるオープンソース。
footer-nav = フッター
footer-source = ソース
footer-irc = IRC
footer-irc-direct = 直接つなぐ
footer-irc-web = Web チャット
footer-discord = Discord
footer-bug = 不具合を報告
footer-translate = 翻訳に協力

## サイト自体

# 検索向けのタイトルで、人に読ませる一文ではない。狙いは "foobar2000
# alternative"、rox が実際に取れる検索語。英語では 59 文字で、Google の表示幅で
# 切れずに収まる。訳にも同じ予算があり、プラットフォーム名を 1 つ落とすのが
# いちばん安く場所を空ける手。
site-tagline = rox - Linux、macOS、Windows 向けのネイティブ音楽プレイヤー

# 英語で 160 文字未満。Google が節の途中で切らずに全部出すため。日本語は
# ピクセル幅の予算に対しておよそ 2 倍で数えられるので、今の一文はその換算で
# 150 相当に収めてある。
site-description = 大きく、丁寧にタグ付けされたローカルライブラリのためのネイティブ音楽プレイヤー。パネルは自分で組み、テーマはファイルとして渡せて、6 万曲でも軽いまま。

# static/social/ の 4 枚のカードは全言語で同じ 1 枚ずつで、その一文は英語の
# テキストとして画像に焼き込まれている。だから代替テキストは、そこに実際に
# 何が書いてあるかと、それが英語であることを言う。download-title、
# workspaces-title、viz-title の image-alt も同じ。
social-image-alt = rox のロゴと、その下に英語で「The music player you want to use.」の一文。その下に、カバーアートとプレイリストを表示した rox プレイヤー

# 同梱ワークスペースの数を綴ったもの。10 未満の数字は文の途中だと仕様書のように
# 読めるので、どの数を綴るかは言語ごとに決める。数に触れる文はどれも
# { workspace-count } と書いて $count を渡す。
#
# 日本語は数を綴らないので、セレクターは *[other] だけに畳んである。手抜きでは
# なく、この言語ではそれが正しい形。
workspace-count = { $count ->
   *[other] { $count }
}

## 構造化データの記述

app-feature-panels = 切り離せるウィンドウを備えた、自由に組めるパネル UI
app-feature-workspaces = レイアウト、パレット、外観を丸ごと持ち運べる共有可能なワークスペース
app-feature-tagging = アトミックな書き込みと一括編集による本格的なタグ編集
app-feature-gapless = ギャップレス再生
app-feature-dsp = イコライザー、クロスフェード、ReplayGain
app-feature-exclusive = 排他モードのビットパーフェクト出力
app-feature-lyrics = 同期歌詞
app-feature-scrobbling = Last.fm、ListenBrainz、Libre.fm へのスクロブル
app-feature-radio = 巻き戻せるライブバッファ付きのインターネットラジオ
app-feature-subsonic = Subsonic と OpenSubsonic のライブラリ同期

## ホーム

# _..._ は見た目の色で表示するフレーズ。とても大きな文字で 1 行に収まる
# ので、短く保つこと。
home-hero = _使いたくなる_音楽プレイヤー。
    .lede = rox は、大きなローカルライブラリのための無料のオープンソース音楽プレイヤーです。foobar2000 が今年作られたら、こうなります。パネルを組んでウィンドウを作り、その構成全部を 1 つのファイルとして共有できます。

# Foobar recreates the classic foobar2000 layout. For people coming from foobar2000.
home-hero-foobar = _居心地のいい_音楽プレイヤー。
    .lede = おなじみの foobar2000 レイアウトを rox で作り直しました。アーティストとアルバムのフィルター列、詰まったトラック表、メニューバーは昔からの場所に。Linux、macOS、Windows でネイティブに動き、ソースは公開されています。

# CaTRoX recreates a foobar2000 skin, ready to use as it comes.
home-hero-catrox = _スキン内蔵の_音楽プレイヤー。
    .lede = CaTRoX は、展開するだけで完成したプレイヤーになる foobar2000 スキンでした。rox にはそのレイアウトを作り直したものが入っています。CD として描かれたカバー、左側のタグ項目、評価の点が付いたアルバムごとのトラック。ほかにインストールするものはありません。

# Llama is shaped like Winamp. For people who miss it.
home-hero-llama = _あの頃の_音楽プレイヤー。
    .lede = Llama は rox の Winamp です。ピクセルで描いたデッキにイコライザーの帯が付き、その下にプレイリストがドッキングしています。当時と同じ小ささで開き、キー 1 つで 2 倍になります。Milkdrop のプリセットも動きます。

# Metro: flat panels whose palette follows the cover that's playing.
home-hero-metro = _アルバムの色に染まる_音楽プレイヤー。
    .lede = Metro はフラットなパネルとゆったりした行の構成で、rox のアートによる色づけがオンです。パレット全体が再生中のカバーに従います。アルバムはカバーの壁として並び、その横に再生中のアーティストのバイオグラフィーが出ます。

# Phosphor is a green terminal. Keep "20XX" as it is, a placeholder year.
home-hero-phosphor = _20XX 年のための_音楽プレイヤー。
    .lede = Phosphor はすべてを等幅で、黒地に緑で表示します。たまたま音楽を鳴らす端末です。その下の rox は Rust 製のネイティブアプリで、ローカルソケット越しにスクリプトやステータスバーから操作できます。

# Evergreen looks like the streaming app people already use, and plays your own library.
home-hero-evergreen = _サブスク不要の_音楽プレイヤー。
    .lede = Evergreen では、rox が自分のライブラリにホームを用意します。配置はストリーミングアプリと同じで、最近聴いたものと新しく入ったものの棚が並び、右に「再生中」。緑はカバーごとにその色合いへ変わります。

# Critters runs shaders driven by the music over the whole window.
home-hero-critters = _脈打つ_音楽プレイヤー。
    .lede = Critters はプレイヤー全体を 1 ビットで刷ります。すべての面にかかる規則的なディザはサブベースで潰れ、ノイズの壁が曲に合わせて動きます。rox のシェーダーと音声信号だけで作られているので、同じようなものを自分でも書けます。

# Diffuse shows only the playing album.
home-hero-diffuse = _ブレない_音楽プレイヤー。
    .lede = Diffuse は rox を再生中のアルバムだけに絞り、そのカバーの柔らかいにじみの上に置きます。ライブラリ、キュー、歌詞は右端のドロワーにあり、ポインターが止まっているあいだボタンは消えています。

# 紹介文の横のスクリーンショットはパネルごとに分かれ、継ぎ目にある丸い
# ボタンで隣り合う 2 つを入れ替える。
home-stage = 分解できる rox のワークスペース
home-stage-edit = パネルを動かす
home-stage-reset = パネルを元に戻す
home-stage-swap =
    .x = 左右を入れ替え
    .y = 上下を入れ替え

home-library = どんな規模でも速い。
    .lede = 1 台のマシンで、代わりに選びそうなプレイヤーと並べて測りました。

home-queue = すべての音楽を 1 つのキューに。
    .body = まずはドライブ上の FLAC から。Subsonic サーバーのアルバムをキューに入れます。それ以外の場所の音楽は、プラグインで再生できます。rox の中では、それが順に続けて再生されます。
    .next = キューが尽きると、「再生を続ける」がしばらく聴いていなかった曲を選びます。「再生順」を「似た曲」にすると、どの曲の後にも響きの似た曲が続きます。解析はあなたのマシンの上で行われます。
home-queue-plugins = プラグインの仕組み
home-queue-addons = アドオンを探す

# Five tabs, each pairing a short story with a real file, command or settings
# dialog from rox. The value of home-int names the section for screen readers.
# Names in code (plugin.json, rox-mcp, rox ctl, file paths) stay as they are.
home-int = 連携
    .tabs = rox をつなぐ方法

home-int-plugins = プラグイン
    .title = 自分のソースを持ち込む。
    .body = プラグインは、サービスのカタログやラジオのような外部のソースを 1 つ rox に加える小さなプログラムです。標準入出力で JSON をやり取りするので、どの言語でも書けます。
    .trust = プラグインはどれもオフの状態でインストールされ、サンドボックスの中で動きます。このプラグインが届くのは、自分で宣言したホストだけです。
    .more = プラグインの仕組み
    .file = rox のリポジトリにある Internet Archive のサンプル

# The lettered notes beside the manifest. Play Similar, Open in Browser, Copy
# Link and Download Original are labels in rox's own menus.
home-int-plugins-note =
    .entry = rox が python3 で起動し、標準入出力でやり取りします
    .network = サンドボックスが通すホストはこれだけ
    .radio = 曲、アルバム、アーティストに「似た曲を再生」を追加します
    .links = 「ブラウザで開く」と「リンクをコピー」を追加します
    .action = 曲のメニューに Download Original を追加します
    .pack = スクリプトと一緒に 1 つの .roxp ファイルにまとめます

home-int-radio = ラジオ
    .title = 曲を頭から聴く。
    .body = 設定 > ラジオ にストリームの URL を貼るか、ディレクトリから局を選びます。rox は局が流した内容をメモリに保持するので、一時停止したり、曲の始まりまで巻き戻したり、準備ができたらライブに戻ったりできます。
    .capture = キャプチャをオンにすると、局で最後まで流れた曲が 1 曲ずつタグ付きでフォルダーに保存されます。
    .more = ラジオ局とライブバッファ
    .alt = 局の 15 分のライブバッファを、曲を並べたテープとして描いた図。右側のライブの端に局が届いています。再生位置は、放送中の曲の 1 つ前の曲の頭にあり、ライブから 4 分 58 秒遅れています。最後まで流れた曲は、下にファイルとして保存されます。

home-radio-fig =
    .buffer = ライブバッファ
    .live = ライブ
    .jump = ライブに追いつく
    .play = 再生
    .pause = 一時停止
    .capture = 曲の保存
    .on = オン
    .off = オフ
    .head = 再生位置

# Notes under the Radio figure. Live Buffer is rox's own label.
home-int-radio-note =
    .buffer = ライブバッファは標準で 15 分です。設定 > 再生 で 30 秒から 12 時間まで変えられます
    .marks = 曲の区切りは局が知らせるタイトルをもとにするため、数秒ずれることがあります
    .capture = 曲の保存は局のデータをそのまま残すので、MP3 のストリームなら MP3 ファイルになります。聴き始めたときに流れていた曲は保存されません

home-int-subsonic = Subsonic
    .title = 自分のサーバーも、ファイルの隣に。
    .body = 設定 > ライブラリ で Navidrome、Gonic、そのほか Subsonic サーバーを追加できます。サーバーのアルバムはライブラリに加わり、ハートとレーティングはサーバーへ同期され、rox はトランスコードではなく元のファイルを再生します。
    .more = ライブラリのサーバー

# rox's own Add a Subsonic Server dialog, redrawn. Every label and placeholder
# is the one rox shows, so match rox's translation where it has one.
home-int-dialog = Subsonic サーバーを追加
    .note = Subsonic API に対応するサーバーならどれでも使えます
    .name = 名前
    .name-hint = 自宅
    .server = サーバー
    .login = ログイン
    .user = ユーザー名
    .password = パスワード
    .connect = 接続
    .cancel = キャンセル
    .add = 追加

home-int-dialog-note =
    .where = 設定 > ライブラリ、ソースの「追加」
    .rest = サーバーのアドレス。末尾に /rest は付けません
    .vault = パスワードは settings.json ではなく accounts.json に保存されます

home-int-mcp = MCP
    .title = アシスタントにプレイヤーを操作させる。
    .body = `rox-mcp` はアプリに同梱されていて、Claude などの MCP クライアントにプレイヤーをツールとして渡します。ライブラリの検索、キューの読み取りと追加、再生操作ができます。設定 > アプリケーション で「AI 機能を有効にする」をオンにし、続けて「MCP サーバーを有効にする」をオンにするまで、オフのままです。
    .more = MCP とコントロールソケット
    .config = 設定 > MCP > クライアント設定
    .path = macOS の「アプリケーション」にある rox のパスです。設定ページには、お使いのインストール先のパスが入ります。
    .tools = ツール
    .plugins = この 4 つは「MCP クライアントにプラグインを使わせる」が必要です

home-int-ipc = IPC
    .title = シェルからプレイヤーを操作する。
    .body = rox はローカルソケット (Windows では名前付きパイプ) で待ち受け、自分のアカウントで動くプログラムからの JSON-RPC を受け付けます。ポートは開きません。`rox ctl` はそのための開発者向けコマンドラインです。設定 > アプリケーション で「rox ctl を有効にする」をオンにするまでは使えません。オンにすると、1 回の呼び出しが 1 つのコマンドになり、`--json` を付けるとスクリプトに生の応答を渡します。
    .more = コントロールと自動化
    .file = rox ctl と、ライブラリに同期した Tones サンプルプラグイン
    .method = ソケットのメソッド

# Notes under the IPC session. Enable rox ctl and Control Socket are rox's own
# labels.
home-int-ipc-note =
    .gate = 初期設定ではオフです。「rox ctl を有効にする」は 設定 > アプリケーション の「制御ソケット」にあります
    .check = rox はコマンドのたびにスイッチを確かめるので、オフにすると次のコマンドから拒否されます
    .socket = ソケットは、どちらの状態でも rox-mcp などの JSON-RPC クライアントに応えます

# タブは 3 つで、それぞれに読者が動かせる図がある。どれも音は鳴らない。
# home-sound の値は、セクションの脇にも大きく置かれる。
home-sound = オーディオ
    .tabs = オーディオ機能

# Link under the ReplayGain and Output tabs to the page about ReplayGain.
home-sound-page = ReplayGain とビットパーフェクト出力

home-eq = イコライザー
    .title = ヘッドホンを追い込む。
    .body = AutoEq で自分のヘッドホンを探し、そのモデル用に測定された補正から始めましょう。きつい高域を抑えたり、キックに少し重みを足したりして、結果をプリセットとして保存できます。
    .bands = 10 バンドで、それぞれ上下 12 dB まで。ドラッグで 20 Hz から 20 kHz の好きな周波数に動かせ、上でスクロールすると幅が広がったり狭まったりします。
home-eq-presets = EQ カーブの例
home-eq-preset =
    .loudness = ラウドネス
    .vocals = ボーカル
    .flat = フラット
home-eq-plot = 10 バンドを合成した周波数特性
home-eq-hint = バンドをドラッグすると特性が見られます。ゲインは dB、周波数は Hz です。

# Crossfeed and stereo width, from the Spatial part of the equalizer window.
home-space = 空間オーディオ
    .title = 目の前に音場を。
    .body = ヘッドホンでは、ハードパンされたギターは片耳だけで鳴り、もう片方は無音です。クロスフィードは左右それぞれに反対側の音を少し、0.26 ms 遅らせ 700 Hz でローパスをかけて渡すので、音場が前方へ移ります。幅はミックスをモノラルへ寄せたり、元より外へ広げたりします。
    .surround = バーチャルサラウンドには、イコライザーウィンドウに組み込まれた 8 つの HeSuVi プロファイルから選ぶか、WAV ファイルからインパルス応答を読み込みます。

# A phase scope (goniometer) plots left against right. It heads the drawing.
home-space-scope = 位相スコープ

home-space-correlation = 相関

home-space-crossfeed = クロスフィード

home-space-width = 幅

home-space-plot = クロスフィードと幅を通したあとの、サンプルミックスの位相スコープ

home-space-hint = 左に振り切った音、右に振り切った音、中央の音が 1 つずつ入ったサンプルミックスです。モノラルは縦に立ち、相関が +1 なら左右が同じ信号を運んでいます。

home-fade = クロスフェード
    .title = アルバムをフェードでつなぐ。
    .curve = 次の曲は、前の曲がフェードアウトするあいだに入ってきます。最長 12 秒です。等パワーのフェードなので、つなぎ目でも音量が保たれ、カーブが交わるところでは両方の曲が -3 dB になります。
    .album = 同じアルバムの連続したトラックを再生するときは、rox はつなぎ目に手を加えません。ライブは切れ目なく通して流れます。
home-fade-tracks =
    .out = 出ていくトラック
    .in = 入ってくるトラック
home-fade-plot = クロスフェードで重なる 2 つのトラック

# Two buttons: where the next track in the queue comes from.
home-fade-next = 次のトラック
    .other = 別のアルバムから
    .same = 同じアルバム

# A switch named after the rox setting, showing its state.
home-fade-inside = アルバム内でもフェード
    .on = オン
    .off = オフ

# Under the drawing, followed by a number of seconds.
home-fade-overlap = 重なり

home-fade-gapless = ギャップレスでつなぐ、重なりなし

home-gain = ReplayGain
    .heading = 音量は一度で決める。
    .body = トラック単位の ReplayGain は、シャッフルしたキューを一定の聴感レベルに保ちます。アルバムモードは、静かなイントロとその後の大きな曲との差をそのまま残します。
    .measured = rox はゲインタグを読み取ります。Opus の R128 ゲインも含みます。タグのないファイルは、-18 LUFS を基準に自分で測定します。「プリアンプ」はライブラリ全体の音量を持ち上げ、各トラックのタグ付きピークがブーストを抑えるので、クリップすることはありません。
home-gain-levels = サンプルトラックのレベル

# The rox setting and its three choices.
home-gain-mode = 基準
    .off = オフ
    .track = トラック
    .album = アルバム

home-gain-preamp = プリアンプ

# Small tag beside the first two example tracks.
home-gain-album = アルバム

home-gain-hint = サンプルの 4 トラックで、最初の 2 つは { $album } LUFS で測定されたアルバムのものです。実線のバーが実際に再生される音量、破線は { $reference } LUFS の基準にプリアンプを足した位置、目盛りは各ピークです。点線の値は、ピークのために抑えられています。

# Output device settings: Exclusive Mode and Sample Rate.
home-out = 出力
    .title = システムミキサーを飛ばす。
    .body = 「排他モード」は、ALSA、WASAPI、CoreAudio で出力デバイスを rox だけのものにし、ハードウェアが対応していればファイル本来のレートで動かします。Windows ではまだ実験的な扱いです。「共有」は、デスクトップのミキサーを通して、ほかのアプリと一緒に再生します。
    .status = 出力ステータスには、デバイスが受け付けた内容と、ファイルがリサンプリングされたかどうかが出ます。レートを変える必要があるときは、rox は 128 タップの窓付き sinc フィルターで変換します。

home-out-path = 信号経路

home-out-file = ファイル

home-out-mode = モード
    .shared = 共有
    .exclusive = 排他

home-out-rate = サンプルレート
    .follow = ファイルに従う

# The four boxes of the signal path, after File.
home-out-node =
    .resampler = リサンプラー
    .mixer = システムミキサー
    .device = デバイス

# Shown in the resampler box when the rates match.
home-out-pass = パススルー

home-out-mixer =
    .in = 経路上
    .out = バイパス

# Over a copy of the status line rox shows in its audio settings.
home-out-example = ステータスの例

home-out-native = 再生中のファイルは { $rate } Hz なので、リサンプリングはされていません

home-out-resampled = 再生中のファイルは { $rate } Hz で、デバイスに合わせてリサンプリングされています

home-out-plot = ファイルからデバイスまでの信号経路

# L is the default keyboard shortcut and stays as it is.
home-ab = A-Bリピート
    .title = 難所をループする。
    .body = 区間の始まりで L を押し、終わりでもう一度押します。rox は継ぎ目に隙間を作らず、必要なだけループさせます。3 回目に押すとマークが消え、トラックはそのまま先へ進みます。
    .keys = ループは 4 分の 1 秒まで短くでき、L は rox のほかのショートカットと同じように割り当てを変えられます。

# Followed by the example track's length.
home-ab-track = サンプルトラック

home-ab-start = 開始 (A)

home-ab-end = 終了 (B)

home-ab-loop = ループの長さ

home-ab-plot = ループ区間を印したサンプルトラックの波形

# Five tabs, each with a looping capture from rox beside it. The value of
# home-composition is also set large down the side of the section. Each tab's
# .title is set very large and should wrap to two lines like the others, so
# keep them about as short. Ember is a renderer and Rings, Mandala and Jets
# are its scenes; Critters is a workspace; Cream of the Crop is a preset pack.
# These names stay as they are. Renderer panel, Canvas panel, Shader panel,
# Rescan, Album Color and Song Theming are names in the rox app: use the app's
# own translation for them.
home-composition = コンポジション
    .tabs = ビジュアルの種類

home-visuals-more = ビジュアルとシグナルを見る

home-renderers = レンダラー
    .title = ビートの描画をレンダラーに任せる。
    .body = 外部プログラムで音楽に反応する映像を描画できます。映像はパネルやキャンバス、プレーヤーの背景に表示できます。
    .alt = Meganeko の Kosmonaut に反応する、Ember の Rings シーン
    .more = レンダラーのインストールと実行

home-canvas = キャンバス
    .title = 曲のための舞台を組む。
    .body = キャンバスの奥行きに合わせて、パネル、画像、テキスト、シェーダーを配置できます。時間や音楽に合わせて動かせます。
    .alt = 1 つのカメラのもと、奥へ続く床の上に、奥行きの違う 5 つのキャンバス要素。パネルのグリッド、画像、シェーダー、レンダーターゲット、そしてテキスト %title%。時間のルートで画像が回る。

# Labels inside the Canvas figure. Each is the app's own name for the thing.
home-canvas-fig =
    .grid = グリッド
    .image = 画像
    .text = テキスト
    .shader = シェーダー
    .target = レンダーターゲット
    .camera = カメラ
    .fov = 視野角
    .stage = ステージ
    .time = 時間
    .sine = サイン
    .rotation-y = Y 回転

home-milkdrop = Milkdrop
    .title = 定番のプリセットを、パネルに収める。
    .body = Milkdrop パネルは libprojectM でプリセットを描画し、ほかのパネルと同じようにドック、タブ化、ポップアウトができます。同じエンジンは、ぼかしたカバーアートの上、すべてのウィンドウの背後に広がる背景としても動きます。
    .packs = rox には独自のプリセットが 18 個付いています。Cream of the Crop のようなパックをプリセットフォルダーに入れて、「再スキャン」を押します。「アルバムの色」は、プリセットの色合いをカバーの色へ寄せます。
    .alt = 暗い地に金色の光が渦を巻く Milkdrop のプリセット。色は、ページが着ているワークスペースに合わせて変わる

home-milkdrop-fig =
    .random = ランダムなプリセット
    .presets = プリセット

home-shaders = シェーダー
    .title = どのパネルにもシェーダーを。
    .body = WGSL でパネルやウィンドウ全体の描画を変えられます。パネルのピクセルを読み取って、発光やガラスの効果も加えられます。
    .alt = 選択したワークスペースの拡大表示が、動かせるレンズでゆがむ

# { workspace-count } renders the number of shipped workspaces as a word.
home-theming = テーマ
    .title = 見た目を着る、作る。
    .body = ワークスペースは、レイアウト、パレット、外観に、使うシェーダーとシグナルを加えた、見た目全部を収めた 1 つのファイルです。rox には { workspace-count } 個が同梱されていて、どれもダークとライトがあり、「曲テーマ」でパレットを再生中のカバーの色へ寄せることもできます。
    .share = 1 つを変えたら、ワークスペースの設定ページから `.roxw` ファイルとして書き出して、誰かに適用してもらいましょう。
    .grid = rox に同梱のワークスペース
    .more = rox を設定する 6 つの方法

# rox が作り、受け取る 4 種類のファイル。1 つにつきレコードジャケット 1 枚。
# _..._ は斜体になる。
home-exchange = 作って、_誰かに渡す。_
    .body = ファイルを直接共有するか、アプリ内の「アドオン」ウィンドウから探せます。プラグインとレンダラーは最初はオフなので、先にアクセスの中身を確認できます。
home-exchange-workspace = ワークスペース
    .body = プレイヤーのレイアウト全体を「設定」からエクスポートします。パレット、フォント、画像、シェーダーも一緒に付いていきます。
    .link = ワークスペースを見る
home-exchange-object = オブジェクト
    .body = キャンバスのグループを選んで「オブジェクトをエクスポート」を選びます。友だちは、あなたの歌詞オーバーレイを自分のシーンにそのまま置けます。
    .link = キャンバスを組む
home-exchange-plugin = プラグイン
    .body = カタログをライブラリに持ち込みます。Internet Archive のサンプルから始めて、その棚と検索を作り変えましょう。
    .link = サンプルを開く
home-exchange-renderer = レンダラー
    .body = 音楽のシグナルを動く絵に変えます。パネルの中でも、ライブラリの背後でも、キャンバスの上でも使えます。
    .link = レンダラーを書く
home-exchange-browse = アドオンを見る

# 8 つのタスクを問いとして並べる。値はタスク、`.body` は rox でのやり方、
# `.link` はさらに詳しいページ。
home-guides = 再生ボタンの先へ。
home-guides-more = rox についてもっと

# The four headings the eight tasks are paired under, set small in capitals.
home-guides-group =
    .library = ライブラリ
    .albums = アルバム丸ごと
    .sources = ほかのソース
    .programs = ほかのプログラム
home-guide-tags = ボックスセットのタグを直す
    .body = 「ライブラリの健全性」を開くと、年が入っていないディスクや、トラック番号が飛んでいるディスクが見つかります。セット全体を選び、検索と置換をプレビューしてから、変更をファイルに書き戻します。ファイル名しかない状態から始めるなら、ファイル名のパターンからタグを推測するか、MusicBrainz でリリースを調べましょう。
    .link = 一括編集とレーティング
home-guide-cue = ディスク丸ごとの FLAC を 1 曲ずつ再生する
    .body = リッピングしたファイルの隣に cue シートを置きます。各曲がライブラリに 1 行ずつ並ぶので、アンコールだけをキューに入れることも、ライブ全体をギャップレスで再生することもできます。元のファイルはそのまま残ります。
    .link = cue シートの仕組み
home-guide-gapless = ライブアルバムをギャップレスのまま聴く
    .body = シャッフルしたキューにはクロスフェードをオンにしましょう。同じアルバムの連続したトラックには rox は手を出しません。ライブのダイナミクスを保つにはアルバムモードの ReplayGain を使うか、排他出力に切り替えて DAC が受け付けたフォーマットを確認します。
    .link = ReplayGain、EQ、ビットパーフェクト出力
home-guide-ear = 響きでキューを組む
    .body = コレクションの音声を rox に解析させましょう。テンポなどの特徴を手元のマシンで測り、響きの似ている順にトラックを並べます。繰り返し使うミックスなら、その検索をスマートプレイリストとして書いておきます。音楽を追加すると、新しく条件に合う曲が加わります。
    .link = ほかのライブラリ機能
home-guide-server = 自分のサーバーの音楽を再生する
    .body = Subsonic か OpenSubsonic のサーバーにつなぐと、そのカタログを手元のファイルと並べて閲覧できます。ほかのソースには「アドオン」からプラグインをインストールします。オンにする前に、それが求めるフォルダーとホストを確認してください。そのトラックも同じキューに入ります。
    .link = サーバー、ラジオ局、プラグイン
home-guide-radio = ラジオ局を巻き戻す
    .body = ストリームの URL を貼るか、「ラジオ局ディレクトリ」から局を選びます。放送を一時停止したり、ライブバッファを巻き戻したり、「曲の保存」をオンにして、曲を丸ごと局のフォーマットのまま、タグとカバーアート付きで残したりできます。
    .link = ラジオ局とライブバッファ
home-guide-stream = 配信に歌詞を送る
    .body = キューとライブラリはデスクトップに置いたまま。同期歌詞、カバー、スペクトラムだけを、透明な背景で Windows なら Spout、macOS なら Syphon を通して送れます。音声だけの配信なら、rox から Icecast のマウントに流せます。
    .link = rox の 6 通りの組み方
home-guide-script = スクリプトから rox を操作する
    .body = ローカルの JSON-RPC ソケットを使えば、ライブラリの検索、キューへの曲の追加、曲が変わったときのステータスバーの更新ができます。オプションの MCP プロキシは、同じ操作を AI クライアントに公開します。既定ではオフです。
    .link = 操作と自動化

## ベンチマーク: ホームページのパネル、ほかのページの表、そして /benchmarks

benchmark-system = システム
benchmark-size = ライブラリの大きさ
benchmark-drive = ドライブ
benchmark-figure = 指標
# $tracks はライブラリの曲数で、整形済み。SSD と HDD はそのまま。
benchmark-size-tracks = { $tracks } 曲
benchmark-ssd = SSD
benchmark-hdd = HDD
# ライブラリと、それを置いたドライブ。下の文に $library として入る形。文頭にも来るが、数字で始まるので、大文字にする形は要らない。
benchmark-on-ssd = SSD 上の { $tracks } 曲
benchmark-on-hdd = HDD 上の { $tracks } 曲
# $library は上の 2 つのどちらか、$system は Linux か Windows。
benchmark-where = { $library }、{ $system }。
benchmark-caption = { $system } の音楽プレイヤー ({ $library })
benchmark-player = プレイヤー
benchmark-site = { $player } のサイト
benchmark-window-up = ウィンドウ表示
    .sub = 起動から最初のウィンドウまで。
benchmark-loaded = 読み込み完了
    .sub = 起動からプレイヤーが処理を終えるまで。
benchmark-memory = メモリ
    .sub = 起動の 30 秒後、何も再生していない状態。
benchmark-idle-cpu = アイドル時 CPU
    .sub = 1 コアに対する割合。ウィンドウは開いたまま、再生はなし。
benchmark-import = 初回取り込み
    .sub = 初めて見るフォルダーを与えてから、静かになるまで。
benchmark-all = すべての指標
    .sub = 低いほど良い値です。指標を選ぶと、その順にプレイヤーが並びます。
    .back = すべての指標
# ある指標で rox が何位か: "5 本中 2 位"。
benchmark-rank = { $count } 本中 { $place } 位
# この後に各起動の値が続く。
benchmark-launches = { $player }、起動 { $count } 回
benchmark-cpu-time = CPU 時間
benchmark-read = 読み取り量
benchmark-tracks = 曲数
benchmark-note-m4a = ライブラリの一部が取り込まれませんでした。欠けているのは m4a ファイルです。
benchmark-note-partial = ライブラリの一部が取り込まれませんでした。
benchmark-note-entries = 一部のファイルが複数の項目として並ぶため、曲数は比較できません。
benchmark-note-restart = 取り込み後、再起動するまでライブラリが空のまま表示されました。
benchmark-note-busy = この取り込みの間、PC は別の作業もしていました。
benchmark-note-rescan = 起動のたびにライブラリをスキャンし直します。
benchmark-ahead = rox より良い値
    .key = 太字は rox より良い値です。
benchmark-how = 測定方法
benchmark-more = すべてのベンチマークとデータ

# $system は Linux か Windows。$library は benchmark-on-ssd か benchmark-on-hdd。
benchmark-method = どれも自分で計測しました。{ $system } を動かした 1 台のマシン (Ryzen 9 5950X) で、同じライブラリ ({ $library }) を使いました。どのプレイヤーも同じ手順で測っています。ウィンドウ表示、読み込み完了、メモリは、ライブラリを取り込み済みの状態で 5 回起動した中央値です。「読み込み完了」は、起動後に CPU 使用率が落ち着いた時点です。
    .linux = メモリはプロセスツリー全体の PSS。アイドル時 CPU は、読み込み後の 30 秒間、ウィンドウを出したまま何も再生していないプレイヤーの値です。
    .windows = メモリは、プレイヤーの全プロセスのプライベートワーキングセットです。
    .import = 初回取り込みは 1 回だけの計測で、空のプロファイルからプレイヤーが静かになるまでです。
    .left-out = 次のプレイヤーはライブラリの一部を取り込みませんでした。
benchmark-sheet = { $system } を動かした 1 台のマシン (Ryzen 9 5950X) で、ライブラリは { $library } です。どのプレイヤーも同じ手順で、自分で計測しました。
    .launches = 5 回起動した中央値。
    .memory-linux = プロセスツリー全体の PSS。
    .memory-windows = プレイヤーの全プロセスのプライベートワーキングセット。
    .idle = 読み込み後の 30 秒間で計測。
    .import = 空のプロファイルから、1 回だけの計測。

## ダウンロードボタン、どこに出ても

download-cta = rox をダウンロード
# %s は enhance.js が検出したプラットフォーム名を入れる場所。消さないこと。
# スクリプトは言語を知らず置換しかできないので、語順はここで決まる。
download-cta-detected = %s 版をダウンロード
download-all = すべてのダウンロード
download-packaged = Arch や NixOS をお使いなら、[AUR か Nix flake から入れてください](/download#packages)。
download-meta = [すべてのダウンロード](/download)
    .platforms = Linux, macOS, Windows

## ダウンロード数が出てくるところすべて

stats-all-time = 累計ダウンロード数：{ $count } 件
stats-title = リリースごとのダウンロード数
stats-title-week = 週ごとのダウンロード数
stats-view-week = 週
stats-view-release = リリース
stats-tip = v{ $version }、{ $date }、ダウンロード { $count } 件
stats-tip-week = { $date } の週、ダウンロード { $count } 件
stats-note = GitHub のリリースファイルを数えています。いちばん左が最も古いものです。AUR の rox-player-bin は Linux の tarball をダウンロードするので、そのインストールも含まれます。AUR や Nix flake でソースからビルドしたものは合計に入りません。
stats-note-week = 週は月曜から日曜までです。進行中の週は出していません。

## ダウンロード

download-title = Linux、macOS、Windows 向けの rox をダウンロード
    .description = Linux、macOS、Windows 向けの rox を無料でダウンロード。プラットフォームと形式を選ぶだけ、アカウント不要。AGPL のオープンソース。
    .image-alt = rox のロゴと、その下に英語で「Download rox for Linux, macOS or Windows.」の一文。その下に、カバーアートとプレイリストを表示した rox プレイヤー

download-h1 = rox をダウンロード
    .lede = プラットフォームと形式を選ぶだけ。アカウントは要らず、閉じれば裏で動くものも残りません。

download-released = { $date } 公開
download-notes = リリースノート
download-missing = このリリースに { $platform } 向けのビルドはありません。[リリースページを確認してください](@releases)。
download-channel-stable = 最新版
download-channel-candidate = プレリリース
    .body = 次のリリースのプレビュー版。公開前に残りのバグを見つけるため、先に出しているもの。テストを手伝ってくれるならこちらをどうぞ。正式リリースが出れば rox がそちらへ更新する。

install-linux-tarball = 好きな場所に展開して `./rox` を実行する。
install-linux-deb = `apt install ./rox_*.deb` でインストールする。
install-linux-appimage = `chmod +x` を付けて実行する。初回起動時にメニュー項目の登録を聞かれます。
install-linux-flatpak = バンドルを `flatpak install --user` でインストールする。ランタイムは Flathub から来ます。
install-linux-note = Arch や Nix なら、[パッケージマネージャー](/download#packages)から入れられます。
install-macos-1 = DMG を開く。
install-macos-2 = rox をアプリケーションフォルダーにドラッグする。
install-windows-installer = セットアップを実行すると、スタートメニューに rox が追加される。
install-windows-portable = 好きな場所に展開して `rox.exe` を実行する。

download-btn-tarball = tarball をダウンロード
    .short = tarball
download-btn-deb = .deb をダウンロード
    .short = .deb
download-btn-appimage = AppImage をダウンロード
    .short = AppImage
download-btn-flatpak = Flatpak をダウンロード
    .short = Flatpak
download-btn-dmg = DMG をダウンロード
download-btn-portable = ポータブル版をダウンロード
    .short = ポータブル
download-btn-installer = インストーラーをダウンロード
    .short = インストーラー
# Under the cards while ARM64 is picked.
download-arm = Linux と Windows の ARM64 ビルドは ARM の実機ではまだ試していないので、[気づいたことを報告してください](@issues)。

download-packages = パッケージマネージャー
    .body = システムの他のものと一緒に rox を更新し続ける 2 つの経路。

package-aur =
    .scope = AUR、ソースからビルドまたはビルド済み
    .body = パッケージは 3 つあり、どれも rox の作者が共同で保守しています。`rox-player` は最新リリースをソースからビルドし、`rox-player-bin` は同じリリースをビルド済みで入れ、`rox-player-git` は main の最新をビルドします。どの AUR ヘルパーでも使えますし、パッケージを clone して `makepkg -si` を自分で叩いても構いません。
    .link = AUR の rox-player

package-nix =
    .scope = flake から直接
    .body = このリポジトリは flake です。1 つ目のコマンドは何もインストールせずに rox を動かし、2 つ目はプロファイルに入れます。NixOS なら flake を input として追加して `packages.default` を取り込むか、エクスポートされている overlay を使ってください。
    .link = flake.nix

download-cli = ターミナルから起動する
    .body = rox にファイルやフォルダーを渡すと、読み込み済みのものを置き換えてすぐ再生します。フォルダーはその直下の音声ファイルに展開されます。
    .files = rox 自身のファイルを渡すと、rox は代わりにそれを開きます。`.roxw` のワークスペース、`.roxo` のキャンバスオブジェクト、`.roxp` のプラグイン、`.roxr` のレンダラーです。ファイルをダブルクリックしても、ウィンドウにドロップしても同じです。開くだけで何かが適用、配置、実行されることはありません。ワークスペースは保存済みの一覧に加わり、見た目を置き換える前に確認します。オブジェクトは手前のキャンバスに提案され、プラグインやレンダラーはオフのまま設定ページに並びます。
    .flags = `--enqueue` (または `-e`) は再生せず次に再生するキューへ追加します。`--portable` はその実行のあいだ、ライブラリ、設定、キャッシュを実行ファイルの隣の `rox-data` フォルダーに置きます。起動をまたいでポータブルにするには、実行ファイルの隣に `portable` という名前の空ファイルを置くか、「設定 > アプリケーション」の「ポータブルモード」をオンにしてください。

download-build = 自分でビルドする
    .body = Nix があれば `nix develop` のあと `cargo run` で、Rust ツールチェーンと gpui が実行時に読み込むライブラリを揃えた開発シェルに入れます。Nix なしなら stable の Rust、cmake、ディストリビューションの gpui 用システムライブラリが要り、2 本の vendor スクリプトを一度走らせます。[README の開発セクション](@readme-dev) に一覧があります。

## ワークスペース

workspace-default = 素の rox の見た目。半透明の面、アートによる色づけはオフ。
    .alt = 既定の rox ワークスペース。星のレーティング付きプレイリストの横にカバーアートのグリッド、下端に琥珀色の波形シークバー、バイオグラフィ・歌詞・メタデータのタブ。

workspace-foobar = このプロジェクト全体が相手取っているレイアウト。不透明で、詰まっていて、OS のウィンドウ枠あり、メニューバーは昔からの場所に。
    .alt = Foobar の rox ワークスペース。メニューバー、アーティストとアルバムのフィルター列、再生回数とレーティングの入った詰まった曲テーブル、左下にカバーアートという、古典的な foobar2000 のレイアウト。

workspace-catrox = すべての始まりだった、あの CaTRoX foobar2000 スキン。
    .alt = CaTRoX の rox ワークスペース。foobar2000 のスキンを再現したもので、カバーを円形の CD として描き、左にメタデータの項目リスト、アルバムごとにまとめた曲とレーティングの点。

workspace-llama = WinAmp。実際にそうだった姿ではなく、記憶の中の姿。Tahoma、ダーク、枠なし。
    .alt = Llama の rox ワークスペース。上端に Winamp 風の点で描いたスペクトラムアナライザー、緑の再生コントロール、その下に詰まった曲リスト。ウィンドウ枠はなし。

workspace-metro = フラットなパネルとゆったりした行。アートによる色づけがオンで、パレットは再生中のカバーに従います。
    .alt = Metro の rox ワークスペース。全幅のアルバムカバーのグリッドの下にタイトルが付き、右には写真、ジャンルのタグ、リスナー数を載せたアーティストのバイオグラフィパネル。

workspace-phosphor = すべて等幅。Consolas、検索にカバーなし、たまたま音楽を鳴らす端末。
    .alt = Phosphor の rox ワークスペース。全体が黒地に緑の等幅で、フォルダーツリーの横に曲テーブル、下端に緑の波形。音楽を鳴らす端末のよう。

workspace-critters = アプリ全体を 1 ビットの印刷物に。すべての面に規則的なディザ、階調はサブベースで潰れ、パネルの後ろではノイズの壁が曲に合わせて動きます。
    .alt = Critters の rox ワークスペース。ウィンドウ全体が白黒の規則的ディザで描かれ、湾曲した棚に並ぶアルバムカバーの下にシークバー、再生操作の行、波形のストリップ、曲テーブルが並び、すべてが揺れるノイズの上に載っている。

workspace-diffuse = 再生中のアルバムだけを、そのカバーの柔らかいにじみの上に。色はアートに任せるため意図してモノクロにし、ライブラリは右端のドロワーで待ちます。ポインターが止まっているあいだ、ボタンと音量は消えています。
    .alt = Diffuse の rox ワークスペース。同じアートをぼかしたグラデーションを背に、大きなアルバムカバーがウィンドウの左を埋め、その横に曲名、アーティスト、アルバムが細いシークライン、再生ボタンの列、音量スライダーとともに並ぶ。

workspace-evergreen = 自分のライブラリのためのホーム。左にナビゲーションレール、最近聴いたものと新しく入ったものの棚、右に再生中の曲。緑のアクセントはカバーごとにその色へ変わります。
    .alt = Evergreen の rox ワークスペース。曲、アルバム、アーティスト、プレイリストが並ぶ深緑のナビゲーションレール、挨拶と再生統計とアルバムカバーの列があるホーム、右には再生中の曲のカバーと次の曲。

## その他

more-title = rox についてもっと
    .description = メインのナビから外したページ。foobar2000 との比較、ローカルライブラリ向けの音楽プレイヤーで何を見るべきか、そして Linux、macOS、Windows それぞれでの rox の動きかた。

more-lede = ナビに置く場所はないけれど、消すには惜しいページたち。

more-why = これらがここにある理由
    .p1 = 見つけてもらうためにあります。{ $year } 年に Linux 向けの foobar2000 代替を探している人や、このサイズのライブラリに耐えるプレイヤーを見極めようとしている人が、rox を既に知っている人向けのトップページではなく、答えのある場所に着くように。
    .p2 = ナビから外してあるのは意図的です。このサイトの本体は 3 ページ。rox とは何か、どう手に入れるか、どんな見た目か。残りをヘッダーに積み上げると、目当てのものが見つけにくくなります。分かって来た人には割に合わない取引です。
    .p3 = rox と foobar2000 について、ここに書いたことをすべて知っているかもしれません。ここに着く人の多くは知らず、これらはその人たちのためのものです。どのページも rox が勝つところだけでなく負けるところも書いてあり、[トップページ](/) で読めることは繰り返しません。

more-pages = ページ一覧
more-closer = 全部飛ばしたいなら、[ダウンロードページ](/download) からクリック 2 回で動くプレイヤーになりますし、[ソース](@repo) がここで一番正直なドキュメントです。

## ナビ外のページ、ハブとサイトマップの並び

page-foobar2000-alternative = foobar2000 の代替
    .blurb = foobar2000 が正しかったところ、行き詰まるところ、そして rox がそれにどう答えるか。foobar2000 がまだ先を行っている点も含みます。

page-catrox = CaTRoX をネイティブで作り直す
    .blurb = ここが始まりだった foobar2000 テーマ、その作者たち、そして Windows なしであの見た目を動かすのに何が要ったか。

page-nekorox = NekoRoX と、その行き先
    .blurb = 10 年保守した CaTRoX のフォーク、なぜ止まったか、そしてそのパネルのどれが今の rox にあるか。明るい版の AlphaRoX も。

page-music-visualizer = ビジュアライザーと、その下の層
    .blurb = スペクトラムと波形のパネル、projectM による Milkdrop プリセット、WGSL シェーダー、音楽に合わせて動くキャンバス、レンダラー、そしてそれらを動かす、音声から取り出した名前付きのシグナル。

page-cue-sheets = FLAC と CUE のリップ
    .blurb = ディスク丸ごとのイメージとそのシートを、シーク、並べ替え、スクロブルができてギャップレスで次へ続く本物のトラックとして取り込みます。

page-mp3tag-alternative = Linux 向けの Mp3tag 代替
    .blurb = 一括編集、ファイルごとのグリッド、そしてファイルをその場で書き換えず、コピーして検証して名前を付け替える書き込み経路。

page-musicbee-alternative = MusicBee の代替
    .blurb = MusicBee にできて rox にできないこと、rox にできて MusicBee にできないこと、そして正直な答えが OS 次第になる理由。

page-replaygain = ReplayGain と、その代償
    .blurb = ReplayGain が実際にしていること、トラックゲインとアルバムゲイン、誰もタグを付けなかったファイルを測ること、そしてオンにすることがビットパーフェクトを手放す理由。

page-control = その上に組めるプレイヤー
    .blurb = JSON-RPC の制御ソケット、そこからプッシュされるイベント、MCP プロキシ、Icecast への配信、そしてその部品が自分だけのフロントエンドへどう積み上がるか。

page-plugins = プラグインと、持ち込まれるもの
    .blurb = プラグインが外の音楽を rox に持ち込み、レンダラーが中に絵を描く仕組み。パッケージのインストール、サンドボックス、オンにすると何を承認するのか、アドオンウィンドウ、そして自分で書く方法。

page-best-music-player = ローカルライブラリに一番いい音楽プレイヤー
    .blurb = ライブラリが本物の大きさになったとき何がプレイヤーを分けるのか、そして 6 万曲でどれがどう出るか。

page-linux = Linux の rox
    .blurb = AUR と Nix、Wayland と X11、ALSA の排他出力、MPRIS のメディアキー、そして Linux のほかの 6 本のプレイヤーと比べたベンチマーク。

page-windows = Windows の rox
    .blurb = セットアップかポータブルな zip、WASAPI の排他出力、そして foobar2000 の本拠地で戦うことについての正直な見立て。

page-macos = macOS の rox
    .blurb = Apple Silicon、署名と公証済み、システムのメニューバーにメニュー、CoreAudio の排他出力。

page-stream = ディスクに無い音楽
    .blurb = ライブラリに映し込む Subsonic サーバー、巻き戻しバッファと曲の保存を備えたラジオ局、スクロブル、そして Icecast への配信。

page-setups = 6 通りの組み方
    .blurb = タグ付けの机、リスニングルーム、ミニプレーヤー、ビジュアルの装置、リモコンで動かすプレイヤー、持ち運べるコピー。それぞれに必要なパネル、ウィンドウ、設定つき。

page-benchmarks = ベンチマーク
    .blurb = Linux と Windows の rox とほか 10 本のプレイヤーの起動、メモリ、アイドル時 CPU、初回取り込み。全計測を CSV ファイルで公開。

page-made = rox の作り方
    .blurb = rox を何で書いているか、どうテストし、計測し、リリースしているか、ネットワークに何を送るか、そして誰が書いているか。

## 見つかりません

notfound-title = ページが見つかりません
    .description = そのページは rox.music にありません。
notfound-h1 = ここには何も
notfound-nav = 戻り道

## 3 つのプラットフォームページ、共通の枠

platform-breadcrumb = { $platform } の rox
platform-limits = { $platform } でできないこと
platform-closer = 自分のライブラリに向けてみる
    .body = AGPL のもとで自由に使えるオープンソース。アカウントは不要で、閉じれば裏で動くものも残りません。
platform-more = [どんな見た目か](/#looks)、[foobar2000 との比較全文](/foobar2000-alternative)、または上の排他出力が実際に何をしているかは [ReplayGain とビットパーフェクト](/replaygain) で。

## Linux

linux = rox - Linux 向けのネイティブ音楽プレイヤー
    .description = 大きなローカルライブラリのためのネイティブ Linux 音楽プレイヤー。AUR と Nix flake、Wayland と X11、ALSA の排他出力、MPRIS のメディアキー、そして 6 万曲でもウィンドウが 1 秒未満で出ます。
    .image-alt = rox のロゴと、その下に英語で「A music player for Linux that was built for Linux.」の一文。その下に Phosphor ワークスペースの rox プレイヤー。緑の等幅文字で、曲リストの下にシークバーと波形
    .h1 = Linux のために作られた Linux の音楽プレイヤー
    .lede = 移植でも、Electron のラッパーでも、Wine の foobar2000 でもありません。Linux を三番目ではなく本命のターゲットとして扱う、1 つのネイティブバイナリです。
    .aside = 頼んだ値ではなく、サウンドカードが実際に受けた値を返してくる排他出力。そしてここで組んだ見た目を、Windows を使っている人にそのまま渡せること。Linux でそれを諦めてきたのなら、ここにあります。
    .siblings = 同じプレイヤーが [Windows](/windows) と [macOS](/macos) にも。

linux-why = これが書かれた理由
linux-why-1 = 出来のいい Linux プレイヤーは、どれも何かを諦めています。Tauon のタグ編集は浅い。Strawberry は組み替えられない。Quod Libet をテーマで着せ替えようと思う人はいない。パネル、深いタグ編集、テーマの流通をいっぺんにやるスタックは、20 年間 Windows から出られずにいます。
linux-why-2 = そのスタックを Wine で走らせるのは、動かなくなるまでは動きます。CaTRoX のようなスキンは回避策の積み重ねで、ところによってはパネルの中で Internet Explorer が描画しています。翻訳層を通すと、どれだけ運で持っているかがはっきりします。OS の更新のたびに、それを確かめる機会が来ます。
linux-why-3 = rox はその形をネイティブに書いたものです。自分で並べる 50 種類ほどのパネル、本物のコレクションを任せられるタグ編集、そして 1 つのファイルとして旅するテーマ。

linux-install = インストール
linux-install-1 = Arch なら AUR に、最新リリースをソースからビルドする `rox-player`、それをビルド済みで入れる `rox-player-bin`、main の最新をビルドする `rox-player-git` があります。どれも作者が共同で保守しています。どのヘルパーでも使えますし、clone して `makepkg -si` を自分で叩いても構いません。
linux-install-2 = リポジトリは flake でもあるので、Nix と NixOS はパッケージ化を待たずに使えます。1 つ目のコマンドは何もインストールせずに rox を動かし、2 つ目はプロファイルに入れます。
linux-install-3 = それ以外はどこでも、tarball を展開して `./rox` を実行するだけ。バイナリ 1 つ、インストーラーなし、消せば何も残りません。

linux-display = Wayland と X11
linux-display-1 = gpui を通して、どちらもネイティブに。ウィンドウ枠はコンパイル時の決定ではなくワークスペースごとの設定なので、片方のレイアウトではサーバーサイド装飾、次のレイアウトでは枠なしを、別のビルドに入り直さずに使えます。

linux-alsa = ALSA の排他出力
linux-alsa-1 = 排他モードはサウンドカードを `hw:CARD=x,DEV=n` として直接開きます。これは経路に dmix も plug もサウンドサーバーも挟まらない唯一の ALSA 名で、だからこそ、できないレートを黙ってリサンプリングせずに断ってくれる唯一の道になります。
linux-alsa-2 = 引き換えは正直なものです。rox が排他モードでカードを掴んでいるあいだは、掴んだままです。止めるまで、そのデバイスからは他の何も鳴りません。rox は頼んだ値ではなくハードウェアが実際に受けた値を伝えるので、食い違いは疑いではなく数字として出てきます。
linux-alsa-3 = 既定は共有モードで、デスクトップの他のアプリケーションと同じように振る舞います。

linux-desktop = デスクトップとの連携
linux-desktop-1 = メディアキーと再生中表示は本物の MPRIS サービスを通るので、playerctl、GNOME と KDE のメディアウィジェット、その他 `org.mpris.MediaPlayer2` を話すものはすべて、設定なしで認識します。
linux-desktop-2 = トレイアイコンは StatusNotifierItem でバスに載ります。だからトレイに残す動作が安全になります。受け取る SNI ホストが動いていなければ、最後のウィンドウを閉じたときに終了するので、戻れないヘッドレスプロセスが取り残されません。

linux-benchmarks = Linux のプレイヤーと比べて計測
linux-benchmarks-1 = [ベンチマーク](/benchmarks) に出ているプレイヤーのうち 6 本は Linux のソフトウェアです。Elisa、fooyin、Quod Libet、Strawberry、Museeks、Tauon。どれも同じマシンで、同じ 2 つのライブラリを使って動かしました。HDD 上の 6 万曲では、rox が最初にウィンドウを出し、最初に読み込みを終え、メモリ使用量も最小です。

linux-limit-arch = x86_64 のみ。aarch64 の Linux ビルドはないので、ARM ボードや Asahi ではソースからビルドが要ります。
linux-limit-arm = ARM64 ビルドは ARM の実機ではまだ試していません。
linux-limit-plugins = [プラグイン](/plugins) が加えられるのは音楽のソース、歌詞、タグ検索、アーティスト情報、メニューのアクションで、レンダラーはパネル、キャンバス、ウィンドウの背後に絵を描きます。Linux ではどちらもサンドボックスの中で動き、カードに載っていることしかできません。どちらも音声の処理や新しい種類のパネルの追加はできないので、そのどちらかをする foobar2000 コンポーネントの代わりにはなりません。

## Windows

windows = rox - インストールしてもポータブルでも使える Windows 音楽プレイヤー
    .description = 大きなローカルライブラリのためのネイティブ Windows 音楽プレイヤー。セットアップかポータブルな zip、WASAPI の排他出力、深いタグ編集、そして自分で組むパネル。
    .image-alt = rox のロゴと、その下に英語で「A music player for Windows, from someone who left Windows.」の一文。その下に Llama ワークスペースの rox プレイヤー。緑の曲リストの上に Winamp 風のスペクトラムアナライザー
    .h1 = Windows を離れた人間が作った Windows の音楽プレイヤー
    .lede = Windows は foobar2000 の本拠地で、そこでの出来はとてもいい。このページはそれを正直に認めた上で、それでも rox を試す理由を具体的に書きます。
    .aside = ここで組んだものは 1 つのファイルで、隣の Linux や Mac のマシンでもそのまま開きます。週末をかけた設定が 1 つの OS に取り残された経験があるなら、そこが午後をかける価値のある部分です。
    .siblings = 同じプレイヤーが [Linux](/linux) と [macOS](/macos) にも。

windows-awkward = まず気まずい話から
windows-awkward-1 = Windows を使っていて、foobar2000 が好みどおりに設定してあり、何年も安定しているなら、rox はアップグレードではありません。foobar2000 には 20 年分のコンポーネントがあり、フットプリントは小さく、もう驚かされることもありません。こういうページでそれを取り繕うのは、読む人の午後を潰す一番手っ取り早い方法です。
windows-awkward-2 = それでも見る理由は、狭いけれど本物です。同時に使っている Linux や Mac のマシンでも、同じプレイヤーと同じレイアウトが欲しい。ソースが読めて、ライセンスがクローズドなフリーウェアではなく AGPL であってほしい。あるいは、見た目全部を誰かに送れる 1 つのファイルにしたい。自分のマシンでしか組み上がらないコンポーネントと設定とスクリプトのフォルダーではなく。

windows-install = インストール
windows-install-1 = セットアップを実行すれば rox はスタートメニューに入り、新しいバージョンはその場で上書き更新されます。あるいはポータブル版を好きな場所に展開して `rox.exe` を実行すれば、アンインストール項目すら残りません。どちらでもサービスはなく、閉じれば裏で動くものも残りません。
windows-install-2 = ポータブルモードはライブラリ、設定、キャッシュを実行ファイルの隣の `rox-data` フォルダーに置くので、全体が USB メモリに収まります。1 回だけなら `--portable`、恒久的にするなら実行ファイルの隣に `portable` という名前の空ファイルを置いてください。
windows-install-3 = セットアップはコード署名済みで、セットアップ版にもポータブル版にも入っている `rox.exe` と `rox-mcp.exe` も署名してあります。

windows-wasapi = WASAPI の排他出力
windows-wasapi-1 = 排他モードは WASAPI exclusive でエンドポイントを取り、ファイル自身のレートとビット深度を、何も挟まずにコンバーターの手前へ置きます。rox はデバイスが実際に受けた値を返すので、ハードウェアが 192 kHz を黙って断っていたら、フォーラムの言い争いではなく表示で分かります。
windows-wasapi-2 = エンドポイントを掴んでいるあいだ、そのデバイスからはマシンの他の何も鳴りません。それが排他の意味であり、既定になっていない理由です。

windows-integration = Windows 連携の残り
windows-integration-1 = メディアキーと再生中のオーバーレイは SMTC を通ります。組み込みアプリと同じ仕組みなので、音量キーのパネルに曲が出て、再生ボタンも効きます。
windows-integration-2 = トレイアイコンとトレイに残す動作があるので、最後のウィンドウを閉じても音楽は止まらず、アイコンから戻れます。ワークスペースでウィンドウ枠を外すこともできますし、枠は残してリサイズ用の縁だけ落とせば、影とスナップレイアウトと Win+方向キーはそのままで、縁のドラッグだけを手放せます。

windows-renderers = Spout にならったレンダラー
windows-renderers-1 = Windows の VJ ソフトは Spout を使って、ライブのフレームをあるプログラムから別のプログラムへ渡します。rox のレンダラーはその考え方を取り入れたもので、一方のプログラムが描き、rox が表示します。レンダラーは音楽のシグナルを受けて「レンダラー」パネル、[キャンバス](/music-visualizer)上のターゲット、ウィンドウの背景を描くので、3D シーンのように rox のシェーダーでは作れない絵を、そのために作られたプログラムから持ってこられます。フレームは rox 独自の経路、つまり rox がレンダラーに貸す共有メモリのブロックを通り、rox は描き込み先として Direct3D 11 のテクスチャも貸せます。レンダラーは専用の AppContainer の中で動き、オンにするカードにはそれが求めるものが並びます。rox 自身も Spout を扱えます。歌詞、カバー、スペクトラムのようなパネルを、背景が透明な Spout の送信元として外に出して OBS や Resolume で受け取れます。「レンダラー」パネル、キャンバス上のターゲット、背景には、同じコンピューター上のどの Spout の送信元でも表示できます。[レンダラーの仕組み](/plugins#renderers)。

windows-limit-arch = x86_64 のみ。ARM64 の Windows ビルドはありません。
windows-limit-arm = ARM64 ビルドは ARM の実機ではまだ試していません。
windows-limit-plugins = [プラグイン](/plugins) が加えられるのは音楽のソース、歌詞、タグ検索、アーティスト情報、メニューのアクションで、レンダラーはパネル、キャンバス、ウィンドウの背後に絵を描きます。どちらも音声の処理や新しい種類のパネルの追加はできないので、そのどちらかをする foobar2000 コンポーネントに相当するものはありません。どちらも専用の AppContainer というサンドボックスの中で動きますが、レジストリや FAT、exFAT のドライブ上のものを読むことは防げず、カードはその両方を名指しします。rox のデータフォルダーが FAT、exFAT、ネットワークのドライブにあるときは何も隔離できず、プラグインやレンダラーがあなたの権限で動くことをカードが伝えます。

## macOS

macos = rox - macOS 向けのネイティブ音楽プレイヤー
    .description = 大きなローカルライブラリのためのネイティブ macOS 音楽プレイヤー。Apple Silicon、署名と公証済み、システムのメニューバーにメニュー、CoreAudio の排他出力、そして深いタグ編集。
    .image-alt = rox のロゴと、その下に英語で「A native music player for macOS.」の一文。その下に Evergreen ワークスペースの rox プレイヤー。アルバムカバーが並ぶホーム画面と、右側に再生中の曲のアート
    .h1 = macOS 向けのネイティブ音楽プレイヤー
    .lede = foobar2000 には今や本物の Mac ビルドがあります。Mac に無いのは、Windows であれを設定させていた理由のほうです。
    .aside = macOS が置く場所にあるメニュー、好きに並べられる 50 種類ほどのパネル、そしてようこそウィンドウからクリック 1 つで着られる完成した見た目が { workspace-count } 個。プレイヤーを設定する時間そのものが好きなら、ここにあるのはそれです。
    .siblings = 同じプレイヤーが [Linux](/linux) と [Windows](/windows) にも。

macos-gap = Mac に限った空白
macos-gap-1 = foobar2000 v2 には公式の macOS 版があり、このページはそれを無かったことにはしません。問題は、Windows のインストールに週末をかける価値を与えていたコンポーネントとスキンの生態系が、Windows 側にあることです。Mac では、それを選ぶ理由になっていた生態系抜きのプレイヤーが手に入ります。
macos-gap-2 = rox は組み立てとテーマを取り戻します。好きに並べる 50 種類ほどのパネル、それぞれ独自の設定を持つ複製、本物のウィンドウへの切り離し、そして見た目全部を収めた共有できる 1 つのファイル。同梱の { workspace-count } 個のワークスペースの 1 つは CaTRoX の再現で、何を狙っているかの正直な表明になっています。

macos-install = インストール
macos-install-1 = DMG を開いて rox をアプリケーションフォルダーにドラッグするだけ。リリースは Apple Developer ID でコード署名し公証してあるので、右クリックで開く儀式やセキュリティ設定への遠征なしに Gatekeeper が通します。

macos-native = Mac のアプリケーションらしく振る舞う
macos-native-1 = メニューは、ウィンドウの中に描いたバーではなく、macOS が期待するシステムのメニューバーにあります。緑のボタンはネイティブのフルスクリーンで、Option を押しながらならズームになります。
macos-native-2 = 最後のウィンドウを閉じても rox は終了せず Dock に残ります。プラットフォームの作法であり、トレイに残す動作の macOS 側の姿です。

macos-coreaudio = CoreAudio の排他出力
macos-coreaudio-1 = 排他モードは CoreAudio 経由でファイル自身のレートでデバイスを駆動し、頼んだ値ではなくハードウェアが受けた値を返します。手間をかける価値のある DAC を持っている場合に効いてきます。既定でオフなのは、システムからデバイスを取り上げるのは意図して決めることだからです。

macos-renderers = Syphon にならったレンダラー
macos-renderers-1 = Syphon は Mac の VJ ソフトに、ライブのフレームをあるプログラムから別のプログラムへ渡す手段をもたらしました。レンダラーはその役割分担を rox に持ち込みます。レンダラーは別のプログラムで、音楽のシグナルを入力に「レンダラー」パネル、[キャンバス](/music-visualizer)上のターゲット、すべてのパネルの背後の背景を描きます。そのフレームは rox が貸す共有メモリという rox 独自の経路で rox に届きます。レンダラーは Seatbelt プロファイルの下で動き、あなたのファイル、クリップボード、ほかのアプリには届かず、カードにはそれが求めるものが並びます。rox 自身も Syphon を扱えます。歌詞、カバー、スペクトラムのようなパネルを、背景が透明な Syphon のサーバーとして外に出して OBS や Resolume で受け取れます。「レンダラー」パネル、キャンバス上のターゲット、背景には、同じ Mac 上のどの Syphon のサーバーでも表示できます。[レンダラーの仕組み](/plugins#renderers)。

macos-limit-silicon = Apple Silicon のみ。Intel ビルドはないので、Intel Mac ではソースからビルドが要ります。
macos-limit-xcode = ソースからのビルドには nix の有無にかかわらず Xcode が要ります。gpui はビルド時に Metal シェーダーをコンパイルし、nix は Apple の Metal ツールチェーンを配れないからです。
macos-limit-plugins = [プラグイン](/plugins) が加えられるのは音楽のソース、歌詞、タグ検索、アーティスト情報、メニューのアクションで、レンダラーはパネル、キャンバス、ウィンドウの背後に絵を描きます。どちらも音声の処理や新しい種類のパネルの追加はできないので、そのどちらかをする foobar2000 コンポーネントに相当するものはありません。どちらも Seatbelt プロファイルというサンドボックスの中で動き、Linux と同じくカードに並ぶものだけに限られます。

## ローカルライブラリに一番いい音楽プレイヤー

best-breadcrumb = 一番いい音楽プレイヤー
best-title = { $year } 年、ローカルライブラリに一番いい音楽プレイヤー
    .description = ストリーミングアプリとライブラリ型プレイヤーは、別のものさしで測られます。コレクションが本物の大きさになったときにデスクトップ音楽プレイヤーを本当に分ける 5 つの基準を、6 万曲で測りました。

best-lede = 一番いい音楽アプリの話ではありません。それはストリーミングクライアントで、カタログと価格で測られます。ここで扱うのはもっと小さな問い。音楽が既に自分のディスクにあって、しかも大量にあるとき、どのデスクトッププレイヤーが持ちこたえるか。

disclosure = 開示
best-disclosure = rox はこの比較に出ているプレイヤーの 1 つで、ここはその公式サイトです。基準を先に、数字を後に読んでください。5 つの基準は、最終的に何をダウンロードするかに関係なく成り立ちます。

best-criteria = 本当に差が付く 5 つのこと

best-criterion-size = ライブラリの大きさに耐えること
    .body = たいていのプレイヤーは数百枚のアルバムで見せられます。面白い壊れ方が始まるのは数万曲からで、スキャンに一晩かかり、スクロールが引っかかり、メモリが上がり続けて何かが折れます。これはスクリーンショットからは判断できない唯一の基準であり、1 年後もそれを使っているかを決める基準です。

best-criterion-read = タグをきちんと読むこと
    .body = ヘッダーの流し読みで手に入るのは、曲名と間違った長さです。深く読むというのは、完全なタグ、正確な長さ、そしてファイルごとのコーデック、サンプルレート、ビット深度まで読むということ。壊れたタグのファイルを黙って捨てずにライブラリに取り込むことでもあります。300 ファイルを静かに失うライブラリは、失ったと認めるライブラリより悪いので。

best-criterion-write = タグを書き戻せること
    .body = 手入れされたコレクションは、編集されるコレクションです。一括編集、クラッシュしてもファイルが途中で切れないアトミックな書き込み、そして持ち出せないデータベースではなくファイル自体に入るレーティング。

best-criterion-layout = レイアウトが自分のものであること
    .body = ここでの好みは本当に人それぞれで、それこそが良い既定よりも組み立てを推す理由です。自分で並べ、それぞれの設定ごと複製し、本物のウィンドウに切り離せるパネルは、誰かが選んだ単一のレイアウトに勝ります。

best-criterion-yours = 自分のものとして持ち続けられること
    .body = ローカルライブラリは、サービスがアルバムを消したり規約を変えたりしたときに人が戻る場所です。それにアカウントやテレメトリやサブスクリプションで答えるプレイヤーは、自分が鳴らしているものの意味を取り違えています。

best-measured = 1 つ目を測るとどう見えるか
    .body = Linux と Windows で計 11 本のプレイヤー、2 つのライブラリ、マシン 1 台、手順 1 つ。起動とアイドル時のコストは、毎日必ず体で感じる部分です。

best-shortlist = 正直な候補
    .p1 = Windows で既に [foobar2000](/foobar2000-alternative) を使っているなら、答えはもう 20 年前から手元にあります。このページのどれも、自分のプラットフォームで動いている foobar2000 の設定には勝てません。
    .p2 = 大きなプラグインの生態系と Linux での長い実績が欲しいなら、Quod Libet と Strawberry はどちらも本物の答えです。ただしどちらも、このサイズのライブラリを読み込むのは、読み込んだあとの使い心地ほど速くありません。タグ編集の基準こそが本題なら、[Mp3tag の代替](/mp3tag-alternative) として別に書いてありますし、基準 1 のラウドネス側は [ReplayGain](/replaygain) で扱っています。
    .p3 = Linux や macOS で foobar2000 の形をネイティブに欲しいなら、rox が答えです。自分で組むパネル、深いタグ編集、共有できる 1 ファイルのテーマ、そしてこのサイズのライブラリでも 1 秒未満でウィンドウを出すプレイヤー。新しく、[プラグイン](/plugins) はソース、歌詞、タグ検索、アーティスト情報止まりで、見た目にはレンダラーがあり、DSP には何もありません。どちらも本物の代償です。
    .aside = 上の 5 つは天井ではなく床です。レーティングは持ち出せないデータベースではなく FMPS と POPM でファイル自体に入りますし、複数値のジャンルはタグの書き換えではなくライブラリ側の見解としてまとめられます。ライブラリにそういうものを求めてきたのなら、これが自分のディスクに向けるべき 1 本です。

best-closer = 自分のコレクションで測ってみる
    .body = 意味のあるベンチマークは自分のディスクの上にあります。自由に使えるオープンソース、アカウント不要、インストールしたくなければフォルダーから動きます。

## MusicBee

musicbee-breadcrumb = MusicBee の代替
musicbee-title = { $year } 年、Linux と macOS で使える MusicBee の代替
    .description = MusicBee は Windows 専用です。rox は Linux、macOS、Windows で動く、大きなローカルライブラリのためのネイティブプレイヤーで、深いタグ編集と自分で組むレイアウトを備えます。MusicBee のほうが優れている点も書いています。
    .image-alt = rox のロゴと、その下に英語で「A MusicBee alternative that isn't Windows-only.」の一文。その下に Metro ワークスペースの rox プレイヤー。アルバムカバーのグリッドと、右側に再生中のアルバムのアート

musicbee-h1 = Windows 専用ではない MusicBee の代替
    .lede = Linux や Mac から見た MusicBee の問題は、優秀なのにそこに無いことです。このページは、何が実際に移せて何が移せないかの話です。

musicbee-good = MusicBee が得意なこと
    .p1 = 幅広さ。大きなライブラリをきちんと扱い、自動プレイリストとキューの自動化をこなし、ポータブル機器と同期し、ポッドキャストとインターネットラジオを扱い、形式を変換し、好みの見た目にスキンを当てられます。無料で、作りが丁寧で、多くの人にとっては最後にインストールした音楽プレイヤーです。
    .p2 = そして Windows でしか動きません。Wine で動く版は手に入りますが、いつもの但し書き付きです。更新がそう決めるまでは動きます。

musicbee-gaps = rox にできないこと
    .body = これを先に書きます。多くの人にとってはここで話が決まる部分で、埋もれさせると時間の無駄になるので。
    .close = どれも実際に欠けている 4 つで、正直そうに見せるための水増しはありません。このうち 2 つが自分の使い方に入っているなら、ここで止めてください。

musicbee-gap-sync = **機器同期なし。**プレイヤー経由でスマートフォンや DAP に音楽を移しているなら、rox には答えが一切ありません。
musicbee-gap-radio = **ポッドキャストはなし。**ラジオ局は鳴らせて、流れたまま保存もできますが、ポッドキャストのフィードは購読しません。
musicbee-gap-plugins = **プラグインはプレイヤーを変えません。** [プラグイン](/plugins) が加えるのは、閲覧して再生するソース、またはライブラリ全体に対する歌詞、タグ検索、アーティスト情報で、レンダラーは絵を描きます。プレイヤーそのものの動きを変えていたアドオンは、rox に既にある必要があります。
musicbee-gap-ffmpeg = **変換には ffmpeg が要る。**rox は形式を変換しますが、自前のエンコーダーを抱えるのではなく自分で入れた ffmpeg を叩きます。機器へ送る途中で再エンコードすることもありません。再エンコードする先の同期が無いので。

musicbee-transfers = 移せるもの、そして良くなるもの
    .p1 = ライブラリは、MusicBee ユーザーが持ちがちなサイズでも持ちこたえます。並列スキャナーはヘッダーを流し読みせず、完全なタグ、正確な長さ、ファイルごとのコーデック、サンプルレート、ビット深度を読み、タグが読めないファイルは黙って消えずファイル名で登録されます。タグ編集は一括編集とファイルごとのグリッドを備えた本物のエディターで、[コピーして検証する書き込み経路](/mp3tag-alternative) が、元のファイルをその場で書き換えません。
    .p2 = より大きな差は画面のほうです。MusicBee が渡すのは良いレイアウトといくらかのスキン。rox が渡すのは、自分で並べ、それぞれの設定ごと複製し、本物の OS ウィンドウに切り離せる 50 種類ほどのパネルです。見た目全部はレイアウト、パレット、外観を収めた 1 つのファイルなので、落ち着いた配置は誰かに渡せますし、別のマシンに移せます。1 つのインストールに縛られません。
    .p3 = 自動プレイリストも移せます。rox のスマートプレイリストは検索ボックスと同じ構文で書いた保存済みのクエリで、任意の並べ替えと上限を付けられ、古いスナップショットを抱えずパネルが更新されるたびに走り直します。エディターではクエリをテキストでもルールの行でも書け、拾うものをその場でプレビューするので、名前を付けて保存する前に間違ったルールを書いたと分かります。
    .p4 = キューの自動化もあります。rox はキューが尽きたら、閲覧していた順、いつまでも手が伸びない曲、または今鳴っている曲の響きから補充します。最後のものは自分のマシンで自分のファイルを解析した結果なので、インターネットが知らないライブラリでも効きます。

musicbee-size = 大きさの問題
    .body = MusicBee は Windows の表に入っています。ここのほかのプレイヤーと同じマシン、同じ 2 つのライブラリで計測しました。1 万曲と 6 万曲を切り替えると、ライブラリの大きさがそれぞれでどれだけ響くかがわかります。

musicbee-split = 正直な線引き
    .p1 = Windows に残ったまま、スマートフォンを同期しポッドキャストを流し込む MusicBee の設定を使っているなら、ここにあるものはそれを置き換えません。乗り換えれば rox に版が無い機能を 2 つ失います。
    .p2 = Linux や Mac へ移るなら、あるいは既にそこにいて MusicBee が残した空白を見ているなら、まさにそれがこれの存在理由です。引き換えは具体的で、同期とポッドキャストを手放し、より深いタグ編集と自分で組むレイアウト、そして 6 万曲でも軽いままのライブラリを持つネイティブプレイヤーを得ます。
    .aside = パネルを独立した OS ウィンドウに切り離すことも、レイアウト全体を 1 つのファイルとして誰かに渡すことも、機能比較の行にはなりません。向かい側に比べるものが無いからです。それを求めてきたのなら、rox はそこにあります。

musicbee-closer = 自分のライブラリで試す
    .body = AGPL のもとで自由に使えるオープンソース、アカウント不要、インストールしたくなければフォルダーから動きます。実際に離れようとしているのがその設定なら、[foobar2000 との比較](/foobar2000-alternative) もあります。

## CaTRoX

catrox-title = CaTRoX を、ネイティブプレイヤーとして作り直す
    .description = foobar2000 の CaTRoX テーマ、その作者、そしてあの見た目を Windows も Wine も下に敷かずに Linux と macOS でネイティブに動かすのに何が要ったか。
    .image-alt = rox のロゴと、その下に英語で「CaTRoX, without Windows underneath it.」の一文。その下に CaTRoX ワークスペースの rox プレイヤー。ディスク型のアルバムカバーの横に、アルバムごとにまとめた曲リスト

catrox-h1 = Windows を下に敷かない CaTRoX
    .lede = rox には CaTRoX ワークスペースが同梱されています。これはその理由と、その仕事の上に立たせてもらっている人たちについてのページです。

catrox-credit = 敬意はあるべきところへ
    .body = CaTRoX は foobar2000 のテーマです。元のデザインと配色は eXtremeHunter1972 のもので、多くの人が実際に使ってきた版は TheQwertiest が作り直して保守している [CaTRoX_QWR](https://theqwertiest.github.io/CaTRoX_QWR/) です。rox はどちらとも関係がなく、ここに彼らのコードは一切ありません。下のワークスペースは、彼らが作った見た目の再現です。

catrox-was = CaTRoX とは何だったか
    .p1 = foobar2000 向けの、詰まっていて暗く、情報を第一に置いたレイアウト。カバーアートを CD として描き、片側にメタデータの項目リスト、アルバムごとにまとめた曲とレーティングの点、そしてメニューバーはメニューバーがあるべき場所に。foobar2000 は格好よくできると言うときに人が指しているものであり、そもそも誰かが foobar2000 の設定に付き合った理由の大半でもあります。
    .p2 = 音楽プレイヤーが普通に言う意味でのスキンだったことは一度もありません。CaTRoX はコンポーネント、パネルスクリプト、設定を積み上げて組み上げたものです。それが強力さの理由であり、同時に移しにくく、共有しにくく、壊れやすい理由でもあります。

catrox-nekorox = NekoRoX が入ってきたところ
    .p1 = rox の作者は何年もそのフォークを使っていました。[NekoRoX](/nekorox) は CaTRoX に独自のパネル、プラグイン、使い勝手のモジュールを山ほど載せたものです。ツリーとフィルターのナビゲーション、ミニとマイクロのプレイヤーモード、同期歌詞のパネル、カバーフロー、Discord プレゼンス、Last.fm ツール。今は README の先頭に、もう保守していないという注意書きとここへのリンクが載っています。
    .p2 = その注意書きの理由が、このページの正直な中身です。Linux に完全に移るということは、その組み上げ全体を Wine で走らせるということでした。回避策の積み重ねで持っていて、ところによってはパネルの中で Internet Explorer を描画するスタックは、翻訳層を歓迎しません。動きはしました。同時に、10 年分の設定を抱えたまま、更新 1 回で永久に止まりそうな感じもしていました。

catrox-recreation = 再現
    .body = rox の CaTRoX ワークスペースは、あのレイアウトをネイティブのパネルで作り直したものです。円形のカバー描画、メタデータの項目リスト、レーティングの点が付いたアルバムごとの曲リスト、メニューバー。何かの移植ではなく、見た目の再現です。CaTRoX のコードは rox に一切入っていませんし、入りようもありません。rox は [gpui](@gpui) の上の Rust で、CaTRoX は foobar2000 の中で走るパネルスクリプトなので。foobar2000 とのより広い議論は、向こうがまだ先を行っている行も含めて [専用のページ](/foobar2000-alternative) にあります。
    .after = 変わったのは、それを手にするのに何が要るかです。rox では見た目全部がレイアウト、パレット、外観をまとめた 1 つのファイルなので、CaTRoX ワークスペースはようこそウィンドウでクリック 1 つ、そこから作ったものは誰かに渡せる 1 つのファイルです。コンポーネントの一覧も、インストール順も、組んだマシンでしか組み上がらない設定もありません。

catrox-shot-alt = rox の CaTRoX ワークスペース。カバーアートを円形の CD として描き、左にタイトル、アーティスト、アルバム、コーデック、ビットレートのメタデータ項目リスト、右にアルバムごとにまとめた曲とレーティングの点。

catrox-limits = 戻ってこないもの
    .aside = 代わりに手に入るのは、Wine を近づけずに Linux と macOS で開き、OS の更新を生き延び、1 つのファイルとして旅するレイアウトです。オリジナルを 10 年保守したあとでは、その引き換えこそが rox が存在する理由のすべてです。

catrox-limit-panels = CaTRoX のパネルすべてに相当するものがあるわけではありません。rox には独自の 50 種類ほどのパネルがあり、同じ 50 種類ではありません。
catrox-limit-youtube = YouTube の再生はありません。CaTRoX も NekoRoX もコンポーネントで持っていましたが、rox はディスクにあるものを鳴らします。
catrox-limit-plugins = プラグインはソース、歌詞、タグ検索、アーティスト情報を加え、レンダラーは絵を描きますが、どちらも音声の処理や新しい種類のパネルの追加はできません。そういう foobar2000 のコンポーネントで解決していたことは、rox に既にあるか、まったく無いかのどちらかです。
catrox-limit-fidelity = 外から見て作った再現です。細部は違いますし、ピクセル単位の一致は最初から目標ではありません。

# $others は同梱ワークスペースの数から、この 1 つを引いた数。以前は「5 つ」と
# リテラルで書いてあり、ワークスペースが 2 つ増えた時点で嘘になった。
catrox-closer = 試してみる
    .body = CaTRoX ワークスペースは同梱で、ようこそウィンドウからクリック 1 つ。他にも { $others } 個あり、[Foobar 風のレイアウトと WinAmp 風のもの](/#looks) も入っています。

## Cue シート

cue-breadcrumb = Cue シート
cue-title = FLAC と CUE のリップを、1 曲ずつ鳴らす
    .description = ディスク丸ごとのイメージと cue シートを、本物のトラックとして取り込みます。各区間はシーク、並べ替え、スクロブルができ、ギャップレスで次へ続き、プレイリストは 3 つの行が 1 つのファイルを共有していることを知りません。

cue-h1 = Cue シートと、アルバムらしく振る舞うリップ
    .lede = 分割が当たり前になる前に CD をリップしていたなら、ライブラリの一部はディスクごとに FLAC 1 つとテキストファイル 1 つの組になっているはずです。多くのプレイヤーはシートを無視するか、そこに書かれたものを二級市民として扱います。rox がそれをどう扱うかを書きます。

cue-what = CUE リップとは実際に何か
    .p1 = ディスク 1 枚分を収めた音声ファイル 1 つと、各トラックの開始位置を並べた `.cue` シート。曲間の隙間もディスクの一部であり、分割するとそれが失われるので、CD を正確に保存する方法はこちらです。同時に、音楽ライブラリが土台にしている前提、つまり 1 ファイル = 1 トラックという前提を壊す形式でもあります。
    .p2 = プレイヤーの答えは 3 通りです。シートを無視して 70 分の 1 曲を出す。シートのトラックは出すが本体のライブラリとは別扱いにして、検索、並べ替え、プレイリストの挙動を変える。あるいは、その断絶を本物として受け止め、一度で吸収する。

cue-rows = 断片ではなく、本物の行
    .p1 = rox はシートの各区間を、ファイルとトラック番号で識別されるライブラリの普通の行として取り込みます。下流のすべてがそれをトラックとして読むのは、下流にとって実際にトラックだからです。プレイリストは記録し、再生履歴が結び付き、検索が見つけ、並べ替えの列が並べ、そのどれも 11 行が同じ FLAC を指していることを知りません。
    .p2 = 多くの実装が選ぶ代替案は `album.flac#3` のような合成パスで、データベースはきれいに保てますが、あとでそのパスを開くすべてのコードに問題を押し付けます。そこで切り落とし忘れると、何もないところからタグのバイト列を読む静かなバグになります。cue シートを持たないライブラリはこの一切に何も払いません。区間は別テーブルに置かれ、ホットパスでは誰も読まないので。

cue-playing = 区間をファイルのように鳴らす
    .p1 = エンジンは区間を、そのトラックにとっての世界のすべてとして扱います。開始位置への正確なシーク、両端のサンプル単位の切り詰め、そして本物のファイル終端と同じ経路を通る終端。ギャップレス、クロスフェード、この曲で停止、リピートは、区間の存在を知らないまま全部動きます。
    .p2 = 頭の切り詰めが効いてくる細部です。正確なシークは正確なサンプルではなくパケット境界に着地するので、着地点と区間の開始のあいだのフレームを捨てなければ、どのトラックも 1 つ前の尻尾から始まります。それが、誰も仕上げなかった cue 実装の音です。
    .p3 = 1 つのリップの連続したトラックは同じアルバムグループを共有します。それが、ディスク自身のギャップレスなつなぎ目をクロスフェードが跨がないようにしています。リップは、切り出された元の盤のように鳴ります。

cue-scanning = スキャンと、気が変わったとき
    .p1 = シートは自分のイメージを主張します。cue がファイルを挙げているあいだ、そのファイルは自分の行を持たないので、11 曲に加えて 70 分の重複が並ぶことはありません。新しさは 2 つのうち後に更新されたほうを見るので、シートでも音声でも編集すれば次のスキャンでリップが切り直されます。シートを消せば、イメージはただの 1 行に戻ります。
    .p2 = メタデータはシートを優先し、無ければイメージ自身のタグに戻ります。UTF-8 の規律が当たり前になる前に書かれたシートには cp1252 のフォールバックが効きます。古いリップこそ、この機能が想定している対象なので。

cue-ratings = ディスク全体に判を押さないレーティング
    .p1 = rox は普段レーティングをファイル自体に書きます。ファイルがトラックであるうちは、それが正しい判断です。CUE リップではそうではありません。イメージは 11 曲で共有しているので、トラックごとの書き込みは全曲に同じ星を押してしまいます。
    .p2 = 書き込み側はこれらの行についてファイル側を拒み、データベースが値を持ちます。タグの編集はシートそのものに書き込まれます。タイトル、アーティスト、作曲者はそのトラックの行に、アルバムの項目はシート全体に入ります。リップでもトラックごとのレーティングが手に入り、イメージはバイト単位で同じまま出てきます。

cue-outstanding = 今のところ対象外
    .body = 波形のピークと音響解析のパスは、区間ではなくイメージ全体を読みます。歌詞はファイル単位なので、リップは 1 つの歌詞を共有します。区間ごとの ReplayGain 測定と埋め込みの FLAC CUESHEET ブロックは、どちらも未対応です。どれも区間の識別のしかたの上に積むもので、そのしかた自体は変わりません。

cue-later = あとになって初めて気づく部分
    .aside = ここでの物差しは、リップが鳴るかどうかではありません。1 か月後に、イメージから来たという理由でライブラリの何かがまだ違う振る舞いをするかどうかです。

cue-later-m3u = m3u のエクスポートは区間を `path#N` として書き、インポートは完全一致のパスを優先するので、他のソフトを往復してもイメージに潰れません。
cue-later-scrobble = スクロブルと再生中表示はこの組で重複を排除するので、ディスクの 11 曲は 1 曲のとても長いものではなく 11 曲としてスクロブルされます。
cue-later-listens = 再生履歴は再スキャンのあとも区間ごとに結び直されるので、すべての区間が同じタグを持っていても、ディスクはトラックごとの再生履歴を保ちます。
cue-later-replaygain = 引き継がれるのは ReplayGain のアルバム側の値だけです。ディスク丸ごとのイメージに対して書かれたトラック値はディスクを表しているので、信用せず無視します。

cue-closer = 分けずに置いてきた棚に向ける
    .body = スキャナーは最初のパスで、他のすべてと一緒にシートを拾います。[ライブラリの規模で何が壊れるか](/best-music-player) も参考に。

## foobar2000

fb-breadcrumb = foobar2000 の代替
fb-title = { $year } 年、Linux、macOS、Windows 向けの foobar2000 代替
    .description = foobar2000 はパネルレイアウト、深いタグ編集、テーマのコミュニティを正しくやり、そのほとんどを Windows に置き去りにしました。rox はその 3 つを Linux と macOS へ運ぶ、ネイティブでオープンソースのプレイヤーです。
    .image-alt = rox のロゴと、その下に英語で「A foobar2000 alternative that runs everywhere.」の一文。その下に Foobar ワークスペースの rox プレイヤー。アーティストとアルバムの列の横に、アルバムごとにまとめた曲リスト

fb-h1 = どこでも動く foobar2000 の代替
    .lede = foobar2000 は、他がまず同時にはやらない 3 つを正しくやり、そのうち 2 つを Windows に置き去りにしました。rox は 3 つとも運び切ろうという試みです。

fb-right = foobar2000 が正しかったこと
    .p1 = 開発者が出したものを受け取るのではなく、パネルから自分で組み上げる UI。その上に立つテーマのコミュニティ。CaTRoX や [NekoRoX](/nekorox)、Georgia がそもそも存在するのはそれがあってのことです。そして、数万ファイルの深さになっても倒れないタグとライブラリの管理。
    .p2 = どれか 1 つをやるプレイヤーはたくさんあります。2 つやるものはごくわずか。3 つ全部をやるスタックは 20 年間ほぼ Windows 専用で、それを動かそうとするたびに、どれか 1 つを諦めることになってきました。

fb-leaves = 行き詰まるところ
    .p1 = Linux には公式の foobar2000 ビルドが無いので、正直な選択肢は Wine か別の何かです。Wine は動かなくなるまでは動きます。CaTRoX のようなスキンは回避策の積み重ねに寄りかかり、ところによってはパネルの中で Internet Explorer が描画していて、それを翻訳層に通すと、どれだけ運で持っているかがそのまま出てきます。毎回、OS の更新 1 回で壊れる距離にあります。
    .p2 = macOS は以前よりましです。foobar2000 v2 にはレイアウトを変えられる本物の Mac ビルドがあり、対応するコンポーネントも出てきました。ただ、Windows 版に週末をかける価値を与えていたコンポーネントとスキンの生態系は、大半がいまも Windows 専用です。
    .p3 = そして Windows 上では、何も間違っていません。これははっきり書く価値があります。Windows を使っていて foobar2000 の設定が動いているなら、rox は緊急事態ではありません。

fb-does = rox がそれにどう答えるか
    .p1 = 3 つのプラットフォームすべてでネイティブ、それぞれバイナリ 1 つ、[gpui](@gpui) の上の Rust で書かれています。自分で並べ、独立した設定ごと複製し、本物の OS ウィンドウに切り離せる 50 種類ほどのパネル。ライブラリスキャナーはヘッダーを流し読みせず、完全なタグ、正確な長さ、ファイルごとのコーデック、サンプルレート、ビット深度を読み、6 万曲でも持ちこたえます。
    .p2 = 一番変わったのはテーマの答えです。ワークスペースはレイアウト、パレット、外観をまとめて収めた 1 つのファイル。編集して、壊して、誰かに渡せば、相手はあなたと同じものを手にします。同梱の { workspace-count } 個のうち 1 つは [CaTRoX の再現](/catrox) で、意図の正直な表明になっています。

fb-shot-alt = rox の CaTRoX ワークスペース。foobar2000 のスキンをネイティブに再現したもので、カバーを円形の CD として描き、左にメタデータの項目リスト、アルバムごとにまとめた曲とレーティングの点。

fb-table = 並べて比べる
    .caption = プラットフォーム対応、テーマ、ライセンス、成熟度で比べた foobar2000 と rox
    .area = 項目
    .method = 3 行は foobar2000 のものです。しかもそれは、埋めるのに何年もかかる 3 行です。片方の列が全部勝つ比較表は、比較ではなく広告です。

fb-row-linux = Linux でネイティブ
    .fb = 公式ビルドなし。Wine のみ。
    .rox = 完全対応、x86_64。

fb-row-macos = macOS でネイティブ
    .fb = v2 から公式ビルドあり。
    .rox = 完全対応、Apple Silicon。

fb-row-windows = Windows でネイティブ
    .fb = 本拠地。20 年以上。
    .rox = 完全対応、x86_64。

fb-row-panels = 自分で組むパネル
    .fb = あり。標準の UI にレイアウト編集があり、Columns UI は独自のパネルを加えます。
    .rox = 50 種類ほど、組み込み、追加インストール不要。

fb-row-sharing = 見た目の共有
    .fb = スキンはコンポーネントと設定とスクリプト。手間で有名。
    .rox = レイアウト、パレット、外観を収めた 1 つのファイル。

fb-row-source = ソースの公開
    .fb = クローズドソースのフリーウェア。
    .rox = 全部 AGPL-3.0。

fb-row-components = コンポーネントの生態系
    .fb = 前の人の続きから。思い付くものは何でも。
    .rox = ソース、歌詞、タグ検索、アーティスト情報向けのプラグインと、見た目のためのレンダラー。DSP も UI もなし。

fb-row-maturity = 成熟度
    .fb = 2002 年から。驚かせてこない。
    .rox = 2026 年から。たまに驚かせる。

fb-row-footprint = フットプリント
    .fb = 小ささで有名。
    .rox = 56 MB のダウンロードに 166 MB のバイナリ 1 つ、Linux で 6 万曲を読み込んで常駐 164 MB。

fb-not = 乗り換えないほうがいい人
    .p1 = Windows を使っていて、コンポーネントが設定済みで、その環境が 10 年安定しているなら、混乱に見合うものはここにありません。DSP や独自の UI パネルのために foobar2000 コンポーネントに依存しているなら、rox はその代わりにはなれません。プラグインが加えるのはソース、歌詞、タグ検索、アーティスト情報まで、レンダラーは絵を描くまでだからです。もう失敗をすべて済ませたソフトウェアが欲しいなら、rox は 20 年ばかり若すぎます。
    .p2 = Linux に移って環境を置いてきたなら、あるいは Mac で、頼りにしていたコンポーネントの大半がないまま使っているなら、そこがこれの作られた隙間です。
    .p3 = 遅れて来たことのもう一方の側面も書いておきます。rox には 2002 年の決定と互換を保たなければならないものが何もありません。だから見た目全部がコンポーネントのグラフではなく共有できる 1 ファイルになり、1 つのコードベースが 3 つのプラットフォームを覆い、40 種類ほどのパネルが 1 つずつダウンロードして組み上げるものではなく最初から同梱されています。トラック識別をファイルパスに縛らなかったのも同じ理由で、それが後々ローカルライブラリを他の何かと統合できるようにする部分です。あの 166 MB の大半も同じ話です。
    .aside = 本物の OS ウィンドウに切り離せるパネルや、再生中のカバーから色を取り直すパレットは、上の表に載りませんでした。向かい側の列に入れるものが無かったからです。そういう違いを求めているなら、rox はそこにあります。

fb-closer = 自分のライブラリで試す
    .body = 無料、AGPL のオープンソース、アカウント不要、インストールしたくなければフォルダーから動きます。他のプレイヤーが壊れるコレクションに向けてみてください。
    .fine = あるいは先に [ソース](@repo) を読んでください。タグの書き込み権限を求めるプレイヤーを評価するには、それが妥当なやり方です。まだ迷っていますか? [ライブラリ型プレイヤーを分ける基準](/best-music-player) はベンチマーク込みで別に書いてあります。

## Mp3tag

mp3tag-breadcrumb = Mp3tag の代替
mp3tag-title = { $year } 年、Linux と macOS で使える Mp3tag の代替
    .description = MP3 や FLAC から APE や Musepack までの一括タグ編集、散らかったインポート用のファイルごとのグリッド、ファイル自体に書き込むレーティング、そして元ファイルをその場で書き換えない書き込み経路。
    .image-alt = rox のロゴと、その下に英語で「A tag editor you can point at ten thousand files.」の一文。その下に、8 曲を選択した rox プレイヤーと、その横に開いたタグエディター

mp3tag-h1 = 1 万ファイルに向けられるタグエディター
    .lede = タグエディターと言うとき多くの人が指すのが Mp3tag で、その Linux ビルドはありません。rox には本格的なエディターが内蔵されていて、書き込み経路は「たいてい上手くいく」では足りない規模の一括処理を想定して作られています。

mp3tag-isnt = まず、線を引いておく
    .p1 = rox は本格的なタグエディターを内蔵した音楽プレイヤーです。Mp3tag は専用のタガーで、専用のタガーとしては向こうが上です。スクリプト、アクション、組み立てられる書式文字列、そして 20 年かけて丸めた角。フォルダーに対して走らせて閉じる単体ツールが Windows で欲しいなら、それが答えです。
    .p2 = rox でやる理由は、ライブラリのタグ付けがたいてい終わる仕事ではないことです。聴きながら、たった今おかしいと気づいたファイルに対してやるものなので、エディターがプレイヤーとライブラリにくっついていることは妥協ではなく要点です。

mp3tag-write = 書き込み経路
    .p1 = rox を一生入れないとしても、ここは読む価値があります。ほとんどのタグ書き込みはファイルをその場で書き換えます。元ファイルを開き、メタデータの領域を書き直し、祈る。数万回は問題なく、一度だけ壊滅的です。途中でクラッシュしたり、ディスクが埋まったり、ドライブが抜かれたりすると、音声を抱えたままもう解析できないファイルが残ります。
    .p2 = rox は元ファイルに書き込みません。編集のたびにファイルをコピーし、変更をコピーに適用し、メタデータを読み返して結果を検証し、音声ストリームをハッシュして入力とバイト単位で同一だと確認し、そのうえで初めてコピーを元ファイルの上にアトミックにリネームします。どこかで失敗すればコピーは消され、元ファイルは無傷です。そもそも書き込み用に開いていないので。
    .p3 = ファイルごとに独立してもいるので、4000 件の一括処理の中の 1 つの厄介なファイルは、実行全体を道連れにせず単独で失敗します。

mp3tag-cost = 代償
    .body = コピーして検証してリネームするということは、編集のたびにファイルと同じだけの空き容量が一時的に要るということで、その場で書くより遅くもあります。数千の FLAC の一括処理では、実際の時間と実際のディスクを使います。rox が意図して選んだ引き換えであり、このエディターをフォルダーではなくライブラリに向けても安全な理由のすべてです。

mp3tag-batch = 一括編集で潰さない
    .p1 = 何曲選んでも、エディターは共有のフォームとして開きます。全ファイルが一致する項目はその値を出し、食い違う項目は「複数の値」のプレースホルダーの下で空になります。実際に動かした項目だけが書き込まれるので、触っていない項目がファイルを書き直すことはありません。そして選択全体に押すと意味を成さない項目、つまりタイトル、トラック番号、ディスク番号は、一括のときは自分でロックします。
    .p2 = 一括の中の 1 ファイルだけがおかしいときは、フォームがテーブルに切り替わります。トラックごとに 1 行、項目ごとに 1 列で、ロックされていたトラック単位の項目はその場で編集できます。タイトルも番号も全部それぞれ違う形で間違っているインポート向けの表示で、項目に 1 つずつ入っていくより速く済みます。どちらの表示も同じ書き込み経路を通して 1 回の一括として確定し、結果は再スキャンなしでライブラリに届きます。

mp3tag-specs = 読み書きするもの
mp3tag-spec-formats = **形式。**ID3v2、Vorbis comment、MP4 の atom、APEv2 を 1 つのエディターの裏に。MP3、FLAC、Opus、M4A、WavPack、Monkey's Audio、Musepack のどれも同じ画面です。Ogg Vorbis、WAV、AIFF、CAF、音声の Matroska、生の AAC は再生もライブラリへの登録もできますが、タグは書き込めません。
mp3tag-spec-ratings = **レーティング。**持ち出せないデータベースではなく、FMPS と POPM でファイル自体に書き込みます。
mp3tag-spec-genres = **複数値のジャンル。**本物のリストとして扱い、まとめはタグの書き換えではなくライブラリ側の見解として保ちます。
mp3tag-spec-art = **カバーアート。**複数枚のアルバムアートを、同じアトミックな経路で追加・差し替えします。
mp3tag-spec-lookup = **照会。**MusicBrainz、iTunes、Deezer からタグとカバーを取り、同じ差分を通して適用するので、書き込む前に何が変わるか見えます。
mp3tag-spec-repair = **修復。**単に間違っているのではなく、特定の既知の形で壊れているタグのファイルに対するパス。他のタガーが曲をファイル名と長さ 0 で表示してしまう、あの手のものです。
mp3tag-spec-patterns = **パターン、双方向。**`%artist% - %title%` のような書式文字列でファイル名からタグを読み出し、同じパターンを逆に走らせてタグからファイル名を付け替えます。どちらも書き込む前に全曲をプレビューします。
mp3tag-spec-replace = **検索と置換。**一括選択の中で値が食い違うフィールドはどれも、検索文字列と置換文字列を受け付けます。リテラルでも、`$1` の使える正規表現でも。プレビューは何も書き込む前に、何曲が変わるかを数えます。
mp3tag-spec-sortnames = **ソート名と読み。**ファイルが持つソートタグが、名前がどこに並ぶかを決めます。無いところは MusicBrainz がアーティストのソート名を埋め、日本語、韓国語、中国語の名前には検索とレターレールを支えるラテン文字の読みが付きます。どちらも rox のデータベースに入り、ファイルには触れません。
mp3tag-spec-health = **ライブラリの健全性。**タグごとに 1 枚のタイルが並ぶウィンドウで、それぞれがそのタグの欠けた曲に絞ってライブラリを開きます。ジャンル、年、レーティング、ソート名、ReplayGain、それにカバーアート、重複、トラック番号の抜け。

mp3tag-stay = Mp3tag に留まったほうがいい人
    .p1 = Windows でアクションやスクリプト、あるいは込み入った書式文字列の仕事に寄りかかっているなら、rox に相当するものは無く、これは格下げになります。プレイヤーを兼ねないタガーが欲しいなら、そもそも形が違います。
    .p2 = Linux や Mac にいるなら、あるいはタグ付けが別作業ではなく聴いている最中に起きるなら、そこがこれの埋める隙間です。
    .aside = 書き込み経路は、比べる相手がいない部分です。元ファイルの上にリネームする前に音声ストリームのハッシュを検証するのは、持っているもの全部に向けられる前提でなければタガーがやらないことです。編集と自分のファイルのあいだにその種の慎重さが欲しいなら、これがそれです。

mp3tag-closer = 避けてきたフォルダーに向ける
    .body = 無料でオープンソース、アカウント不要、インストールしたくなければフォルダーから動きます。[ライブラリ側の話](/best-music-player) は別に書いてありますし、Windows の環境から来るなら [MusicBee](/musicbee-alternative) と [foobar2000](/foobar2000-alternative) の比較もあります。

## ビジュアライザー

viz-breadcrumb = 音楽ビジュアライザー
viz-title = プレイヤーに内蔵された音楽ビジュアライザー - rox
    .description = スペクトラム、波形、VU のパネル、パネルの中でもアプリ全体の背後でも回せる Milkdrop のプリセット、そして再生中の音声から取り出して好きなところへルーティングする名前付きシグナルが駆動する WGSL シェーダー。
    .image-alt = rox のロゴと、その下に英語で「A visualizer that lives in the player.」の一文。その下に、光る水平線のまわりに琥珀色の輪を描く Milkdrop のプリセット

viz-h1 = プレイヤーの中に住むビジュアライザー
    .lede = たいていのプレイヤーはスペクトラムアナライザーを出して終わりです。rox にはそのパネルがあり、20 年分のプリセットを回す Milkdrop エンジンがあり、その下に変調の層があります。音声から取り出した名前付きシグナルを、自分で書いたシェーダーの入力へルーティングし、テーマの残りと同じファイルに保存します。

viz-panels = まずは普通のパネルから
    .p1 = バー、ブロック、ラインのスタイル、グラデーション、独自の落下速度を持つピークの印、周波数のラベル、そして選んだ周波数の上下を別々の窓サイズで解析するゾーン分割を備えたスペクトラムパネル。これで、帯域の両端がそれぞれの条件で反応の速さと分解能を天秤にかけられます。曲全体をチャンネルごとに描き、クリックした場所へシークする波形のストリップ。VU メーター。カバーを本物の 3D で回すアルバムカルーセル。どれもコードを 1 文字も要求しませんし、多くの人が使うのはこちらです。
    .p2 = 一時停止するとバーは床まで落ちず、その場で凍ります。小さなことに聞こえますが、一時停止したその瞬間を見ようとすると効いてきます。

viz-milkdrop = Milkdrop、パネルの中と、すべての背後に
    .p1 = Milkdrop パネルは専用スレッドで libprojectM を通してプリセットをレンダリングし、その結果を他のすべてと同じシェーダーチェーンで描きます。だから他のパネルと同じようにドッキングし、タブになり、切り離せて、サーフェスシェーダーも同じようにその上にかかります。rox には独自のプリセットが 18 個付いています。プリセットパックを「プリセット」ページに書かれたフォルダーへ入れて、Cream of the Crop でも元祖 MilkDrop セットでも構いません、「再スキャン」を押します。パックに同梱されたテクスチャは自動で見つかります。
    .p2 = 「プリセットを選択」は独立したウィンドウにブラウザーを開きます。フォルダーツリーかサムネイルのグリッド、フィルター、お気に入りスイッチ、キーボード操作。プリセットをクリックするとすぐウィンドウの背後に読み込まれるので、見えているのはプレビューではなく実際のレンダリングです。ローテーションは「次へ」「前へ」と時間切り替えが何を巡るかを決め、ロックは曲をまたいで 1 つのプリセットを保ちます。
    .p3 = 同じエンジンがすべてのウィンドウの背景としても動き、ぼかしたカバーアートの上に指定した強さで合成されます。プリセットは自分の色を保つことも、ライトテーマ向けに反転することも、パレットで塗ることも、細部を残したまま再生中のカバーの色を取ることもでき、アルバムティントが色相をカバーの方へ寄せます。キューが止まるとフェードアウトしてレンダースレッドも止まるので、遊んでいるビジュアルは何も食いません。

viz-shaders = シェーダーは rox のあらゆる面に
    .p1 = rox のシェーダーは 1 つの WGSL フラグメントステージです。1 つのパネルの本体に走らせることも、独立したシェーダーパネルにすることも、ウィンドウ全体のオーバーレイにすることも、カバーアートの上ですべてのパネルの下に描く背景にすることも、キャンバス上のアイテムにすることもできます。オーバーレイと背景にはそれぞれ、rox が開いているすべてのウィンドウへ広げるスイッチが付きます。どれも同じ言語、同じ uniform ブロック、同じルーティングです。
    .p2 = どのシェーダーにも、時計、解像度、ポインター、そしてその瞬間を表す 8 個の meta float が渡ります。音量、曲の中で再生位置がどこにあるか、実際に音が動いているか、曲の長さ、そして今のパレットがどれくらい暗く描かれるか。おかげで 1 つのシェーダーが、書かれたときのテーマ向けに出荷されるのではなく、明暗それぞれに自分で装いを合わせられます。
    .p3 = パネルのシェーダーは、そのパネルが実際に描いたものも読めます。マスクのバインドがパネル自身の描画を透明の上に再生して渡し、パネルは自分の内容の形を公開するので、影やグローがレターボックスされたカバーの両脇の空白ではなく、カバーそのものに沿います。
    .p4 = 1 ステージを超えると、`// @pass` コメントがテキストを最大 8 段の連鎖に分け、各段が前の段を名前で読めるようになります。ぼかしピラミッドや 2 段のブルームに要るのがこれです。`// @asset` 行はサンプリングする画像を指定し、`// @asset art: @cover` は再生中の曲のカバーを結び付け、曲が変わると結び直します。サンプルは 10 個同梱されていて、プラズマの 10 通りの変奏ではなく、それぞれがこの取り決めの別の部分を示しています。
    .p5 = パネルをディスク上のファイルに向けると、rox がそれを監視します。エディターで保存すればウィンドウに反映されます。コンパイルできない保存では、直前の正常な版を画面に残し、エラーをパネルに出します。セミコロンの打ち間違いに気づく手段として、絵を失うのは筋が悪いので。

viz-signals = シグナルこそが違う部分
    .p1 = 時計が入っただけのシェーダーはスクリーンセーバーです。ビジュアライザーにするのは何を食わせるかで、rox ではそれがアプリ全体で共有される名前付きシグナルのプールです。専用のウィンドウ、アプリケーションの下、イコライザーの隣で組み立てます。そこにスペクトラムと再生操作が付いているのはイコライザーと同じ理由で、実際に鳴らしているものに対して目と耳で帯域を選ぶためです。
    .p2 = ソースは 7 種類。**バンド**は 2 つの周波数のあいだのエネルギーで、うねりが乗るシグナルです。**レベル**はミックス全体。**オンセット**は帯域が自身の直近の平均を跳び越えたときにパルスを出す、打点が乗るシグナル。**ビート**は帯域の拍ごとにパルスを出し、音が密で大きいときも拍を見つけ続けます。**トリガー**は引いた線を帯域が越えたときにパルスを出すもので、移動平均が下がりきらず最初の小節のあとオンセットが黙ってしまう素材向けです。**トータル**は別のシグナルを時間で積み上げて 1 で折り返すので、音が大きいあいだ進み、静かなあいだ止まる位相としてシェーダーが読めます。**新しいトラック**は別の曲が始まったときにパルスを出します。
    .p3 = どれも応答のスムージングとしきい値を備えています。効いてくるのはしきい値のほうです。暗騒音を拾った帯域は、つないだつまみをずっとわずかに浮かせたままにします。しきい値とその上のカーブがあれば、打点と打点のあいだはちゃんと黙ります。メーターはしきい値をかける前の値を描いて、そこに目印を横切らせます。自分のしきい値に沈んで消えたバーでは、しきい値をどこに置くか決めようがないので。
    .p4 = ルートは 1 つのシグナルを 1 つのパラメーターに、出力の範囲とカーブ付きで結び付けます。このシグナルを、この対象に、ここからここまで、選んだ曲がり方で。ルートが届くのは、どのシェーダーにもある 16 個のスロットと、キャンバス上のアイテムの位置、回転、スケール、不透明度です。ルートの無いシェーダーのスロットは普通のスライダーになるので、見た目の半分は音に演奏させ、残り半分は手で決められます。

viz-canvas = キャンバス
    .p1 = 「キャンバス」パネルは、1 台のカメラの下にアイテムを奥行きに沿って並べます。普通のパネルを収めるグリッド、画像、テキスト、シェーダー、そしてそれらをまとめて動かし傾けるグループです。画像、レンダーターゲット、単純なシェーダーには本物の遠近がつきます。パネルとテキストは画面に対して平らなままですが、奥行きの順序と視差は保ちます。1 つのキャンバスでウィンドウ全体を埋めることもできます。
    .p2 = ルートは、シグナルか、キャンバス自身の時計で回る時間サイクルに合わせて、アイテムの位置、回転、スケール、不透明度を動かします。アイテムのクリックでは、「カスタムコントロール」のボタンが選ぶのと同じ rox のコマンド一覧から 1 つを実行できます。テキストは `%field%` のプレースホルダーを使ったパターンで再生中の曲を表示でき、アイテムはプレイヤーの状態に応じて見た目を変えたり隠れたりできます。どれも一覧から選びます。ポインターが動くか重なるまでアイテムを隠しておくこともできます。
    .p3 = 「オブジェクトをエクスポート」は 1 つのアイテム、多くはグループを、使っている画像、シェーダー、シグナルと一緒に `.roxo` ファイルとして保存します。これで、誰かの見た目にある時計やバッジを、自分の見た目を置き換えずに自分のキャンバスに置けます。

viz-renderers = レンダラー
    .body = レンダラーは rox の外にあるプログラムで、「レンダラー」パネル、キャンバス上のレンダーターゲット、ウィンドウの背景のための絵を描きます。これは Spout と Syphon が VJ ソフトで当たり前にした、一方が描き他方が表示するという分担で、rox がレンダラーに渡す共有メモリを通して行われます。rox は音楽のシグナルと再生位置を送り、レンダラーが書き戻したフレームを表示します。だから、映像や 3D シーンのように 1 つの WGSL ステージでは描けないものを、そのコードを rox の中で一切動かさずに描けます。`.roxr` パッケージとしてインストールし、カードを通してオンにします。サンドボックスの中で動きます。[レンダラーのインストールと動作](/plugins#renderers)。

viz-tap = 音量つまみの手前で測る
    .body = ビジュアルが読む取り出し口は、出力の音量つまみより手前にあります。音楽を絞っても実際より静かに見えることはなく、ある音量で調整したシグナルはどの音量でもそのまま合います。イコライザーと ReplayGain は今も反映されます。どちらも上流で走り、実際に聴こえているものの一部なので。

viz-critters = 議論としての Critters
    .body = 同梱ワークスペースの 1 つは、プレイヤー全体を 1 ビットの印刷物として描いたものです。すべての面に規則的なディザ、サブベースで潰れる階調、そしてパネルの後ろで曲に合わせてうねるノイズの壁。シグナル 5 つとシェーダー 4 つが 1 つのファイルに入っているだけで、アプリ側に特別扱いは一切ありません。
    .caption = ようこそウィンドウから読み込んで、設定を開いて分解してみてください。[他のもの](/#looks)。

viz-trust = 他人のシェーダーを走らせる
    .p1 = シェーダーはワークスペースやオブジェクトのファイルの中を旅します。つまり、インポートした見た目は他人のコードを抱えて届きます。
    .p2 = 承認するまで何も動きません。シェーダーのソースは指紋を取られ、承認済みの一覧はこのマシンだけのもので、直接の操作でしか書き込まれません。自分でファイルを選んだ、再読み込みを押した、プリセットを選んだ、承認を押した。バンドルで届いた見た目は、それまでボタンを添えて動かないまま待ちます。rox 同梱のサンプルは作りからして信頼されています。バイナリにコンパイルされているので。
    .p3 = 有効にすると、カウントダウンせずに答えを待つ確認ウィンドウが開きます。そのウィンドウ自体にシェーダーがかかることはありません。シェーダーが画面の他をどうしようと、戻り道は読めるままです。

viz-limits = 扱っていないこと
    .aside = 「キックでプレイヤー全体を明滅させたい」と、それが実際に起きることのあいだにあるのは、バンドとしきい値とルートの 3 つだけで、どれもリビルドを必要としません。

viz-limit-routes = ルートが届くのはシェーダーのスロットとキャンバスのアイテムです。スペクトラムの周波数範囲のようなパネル自身の設定は今も手で決めるつまみなので、音楽に合わせて動くパネルとは、キャンバスの上に置いたパネルのことです。
viz-limit-canvas = キャンバス上では、パネルとテキストは画面に対して平らなままです。画面、画像、自分の前のフレームを読むシェーダーや、複数のパスを持つシェーダーも平らなままです。
viz-limit-avs = Milkdrop のプリセットであって、AVS ではありません。Winamp の AVS にはインポーターがありません。それにプリセットはディスク上のファイルなので、どれを読み込んでいるかはワークスペースに乗って旅をせず、マシンごとに残ります。
viz-limit-midi = MIDI や OSC のコントロールサーフェスはありません。動きを駆動するのは、音声、ポインター、キャンバス自身の時計です。
viz-limit-battery = ウィンドウ全体のパスは毎フレームの本物の GPU パスで、レンダラー背景や時間のルートを持つキャンバスは、音楽が止まってもウィンドウを描き続けさせます。バッテリー駆動のノート PC では、それは自分で選ぶことです。

viz-closer = 自分のライブラリで試す
    .body = ここから外へは何も出ていきません。解析するのは、既にプレイヤーを通っている音声そのものです。[ワークスペースが何を抱えているか](/#exchange) も参考に。

## NekoRoX

neko-title = NekoRoX、foobar2000 のテーマを、ネイティブに作り直す
    .description = NekoRoX は foobar2000 向けの CaTRoX フォークでした。独自のパネル、同期歌詞、Discord プレゼンス、Last.fm ツール。今は保管庫入りで、rox はその作者が代わりに作ったネイティブプレイヤーです。
    .image-alt = rox のロゴと、その下に英語で「NekoRoX, the foobar2000 theme, and where it went.」の一文。その下に、foobar2000 で動く NekoRoX テーマ。アルバムアートのカバーフローの横に、星のレーティング付きの曲リスト

neko-h1 = NekoRoX、foobar2000 のテーマと、その行き先
    .lede = NekoRoX は foobar2000 のテーマでした。CaTRoX のフォークに、10 年分のパネルとプラグインと修正を積み上げたもの。保守できなくなるまで [catlinman](https://github.com/catlinman) として保守していました。rox はその代わりに作ったもので、既定の見た目はあのレイアウトをゼロから作り直したものです。

neko-shot-alt = NekoRoX の foobar2000 テーマ。INF、BIO、LYR、ART、LIB のタブを持つ暗いレイアウトで、左にカバーアートの壁、右に星のレーティング付きでアルバムごとにまとめた曲、下端に琥珀色の波形とスペクトラムアナライザー。
neko-shot-caption = 2022 年、Windows の foobar2000 で動く NekoRoX。

neko-was = NekoRoX とは何だったか
    .p1 = `%appdata%` に展開すれば完成したプレイヤーになる、出来合いの foobar2000 環境。暗く、詰まっていて、情報・バイオグラフィ・歌詞・アート・ライブラリのタブ、片側にカバーの壁、アルバムごとにまとめた曲とレーティングの点、下端に琥珀色の波形。中身は Columns UI、大量の JScript パネル、`.fcl` のレイアウトファイル、そして手で入れる必要のあるフォントのフォルダーでした。
    .p2 = 出発点は eXtremeHunter1972 のテーマ [CaTRoX](/catrox) で、のちに TheQwertiest が引き継ぎました。NekoRoX はツリーとフィルターのナビゲーション、ミニプレイヤーのモード、同期歌詞のパネル、カバーフロー、Discord プレゼンス、Last.fm ツールを足し、進みながら TheQwertiest の仕事の多くを取り込み直しました。下地のスクリプトはどれも自分のものではなく、README にはずっとそう書いてあります。

neko-where = どこにあるか
    .body = リポジトリは [github.com/catlinman/foobar2000](https://github.com/catlinman/foobar2000) に今も残っていて、ファイルも動きます。保守はしておらず、Windows 専用で、依存しているコンポーネントのいくつかは古びたか元の配布元から消えました。動かしたいなら動かしてください。ただ、誰も直さないことは知っておいてください。

neko-alpha = 明るいほう、AlphaRoX
    .body = 同じテーマのパレットを反転したもので、このアカウントから [AlphaRoX](https://github.com/zealsprince/foobar2000) として公開しています。NekoRoX のフォークで、NekoRoX は CaTRoX のフォーク。見た目をこの形で配ることの何がまずかったか、だいたい分かる話です。状態は今の NekoRoX と同じで、公開中、動作あり、保守なし。
    .alt = AlphaRoX の foobar2000 テーマ。NekoRoX の明るい対になるもので、白い背景、左にカバーアートの壁、アルバムごとにまとめた曲と星のレーティング、下端に青い波形とスペクトラムアナライザー。

neko-stopped = なぜ止まったか
    .p1 = Linux に完全に移り、組み上げ全体が Wine を通ることになりました。動きはしました。同時にパネルの中で Internet Explorer を描画していて、回避策の積み重ねで持っているスタックは翻訳層を喜びません。foobar2000 の更新も Wine の更新も、10 年分の設定を賭けたコイン投げでした。
    .p2 = より深い問題は形式のほうです。NekoRoX のインストールはファイルではなく、コンポーネントの一覧とインストール順と、組んだマシンでしか組み上がらないパスの集合です。だから README は 4 つのディレクトリを 2 か所にコピーしろと書いていました。見た目を共有するのに、説明書 1 ページ分かかるべきではありません。

# $others は同梱ワークスペースの数から、文中で既に名前を挙げている既定と
# CaTRoX の 2 つを引いた数。以前は「他に 4 つ」と書いてあった。
neko-rox = rox はそれをどうしたか
    .body = rox は Rust で書かれたネイティブプレイヤーで、Linux、macOS、Windows で動き、下に foobar2000 も Wine もありません。既定のワークスペースは NekoRoX のレイアウトをネイティブのパネルで作り直したもので、2 枚のスクリーンショットが似ているのはそのためです。同梱には [CaTRoX ワークスペース](/catrox) もあり、他に { $others } 個あります。

neko-default-alt = 既定の rox ワークスペース。NekoRoX のレイアウトをネイティブに再構成したもので、星のレーティング付きプレイリストの横にカバーアートのグリッド、下端に琥珀色の波形シークバー、バイオグラフィ・歌詞・メタデータのタブ。

neko-carried = 機能一覧、1 行ずつ
    .after = NekoRoX にできなかったことこそ、一番気にしている点です。rox では見た目全部がレイアウト、パレット、外観をまとめた 1 つのファイルなので、ワークスペースを渡せば相手はあなたの環境を手にします。コンポーネントの一覧も、インストール順も、フォントのディレクトリもありません。

neko-had-nav = ツリーとフィルターによるナビゲーション
    .now = フォルダーツリーパネルと、アーティスト・アルバム・ジャンル・年を段階的に絞るフィルターパネル。
neko-had-mini = ミニとマイクロのプレイヤーモード
    .now = ワークスペースごとにミニレイアウト 1 つ。再生バーから切り替えられ、独自のウィンドウサイズを持ちます。
neko-had-ontop = 常に最前面
    .now = ウィンドウコントロールの「最前面に固定」ボタンでウィンドウを他より前に保てます。「ミニプレーヤーを最前面に」なら、ミニレイアウトのあいだだけ固定されます。Wayland では KWin と Flatpak 以外でのインストールが必要です。
neko-had-ratings = レーティングと再生回数の表示
    .now = 5 段階の星か 10 点法のレーティングを POPM と FMPS に書き込み、並べ替えできる再生回数の列。
neko-had-youtube = YouTube の音声検索と再生
    .now = ありません。rox はディスクにあるファイルを鳴らします。
neko-had-covers = カバーアートビューアーとカバーフロー
    .now = カバーアートパネルと、端に向かって隣を縮めて暗くするアルバムカルーセル。
neko-had-lyrics = リアルタイムの同期歌詞
    .now = 再生位置で強調される LRC、単語ごとの時刻があれば単語単位で追従、行をクリックしてシーク、lrclib から取得。
neko-had-viz = ビジュアライゼーションと振幅シークバー
    .now = こすって動かせる曲全体の波形、FFT スペクトラム、VU メーター、そして projectM で回す Milkdrop のプリセット。
neko-had-discord = Discord リッチプレゼンス
    .now = 再生中の曲、再生状態、経過時間を Discord IPC 経由で。
neko-had-bio = ライブなバイオグラフィ検索
    .now = ファンアート、タグ、リスナー数、似たアーティスト付きのアーティストバイオグラフィ。
neko-had-lastfm = Last.fm 連携
    .now = スクロブル、再生中表示、ハートを Love として反映、お気に入り曲のインポート。

neko-closer = rox を入手する
    .body = 無料、オープンソース、プラットフォームごとにバイナリ 1 つ。[トップページ](/#looks) に同梱の { workspace-count } 個の見た目があり、[foobar2000 との比較](/foobar2000-alternative) には foobar2000 がまだ先を行っている点を書いています。

## ReplayGain

rg-title = ReplayGain の解説と、オンにする代償
    .description = ReplayGain が実際にしていること、トラックゲインとアルバムゲイン、ピーク値が効いてくる理由、誰も測らなかったファイルの扱い、そして ReplayGain とビットパーフェクト再生が両立しない理由。

rg-h1 = ReplayGain と、そこで手放すもの
    .lede = なぜあるアルバムは次のアルバムの倍の音量なのか、その対処が実際に音声に何をするのか、そしてなぜビットパーフェクト再生と同時には手に入らないのか。

rg-problem = 何を解決するのか
    .p1 = 盤は共通の音量でマスタリングされていません。同じアルバムの 1985 年の CD と 2005 年のリマスターでは 10 デシベル以上違うこともあり、それは快適さと音量つまみに手を伸ばすことの差です。40 年分のライブラリをシャッフルすれば、3 曲に 1 回は音量をいじることになります。
    .p2 = ReplayGain は音声に触らずにこれを直します。解析パスが基準の音量からどれだけ離れているかを測り、その数値をデシベルでファイルのタグに書きます。再生時にプレイヤーがその数値を読んで適用します。再エンコードもされず、何も失われません。補正はタグの中にあり、その下の音声は元のままだからです。

rg-modes = トラックゲインとアルバムゲイン
    .p1 = 測定されたファイルはどれも 2 つの数値を持ち、そのどちらを取るかが、聴き心地を実際に変える唯一の設定です。
    .track = **トラックゲイン**は曲ごとに独立して揃えます。どの曲も同じ音量で届くので、シャッフルにはこちらです。同時に、意図してダイナミクスを作ったアルバムを平らにもします。大きな最終曲の前の静かな間奏がそれに合わせて持ち上げられ、プロデューサーの意図した効果は消えます。
    .album = **アルバムゲイン**は盤全体から割り出した 1 つの値を、その盤の全曲に適用します。アルバム内の相対的な差はマスタリングされたまま残り、アルバムという単位が他のアルバムと並びます。盤を頭から通して聴くなら、これが正しい既定です。
    .setting = rox はこれを設定として受け取り、選ばれた値を曲を開くたびに適用するので、ファイルに焼き付けるものではなく好みの問題になります。

rg-peak = ピークと、ブーストがクリップする理由
    .p1 = ゲインと並んで、測定パスは曲の中で最も大きなサンプルを記録します。ReplayGain の補正は両方向に効くので、この数値が効いてきます。静かな録音には正のゲインが付き、既にフルスケール近くまで達しているサンプルを掛け算すれば、それを超えて押し出されます。フルスケールの先には行き場が無いので波形は平らになり、ファイルには入っていなかった歪みが聴こえます。
    .p2 = それを防ぐのがピークです。rox はタグが報告するピークに対してブーストを頭打ちにするので、静かな曲はクリップしない範囲までしか上がりません。結果として一部の静かな曲は目標の音量よりわずかに下に着地します。それが正しい引き換えであり、そもそもピーク値を保存している理由です。

rg-unmeasured = 誰も測らなかったファイル
    .p1 = ReplayGain はタグを持つファイルにしか効きませんし、20 年かけて集めた本物のライブラリでは、その大部分が持っていません。かつては、プレイヤーが役に立つ前に別のタガーを全体に走らせるということでした。
    .p2 = rox がライブラリに取り込むどの形式でも、標準的な名前のタグがあればそれを読みます。ID3v2 の TXXX フレーム、FLAC の Vorbis comment、MP4 のフリーフォーム atom、WavPack と Monkey's Audio と Musepack の APEv2 タグ、そして Opus が持つ R128 ゲインタグは読み込み時に ReplayGain の基準へ換算します。それ以外については EBU R128 のラウドネスパスで自分で測り、結果をライブラリに測定済みとして記録するので、あとで再スキャンしても rox 自身の数値とタガーが書いたものを見分けられます。数値をファイルに置きたいなら、設定でタグエディターと同じ検証付きの書き込み経路を通して書き戻せます。
    .p3 = そのパスは自分で走れます。自動測定をオンにしておくと、インポート後にフォルダー監視が落ち着いた時点でファイルが測られます。既に測定済みのアルバムに 1 曲落とすと盤全体が測り直しに回ります。アルバムゲインはファイルではなく盤についての値だからです。

rg-skip = ほとんどのページが飛ばす部分
    .p1 = ReplayGain はサンプルに数値を掛けます。それは処理です。ロスレスではなく、素通しでもなく、ReplayGain とビットパーフェクト出力を同時に謳うプレイヤーは、起こり得ないことを説明しています。
    .p2 = 選び抜いた DAC を持っているなら、ここが効いてきます。ビットパーフェクトとは、コンバーターに届くサンプルがファイルの中のサンプルそのままだということなので、それを拡大縮小するもの、つまり 1 未満の音量調整、イコライザー、ReplayGain は、その主張を終わらせます。ビットをそのままにするラウドネス正規化は存在しません。音量を変えることが、ビットを変えることだからです。
    .choice = どちらが欲しいかは引っかけ問題ではなく本物の選択です。ビットパーフェクトは、良い機材で 1 枚のアルバムを本気で聴くときに効いてきます。ReplayGain は、ライブラリをシャッフルしていて音量に触りたくない、それ以外のすべての時間に効いてきます。ほとんどの人は ReplayGain を走らせて、そのことは忘れていいはずです。大事なのは、どちらがオンかを知っていることです。

rg-bitperfect = rox におけるビットパーフェクトの意味
    .body = 飾らずに言うと 3 つの条件です。処理チェーンが空か無効であること、音量が 100% であること、デバイスがソースファイル自身のレートで動いていること。3 つとも満たせばコンバーターはビット単位で同一のサンプルを受け取ります。1 つでも欠ければ受け取らず、rox はバッジを出す代わりにそう言います。ReplayGain がオンなら処理がオンで、処理がオンとして表示されます。

rg-exclusive = 排他出力は、別の話として
    .p1 = ビットパーフェクトには経路から OS を追い出すことも要ります。それが排他出力モードの役目です。rox はデバイスを直接取ります。Linux では ALSA の `hw:` 名で、dmix も plug もサウンドサーバーも挟まず。Windows では WASAPI exclusive、macOS では CoreAudio の hog モード。デバイスが許すならソースのレートに従い、頼んだ値ではなくハードウェアが実際に受けた値を報告します。
    .p2 = 引き換えは、どこでも排他が意味するものです。rox がデバイスを掴んでいるあいだ、マシンの他の何もそこから鳴りません。デバイスを取れなければ、rox は黙り込んで理由を推測させるのではなく、状態を見せたまま共有モードに落ちます。

rg-limits = 扱っていないこと
    .aside = ビットパーフェクトと ReplayGain のどちらが今そうなっているかを教え、タガーが手を付けなかったファイルを測ってくれるプレイヤーは、そう多くありません。ライブラリと DAC のあいだに立つものにその種の正直さを求めるなら、rox はその一つです。

rg-limit-itunes = iTunes の `iTunNORM` は対象外です。他に書くものが無く、そのチャンネルごとの値はデシベルのゲインでもありません。
rg-limit-rate-switch = 排他モードでソースのレートに追従すると、サンプルレートの違う 2 曲のあいだに聴こえる無音が入ります。ストリームを開き直すからです。同じレートの中でのギャップレスには影響しません。

rg-closer = 自分のライブラリに向ける
    .body = 測定パスはゲインの無いものすべてに対して裏で走り、設定ウィンドウを閉じても走り続けます。[ライブラリの規模で他に何が効いてくるか](/best-music-player) も参考に。

## Control

ctl-title = rox を外から操作する: ソケット、MCP、Icecast
    .description = rox のマシン向けインターフェース。プッシュイベント付きのローカル JSON-RPC ソケット、同梱の CLI、AI ツール向けの MCP プロキシ、そして Icecast への配信。それぞれが何をして、合わせて何になるか。

ctl-h1 = その上に組めるプレイヤー
    .lede = 他のプレイヤーが Web サーバーを同梱して得ているものを、rox は持っています。ローカルの JSON-RPC ソケット、変化のたびにプッシュされるイベント、MCP プロキシ、そして Icecast への配信。

ctl-refused = rox がなることを拒むサーバー
    .p1 = デスクトッププレイヤーが自分を外へ開くいつものやり方は、Web サーバーを埋め込むことです。それでリモート操作が手に入り、他のすべてを支払います。マシン上のポート、認証の仕組み、プレイヤー自身の見た目を捨てた Web UI、そして音楽プレイヤーが持つ筋合いのない攻撃面。プレイヤーをスクリプトで動かす少数のために、全ユーザーがその代金を払います。
    .p2 = rox は能力を残して、その届け方を拒みます。マシン向けインターフェースはローカルソケットで、Linux と macOS では Unix ドメインソケット、Windows では名前付きパイプ。データディレクトリに紐づくので、2 つのポータブルインスタンスが交差することはありません。認証はファイルシステムの権限です。あなたの音楽を読めるものは、ソケットが許すことを既にできます。ポートで待ち受けるものは無く、バイナリに HTTP サーバーは入っていません。

ctl-socket = ソケット 1 本でプレイヤー全部
    .p1 = プロトコルは JSON-RPC 2.0、1 行に 1 オブジェクトで、バージョンのハンドシェイクから始まります。`transport.*` がデッキを動かします。再生の切り替え、シーク、音量、A-B 区間。`queue.*` は安定したエントリ id で再生順を編集するので、動かした行はあなたが動かしたつもりの行のままです。`library.*` は検索し、再生中の曲の完全なタグを返し、カバーアートを渡します。`library.rescan` と `tasks.*` は再スキャンと解析パスを開始し、見守り、止めます。開始の応答には、ウィンドウが見せたはずの曲数と所要時間の見積もりが載ります。どのメソッドもパネルと同じプレイヤーとライブラリを読んで動かすので、ソケットが UI の言わないことを言うことはありません。
    .files = `library.add_folder` と `library.remove_folder` はライブラリが読むフォルダーを編集します。`settings.*` は設定ウィンドウのスイッチが設定するものを読み書きし、アカウント、rox が使うフォルダーとプログラム、オーディオデバイス、あらゆる承認はウィンドウに任せます。`workspace.import`、`plugins.install`、`renderers.install` はファイルのダブルクリックと同じことをし、`workspace.export`、`objects.export`、2 つの `pack` は、ウィンドウの「エクスポート」と「パッケージ化」が書くものを書きます。`plugins.browse`、`plugins.search`、`plugins.action` は、プラグインのパネルと同じやり方でそのソースに届きます。どれも見た目を適用したり、シェーダーを承認したり、プラグインをオンにしたりはしません。
    .p2 = 先行例は mpv の JSON IPC と mpd のプロトコルで、その代償も同じです。サーバーなら curl で済んだところに、利用側はソケットクライアントが要ります。`rox ctl` は、プレイヤー自身のバイナリでシェルの場面を受け持ちます。開発者向けのツールで、設定 > アプリケーション で「rox ctl を有効にする」をオンにするまでは使えません。使い方は 1 回の起動で 1 呼び出し、スクリプトが読むなら `--json`。まだ 1 行も書かないうちから `rox ctl next` も `rox ctl search miles davis` も動きます。

ctl-events = プッシュするから、ポーリングしない
    .p1 = 購読できないフロントエンドはポーリングします。だからイベントは最初のバージョンから契約に入っています。`subscribe` を呼ぶと、ソケットは動きのたびにフレームをプッシュします。曲の変わり目に `event.track`、再生状態、音量、ミュートが変わると `event.playback`、順序が変わると `event.queue`。
    .p2 = 遅れた利用側は待たれるのではなく切断されるので、詰まった読み手が再生まで詰まらせることはありません。`rox ctl watch` は届いた順にストリームを表示します。ステータスバー向けの再生中表示が、シェルのループ 1 つで済むということです。

ctl-mcp = 他のどのプレイヤーにもない MCP
    .p1 = アプリの隣に `rox-mcp` が座ります。片側で stdio 越しに [MCP](@mcp-spec) を話し、もう片側でソケットを話す薄いバイナリです。Claude でもどの MCP クライアントでも向ければ、プレイヤーがツールになります。何が鳴っているか、ライブラリの検索、キューの読み取り、再生の操作、再スキャンや解析パスの開始。「70 年代の静かな曲をキューに入れて」は rox が育てるべき機能ではなくなり、アシスタントが実行できる一文になります。
    .p2 = どのツールもソケットのメソッドをプロキシするので、MCP の表面は作りからしてソケットが提供するものの部分集合で、先へ抜け駆けできません。しかもオプトインが二重です。既定でオフの AI 機能トグルが MCP 設定ページとそのスイッチを出し、どのツール呼び出しも応える前に実行中のアプリのトグルを見直します。オフが意味するのはハングではなく、はっきりした拒否です。

ctl-broadcast = 音声の側
    .p1 = 操作はフロントエンドの半分で、もう半分は何かが聴こえることです。rox はソースクライアントとして [Icecast](@icecast) サーバーへ接続しに行き、処理済みのストリームを MP3 にエンコードして指定のマウントへ送ります。タップは処理チェーンの後に来るので、配信はイコライザーも含めてスピーカーが受け取るものそのままです。
    .p2 = 向きこそが要点です。rox は接続しに行くだけで、決してサーブしません。マウント、リスナー、ネットワークの顔はすべて Icecast のものです。届かないサーバーにはチャンクを捨てるだけで、ローカルの再生には触れません。シンクは設定が残るかぎり、自分のペースで再接続し続けます。

ctl-build = そこから開けるもの
    .p1 = 各部品は単体で役に立ちます。メディアキーのデーモンやステータスバーのウィジェットは、ソケットと数行。ハードウェアコントローラー、ストリームデッキでもマイコンのつまみでも、それはソケットに届くものからの `transport.*` です。リスニングルームのキオスク係は、キューのメソッドと `event.track` が動かすディスプレイ。
    .p2 = 合わせれば、rox は個人のストリーミング構成のバックエンドです。ソケット越しの再生操作とキュー、Icecast マウントから埋め込む音声、好きなもので書くフロントエンド。ライブラリは、それを保存しているマシンで鳴ります。

ctl-honest = 線のありか
    .body = ソケットはローカルに留まります。それがセキュリティモデルです。リモートアクセスは、SSH フォワードでも Icecast の前のリバースプロキシでも、自分の条件で足すものです。計画に入れることがあと 2 つ。一時停止した rox は再生再開までストリームを枯らしますし、Icecast は別途インストールするもので、それが rox がサーバーを同梱しない代償です。

ctl-closer = ソケットクライアントを持ってくる
    .body = ソケットは rox が動くところならどこでもオンで、`rox-mcp` はアプリの隣に同梱され、設定の MCP ページにはクライアント用の設定行があります。`rox ctl` もアプリに入っていて、設定 > アプリケーション の専用スイッチの後ろにあります。

## Plugins

plg-title = rox のプラグイン: どんな音楽のソースもプレイヤーに持ち込む
    .description = rox のプラグインは外の音楽ソースをプレイヤーに持ち込み、レンダラーはその中に絵を描きます。どちらもどうインストールし、サンドボックスが何を抑え、何を承認し、自分のものをどう書くか。
    .image-alt = rox のロゴと、その下に英語で「Bring the rest of your music in.」の一文。その下に、Internet Archive プラグインを閲覧している rox プレイヤー。ダウンロード数の多いリリースが一列に並ぶ
plg-breadcrumb = プラグイン
plg-h1 = 残りの音楽を持ち込む
    .lede = プラグインは、外部の音楽のソースを 1 つ rox に持ち込みます。rox はそのソースを閲覧し、検索し、ギャップレスで再生し、頼んだものをキープします。ディスク上のファイルと同じパネル、同じキューの中でです。

plg-what = プラグインとは何か
    .p1 = プラグインは、マニフェストとプログラムを 1 つの `.roxp` ファイルにまとめたものです。プログラムは Python 3 や Node のようなインタープリター付きのスクリプトでも、ネイティブのバイナリでもよく、標準入出力を通じて rox と話します。rox は何かが必要とした最初のタイミングでそれを起動し、クラッシュすれば再起動します。10 分間に 5 回クラッシュすると、オフにしてもう一度オンにするまで止まったままになります。
    .p2 = プラグインにできることは短いリストです。カタログの一覧表示と検索、コレクションのライブラリへの同期、音声の配信、ラジオの実行、自分の Web ページへのリンク、自分のトラックのメニューへの項目の追加、自分の名前の下へのプリセットパネルの追加。自分のソースがあってもなくても、ライブラリのどのトラックにも歌詞、タグ検索、アーティスト情報を返せます。rox のウィンドウでコードを動かしたり、rox の見た目を変えたり、ほかのパネルに手を伸ばしたりはできません。絵を描くのはレンダラーの仕事で、このページの下のほうで扱います。

plg-install = インストールする
    .p1 = 「設定 > プラグイン」の上にある「プラグインを有効にする」をオンにし、「インストール」を押してプラグインの `.roxp` を選びます。ファイルマネージャーからファイルを開いても、rox のウィンドウにドロップしても同じです。プラグインはオフのまま「プラグイン」ページに並び、インストールで何かが動くことはありません。
    .p2 = プラグインを更新するには、新しい `.roxp` をインストールします。古いものと置き換わり、プラグインはもう一度オンにするまでオフになります。そのときカードに何が変わったかが表示されます。「アンインストール」、つまり行にあるゴミ箱は、パッケージをシステムのゴミ箱に移し、プラグインのトラック、同期したコレクション、設定を消します。プラグインが自分のデータフォルダーに保存したものは残ります。
    .p3 = プラグインは、「フォルダーを表示」で開くプラグインフォルダーの中の普通のフォルダーでも構いません。これが書くための道です。rox はフォルダーをパッケージと同じように読み込み、共有できる状態になったら、パッケージ化のボタンでパッケージにします。

plg-browse = ソースを閲覧する
    .p1 = 動いているプラグインにはそれぞれ「パネルを追加 > プラグイン」の下に項目ができ、そのソース向けの外部ソースパネルを開きます。パネルはプラグインのフォルダー、プレイリスト、アルバムを一覧し、検索し、カバーアートを示し、スクロールするごとに読み込みを増やします。サービスのホームページはパネルの最上位に一覧されるので、クリックせずにそこにあります。
    .p2 = パネルがほかに何を見せるかはプラグイン次第です。リストの上のチップは、検索をアルバムに絞るような、プラグインのビューを切り替えます。カバーの棚は横にスクロールし、カバーだけのページはグリッドに折り返します。ダウンロード数のような、サービスは知っていてもあなたのタグは知らない列は、見出しをクリックすると並べ替えられます。プラグインのトラックが再生中は、最上位にそれと次に来るものが表示されます。
    .shot = 外部ソースパネルで動く Internet Archive のサンプルプラグイン。上部の案内、閲覧できる行、リリースカバーの棚、ダウンロード数と年の列。
    .caption = [Internet Archive のサンプル](@plugin-archive)。Archive の netlabels コレクションから Creative Commons のリリースを閲覧しています。rox のリポジトリに入っていて、そのままコピーして使えます。

plg-play = 再生とキープ
    .p1 = プラグインのトラックは、自分のファイルと同じようにキュー、プレイリスト、履歴に入り、途切れず続けてギャップレスに再生されます。途中で切れたトラックは再接続し、同じ場所から続きます。プラグインからのライブストリームには、ラジオのステーションと同じように一時停止と巻き戻しバッファが付きます。
    .p2 = トラックを再生してもライブラリには加わりません。加えるのは「ライブラリに追加」です。コレクションにカーソルを合わせてチェックマークをクリックすると、丸ごとキープできます。それはライブラリに同期され、コレクションが変わればそれに従い、プラグインが止まっていてもネットワークが落ちていても、そこから開けます。
    .p3 = 「ブラウザで開く」と「リンクをコピー」は、rox のどこにそのトラックが出ていても、サービス上のトラックやアルバムのページへ行きます。スクロブルは、プラグインが求めない限りオフです。求めれば、プラグインの行にスイッチが現れます。

plg-radio = ラジオ
    .p1 = ラジオを持つプラグインは、トラック、アルバム、プレイリスト、アーティストに「似た曲を再生」を追加します。アルバム、プレイリスト、アーティストでは、まずそれ自身のトラックを再生します。トラックはステーションの起点になるだけで、それ自体は再生されません。その後は、残りが少なくなるとサービスの選ぶ曲でキューを続けます。シャッフルは「似た曲」に切り替わり、プラグインのトラックならライブラリの音響解析がなくても使えます。パネルから再生したアルバムも、終わると自分のローカルライブラリへ続くのではなく、同じように続きます。
    .p2 = ラジオのトラックは、ほかのトラックと同じように rox 自身のエンジンで再生されます。ライブラリには加わらず、ステーションはそのセッションで既に流した曲を飛ばし、再起動後も続きます。「設定 > 再生」で「再生を続ける」をオフにすると、キューはその終わりで止まります。

plg-trust = 何を承認しているのか
    .p1 = 新しいプラグインはオフの状態で現れます。オンにすることが承認で、確認するカードには、そのプラグインが rox に何を加え、どのプログラムを使い、それがこのコンピューターにあるかどうか、そしてどう動くかが書かれています。サンドボックスの中で、その外に求めるものを 1 つずつ行にして動くのか、あなたの権限で動くのかです。
    .p2 = 承認の対象は、パッケージ内のすべてのファイルのハッシュと、カードが伝えた動き方、つまりサンドボックスの段階、それぞれの要求、このシステムのカーネルが強制できる範囲です。そのどれかが変わると、もう一度承認するまでプラグインはオフになり、ホストの一覧が変わったときも同じです。ファイルが変わると行に「ディスク上で変更あり」と表示され、カードにはマニフェストで何が変わったかが示されます。承認はマシンごとに保存されるので、コピーした設定ファイルが他人の判断を持ち込むことはありません。

plg-sandbox = サンドボックス
    .p1 = マニフェストが外で動くことを求めない限り、プラグインはサンドボックスの中で動きます。自分のファイルを読んで実行し、rox が用意するデータフォルダーとホームフォルダーにファイルを置き、システムのライブラリとプログラムを使えます。あなたのファイルや rox のデータを読むこと、ネットワークを使うこと、デスクトップに届くこと、rox にシグナルを送ることはできません。これを強制するのは、Linux ではカーネルの Landlock と seccomp フィルター、macOS では Seatbelt プロファイル、Windows ではプラグイン専用の AppContainer です。
    .p2 = それ以外はプラグインがマニフェストで求め、要求はそれぞれカードの 1 行になります。ネットワーク、ライブラリのフォルダー、「ミュージック」や「ピクチャ」のようなあなた自身のフォルダー、設定で選ぶフォルダーです。フォルダーは読み取り専用です。ネットワークが要るプラグインは、たいてい話す相手のホストを名指しします。すると rox は、そのプラグインの出口を rox の中のプロキシ 1 つだけにします。プロキシはそのホストにだけ届かせ、一覧にある名前でもあなた自身のネットワーク内のアドレスを指すものは拒みます。プラグインがどこに届こうとして、なぜ断られたかは、その行に表示されます。
    .p3 = ネットワーク全体を求めるプラグインはどのコンピューターにも届けますし、カードもそう伝えます。カードはネットワークの行の下に、rox が渡すものからプラグインがそこへ何を送りうるかも示します。そのソースを通して検索し再生したもの、設定に入力したもの、調べるよう頼まれたトラックのタグなどです。
    .p4 = プラグインは代わりに、サンドボックスの外であなたの権限で動くことを求めることもできます。カードは最も強いバナーでそれを伝え、行には「サンドボックスなし」と表示されます。キーリングやデバイスが要る補助プログラムのような、サンドボックスでは抱えきれないもののための道です。
    .p5 = Linux では、サンドボックスの一部に対して古すぎるカーネルでも残りは強制され、カードは防げないことをすべて名指しします。カーネルがプラグインに専用のネットワークを与えられないとき、一覧の外のホストに届けてしまうことも含みます。Landlock の無いカーネルは何も隔離できず、そこではプラグインがあなたの権限で動くことをカードが伝えます。Windows では、rox のデータフォルダーが FAT、exFAT、ネットワークのドライブにあると何も隔離できず、そこでもカードが同じことを伝えます。

plg-elsewhere = macOS と Windows では
    .body = サンドボックスは Linux、macOS、Windows のどれでも同じようにプラグインをカードに並ぶものだけに限り、名指ししていないホストにはどこでも届きません。Windows には抜けが 2 つあり、カードはその両方を名指しします。そこではサンドボックスが、プラグインがレジストリや FAT、exFAT のドライブ上のものを読むことを防げません。rox はどのサービス向けのプラグインも同梱しておらず、リポジトリにある 4 つは例です。

plg-renderers = レンダラー
    .p1 = レンダラーは、rox の中に絵を描くプログラムです。発想の元は Windows の Spout と macOS の Syphon で、VJ ソフトはこれらを使ってライブ映像をあるプログラムから別のプログラムへ渡します。一方のプログラムがフレームを描き、もう一方が表示する仕組みです。rox はそのフレームを独自の経路で運ぶので、レンダラーは rox 向けに書かれます。レンダラーはフレームを描くための共有メモリ、音楽のシグナル、再生位置を受け取り、rox が描いたものを表示します。`.roxr` ファイルとして届き、設定の「レンダラー」ページに並び、「プラグインを有効にする」の届かない専用のスイッチを持ちます。ライブラリには何も加えず、音声には決して触れません。
    .p2 = 描く場所は 3 つのどれかです。「レンダラー」パネルはほかのパネルと同じようにドッキングし、タブにまとまり、切り離せます。レンダーターゲットは [キャンバス](/music-visualizer) 上のアイテムで、ほかのものと一緒に動き、拡大縮小し、傾きます。「設定 > 外観」の「レンダラー背景」は、レンダラーをすべてのパネルの後ろに置いてウィンドウの背景にします。パネルとターゲットはそれぞれ、画面に出ているあいだだけ自分用のレンダラーのコピーを動かし、rox が起動時にレンダラーを動かすことはありません。
    .p3 = インストールとオンにする流れはプラグインと同じで、同じカードを通ります。レンダラーも同じサンドボックスの中で動き、グラフィックカードと専用のキャッシュフォルダーを使え、ネットワークや読み取り専用のフォルダーを求めることができます。カードには rox が渡すものも並びます。シグナル、再生位置、絵の上にあるあいだのポインター、そして求めれば、テーマの色、再生中のカバー、音楽のスペクトラムとテンポです。スペクトラムは各周波数の大きさで、音そのものではありません。
    .p4 = 例は [リポジトリ](@renderer-examples) に 2 つあります。bars は標準ライブラリだけの Python ファイル 1 つで、plasma はレンダーターゲット上で変えられる設定を持つ Rust のプログラムです。[レンダラーガイド](@renderer-guide) がマニフェスト、プロトコル、共有メモリをカバーしています。

plg-addons = アドオン
    .p1 = rox の「アプリケーション > アドオン」では、掲載前にレビューされたワークスペース、レンダラー、プラグインを閲覧できます。「インストール」はパッケージをダウンロードし、一覧が示すサイズと SHA-256 で照合してから、ディスクから開いたファイルと同じ道に、同じカードで渡します。あなたが言うまで、何も適用もオンにもされません。
    .p2 = 「レンダラー」と「プラグイン」のタブにはサンドボックス内で動くパッケージが並び、各項目にネットワークへのアクセスが示されます。あなたの権限で動くパッケージは、その数を示すフィルターの奥にだけ現れ、そのフィルターはウィンドウを開くたびにオフに戻ります。
    .p3 = 同じ一覧が Web の [addons.rox.music](@addons) にもあり、各パッケージにインストール用のリンクがあります。リンクは rox のアドオンウィンドウをそのパッケージで開き、「インストール」を押すのはあなたに任せます。「更新を確認」がオンなら、rox は 1 日 1 回、そこからインストールしたものの新しい版を確かめます。

plg-write = 自分で書く
    .p1 = プラグインは JSON-RPC を、標準入出力を通じて 1 行に 1 メッセージで話すので、行を読み書きできる言語ならどれでも構いません。[プラグインガイド](@plugin-guide) がマニフェスト、サンドボックス、すべてのメソッド、タイムアウト、音声がプレイヤーへ届く仕組みをカバーしています。「プラグイン」ページの「プラグインガイド」ボタンは、今動かしているバージョン向けのそれを開きます。
    .p2 = 例は [リポジトリ](@plugin-examples) に 4 つあり、どれも標準ライブラリだけの Python で、どれもサンドボックスの中で使うものだけを求めて動きます。tones は正弦波の音とコードを生成し、何も求めず、プロトコルを学ぶための 1 つです。Internet Archive はオプションの部分をすべて使い、ホームの棚、ビュー、列、ラジオ、リンクを備えて実在のカタログに対して動き、届くホストを一覧にしています。Lyrics Folder は自分のトラックを持たず、設定で決める `.lrc` ファイルのフォルダーから、ライブラリ内のどのトラックにも歌詞を返します。Tone Lists は作成、名前の変更、編集ができるプレイリストを持つソースで、サービスの代わりにファイルへ保存します。
    .p3 = プラグインはプラグインフォルダーの中のフォルダーとして書きます。行にある「開発者モード」は、rox を終了するまで自分の編集を承認し、保存するたびにプラグインを再起動しますが、マニフェストが宣言する内容を変えるとやはりオフになります。隣のパッケージ化ボタンは、フォルダーを共有用の `.roxp` に書き出します。
    .p4 = `rox --check` はインストールと同じようにパッケージを読み、サンドボックスの段階、要求、カードをテキストで出力します。ウィンドウは開きません。プロトコルの新しい部分はそれぞれオプトインです。rox はプラグインの起動時に対応しているものを伝えるので、プラグインが古い rox なら拒むものを送る必要は決してありません。

plg-limits = プラグインが止まるところ
plg-limit-scope = プラグインが持ち込むのはソース、歌詞、タグ検索、アーティスト情報、メニューのアクションで、レンダラーは絵を描きます。どちらも音声を処理せず、rox のウィンドウでコードを動かさないので、DSP や新しい種類のパネルを加えていた foobar2000 のコンポーネントに相当するものはありません。
plg-limit-signin = サンドボックス内のプラグインは、ブラウザーを開くことも、キーリングを使うことも、ローカルのポートでログインを待つこともできません。rox はプラグインのリンクをクリックしたときにブラウザーで開くので、ログインはリンク、デバイスコード、または設定に貼り付けるトークンで行います。
plg-limit-python = スクリプトのプラグインには、そのマシンに Python 3 が要ります。たいていの Linux 環境にはありますが、Windows と macOS には普通ありません。
plg-limit-flatpak = Flatpak はホストにインストールされたプログラムを見られません。Python 3 は含んでいるので、標準ライブラリだけで足りるプラグインはそのまま動きます。それ以外は、プラグイン自身の `bin` フォルダーに同梱する必要があります。
plg-limit-macos = Finder や Dock から起動した Mac のアプリはシェルの PATH を受け取らないので、Homebrew で入れたプログラムは、「設定 > プラグイン」の「プログラムのフォルダー」に Homebrew のフォルダーを足すまで見つからないと表示されます。
plg-limit-windows = Windows では、フォルダーとして置いたネイティブのプラグインのファイルは、動いている間は入れ替えられません。フォルダーを更新する前にオフにしてください。パッケージなら不要です。新しい版は動いているコピーの隣に展開されます。

plg-closer = 1 つ試す
    .body = rox をダウンロードし、「設定 > プラグイン」で「プラグインを有効にする」をオンにして、「フォルダーを表示」を押し、[Internet Archive のサンプル](@plugin-archive) のフォルダーをそこにコピーしてください。必要なのはネットワークだけで、アカウントは要りません。Internet Archive 自身のホストにしか届きません。

## Stream

strm-title = rox のストリーミング: Subsonic、ラジオ、Icecast
    .description = rox が Subsonic サーバーとネットラジオを手元のファイルと並べて再生し、局の曲を巻き戻して保存し、スクロブルし、自分の出力を Icecast に配信する仕組み。
    .image-alt = rox のロゴと、その下に英語で「Music that isn't on your disk.」の一文。その下に、曲が横に並んだラジオ局のバッファ。再生位置はライブから 4 分 48 秒遅れ

strm-h1 = ディスクに無い音楽
    .lede = Subsonic サーバー、ラジオ局、プラグインのカタログが、手元のファイルと同じライブラリ、キュー、履歴に入ります。rox が再生しているものを Icecast サーバーに送り出すこともできます。

strm-server = ライブラリの中の Subsonic サーバー
    .p1 = 設定 > ライブラリを開き、ソースの下の追加を押して、Subsonic サーバーを選びます。アドレスとアカウントを入れて接続を押すと、rox がサーバーのカタログをライブラリに読み込みます。そのアルバムは手元のアルバムと並んで、並べ替え、絞り込み、検索ができます。Subsonic API に対応したサーバーなら使えます。Navidrome、Gonic、Airsonic などがそうで、複数追加することもできます。
    .p2 = 曲を再生するとき、rox はサーバーに元のファイルを求めます。トランスコードは頼みません。rox がデコードするのは、サーバーに置いたそのファイルです。
    .p3 = ハートとレーティングは双方向に同期します。前回の同期以降に変わったほうが反映され、両方が変わっていたら rox が優先されます。サーバーのプレイリストとラジオ局もカタログと一緒に入ってきます。再生を報告をオンにすると、サーバーは何が再生されているかを知り、スクロブルと同じしきい値で 1 回の再生として数えます。

strm-radio = ラジオ局
    .p1 = ストリームの URL を設定 > ラジオに貼り付けると、ラジオ局になります。ラジオ局を探すは [radio-browser](https://www.radio-browser.info) のディレクトリを検索し、ラジオ局をインポートは M3U、PLS、XSPF ファイルからリストを読み込みます。
    .p2 = ラジオ局には専用のパネルがあります。再生中は、局が知らせる曲がトランスポートに表示され、履歴とスクロブルにも入ります。

strm-rewind = ライブストリームを巻き戻す
    .p1 = rox は局の直近 15 分をメモリに保持するので、途中から聴き始めた曲の頭までシークで戻れます。一時停止しても接続は切れず、バッファは溜まり続けます。再生で止めたところから続き、ライブに追いつくで現在に戻ります。
    .p2 = どこまで遡れるかは、設定 > 再生のライブバッファで 30 秒から 12 時間の間で決めます。マシンのメモリの 10 分の 1 を超えて使うことはありません。一時停止から 30 分たつと rox は接続を切り、再生を押すと局のライブに入り直します。

strm-capture = 局が流した曲を残す
    .p1 = 設定 > ラジオでストリーミングソースの曲を保存をオンにします。局が最初から最後まで流した曲は、届いたままの形でフォルダーに書き出され、局名のタグが付き、見つかればカバーも隣に置かれます。ライブラリに追加でそのフォルダーをライブラリのソースにすると、曲はほかの曲と並んで現れます。
    .p2 = 曲の区切りは局が知らせるタイトルから取っていて、実際の音声とは数秒ずれます。そのため、保存した曲に前の曲の終わりが付くことがあります。ライブバッファより長い曲は保存されないので、ミックスやポッドキャストはそのまま放送に残ります。

strm-plugins = それ以外は、プラグインで
    .body = rox が単体では知らないソースを、プラグインが持ち込みます。カタログを閲覧して検索し、そこから再生し、コレクションをライブラリと同期させておくこともできます。プラグインのライブストリームには、ラジオ局と同じ一時停止と巻き戻しが付きます。[プラグインの仕組み](/plugins)。

strm-scrobble = スクロブル
    .body = Last.fm、Libre.fm、ListenBrainz は設定 > 連携に組み込まれていて、しきい値を 1 つ共有します。その曲をどれだけ再生したら 1 回と数えるか、という値です。ラジオ局の曲は、局が知らせたとおりにスクロブルされます。プラグインの曲は、プラグインが対応を宣言していて、そのスイッチをオンにしたままのときだけスクロブルされます。

strm-out = 送り出す
    .p1 = 設定 > 連携の末尾にある Icecast に配信は、rox をソースクライアントにします。[Icecast](@icecast) サーバーに自分から接続し、再生中の音を 96 から 320 kbps の MP3 で、曲ごとのアーティストとタイトルつきで送ります。マウント、リスナー、ネットワーク側はすべて Icecast の領分です。
    .p2 = 配信の音は ReplayGain、クロスフェード、イコライザーの後、音量スライダーの前で取り出します。そのため、手元の音量がいくつでも、リスナーには処理済みの音がフルレベルで届きます。サーバーに接続できないときは 5 秒ごとに再試行し、ローカルの再生は止まりません。ソケットと、フロントエンドが使うイベントについては[コントロールのページ](/control)を見てください。

strm-limits = 対応していないこと

strm-limit-hls = HLS ストリームは再生できません。ラジオ局は、http か https の連続した 1 本のストリームである必要があります。

strm-limit-offline = サーバーとプラグインの曲は、オフライン再生のために保存されません。カタログはネットワークが無くても閲覧できますが、音声は曲が始まるときに取得します。

strm-limit-transcode = Subsonic サーバーにトランスコードを頼むことはなく、ビットレートの設定もありません。回線が遅くても、ほかの曲と同じく完全なファイルを受け取ります。

strm-limit-out = 配信は、Icecast への MP3 です。「暗号化接続」をオンにすると TLS で送ります。Opus や FLAC の配信、AirPlay、Chromecast、DLNA への出力はありません。

strm-aside = どれも rox のアカウントは通りません。そんなものは無いからです。ここにあるサービスはどれも自分で選んだサーバーで、認証情報はあなたのマシンに置かれます。

strm-closer = サーバーに向ける
    .body = rox は無料のオープンソースで、Linux、macOS、Windows のそれぞれにビルドがあります。ネットワークに何を送るかは、[rox の作り方](/how-rox-is-made)にすべて書いてあります。

## Setups

setup-title = rox の組み方: タグ付けの机、ミニプレーヤー、ビジュアルの装置
    .description = 1 つの用途に合わせた rox の 6 通りの組み方。タグ付けの机、リスニングルーム、ミニプレーヤー、ビジュアルの装置、リモコンで動かすプレイヤー、持ち運べるコピーと、それぞれに必要なパネル、ウィンドウ、設定。
    .image-alt = rox のロゴと、その下に英語で「Six ways to set it up.」の一文。その下に、タグ付けの机のライブラリの健全性パネル。タグが全部そろった曲の割合と、各項目に欠けているもの

setup-h1 = 6 通りの組み方
    .lede = rox はパネル、ウィンドウ、レイアウトで組み立てるもので、同梱のワークスペースは出発点です。以下の組み方はそれぞれ 1 つの用途に向けたもので、必要なパネル、ウィンドウ、設定をまとめてあります。

setup-tag = タグ付けの机
    .p1 = まず、ライブラリメニューの下にあるライブラリの健全性から始めます。コレクション全体で何が欠けているかを数えます。タイトル、アーティスト、アルバム、ジャンル、年、カバーアート、アルバムのトラック番号の抜け、重複、ReplayGain、ソート名です。タイルのこれらを表示を押すと、その数の元になった曲が一覧に出ます。
    .p2 = 曲を選んでタグを編集を選ぶか、Alt+Enter を押します。テーブル表示では、ファイル 1 つが 1 行になります。推測は `%artist% - %title%` のようなパターンでファイル名からフィールドを埋め、検索と置換は正規表現が使えます。検索は曲を [MusicBrainz](@musicbrainz) と照合し、書き込む前に 1 つずつ確認を求めます。保存はどれもコピーに書き出し、読み戻して検証してから元のファイルと置き換えます。
    .p3 = 仕上げはファイル名を変更です。既定のパターンは `%albumartist%/%album%/%track% - %title%` で、パターン中の `/` はライブラリのルートからフォルダーを作ります。
    .tiles-alt = ライブラリの健全性。リングはタグが全部そろった曲が 30% であることを示し、バーはタイトル、アーティスト、アルバム、ジャンル、年を扱い、タイルはジャンル、年、レーティング、ソート名、ReplayGain、テンポのない曲を数えます。ボタンでそれらの曲を一覧にしたり、空欄を埋めたりできます。
    .form-alt = アルバム 1 枚分の曲を開いたタグエディターのフォーム。アーティスト、アルバムアーティスト、アルバム、年は値が 1 つずつで、タイトルとトラック番号は「複数の値」と表示されている。

setup-listen = リスニングルーム
    .p1 = Default ワークスペースには、専用のボタンの先に Cinema レイアウトがあります。パネルを外して、Milkdrop、同期歌詞、カバーを載せた 1920 x 1080 のキャンバスに切り替わり、ライブラリはポインターが下の端に着くと開く引き出しに入ります。同じボタンで元に戻ります。
    .p2 = Milkdrop は `.milk` プリセットを再生し、rox には独自のプリセットが 18 個付いています。プリセットのウィンドウに手に入れる価値のあるパックが 3 つ挙げてあり、プリセットのフォルダにはすでに持っているフォルダーを指定できます。もっと静かな部屋が Diffuse で、再生中のアルバムがそのカバーのぼかしの上に載り、ライブラリは右の引き出しにあります。
    .alt = Cinema レイアウト。Milkdrop のプリセットが、再生中のアルバムのカバーの後ろでウィンドウいっぱいに広がり、下にシークバー、スペクトラム、波形が並んでいます。

setup-mini = 画面の隅に
    .p1 = 同梱のワークスペースのうち 6 つにはミニレイアウトがあり、メニューバーのミニプレーヤーのボタンで、それとフルのレイアウトを切り替えます。レイアウトは自分のウィンドウサイズを覚えているので、ミニは最後に使った大きさで戻ってきます。Llama のミニは 510 x 216 の細い帯で、Metro のミニは操作ボタンつきの 320 x 440 のカバーです。
    .p2 = 設定 > アプリケーションのミニプレーヤーを最前面にをオンにすると、ほかのウィンドウの上に出たままになります。Wayland では、KWin と、Flatpak 以外でのインストールが必要です。
    .metro-alt = Metro のミニレイアウト。曲名の上にアルバムカバー、その下にシークバーと 3 つの再生ボタン。
    .llama-alt = Llama のミニレイアウト。流れる曲名、スペクトラムの横の小さなカバー、シークバー、再生ボタン、音量スライダー。

setup-stage = ビジュアルの装置
    .p1 = レイアウトにキャンバスのパネルを置き、画像、テキスト、シェーダー、ライブのパネル、レンダラーで絵を組み立てます。ステージは 1920 x 1080 から始まります。バンド、レベル、オンセット、ビートなどのシグナルを音声から作り、アイテムの位置、回転、スケール、不透明度にルートします。デザインモードがオンなら、切り離すでパネルが独立したウィンドウになります。子ウィンドウも枠なしにするをオンにして OS のウィンドウ枠と子ウィンドウのタイトルバーをオフにすると、そのウィンドウは枠がまったく無くなります。
    .p2 = Windows と macOS では、パネルを別のプログラムにそのまま渡せます。パネルの設定にある Spout に送信、または Syphon に送信で、背景を透明にして OBS に表示され、rox を最小化しても送り続けます。歌詞、カバーアート、曲情報、スペクトラム、シェーダーのパネルはどれも送れます。Linux には同等のものが無いので、そこでは OBS が切り離したウィンドウをキャプチャします。
    .alt = キャンバスレイアウトのデザインモード。カバーアートのアイテムが選択されてハンドルが出ており、キャンバスのインスペクターには全アイテムが並び、その下に選択中のアイテムのアンカー、位置、サイズが出ています。

setup-remote = リモコンで動くプレイヤー
    .p1 = rox は起動した瞬間からローカルソケットで待ち受けていて、ソケットを開けるものなら何でも操作できます。ステータスバーのウィジェット、ストリームデッキ、タイマーで動くスクリプトなど。メディアキーは Linux では MPRIS 経由、Windows と macOS ではシステム自身のコントロール経由で届きます。トレイに残すをオンにすると、ウィンドウをすべて閉じても音楽は鳴り続けます。
    .p2 = プロトコル、rox が押し出すイベント、MCP サーバーについては[コントロールのページ](/control)にあります。

setup-portable = スティックに入れて持ち歩くプレイヤー
    .body = 設定 > アプリケーションでポータブルモードをオンにすると、rox は設定、ライブラリ、キャッシュを実行ファイルの隣の `rox-data` フォルダーにコピーし、次回の起動からそのフォルダーで動きます。実行ファイルの隣に `portable` という名前の空のファイルを置いても同じことになり、`--portable` を付ければ 1 回だけそうなります。インストーラーの要らないビルドは[ダウンロードのページ](/download)にあります。

setup-share = 誰かに渡す
    .p1 = ワークスペースメニューの「ワークスペースをエクスポート」を選ぶと、いま画面にある見た目のレイアウト、パレット、フォント、画像、シェーダー、シグナルと、カード用のスクリーンショット最大 6 枚を収めた `.roxw` ファイルが 1 つ書き出されます。保存済みのワークスペースは、設定 > ワークスペースのその行にあるエクスポートから書き出せます。ほかの人の見た目から始めたものは、元の作品を記した派生版として書き出されます。
    .p2 = 手元に残るものもあります。ライブラリ、キーマップ、ウィンドウのサイズとピン、そしてパネルを別のプログラムに送るスイッチです。プラグインとレンダラーはファイルに名前が記されていて、誰かがそれを開くと、rox が探すことを申し出ます。

setup-closer = 同梱のものから始める
    .body = rox には { workspace-count } 個のワークスペースが付いていて、このページの下端のバーを使えば、サイトをそのどれにも切り替えられます。

## /benchmarks

benchmarks-title = rox とほかの音楽プレイヤーのベンチマーク
    .description = Linux と Windows の rox とほか 10 本の音楽プレイヤーの起動時間、メモリ、アイドル時 CPU、初回取り込みを、1 万曲と 6 万曲で計測。全計測を CSV でダウンロードできます。

benchmarks-h1 = rox の実力を測る
    .lede = Linux の 7 本と Windows の 5 本を、1 万曲と 6 万曲で、SSD と HDD の両方を使って測りました。どれも私が 1 台の PC で、同じ手順で動かしています。システムとライブラリを選んで、プレイヤーにカーソルを合わせると各回の計測が見られます。

# 次の 5 つは、それぞれ 1 つの指標の節。見出しは上のブロックにある指標の名前。
benchmarks-window = プレイヤーを起動してから最初のウィンドウが出るまで。ライブラリは取り込み済みなので、普段の起動で毎回かかる時間です。
benchmarks-loaded = ウィンドウが出ただけでは、まだ使えるプレイヤーとは言えません。起動から、CPU 使用が 1 コアの 5% 未満でディスクからの読み取りが 1 MB 未満の状態が最初に 3 秒続く、その始まりまでを測ります。
benchmarks-memory = 起動の 30 秒後、ライブラリを読み込んで何も再生していないときのメモリ。Linux ではプレイヤーが起動する全プロセスの PSS、Windows ではプライベートワーキングセットです。測り方が違うので、比較は同じシステムの中でしてください。
benchmarks-idle = ウィンドウを出して何も再生していない 30 秒間に、プレイヤーが使う 1 コアに対する割合。何もしていないのに再描画やポーリングを続けるプレイヤーは、ここに表れます。この 30 秒は読み込みの直後に始まるので、プレイヤーがそこまで後回しにした処理も含まれます。rox はこの間に全アルバムの保存済みサムネイルを確認するため、値はライブラリとともに大きくなります。それが終われば、6 万曲で 1 コアの 0.002% です。
benchmarks-import = プレイヤーに初めて見るライブラリを指定します。CPU とディスクが 10 秒間静かになったところで時計を止めます。音楽ファイルは事前にメモリから追い出してあるので、どのプレイヤーもドライブから読みます。読む中身は同じではありません。カバーを飛ばすものもあれば、全部の曲を見つけられないものもあります。

# 各グラフの上の 1 行。$value は rox の値、$rank は benchmark-rank、$player は隣の順位のプレイヤー、$other はその値。
benchmarks-verdict-first = rox: { $value }、{ $rank }。次点は { $player } の { $other }。
benchmarks-verdict-behind = rox: { $value }、{ $rank }。上にいるのは { $player } の { $other }。

benchmarks-reads = 取り込みで何を読むか
    .body = 速く終わっても曲を取りこぼす取り込みは、終わったとは言えません。各プレイヤーの初回取り込みをもう一度、読み取り量と取り込めた曲数とあわせて示します。Linux は SSD よりも HDD で先読みを大きく取るため、同じ取り込みでも HDD からの読み取り量は多くなります。
    .time = 取り込み
    .cpu = CPU 時間
    .read = ドライブからの読み取り量
    .tracks = 見つかった曲数

benchmarks-method = どう測ったか
benchmarks-method-machine = **マシン。** Ryzen 9 5950X の PC で、Linux と Windows 11 を動かしています。Linux では、ネットワークもサウンドサーバーもない 1920x1080 の Wayland 画面でプレイヤーを動かしました。Windows では、5120x1440、240 Hz の画面で動かしました。
benchmarks-method-libraries = **ライブラリ。** 大きいほうは 59,879 曲。小さいほうは、そこから無作為に選んだ 812 個のフォルダーを丸ごと使った 1 万曲です。容量は 107 GB で、MP3 が 79.4%、M4A が 13.6%、FLAC が 7.0% です。
# 文の後には .all、.both、.one のどれか 1 つが続き、その後に .linux が続く。$system は Linux か Windows。
benchmarks-method-drives = **ドライブ。** SSD と HDD で、同じファイルを入れています。
    .linux = Linux では、小さいほうのライブラリの SSD と大きいほうの SSD は別々の 2 台の NVMe ドライブで、2 台目は暗号化されています。
    .windows = Windows では、SSD は USB 接続の外付けドライブです。
    .all = どのプレイヤーも、両方のライブラリを両方のドライブで測りました。
    .both = { $system } では、どのプレイヤーも両方のライブラリを両方のドライブで測りました。
    .one = { $system } では、小さいほうのライブラリを SSD に、大きいほうを HDD に置きました。
benchmarks-method-launches = **起動。** 各値は、ライブラリを取り込み済みの状態で 5 回起動した中央値です。どのグラフでも、プレイヤーにカーソルを合わせると 5 回すべてが見られます。
benchmarks-method-imports = **取り込み。** 新しいプロファイルに対して各 1 回です。Linux では、起動した時点から時計を始めます。Windows ではプレイヤーをあらかじめ開いておき、スキャンが始まった時点から測ります。
# $versions はプレイヤー名とバージョン番号の一覧。
benchmarks-method-versions = **バージョン。** { $versions }。

benchmarks-data = データ
    .summary = プレイヤー、システム、ライブラリ、ドライブの組み合わせごとに 1 行。このページのすべてのグラフの元になる中央値に、取り込みの値と各プレイヤーのバージョンを加えたものです。
    .runs = 計測 1 回につき 1 行。5 回の起動それぞれと取り込みを、タイムスタンプ付きで収録しています。

## How rox is made

made-title = rox の作り方
    .description = rox を何で書いているか、どうテストし、計測し、リリースしているか、ネットワークに何を送るか、そして誰が書いているか。

made-h1 = rox の作り方
    .lede = rox は、Linux、macOS、Windows 向けの 1 つの Rust コードベースで、公開リポジトリから AGPL のもとでリリースしています。このページでは、中身、ビルドがあなたの手元に届くまで、ネットワークに何を送るか、そして誰が書いているかを説明します。

made-who = 1 人で、AI ツールと
    .p1 = rox を書いているのは 1 人で、AI ツールを使って書いています。自分が使いたい音楽プレイヤーとして作っていて、1 人でもリリースのペースを保ち、フィードバックにすぐ応えられるのは、そのおかげです。プロダクトも UX も私のもので、入るものはまず自分のライブラリで動かします。
    .p2 = それが受け入れられないなら、それでかまいません。プルリクエストは歓迎です。手で書いたものでも、自分のエージェントで書いたものでも、レビューは同じ扱いをします。

made-stack = 何でできているか
    .p1 = インターフェースは [gpui](@gpui) です。[Zed](@zed) エディターを支える、GPU で描画するツールキットで、1 つのリリースに固定し、上流がまだ出していないものが rox に必要なところは、ツリーの中でパッチを当てています。ブラウザーエンジンは入っていません。
    .p2 = デコードは Symphonia で、Opus、WavPack、Monkey's Audio、Musepack には純粋な Rust の別のデコーダーを使います。出力は cpal を通り、排他モードは ALSA、WASAPI、CoreAudio に対して書いてあります。ライブラリは SQLite のファイルで、メモリ上でカラムに読み込むので、並べ替えも検索もディスクには行きません。タグの読み書きは Lofty です。Milkdrop は libprojectM で、ソースからビルドしてリンクしています。

made-measure = 測って、書き残す
    .p1 = [ベンチマーク](/benchmarks) は私が作ったものです。1 台のマシンで 11 本のプレイヤー (Linux で 7 本、Windows で 5 本) を、同じ 2 つのライブラリと同じハーネスで測っています。全計測はそのページに CSV ファイルで置いてあります。
    .p2 = リポジトリには独自のスケールベンチがあり、生成した 100 万曲のライブラリを読み込み、検索し、絞り込み、並べ替えます。

made-gates = コミットからダウンロードまで
    .p1 = プルリクエストと main へのプッシュはすべて、Linux 上でフォーマットを確認し、警告をエラーとして lint にかけ、テストスイートを通します。リリースは緑の main から始まります。3 つのプラットフォーム向けにビルドし、macOS と Windows のビルドに署名し、macOS のほうは公証して、すべてのファイルにチェックサムを公開します。rox の中のアップデーターは、チェックサムが合わないダウンロードを拒否します。
    .p2 = リリース候補も同じ手順を通り、プレリリースとして公開されます。リリース候補も含めるをオンにしたときだけ、手元に届きます。

made-sandbox = アドオンはサンドボックスで動く
    .body = プラグインもレンダラーも別のプログラムで、rox はそれをサンドボックスの中で起動します。Linux では Landlock と seccomp、macOS では Seatbelt のプロファイル、Windows では AppContainer です。そのカードに書かれていない限り、ファイルを読むことも、ネットワークに出ることもできず、あなたがオンにするまでは何も動きません。オンにすると、中にあるファイルがハッシュ単位でそのまま承認されるので、ファイルが 1 つでも変わればまたオフに戻ります。詳しくは[プラグインと、それが持ち込むもの](/plugins)にあり、Windows にある 2 つの穴も書いてあります。

made-network = 何を送るか
    .p1 = rox にアカウントはなく、テレメトリもクラッシュレポートもありません。手元のファイルの再生と閲覧が、ネットワークに触れることはありません。
    .p2 = 新しいリリースがあるかを GitHub に 1 日 1 回問い合わせます。これはようこそウィンドウと設定からオフにでき、あなたが言うまで何もダウンロードしません。歌詞、カバー、タグの検索が走るのは、あなたが求めたときだけです。ただし、歌詞の「曲の開始時に検索」や「足りないカバーを提案」をオンにすると、再生中にも検索します。スクロブル、Subsonic サーバー、ラジオ局、プラグインは、それぞれあなたが接続したサービスと通信します。
    .p3 = 似た曲の元になる音響分析はあなたのマシンで動き、コントロールソケットもローカルです。AI 機能と MCP サーバーは、あなたがオンにするまでオフです。

made-languages = 10 の言語
    .body = アプリとこのサイトは、英語、ドイツ語、フランス語、イタリア語、スペイン語、ブラジルのポルトガル語、ロシア語、ウクライナ語、日本語、簡体字中国語で出しています。翻訳に文字列が足りないとき、違う変数の名前が書かれているとき、その言語に必要な複数形が欠けているときは、テストが失敗します。翻訳は [Weblate](https://hosted.weblate.org/projects/rox/app/) で編集し、プルリクエストとして届きます。

made-licence = ライセンス
    .body = rox は [GNU AGPL バージョン 3](@license) のもとの自由なソフトウェアです。libprojectM は LGPL で、ソースを入手できる形でリンクしています。同梱のフォントとアイコンは、それぞれのライセンスをリポジトリの隣に置いています。[ソース](@repo)はすべてそこにあり、依存先へのパッチも含まれます。

made-closer = 読むか、動かすか
    .body = [リポジトリ](@repo)には、コード、issue、プラグインとレンダラーのガイドがあります。ビルドはダウンロード 1 つです。
