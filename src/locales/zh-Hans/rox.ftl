# rox.music，简体中文。
#
# 从 en-CA 镜像而来。这里缺的东西在运行时会静悄悄回退到英文，所以缺口是在
# scripts/check-locales.ts 里暴露出来的，而不是在页面上。
#
# 产品名保持原样：rox、foobar2000、CaTRoX、NekoRoX、MusicBee、Mp3tag、
# ReplayGain、gpui。翻译的是别人读的东西，不是别人点的或者输入的东西。
#
# “library” 一律译成“媒体库”，因为应用自己就是这么叫的
# （crates/rox-i18n/locales/zh-Hans：panel-title-library、settings-page-library、
# settings-storage-section-library、menu-section-library 全是媒体库）。在站点上
# 读到这个词的人，应该能在设置里找到同一个词。唯一的例外是 best-lede 里的
# “曲库”，那说的是流媒体服务的曲目目录，跟 rox 索引出来的东西不是一回事，
# 而英文只有一个 library 可用，中文能分就分。
#
# 中西文之间留一个半角空格：rox 的、{ $stars } 颗星、常驻 180 MB、采用 AGPL。
# 全文都是这么排的，请不要在某一条上破例。标点用全角，引号用“”，数字保持
# 半角。
#
# 数量词：量词前面的 2 写作“两”，不是“二”，见 workspace-count。

## 页面框架

skip-to-content = 跳到正文

nav-home = rox 主页
nav-main = 主导航
nav-download = 下载
nav-workspaces = 工作区
nav-addons = 附加组件
nav-more = 更多
nav-github = rox 的 GitHub
    .stars = rox 的 GitHub，{ $stars } 颗星

language-picker = 语言
# 语言菜单的最后一行，也是唯一会离开本站的一行。它指向 Weblate 项目，在那儿
# 缺一门语言是读者可以自己动手补上的事，而不是提个请求等别人做。
language-missing = 找不到你的语言？
theme-toggle = 切换主题
    .label = 在浅色和深色主题之间切换

# 固定在窗口底部的那条栏。它选择给页面上色的工作区，以及浅色还是深色。
bar-group = 页面外观
bar-workspace = 工作区
bar-previous = 上一个工作区
bar-next = 下一个工作区
bar-shuffle = 随机选择工作区

# Read by a screen reader after the workspace's name on the button in the bar
# that opens the large view of all nine.
bar-browse = 浏览工作区

# The button in the large view that puts the site in the workspace on show.
bar-apply = 使用这套工作区

# Shown in place of bar-apply, and on the hover card, when the workspace on
# show is the one the site is already in.
bar-applied = 使用中

bar-close = 关闭

# One line each on the card that appears over a workspace's colour chip in the
# bar. Short enough to sit under the name in a narrow card.
bar-line-default = rox 开箱时的样子：半透明表面，封面染色关着。

bar-line-foobar = 经典的 foobar2000 布局。不透明、密集，菜单栏还在老地方。

bar-line-catrox = 重建的 CaTRoX foobar2000 皮肤。

bar-line-llama = 你记忆里的 Winamp。Tahoma、深色、没有窗口装饰。

bar-line-metro = 扁平面板，封面染色开着，调色板跟着封面走。

bar-line-phosphor = 全等宽，一个碰巧能放音乐的终端。

bar-line-critters = 整个应用变成 1 位印刷品，每个表面都做了抖动。

bar-line-diffuse = 只有正在播放的专辑，铺在它自己封面的柔和底色上。

bar-line-evergreen = 媒体库的主页，右侧是“正在播放”。

footer-credit = rox 由 [Andrew Lake (zealsprince)](@author) 用 Rust 在 [gpui](@gpui) 上开发，那是 [Zed](@zed) 背后的 UI 框架。自由开源，采用 [AGPL-3.0](@license)。
footer-nav = 页脚
footer-source = 源码
footer-irc = IRC
footer-irc-direct = 直连
footer-irc-web = 网页聊天
footer-discord = Discord
footer-bug = 报告问题
footer-translate = 一起来翻译

## 网站本身

# 给搜索引擎看的标题，不是给人读的那句。“要是 foobar2000 生在今天”是更好的
# 句子，它留在 h1 和社交卡片上，那是人读的地方。没人会把它敲进搜索框。
#
# 这一条瞄准的是“foobar2000 替代品”，rox 真有机会赢的那个词。“Linux 音乐
# 播放器”打不过二十年的清单文章，去追它还会赔上唯一能转化的那个词。英文是
# 59 个字符，正好在 Google 的显示宽度里；中文按同样的预算算，只是一个汉字在
# 那个宽度里差不多顶两个字符，所以这行现在折合 52 个单位。要腾地方，去掉一个
# 平台名是最便宜的办法。
site-tagline = rox - Linux、macOS 和 Windows 上的原生音乐播放器

# 160 个字符以内，否则 Google 会从句子中间切断。平台名标题里已经有了，省下来
# 的位置留给标题说不了的东西。同样按汉字折合两个字符算。
site-description = 面向大型、精心整理过标签的本地媒体库的原生播放器。面板自己拼，主题作为文件分享，成批改标签也放心，六万首曲目下依然快。自由开源，不用账号，没有安装程序。

# static/social/ 下面那四张社交卡片，每种语言用的都是同一张图，而图里那句话是
# 印在画面上的英文。所以这里的 alt 必须照实说图上写的是什么，并且说明那是英文，
# 否则读屏用户会以为图上写着中文。download-title、workspaces-title 和 viz-title
# 的 .image-alt 同理。
social-image-alt = rox 标志，下面是英文原句：the music player you want to use。再下面是显示专辑封面和播放列表的 rox 播放器

# 随附工作区的数量，写成汉字。句子中间夹一个十以下的阿拉伯数字，读起来像参数
# 表；哪些数字写成汉字是每种语言自己的决定，所以放在这里做。每一句提到数量的
# 话都写 { workspace-count }，并把 $count 传进来。
#
# 注意 [2] 是“两”不是“二”：所有调用点后面都紧跟量词（“套工作区”），而中文在
# 量词前面只能用“两”，“二套工作区”是错的。
workspace-count = { $count ->
    [1] 一
    [2] 两
    [3] 三
    [4] 四
    [5] 五
    [6] 六
    [7] 七
    [8] 八
    [9] 九
   *[other] { $count }
}

## 结构化数据里的说法

app-feature-panels = 可组合的面板界面，能弹出为独立窗口
app-feature-workspaces = 可分享的工作区，带布局、调色板和外观
app-feature-tagging = 深度标签编辑，原子写入与批量修改
app-feature-gapless = 无缝播放
app-feature-dsp = 均衡器、交叉淡化和 ReplayGain
app-feature-exclusive = 独占位完美输出
app-feature-lyrics = 同步歌词
app-feature-scrobbling = Last.fm、ListenBrainz 和 Libre.fm scrobble
app-feature-radio = 可以回拨的网络电台，带直播缓冲
app-feature-subsonic = Subsonic 和 OpenSubsonic 曲库同步

## 首页

# _..._ 标出用外观颜色排出来的那一段。要短：它单独占一行，字号非常大。
home-hero = 音乐播放器，_你想用的那一个。_
    .lede = rox 是一款免费、开源的音乐播放器，为大型本地媒体库而做：如果 foobar2000 诞生在今年，就是这个样子。用面板搭出窗口，再把整套配置存成一个文件分享出去。

# Foobar recreates the classic foobar2000 layout. For people coming from foobar2000.
home-hero-foobar = 音乐播放器，_像回到家一样。_
    .lede = 经典的 foobar2000 布局，在 rox 里重建：按艺术家和专辑筛选的列、密集的曲目表，菜单栏还在它一直待着的地方。它在 Linux、macOS 和 Windows 上原生运行，源代码开放。

# CaTRoX recreates a foobar2000 skin, ready to use as it comes.
home-hero-catrox = 音乐播放器，_皮肤已内置。_
    .lede = CaTRoX 是那套解压就能得到一个成品播放器的 foobar2000 皮肤。rox 自带重建后的这套布局：画成 CD 的封面、左侧的标签字段、按专辑分组并带评分圆点的曲目。不需要再装别的东西。

# Llama is shaped like Winamp. For people who miss it.
home-hero-llama = 音乐播放器，_陪你长大的那一个。_
    .lede = Llama 就是 rox 里的 Winamp：一台像素画成的播放器，带均衡器条，播放列表停靠在下面。它打开时和当年一样小，按一个键就放大一倍。你的 Milkdrop 预设也能跑。

# Metro: flat panels whose palette follows the cover that's playing.
home-hero-metro = 音乐播放器，_染上专辑的颜色。_
    .lede = Metro 是扁平面板和宽松行距，开着 rox 的封面染色，整套调色板跟着正在播放的封面走。专辑排成一面封面墙，旁边是正在播放的艺术家的简介。

# Phosphor is a green terminal. Keep "20XX" as it is, a placeholder year.
home-hero-phosphor = 音乐播放器，_为 20XX 年而生。_
    .lede = Phosphor 把一切都排成等宽字，黑底绿字：一个碰巧能放音乐的终端。在它下面，rox 是一个原生的 Rust 应用，脚本或状态栏可以通过本地套接字控制它。

# Evergreen looks like the streaming app people already use, and plays your own library.
home-hero-evergreen = 音乐播放器，_无需订阅。_
    .lede = 在 Evergreen 里，rox 给你自己的媒体库一个主页，布局像流媒体应用：几排最近听过的和新加入的，右侧是“正在播放”。绿色会带上每张封面的色调。

# Critters runs shaders driven by the music over the whole window.
home-hero-critters = 音乐播放器，_有脉搏。_
    .lede = Critters 把整个播放器印成 1 位：每一块表面上的有序抖动会跟着超低频压碎，还有一面随歌移动的噪点墙。它是用 rox 自带的着色器和音频信号做出来的，所以你也能写一个类似的。

# Diffuse shows only the playing album.
home-hero-diffuse = 音乐播放器，_始终聚焦。_
    .lede = Diffuse 把 rox 精简到只剩正在播放的专辑，浮在它自己封面晕开的柔光上。媒体库、队列和歌词放在右边缘的抽屉里，指针停着不动时按钮会淡出。

# 简介旁边的截图会拆成一个个面板，接缝上的圆形按钮让相邻的两个面板互换位置。
home-stage = 一个可以拆开的 rox 工作区
home-stage-edit = 移动面板
home-stage-reset = 重置面板
home-stage-swap =
    .x = 左右互换
    .y = 上下互换

home-library = 再大的库也一样快。
    .lede = 在同一台机器上测的，和你可能会改选的那些播放器放在一起。

home-queue = 一个队列，装下你所有的音乐。
    .body = 从你硬盘上的一个 FLAC 开始。再从你的 Subsonic 服务器排进一张专辑。其他来源的音乐，装个插件就能播放。它们在 rox 里一首接一首地播放。
    .next = 队列放完后，“继续播放”会挑一些你冷落了的曲目。把“播放顺序”设成“相似”，每首歌后面都会跟一首听起来像它的。分析在你自己的电脑上进行。
home-queue-plugins = 插件是怎么工作的
home-queue-addons = 找附加组件

# Five tabs, each pairing a short story with a real file, command or settings
# dialog from rox. The value of home-int names the section for screen readers.
# Names in code (plugin.json, rox-mcp, rox ctl, file paths) stay as they are.
home-int = 集成
    .tabs = 连接 rox 的几种方式

home-int-plugins = 插件
    .title = 接入你自己的来源。
    .body = 插件是一个小程序，给 rox 添加一个外部来源，比如某个服务的曲库和它的电台。它通过标准输入输出收发 JSON，所以用什么语言写都行。
    .trust = 每个插件安装时都是关闭的，并且在沙盒里运行。这一个只能访问它列出的主机，别的都不行。
    .more = 插件是怎么工作的
    .file = Internet Archive 示例，来自 rox 的仓库

# The lettered notes beside the manifest. Play Similar, Open in Browser, Copy
# Link and Download Original are labels in rox's own menus.
home-int-plugins-note =
    .entry = rox 用 python3 启动它，通过标准输入输出与它通信
    .network = 沙盒允许它访问的唯一主机
    .radio = 给它的曲目、专辑和艺人加上“播放相似曲目”
    .links = 加上“在浏览器中打开”和“复制链接”
    .action = 给它曲目的菜单加上 Download Original
    .pack = 连同脚本一起打包成一个 .roxp 文件

home-int-radio = 电台
    .title = 从头听这首歌。
    .body = 把流地址粘贴到“设置 > 电台”，或者从目录里挑一个电台。rox 把电台播出的内容留在内存里，所以你可以暂停，拖回这首歌开始的地方，准备好了再跳到直播。
    .capture = 打开“保存歌曲”，电台播完的每首歌都会带着标签存进一个文件夹。
    .more = 电台和直播缓冲
    .alt = 一个电台十五分钟的直播缓冲，画成一卷由歌曲组成的磁带，电台从右边的直播端进来。播放头停在正在播出那首的上一首的开头，落后直播四分五十八秒，下方是已经播完并存成文件的歌曲。

home-radio-fig =
    .buffer = 直播缓冲
    .live = 直播
    .jump = 跳到直播
    .play = 播放
    .pause = 暂停
    .capture = 保存歌曲
    .on = 开
    .off = 关
    .head = 播放头

# Notes under the Radio figure. Live Buffer is rox's own label.
home-int-radio-note =
    .buffer = 直播缓冲默认保留 15 分钟，可以在“设置 > 播放”里设为 30 秒到 12 小时
    .marks = 歌曲标记来自电台报出的标题，所以可能有几秒的偏差
    .capture = 保存歌曲保留的是电台自己的字节，所以 MP3 流存下来的就是 MP3 文件。你开始收听时正在播的那首会被跳过

home-int-subsonic = Subsonic
    .title = 你的服务器，挨着你的文件。
    .body = 在“设置 > 媒体库”下添加 Navidrome、Gonic 或任何其他 Subsonic 服务器。它的专辑会并入你的媒体库，红心和评分会同步回去，rox 播放的是原始文件，从不转码。
    .more = 媒体库里的服务器

# rox's own Add a Subsonic Server dialog, redrawn. Every label and placeholder
# is the one rox shows, so match rox's translation where it has one.
home-int-dialog = 添加 Subsonic 服务器
    .note = 适用于任何支持 Subsonic API 的服务器
    .name = 名称
    .name-hint = 家里
    .server = 服务器
    .login = 登录
    .user = 用户名
    .password = 密码
    .connect = 连接
    .cancel = 取消
    .add = 添加

home-int-dialog-note =
    .where = 设置 > 媒体库，“来源”下的“添加”
    .rest = 服务器地址，末尾不要加 /rest
    .vault = 密码存在 accounts.json 里，从不写进 settings.json

home-int-mcp = MCP
    .title = 让助手来操作播放器。
    .body = `rox-mcp` 随应用一起装好，把播放器作为工具交给 Claude 或任何 MCP 客户端：搜索媒体库，读取和填充队列，操作播放控制。它默认关闭，要先在“设置 > 应用”里打开“启用 AI 功能”，再打开“启用 MCP 服务器”。
    .more = MCP 和控制套接字
    .config = 设置 > MCP > 客户端配置
    .path = rox 在 macOS 的“应用程序”里的路径。设置页会填上你这份安装对应的路径。
    .tools = 工具
    .plugins = 这四个需要“允许 MCP 客户端使用插件”

home-int-ipc = IPC
    .title = 在 shell 里操作播放器。
    .body = rox 监听一个本地套接字（Windows 上是命名管道），接受以你的身份运行的任何程序发来的 JSON-RPC。不会打开任何端口。`rox ctl` 是它的开发者命令行，默认关闭，要先在“设置 > 应用”里打开“启用 rox ctl”。之后每次调用就是一条命令，`--json` 把原始回复交给脚本。
    .more = 控制与自动化
    .file = rox ctl，录制时 Tones 示例插件的曲目已经同步进了媒体库
    .method = 套接字方法

# Notes under the IPC session. Enable rox ctl and Control Socket are rox's own
# labels.
home-int-ipc-note =
    .gate = 默认关闭。“启用 rox ctl”在“设置 > 应用”的“控制套接字”下
    .check = rox 每条命令都会检查这个开关，所以关掉之后下一条命令就会被拒绝
    .socket = 不管开关如何，套接字都为 rox-mcp 和任何其他 JSON-RPC 客户端提供服务

# 三个标签页，各有一张读者可以拖动的图。它们都不会发声。home-sound 的值还会用大字
# 沿这一部分的侧边排出来。
home-sound = 音频
    .tabs = 音频功能

# Link under the ReplayGain and Output tabs to the page about ReplayGain.
home-sound-page = ReplayGain 与位完美输出

home-eq = 均衡器
    .title = 调准你的耳机。
    .body = 在 AutoEq 里找到你那副耳机，从针对这个型号测出的校正开始。压一压刺耳的高频，或者给底鼓加一点分量。把结果存成预设。
    .bands = 十个频段，每个最多上下各调 12 dB。可以把一个拖到 20 Hz 到 20 kHz 之间的任意频率，在它上面滚动滚轮可以让它变宽或变窄。
home-eq-presets = EQ 曲线示例
home-eq-preset =
    .loudness = 响度
    .vocals = 人声
    .flat = 平直
home-eq-plot = 十个频段合成的频率响应
home-eq-hint = 拖动一个频段看响应。增益单位为 dB，频率单位为 Hz。

# Crossfeed and stereo width, from the Spatial part of the equalizer window.
home-space = 空间音频
    .title = 听见舞台在前方。
    .body = 耳机会把声像打到最左的吉他全放进左耳，右耳什么都没有。交叉馈送让每一侧收到一点另一侧的声音，晚 0.26 ms，并在 700 Hz 低通，于是舞台移到你前方。宽度把混音向单声道收窄，或者展开到原来之外。
    .surround = 要虚拟环绕声，可以选均衡器窗口里内置的八个 HeSuVi 配置之一，或者从 WAV 文件载入你自己的脉冲响应。

# A phase scope (goniometer) plots left against right. It heads the drawing.
home-space-scope = 相位示波器

home-space-correlation = 相关性

home-space-crossfeed = 交叉馈送

home-space-width = 宽度

home-space-plot = 交叉馈送和宽度处理之后，示例混音的相位示波器

home-space-hint = 一段示例混音：一个声部声像打到最左，一个打到最右，一个在中央。单声道会竖直站立，相关性为 +1 表示两侧是同一个信号。

home-fade = 交叉淡化
    .title = 专辑之间淡入淡出。
    .curve = 下一首在上一首淡出的同时进来，最长 12 秒。这是等功率淡化，所以接缝处响度不变：两条曲线交叉的地方，两首歌都在 -3 dB。
    .album = 连续播放同一张专辑的曲目时，rox 不碰它们之间的接缝。一场音乐会会一口气放完。
home-fade-tracks =
    .out = 淡出的曲目
    .in = 淡入的曲目
home-fade-plot = 交叉淡化中重叠的两首曲目

# Two buttons: where the next track in the queue comes from.
home-fade-next = 下一首曲目
    .other = 来自另一张专辑
    .same = 同一张专辑

# A switch named after the rox setting, showing its state.
home-fade-inside = 专辑内也淡化
    .on = 开
    .off = 关

# Under the drawing, followed by a number of seconds.
home-fade-overlap = 重叠

home-fade-gapless = 无缝衔接，不重叠

home-gain = ReplayGain
    .heading = 一次设好音量。
    .body = “曲目”模式的 ReplayGain 让随机播放的队列保持一致的响度。“专辑”模式保留安静的前奏和紧随其后的响亮曲目之间的落差。
    .measured = rox 读取增益标签，包括 Opus 的 R128 增益，没有标签的文件它自己按 -18 LUFS 测量。前置增益把整个媒体库重新抬回去，每首曲目标记的峰值会限制提升幅度，所以不会削波。
home-gain-levels = 示例曲目电平

# The rox setting and its three choices.
home-gain-mode = 电平依据
    .off = 关
    .track = 曲目
    .album = 专辑

home-gain-preamp = 前置增益

# Small tag beside the first two example tracks.
home-gain-album = 专辑

home-gain-hint = 四首示例曲目，前两首来自一张测得 { $album } LUFS 的专辑。实心条是实际播放的电平，虚线是 { $reference } LUFS 的参考线加上前置增益，刻度标出每个峰值。点状的数值被它的峰值压住了。

# Output device settings: Exclusive Mode and Sample Rate.
home-out = 输出
    .title = 绕开系统混音器。
    .body = 独占模式在 ALSA、WASAPI 和 CoreAudio 上把输出设备单独交给 rox，硬件接受时按文件自己的采样率运行。在 Windows 上它仍然标着实验性。“共享”则和其他程序一起走桌面的混音器。
    .status = 输出状态会写明设备接受了什么，以及有没有东西对文件做过重新采样。必须改变采样率时，rox 用 128 抽头的加窗 sinc 滤波器转换。

home-out-path = 信号路径

home-out-file = 文件

home-out-mode = 模式
    .shared = 共享
    .exclusive = 独占

home-out-rate = 采样率
    .follow = 跟随文件

# The four boxes of the signal path, after File.
home-out-node =
    .resampler = 重采样器
    .mixer = 系统混音器
    .device = 设备

# Shown in the resampler box when the rates match.
home-out-pass = 直通

home-out-mixer =
    .in = 在路径中
    .out = 已绕过

# Over a copy of the status line rox shows in its audio settings.
home-out-example = 示例状态

home-out-native = 正在播放的文件是 { $rate } Hz，所以不用重新采样

home-out-resampled = 正在播放的文件是 { $rate } Hz，为了适配这台设备已被重新采样

home-out-plot = 从文件到设备的信号路径

# L is the default keyboard shortcut and stays as it is.
home-ab = A-B 循环
    .title = 把难的那段循环起来。
    .body = 在一段开始的地方按 L，结束的地方再按一次。rox 会无缝循环这一段，想循环多久都行。再按第三次就清除标记，曲目接着往下播。
    .keys = 循环可以短到四分之一秒，L 和 rox 里其他快捷键一样可以重新绑定。

# Followed by the example track's length.
home-ab-track = 示例曲目

home-ab-start = 起点 (A)

home-ab-end = 终点 (B)

home-ab-loop = 循环长度

home-ab-plot = 示例曲目的波形，标出了循环的段落

# Five tabs, each with a looping capture from rox beside it. The value of
# home-composition is also set large down the side of the section. Each tab's
# .title is set very large and should wrap to two lines like the others, so
# keep them about as short. Ember is a renderer and Rings, Mandala and Jets
# are its scenes; Critters is a workspace; Cream of the Crop is a preset pack.
# These names stay as they are. Renderer panel, Canvas panel, Shader panel,
# Rescan, Album Color and Song Theming are names in the rox app: use the app's
# own translation for them.
home-composition = 组合
    .tabs = 视觉效果的种类

home-visuals-more = 探索可视化效果和信号

home-renderers = 渲染器
    .title = 把节拍交给渲染器。
    .body = 用外部程序绘制随音乐变化的画面，把它显示在面板、画布或播放器背景中。
    .alt = Ember 的 Rings 场景随 Meganeko 的 Kosmonaut 变化
    .more = 渲染器怎么安装和运行

home-canvas = 画布
    .title = 为这首歌搭个舞台。
    .body = 在画布的不同深度摆放面板、图片、文字和着色器，让它们随时间或音乐变化。
    .alt = 同一个镜头下、向远处延伸的地面上，五个深度各不相同的画布项目：一个面板网格、一张图片、一个着色器、一个渲染目标，以及文本 %title%。时间路由让图片转动。

# Labels inside the Canvas figure. Each is the app's own name for the thing.
home-canvas-fig =
    .grid = 网格
    .image = 图片
    .text = 文本
    .shader = 着色器
    .target = 渲染目标
    .camera = 镜头
    .fov = 视角
    .stage = 舞台
    .time = 时间
    .sine = 正弦
    .rotation-y = Y 旋转

home-milkdrop = Milkdrop
    .title = 经典预设，停靠起来。
    .body = Milkdrop 面板通过 libprojectM 渲染预设，它可以停靠、分页、弹出，和其他面板一样。同一个引擎也能作为背景跑在每个窗口后面，铺在模糊的封面之上。
    .packs = rox 自带十八个预设。把 Cream of the Crop 这样的预设包放进预设文件夹，点一下“重新扫描”。“专辑配色”会把预设的色相往封面的颜色上偏。
    .alt = 一个 Milkdrop 预设在深色底上画出金色光线的卷曲，颜色跟着本页现在穿的工作区走

home-milkdrop-fig =
    .random = 随机预设
    .presets = 预设

home-shaders = 着色器
    .title = 给任何面板上个着色器。
    .body = 用 WGSL 改变单个面板或整个窗口的绘制效果。着色器可以读取面板的像素，叠加辉光或玻璃效果。
    .alt = 可移动的镜片让所选工作区的局部画面产生变形

# { workspace-count } renders the number of shipped workspaces as a word.
home-theming = 主题
    .title = 换一套外观，或做一套。
    .body = 一套工作区就是一个文件里的整个外观：布局、调色板和外观设置，连同它用到的着色器和信号。rox 自带 { workspace-count } 套，每套都有深色和浅色，“歌曲配色”可以把调色板往正在播放的封面上偏。
    .share = 改完一套，从“工作区”设置页导出成 `.roxw` 文件，别人就能应用。
    .grid = rox 自带的工作区
    .more = 设置 rox 的六种方式

# rox 产出和接收的四种文件，每种一个唱片封套。_..._ 用斜体排。
home-exchange = 做出来。_传下去。_
    .body = 直接分享文件，或者在应用里的“附加组件”窗口里浏览。插件和渲染器装好后默认关闭，你可以先审一遍它们要的访问权限。
home-exchange-workspace = 工作区
    .body = 从“设置”里导出整个播放器布局。它的调色板、字体、图片和着色器都跟着走。
    .link = 探索工作区
home-exchange-object = 对象
    .body = 选中一个画布组，选择“导出对象”。朋友可以把你的歌词叠加层放进自己的场景。
    .link = 搭一张画布
home-exchange-plugin = 插件
    .body = 把一个曲库带进媒体库。从 Internet Archive 示例开始，改造它的封面架和搜索。
    .link = 打开示例
home-exchange-renderer = 渲染器
    .body = 把音乐里的信号变成会动的画面。用在面板里、媒体库后面或者画布上。
    .link = 写一个渲染器
home-exchange-browse = 浏览附加组件

# 八个以问题形式出现的任务。值是任务本身，`.body` 讲 rox 怎么做，`.link` 指向讲得
# 更深的页面。
home-guides = 播放键之外。
home-guides-more = 关于 rox 的更多内容

# The four headings the eight tasks are paired under, set small in capitals.
home-guides-group =
    .library = 你的媒体库
    .albums = 整张专辑
    .sources = 其他来源
    .programs = 其他程序
home-guide-tags = 修好套装唱片的标签
    .body = 打开“媒体库健康”，找出没有年份或者曲目号有缺口的碟。选中整套，预览一次查找和替换，再把改动写回文件。如果手上只有光秃秃的文件名，可以按文件名模式猜出标签，或者在 MusicBrainz 上查这张唱片。
    .link = 批量编辑和评分
home-guide-cue = 逐首播放整轨 FLAC
    .body = 把 cue 表放在整轨文件旁边。每首歌都会在媒体库里占一行，你可以只把安可曲排进队列，也可以无缝放完整场演出。原文件保持原样。
    .link = cue 表是怎么工作的
home-guide-gapless = 让现场专辑保持无缝
    .body = 给随机播放的队列打开交叉淡化。rox 不会动同一张专辑里的连续曲目。用“专辑”模式的 ReplayGain 保住整场演出的动态，或者切到独占输出，看看你的 DAC 接受了什么格式。
    .link = ReplayGain、EQ 与位完美输出
home-guide-ear = 凭耳朵排一个队列
    .body = 让 rox 分析你收藏里的音频。它在你的电脑上测量速度和其他特征，再按听起来有多相似给曲目排序。想要一份反复听的混合歌单，就把搜索写成智能播放列表。你添加音乐时，新的匹配会自己出现。
    .link = 更多媒体库工具
home-guide-server = 播放你服务器上的音乐
    .body = 连接一台 Subsonic 或 OpenSubsonic 服务器，在你的文件旁边浏览它的曲库。其他来源可以从“附加组件”里装一个插件。打开之前先看看它请求了哪些文件夹和主机。它的曲目进的是同一个队列。
    .link = 服务器、电台和插件
home-guide-radio = 让电台倒带
    .body = 粘贴一个流地址，或者从电台目录里挑一个台。暂停广播、倒回直播缓冲，或者打开“保存歌曲”，按电台的格式把整首歌连同标签和封面存下来。
    .link = 电台和直播缓冲
home-guide-stream = 把歌词送进直播
    .body = 队列和媒体库留在你的桌面上。只把同步歌词、封面或频谱放在透明背景上，在 Windows 上通过 Spout、在 macOS 上通过 Syphon 送出去。只有音频的广播，rox 可以推到一个 Icecast 挂载点。
    .link = 六种配置 rox 的方式
home-guide-script = 用脚本控制 rox
    .body = 用本地的 JSON-RPC 套接字搜索媒体库、往队列里加歌，或者在换曲时更新你的状态栏。一个可选的 MCP 代理把同样的控制交给 AI 客户端。它默认是关着的。
    .link = 控制与自动化

## 基准测试：首页的面板、其他页面上的表格，以及 /benchmarks

benchmark-system = 系统
benchmark-size = 媒体库规模
benchmark-drive = 硬盘
benchmark-figure = 指标
# $tracks 是媒体库的规模，已经格式化好。SSD 和 HDD 保持原样。
benchmark-size-tracks = { $tracks } 首曲目
benchmark-ssd = SSD
benchmark-hdd = HDD
# 一个媒体库和它所在的硬盘，写成一个短语，作为 $library 放进下面的句子。每一条都放在开头或冒号后面，不需要另外处理大小写。
benchmark-on-ssd = SSD 上的 { $tracks } 首曲目
benchmark-on-hdd = 机械硬盘上的 { $tracks } 首曲目
# $library 是上面两条之一，$system 是 Linux 或 Windows。
benchmark-where = { $library }，{ $system }。
benchmark-caption = { $system } 上的音乐播放器，{ $library }
benchmark-player = 播放器
benchmark-site = { $player } 的网站
benchmark-window-up = 出窗口
    .sub = 从启动到第一个窗口。
benchmark-loaded = 完全加载
    .sub = 从启动到播放器忙完为止。
benchmark-memory = 内存
    .sub = 启动半分钟后，没有播放任何东西。
benchmark-idle-cpu = 空闲 CPU
    .sub = 占单个核心的比例，窗口打开，没有播放任何东西。
benchmark-import = 首次导入
    .sub = 一个它从没见过的文件夹，直到它安静下来。
benchmark-all = 全部指标
    .sub = 数值越低越好。任选一项指标，按它给播放器排名。
    .back = 全部指标
# rox 在某一项指标上排第几：“第 2 名，共 5 个”。
benchmark-rank = 第 { $place } 名，共 { $count } 个
# 后面跟着每次启动的数值。
benchmark-launches = { $player }，{ $count } 次启动
benchmark-cpu-time = CPU 时间
benchmark-read = 读取量
benchmark-tracks = 曲目
benchmark-note-m4a = 漏掉了媒体库的一部分。缺的文件是 m4a。
benchmark-note-partial = 漏掉了媒体库的一部分。
benchmark-note-entries = 有些文件被列成好几个条目，所以它的曲目数没法比。
benchmark-note-restart = 导入后媒体库显示为空，重启之后才出现。
benchmark-note-busy = 这次导入期间，电脑还在干别的活。
benchmark-note-rescan = 每次启动都会重新扫描媒体库。
benchmark-ahead = 优于 rox
    .key = 加粗的数值优于 rox。
benchmark-how = 测量方法
benchmark-more = 全部基准测试和数据

# $system 是 Linux 或 Windows。$library 是 benchmark-on-ssd 或 benchmark-on-hdd。
benchmark-method = 这些数字都是我自己在同一台机器上测的（Ryzen 9 5950X），系统是 { $system }，用的是同一个媒体库：{ $library }。每个播放器都过同一套测试流程。出窗口、完全加载和内存取媒体库已导入后五次启动的中位数。“完全加载”指启动后 CPU 占用平静下来的那一刻。
    .linux = 内存是整棵进程树的 PSS。空闲 CPU 测的是窗口可见、没有播放任何东西的播放器，取加载完成后的半分钟。
    .windows = 内存是播放器所有进程的专用工作集。
    .import = 首次导入只跑一次，从空白配置开始，到播放器安静下来为止。
    .left-out = 这些播放器漏掉了媒体库的一部分。
benchmark-sheet = 同一台机器（Ryzen 9 5950X），系统是 { $system }，媒体库：{ $library }。每个播放器都由我自己过同一套测试流程。
    .launches = 取五次启动的中位数。
    .memory-linux = 整棵进程树的 PSS。
    .memory-windows = 播放器所有进程的专用工作集。
    .idle = 取加载完成后的半分钟。
    .import = 只跑一次，从空白配置开始。

## 下载按钮，不管它出现在哪里

download-cta = 下载 rox
# %s 是 enhance.js 填入检测到的平台名的位置。必须保留：那个脚本不认识语言，
# 只会做替换，所以语序得在这里就摆对，%s 前后的字都改不了。
download-cta-detected = 下载 %s 版
download-all = 全部下载
download-packaged = 用 Arch 或 NixOS？那就[从 AUR 或 Nix flake 装](/download#packages)吧。
download-meta = [全部下载](/download)
    .platforms = Linux、macOS、Windows

## 下载数据，凡是出现的地方

stats-all-time = 累计下载：{ $count } 次
stats-title = 各版本的下载次数
stats-title-week = 每周的下载次数
stats-view-week = 按周
stats-view-release = 按版本
stats-tip = v{ $version }、{ $date }、{ $count } 次下载
stats-tip-week = { $date } 那一周、{ $count } 次下载
stats-note = 统计的是 GitHub 上各版本的发布文件，最左边是最早的。AUR 上的 rox-player-bin 会下载 Linux tar 包，所以它的安装也算在内。通过 AUR 或 Nix flake 从源码构建的副本不计入总数。
stats-note-week = 一周从周一算到周日。还没过完的这一周不显示。

## 下载

download-title = 下载 rox，Linux、macOS 或 Windows 版
    .description = 免费下载 rox 的 Linux、macOS 或 Windows 版。选好平台和格式就行，不用账号。开源，采用 AGPL。
    .image-alt = rox 标志，下面是英文原句：download rox for Linux, macOS or Windows。再下面是显示专辑封面和播放列表的 rox 播放器

download-h1 = 下载 rox
    .lede = 选好平台和格式就行。不用账号，关掉之后后台什么都不留。

download-released = 发布于 { $date }
download-notes = 发行说明
download-missing = 这个版本没有 { $platform } 构建。[去发布页看看](@releases)。
download-channel-stable = 最新版
download-channel-candidate = 预发布版
    .body = 下一个版本的预览版，提前放出来是为了在正式发布前找出最后的问题。想帮忙测试就用这个，正式版发布后 rox 会把你更新过去。

install-linux-tarball = 解压到任意位置，运行 `./rox`。
install-linux-deb = 用 `apt install ./rox_*.deb` 安装。
install-linux-appimage = `chmod +x` 之后直接运行。首次启动会问要不要加菜单项。
install-linux-flatpak = 用 `flatpak install --user` 安装这个包。运行时来自 Flathub。
install-linux-note = 用 Arch 或 Nix？可以走[包管理器](/download#packages)装。
install-macos-1 = 打开 DMG。
install-macos-2 = 把 rox 拖进“应用程序”。
install-windows-installer = 运行安装程序，rox 会出现在开始菜单中。
install-windows-portable = 解压到任意位置，运行 `rox.exe`。

download-btn-tarball = 下载压缩包
    .short = 压缩包
download-btn-deb = 下载 .deb
    .short = .deb
download-btn-appimage = 下载 AppImage
    .short = AppImage
download-btn-flatpak = 下载 Flatpak
    .short = Flatpak
download-btn-dmg = 下载 DMG
download-btn-portable = 下载便携版
    .short = 便携版
download-btn-installer = 下载安装程序
    .short = 安装程序
# Under the cards while ARM64 is picked.
download-arm = Linux 和 Windows 的 ARM64 构建还没有在 ARM 硬件上测试过，[有什么发现请告诉我们](@issues)。

download-packages = 包管理器
    .body = 两条能让 rox 跟着系统其他部分一起更新的路。

package-aur =
    .scope = AUR，从源码构建或预编译
    .body = 有三个包，都由 rox 作者共同维护：`rox-player` 从源码构建最新发布版，`rox-player-bin` 直接安装同一发布版的预编译版本，`rox-player-git` 构建 main 的最新代码。任何 AUR 助手都行，也可以自己克隆这个包再跑 `makepkg -si`。
    .link = AUR 上的 rox-player

package-nix =
    .scope = 直接用 flake
    .body = 这个仓库本身就是一个 flake。第一条命令不装任何东西就能跑 rox，第二条把它放进你的 profile。在 NixOS 上，把这个 flake 加为输入并引入 `packages.default`，或者用它导出的 overlay。
    .link = flake.nix

download-cli = 从终端运行
    .body = 把文件或文件夹传给 rox，它会立刻播放它们，替换已经载入的内容。文件夹会展开成它里面直接放着的音频文件。
    .files = 给它一个 rox 自己的文件，rox 就会打开那个文件：`.roxw` 工作区、`.roxo` 画布对象、`.roxp` 插件或 `.roxr` 渲染器。双击文件或者把它拖到窗口上，效果一样。打开从来不会应用、放置或运行任何东西：工作区会加进你保存的那些，替换外观之前先问你；对象会提供给最前面的画布；插件或渲染器会以关闭状态出现在它的设置页上。
    .flags = `--enqueue`（或 `-e`）是追加到接下来的队列而不是直接播。`--portable` 让这一次运行把媒体库、设置和缓存放在可执行文件旁边的 `rox-data` 文件夹里。要让它跨次启动一直生效，在可执行文件旁边放一个名为 `portable` 的空文件，或者在“设置 > 应用”里打开“便携模式”。

download-build = 自己构建
    .body = 有 Nix 的话，`nix develop` 再 `cargo run`，就能进到带着 Rust 工具链和 gpui 运行时要加载的那些库的开发环境。没有 Nix 就需要 stable Rust、cmake 和你发行版里 gpui 的系统库，再把两个 vendor 脚本跑一遍。[README 的开发章节](@readme-dev)里有完整清单。

## 工作区

workspace-default = rox 开箱时的样子：半透明表面，封面染色关着。
    .alt = 默认的 rox 工作区：封面网格旁边是带星级评分的播放列表，底部一条琥珀色波形进度条，还有简介、歌词和元数据的标签页。

workspace-foobar = 整个项目都在跟它较劲的那套布局。不透明、密集、系统窗口装饰开着，菜单栏还在它一直待着的地方。
    .alt = Foobar 这套 rox 工作区：经典的 foobar2000 布局，带菜单栏、艺术家和专辑筛选列、带播放次数和评分的密集曲目表格，左下角是封面。

workspace-catrox = 你熟悉又喜欢的那套 CaTRoX foobar2000 皮肤，一切的起点。
    .alt = CaTRoX 这套 rox 工作区：foobar2000 皮肤的重现，封面渲染成圆形 CD，左侧一列元数据字段，右侧是按专辑分组、带评分小点的曲目。

workspace-llama = WinAmp，是你记忆里的那个，而不是它当年真实的样子。Tahoma、深色、没有窗口装饰。
    .alt = Llama 这套 rox 工作区：顶部一条 Winamp 风格的点阵频谱分析器，绿色的播放控件，下面是密集的曲目列表，没有窗口装饰。

workspace-metro = 扁平面板和宽松行距，封面染色开着，调色板跟着正在播放的封面走。
    .alt = Metro 这套 rox 工作区：整幅宽度的专辑封面网格，下面写着标题，右侧是艺术家简介面板，带照片、流派标签和听众数。

workspace-phosphor = 全等宽。Consolas，搜索里不放封面，一个碰巧能放音乐的终端。
    .alt = Phosphor 这套 rox 工作区：全程黑底绿字等宽，文件夹树旁边是曲目表格，底部一条绿色波形，像一个能放音乐的终端。

workspace-critters = 整个应用变成 1 位印刷品。每一块表面上的有序抖动、跟着超低频压碎的色调，还有面板后面一面随歌移动的噪点墙。
    .alt = Critters 这套 rox 工作区：整个窗口用黑白有序抖动渲染，一排弧形排列的专辑封面压在进度条、播放控件行、波形条和曲目表格上方，全都坐在一片流动的噪点上。

workspace-diffuse = 只有正在播放的专辑，浮在它自己封面晕开的柔光上。刻意的单色，颜色交给封面，媒体库在右边缘的抽屉里候着。指针停着不动时，按钮和音量会淡出。
    .alt = Diffuse 这套 rox 工作区：一张大封面填满窗口左半边，背景是同一张图模糊出来的渐变，旁边是曲目标题、艺术家和专辑，压在一条细进度线上，还有一排播放按钮和一个音量滑块。

workspace-evergreen = 给你自己的曲库的一个主页：左边是导航栏，中间几排是最近听过的和新加入的，右边是正在播放的。绿色强调色会随每张封面换成它的颜色。
    .alt = Evergreen 这套 rox 工作区：深绿色的导航栏里列着歌曲、专辑、艺术家和播放列表，主页上有问候、收听统计和几排专辑封面，右侧是正在播放曲目的封面，下面是待播队列。

## 更多

more-title = 关于 rox 的更多内容
    .description = 主导航之外的那些页面：foobar2000 对比、给本地媒体库挑播放器该看什么，以及 rox 在 Linux、macOS 和 Windows 上各自是什么样。

more-lede = 那些不该塞进导航栏的页面，放在找得到的地方，而不是删掉。

more-why = 这些页面为什么在这儿
    .p1 = 它们存在就是为了让人搜到。{ $year } 年有人搜 Linux 上的 foobar2000 替代品，或者在琢磨哪个播放器扛得住这么大的媒体库，落地页就该正面回答这个问题，而不是一个写给已经知道 rox 是什么的人的首页。
    .p2 = 它们不在导航里是故意的。主站就三页：rox 是什么、怎么拿到、长什么样。把其余的堆进顶部导航，只会让真正要找的东西更难找，对每个心里有数才来的人都是亏本买卖。
    .p3 = 关于 rox 和 foobar2000 的这些，你可能全都知道。落到这儿的很多人不知道，这些页面是给他们写的。每一页都会说 rox 在哪儿输，也说它在哪儿赢，而且不重复[首页](/)上已经有的东西。

more-pages = 这些页面
more-closer = 要是宁愿全跳过，[下载页](/download)离一个能跑的播放器只有两次点击，而[源码](@repo)是这里最诚实的文档。

## 导航之外的页面，中心页和站点地图里的列法

page-foobar2000-alternative = foobar2000 替代品
    .blurb = foobar2000 做对了什么、它在哪儿撂下你，以及 rox 为此做了什么。也写了 foobar2000 仍然领先的地方。

page-catrox = CaTRoX，重制成原生
    .blurb = 引出这一切的那套 foobar2000 主题、是谁做的，以及要让那副样子在底下没有 Windows 的情况下跑起来得付出什么。

page-nekorox = NekoRoX，以及它后来去哪儿了
    .blurb = 我维护了十年的那个 CaTRoX 分支、它为什么停了，以及它的哪些面板今天还活在 rox 里。也写了浅色版 AlphaRoX。

page-music-visualizer = 可视化效果，以及它下面那一层
    .blurb = 频谱和波形面板、通过 projectM 运行的 Milkdrop 预设、WGSL 着色器、跟着音乐动的画布、渲染器，以及从音频里提取、驱动这一切的命名信号。

page-cue-sheets = FLAC 和 CUE 整轨
    .blurb = 整张碟的镜像加它的 cue 表，索引成真正的曲目，能拖动进度、排序、scrobble，也能无缝接进彼此。

page-mp3tag-alternative = Linux 上的 Mp3tag 替代品
    .blurb = 批量修改、逐文件表格，以及一条先复制、再校验、最后重命名的写入路径，而不是就地改你的文件。

page-musicbee-alternative = MusicBee 替代品
    .blurb = MusicBee 会做而 rox 不会的、rox 会做而 MusicBee 做不到的，以及诚实的答案为什么取决于你的操作系统。

page-replaygain = ReplayGain，以及它的代价
    .blurb = ReplayGain 到底做了什么、曲目增益和专辑增益的区别、怎么处理没人测过的文件，以及打开它为什么就意味着放弃位完美。

page-control = 一台可以在上面搭东西的播放器
    .blurb = JSON-RPC 控制套接字、它推送的事件、MCP 代理和往外推的 Icecast 流，以及这些拼在一起怎么变成你自己的前端。

page-plugins = 插件，以及它们带进来什么
    .blurb = 插件怎么把外面的音乐带进 rox，渲染器怎么在里面画画：安装一个包、沙盒、打开它等于批准了什么、“附加组件”窗口，以及怎么写你自己的。

page-best-music-player = 本地媒体库最好的播放器
    .blurb = 媒体库一旦成了真规模，真正拉开播放器差距的是什么，以及这一批在六万首曲目的收藏上表现如何。

page-linux = Linux 上的 rox
    .blurb = AUR 和 Nix、Wayland 和 X11、ALSA 独占输出、MPRIS 媒体键，还有和另外六款 Linux 播放器的基准测试对比。

page-windows = Windows 上的 rox
    .blurb = 安装程序或便携 zip、WASAPI 独占输出，以及在 foobar2000 主场跟它竞争的诚实说法。

page-macos = macOS 上的 rox
    .blurb = Apple Silicon、已签名并公证、菜单在系统菜单栏里、CoreAudio 独占输出。

page-stream = 不在你硬盘上的音乐
    .blurb = 镜像进媒体库的 Subsonic 服务器、带回退缓冲和歌曲保存的电台、scrobble，还有推到 Icecast 的流。

page-setups = 六种配置方式
    .blurb = 标签整理台、听音室、迷你播放器、视觉装置、可遥控的播放器和便携副本，各自要用到哪些面板、窗口和设置。

page-benchmarks = 基准测试
    .blurb = rox 和另外十款播放器在 Linux 和 Windows 上的启动、内存、空闲 CPU 和首次导入，每次运行都有 CSV 文件。

page-made = rox 是怎么做出来的
    .blurb = rox 用什么写成，怎么测试、度量和发布，它会往网络上发什么，以及是谁在写它。

## 找不到页面

notfound-title = 页面找不到
    .description = rox.music 上没有这个页面。
notfound-h1 = 这儿什么都没有
notfound-nav = 回到正轨

## 三个平台页面的共用框架

platform-breadcrumb = { $platform } 上的 rox
platform-limits = 它在 { $platform } 上做不到的
platform-closer = 让它指向你的媒体库
    .body = 自由开源，采用 AGPL。不用账号，关掉之后后台什么都不留。
platform-more = 更多内容见[它长什么样](/#looks)、[完整的 foobar2000 对比](/foobar2000-alternative)，或者上面那个独占输出到底在做什么，见 [ReplayGain 和位完美](/replaygain)。

## Linux

linux = rox - 一款为 Linux 而生的原生音乐播放器
    .description = 面向大型本地媒体库的原生 Linux 音乐播放器。在 AUR 上，也是一个 Nix flake，支持 Wayland 和 X11、ALSA 独占输出、MPRIS 媒体键，六万首曲目下一秒之内出窗口。
    .image-alt = rox 标志，下面是英文原句：a music player for Linux that was built for Linux。再下面是 Phosphor 工作区里的 rox 播放器，绿色等宽文字，曲目列表下方是进度条和波形
    .h1 = 一款为 Linux 而写的 Linux 音乐播放器
    .lede = 不是移植，不是 Electron 套壳，也不是 Wine 里的 foobar2000。一个原生可执行文件，把 Linux 当作头等目标，而不是排第三的那个。
    .aside = 独占输出会告诉你声卡到底答应了什么，而不是你要的是什么；一套外观在这儿搭好，可以直接递给用 Windows 的人。要是 Linux 一直让你缺的就是这类东西，那它在这儿。
    .siblings = 同一个播放器，也有 [Windows](/windows) 和 [macOS](/macos) 版。

linux-why = 它是为哪个问题写的
linux-why-1 = 好用的 Linux 播放器各自都放弃了一些东西。Tauon 的标签功能很浅。Strawberry 不能自由组合。Quod Libet 不是谁会拿来做主题的东西。同时把面板、深度标签和主题分享三件事都做齐的那一套，在 Windows 上卡了二十年。
linux-why-2 = 用 Wine 跑那一套，能用到它不能用为止。像 CaTRoX 这样的皮肤是靠一层层变通手段撑着的，某些地方甚至在面板里渲染 Internet Explorer。过一层翻译层，有多少是靠运气撑着就看得很清楚了，而每次系统更新都是一次开盲盒。
linux-why-3 = rox 就是那个形状的原生写法：五十来种面板由你自己排布、标签编辑敢用在真实收藏上、主题作为单个文件流通。

linux-install = 怎么装
linux-install-1 = 在 Arch 上，AUR 里有从源码构建最新发布版的 `rox-player`、直接安装预编译版本的 `rox-player-bin`，以及构建 main 最新代码的 `rox-player-git`，三个都由作者共同维护。任何助手都行，也可以自己克隆再跑 `makepkg -si`。
linux-install-2 = 这个仓库同时也是一个 flake，所以 Nix 和 NixOS 不用打包步骤就能拿到。第一条命令不装任何东西就能跑 rox，第二条把它放进你的 profile。
linux-install-3 = 其他情况下，解压 tar 包，跑 `./rox`。一个可执行文件，没有安装程序，删掉之后什么都不留。

linux-display = Wayland 和 X11
linux-display-1 = 两个都支持，通过 gpui 原生支持。窗口装饰是每套工作区自己的设置，不是编译期的决定，所以这套布局用服务端装饰、下一套用无边框都行，不用重启到另一个构建里。

linux-alsa = 通过 ALSA 的独占输出
linux-alsa-1 = 独占模式直接以 `hw:CARD=x,DEV=n` 打开声卡。ALSA 名字里只有它路上没有 dmix、没有 plug、也没有任何声音服务器；也正因如此，只有这条路会在做不到某个采样率时直接拒绝，而不是悄悄重采样成别的东西。
linux-alsa-2 = 代价也很直白：rox 在独占模式下握着这张卡，就是握着。在你停下之前，系统上别的东西都不能从这个设备发声。rox 告诉你的是硬件到底答应了什么，而不是你要的是什么，所以不匹配会变成一个数字，而不是一种怀疑。
linux-alsa-3 = 共享模式是默认的，表现和你桌面上其他任何程序一样。

linux-desktop = 桌面集成
linux-desktop-1 = 媒体键和“正在播放”走的是真正的 MPRIS 服务，所以 playerctl、GNOME 和 KDE 的媒体控件，以及任何懂 `org.mpris.MediaPlayer2` 的东西，都不用配置就能看见它。
linux-desktop-2 = 托盘图标通过 StatusNotifierItem 上总线，这也是“关到托盘”能放心用的原因：如果没有 SNI 宿主在接收它，关掉最后一个窗口就是退出，而不是留下一个无头进程，让你再也够不着。

linux-benchmarks = 和 Linux 播放器实测对比
linux-benchmarks-1 = [基准测试](/benchmarks)里有六款是 Linux 软件：Elisa、fooyin、Quod Libet、Strawberry、Museeks 和 Tauon。它们都在同一台机器上用同样两个媒体库跑过。在机械硬盘上放六万首曲目时，rox 最先出窗口、最先加载完，占用内存也最少。

linux-limit-arch = 只有 x86_64。没有 aarch64 的 Linux 构建，所以 ARM 板子和 Asahi 得自己从源码构建。
linux-limit-arm = ARM64 构建还没有在 ARM 硬件上测试过。
linux-limit-plugins = [插件](/plugins)能添加音乐来源、歌词、标签查询、艺人信息和菜单操作，渲染器能在面板里、画布上或窗口背后画画。在 Linux 上，两者都跑在沙盒里，只能做卡片上列出的事。两者都不能处理音频，也不能添加新类型的面板，所以这里没有任何东西能替掉做这两件事之一的 foobar2000 组件。

## Windows

windows = rox - 一款可安装也可便携的 Windows 音乐播放器
    .description = 面向大型本地媒体库的原生 Windows 音乐播放器。安装程序或便携 zip、WASAPI 独占输出、深度标签编辑，还有你自己拼的面板。
    .image-alt = rox 标志，下面是英文原句：a music player for Windows, from someone who left Windows。再下面是Llama 工作区里的 rox 播放器，绿色曲目列表上方是一条 Winamp 风格的频谱分析器
    .h1 = 一款 Windows 音乐播放器，作者早就不用 Windows 了
    .lede = Windows 是 foobar2000 的主场，而且它在那儿非常好。这一页会诚实地说这件事，也会说你为什么可能还是想要 rox。
    .aside = 在这儿搭出来的东西就是一个文件，拿到旁边那台 Linux 或 Mac 机器上打开是一样的。要是你花一个周末搭的配置曾经困死在某一个操作系统上，这件事值得一个下午。
    .siblings = 同一个播放器，也有 [Linux](/linux) 和 [macOS](/macos) 版。

windows-awkward = 先说尴尬的那部分
windows-awkward-1 = 如果你用 Windows，你的 foobar2000 已经配成你喜欢的样子，而且稳定了好几年，那 rox 不是升级。foobar2000 有二十年的组件、更小的体积，也早就没有意外了。在这样一页上装作不是这么回事，是最容易浪费你一个下午的做法。
windows-awkward-2 = 值得看一眼的理由很窄，但都是真的。你手边还有 Linux 或 Mac 机器，想在上面用同一个播放器、同一套布局。你要源码可读、许可是 AGPL，而不是闭源免费软件。或者你要的是这样一种分享外观的方式：一整套外观就是一个文件，发给谁都行，而不是一堆组件、配置和脚本，只有在原来那台机器上才拼得回来。

windows-install = 怎么装
windows-install-1 = 运行安装程序，rox 就会出现在开始菜单里，之后的新版本会原地升级。也可以把便携版解压到任意位置，运行 `rox.exe`，连卸载项都没有。两种方式都没有服务，关掉之后后台也什么都不留。
windows-install-2 = 便携模式把媒体库、设置和缓存放在可执行文件旁边的 `rox-data` 文件夹里，所以整个东西可以住在 U 盘上。传 `--portable` 只管这一次，或者在可执行文件旁边放一个名为 `portable` 的空文件让它一直生效。
windows-install-3 = 安装程序带有代码签名，安装程序和便携版里的 `rox.exe` 与 `rox-mcp.exe` 也都签了名。

windows-wasapi = 通过 WASAPI 的独占输出
windows-wasapi-1 = 独占模式以 WASAPI 独占方式接管端点，把文件自身的采样率和位深直接送到转换器前面，中间不夹任何东西。rox 会回报设备实际接受了什么，所以硬件要是悄悄拒了你的 192 kHz，那是一个读数告诉你的，不是论坛吵架告诉你的。
windows-wasapi-2 = 在它握着端点的时候，机器上别的东西都不能从这个设备发声。独占就是这个意思，这也是它不做默认的原因。

windows-integration = Windows 集成的其余部分
windows-integration-1 = 媒体键和“正在播放”浮层走的是 SMTC，也就是内置应用用的那套系统界面，所以音量键弹出的面板会显示曲目，播放按钮也能用。
windows-integration-2 = 有托盘图标和“关到托盘”，所以关掉最后一个窗口是让音乐继续放，而不是结束它，图标就是回去的路。工作区也可以把窗口边框整个去掉，或者保留边框只去掉调整大小的那圈边，这样阴影、贴靠布局和 Win+方向键都还在，只放弃了边缘拖拽。

windows-renderers = 渲染器，学的是 Spout
windows-renderers-1 = 在 Windows 上，VJ 软件靠 Spout 把实时画面从一个程序交给另一个程序，rox 的渲染器借用的就是这个思路：一个程序画，rox 来显示。渲染器根据音乐的信号去画“渲染器”面板、[画布](/music-visualizer)上的目标或者窗口背景，所以像 3D 场景这种 rox 自己的着色器做不出来的画面，可以交给专门为此写的程序。帧走的是 rox 自己的通道，也就是 rox 借给渲染器的一块共享内存，rox 还能借给它一张 Direct3D 11 纹理让它往里画。渲染器跑在它自己的 AppContainer 里，你打开它时用的那张卡片会列出它请求的东西。rox 自己也能收发 Spout。歌词、封面、频谱这类面板可以作为背景透明的 Spout 发送端发出去，让 OBS 或 Resolume 接收；“渲染器”面板、画布上的目标或者背景也可以显示同一台电脑上的任何 Spout 发送端。[渲染器怎么工作](/plugins#renderers)。

windows-limit-arch = 只有 x86_64。没有 ARM64 的 Windows 构建。
windows-limit-arm = ARM64 构建还没有在 ARM 硬件上测试过。
windows-limit-plugins = [插件](/plugins)能添加音乐来源、歌词、标签查询、艺人信息和菜单操作，渲染器能在面板里、画布上或窗口背后画画。两者都不能处理音频，也不能添加新类型的面板，所以做这两件事之一的 foobar2000 组件在这里没有对应物。两者都跑在沙盒里，也就是它们自己的 AppContainer，但沙盒拦不住它们读取注册表或 FAT、exFAT 磁盘上的任何东西，卡片会写明这两点。rox 的数据文件夹如果在 FAT、exFAT 或网络磁盘上，rox 就什么都隔离不了，卡片会说明插件或渲染器以你的权限运行。

## macOS

macos = rox - 一款原生的 macOS 音乐播放器
    .description = 面向大型本地媒体库的原生 macOS 音乐播放器。Apple Silicon、已签名并公证、菜单在系统菜单栏里、CoreAudio 独占输出，还有深度标签编辑。
    .image-alt = rox 标志，下面是英文原句：a native music player for macOS。再下面是Evergreen 工作区里的 rox 播放器，一个摆满专辑封面的主页，右侧是正在播放曲目的封面
    .h1 = 一款原生的 macOS 音乐播放器
    .lede = foobar2000 现在有真正的 Mac 版了。它在 Mac 上没有的，恰恰是当年大家在 Windows 上配置它的理由。
    .aside = 菜单在 macOS 该放的地方，五十来种面板随你排布，还有 { workspace-count } 套完整外观，在欢迎窗口上点一下就有。要是配置播放器本身就是你享受的那部分，这里有的就是这个。
    .siblings = 同一个播放器，也有 [Linux](/linux) 和 [Windows](/windows) 版。

macos-gap = Mac 上具体缺的是什么
macos-gap-1 = foobar2000 v2 出了官方 macOS 版，这一页不打算装作没有。问题在于，让一次 Windows 安装值得花一个周末配置的那套组件和皮肤生态，是在 Windows 那边的。在 Mac 上，拿到的是播放器，当初让你选它的那个生态没跟过来。
macos-gap-2 = rox 把组合和主题这部分补了回来：五十来种面板随你排布、带着各自的配置复制、弹出成真正的窗口，一整套外观存成一个可分享的文件。随附的 { workspace-count } 套工作区里有一套是 CaTRoX 的重现，这话已经足够说明它奔着什么去。

macos-install = 怎么装
macos-install-1 = 打开 DMG，把 rox 拖进“应用程序”。发行版用 Apple Developer ID 做了代码签名并公证，所以 Gatekeeper 会直接放它打开，不用右键打开那套动作，也不用跑一趟安全设置。

macos-native = 它的行为像一个 Mac 应用
macos-native-1 = 菜单在系统菜单栏里，也就是 macOS 期望的位置，不是画在窗口里的一条栏。绿色按钮走原生全屏，按住 Option 则是缩放。
macos-native-2 = 关掉最后一个窗口会把 rox 留在程序坞里而不是退出，这是平台惯例，也是“关到托盘”在 macOS 这一半的样子。

macos-coreaudio = 通过 CoreAudio 的独占输出
macos-coreaudio-1 = 独占模式通过 CoreAudio 按文件自身的采样率驱动设备，并回报硬件答应了什么，而不是当初要的是什么。主要在你有一台值得折腾的 DAC 时才有用，默认关着，因为把一个设备从系统其他部分手里拿走，得是你有意做的决定。

macos-renderers = 渲染器，学的是 Syphon
macos-renderers-1 = Syphon 让 Mac 上的 VJ 软件有了把实时画面从一个程序交给另一个程序的办法，渲染器把这种分工带进了 rox。渲染器是一个独立的程序，以音乐的信号为输入，画“渲染器”面板、[画布](/music-visualizer)上的目标或者所有面板背后的背景。它的帧通过 rox 借给它的共享内存送到 rox，这是 rox 自己的通道。它在 Seatbelt 配置文件下运行，碰不到你的文件、剪贴板和你的其他应用，它的卡片会列出它请求的东西。rox 自己也能收发 Syphon。歌词、封面、频谱这类面板可以作为背景透明的 Syphon 服务端发出去，让 OBS 或 Resolume 接收；“渲染器”面板、画布上的目标或者背景也可以显示同一台 Mac 上的任何 Syphon 服务端。[渲染器怎么工作](/plugins#renderers)。

macos-limit-silicon = 只有 Apple Silicon。没有 Intel 构建，所以 Intel Mac 得自己从源码构建。
macos-limit-xcode = 从源码构建需要 Xcode，用不用 nix 都一样：gpui 在构建时编译 Metal 着色器，而 nix 没法带上 Apple 的 Metal 工具链。
macos-limit-plugins = [插件](/plugins)能添加音乐来源、歌词、标签查询、艺人信息和菜单操作，渲染器能在面板里、画布上或窗口背后画画。两者都不能处理音频，也不能添加新类型的面板，所以做这两件事之一的 foobar2000 组件在这里没有对应物。两者都跑在沙盒里，也就是一个 Seatbelt 配置文件，跟在 Linux 上一样，只能用卡片上列出的东西。

## 本地媒体库最好的播放器

best-breadcrumb = 最好的音乐播放器
best-title = { $year } 年，本地媒体库最好的音乐播放器
    .description = 流媒体应用和媒体库播放器该看的不是一回事。收藏一旦成了真规模，真正把桌面音乐播放器分开的五条标准，在六万首曲目上实测。

best-lede = 不是最好的音乐 App。那些是流媒体客户端，看的是曲库和价格。这里说的是更小的一个问题：音乐已经在你自己的硬盘上、而且量很大的时候，哪个桌面播放器撑得住。

disclosure = 声明
best-disclosure = rox 是这次对比里的播放器之一，而这是它自己的网站，所以先看标准，再看数字。这五条不管你最后有没有下载什么，都成立。

best-criteria = 真正把它们分开的五件事

best-criterion-size = 它得扛得住你媒体库的规模
    .body = 大多数播放器是拿几百张专辑演示的。有意思的崩溃从几万首起步：扫描要花一晚上，滚动开始卡，内存一路往上爬到某个地方顶不住。这一条截图上看不出来，却决定了你一年之后还用不用它。

best-criterion-read = 它得把你的标签读对
    .body = 扫一眼文件头，只能拿到一个曲目名和一个错的时长。读得深意味着完整标签、真实时长，以及每个文件自己的编码、采样率和位深。它也意味着标签坏掉的文件会被索引进来，而不是悄悄丢掉，因为一个媒体库默默弄丢 300 个文件，比它承认有问题要糟得多。

best-criterion-write = 它得让你把标签写回去
    .body = 精心整理过的收藏，就是会被反复改的收藏。批量修改、原子写入（崩溃也不会截断文件），还有评分：写在文件本身里，不是写进一个你带不走的数据库。

best-criterion-layout = 布局得是你的
    .body = 这里的偏好是真的很个人，这正是“可组合”胜过“一个好默认”的理由。面板由你自己排布、带着各自的配置复制、弹出成真正的窗口，比任何别人替你挑好的单一布局都强。

best-criterion-yours = 它得是你留得住的
    .body = 本地媒体库正是人们在某个服务下架一张专辑或者改条款时退回去的东西。播放器要是拿账号、遥测或者订阅来回应这件事，它就没搞懂自己在放的是什么。

best-measured = 第一条实测出来是什么样
    .body = Linux 和 Windows 上共十一个播放器，两个媒体库，一台机器，一套流程。启动和空闲开销是每天都能感觉到的那部分。

best-shortlist = 老实说，能挑的就这几个
    .p1 = 如果你在 Windows 上，而且已经在用 [foobar2000](/foobar2000-alternative)，那你二十年前就有答案了。这一页上没有任何东西能在它自己的平台上赢过一套跑得好好的 foobar2000。
    .p2 = 如果你想要插件生态庞大、在 Linux 上有长期记录的东西，Quod Libet 和 Strawberry 都是真答案，两个用起来都挺舒服，前提是先等它们把这么大的媒体库加载完。要是标签那一条才是你真正在意的，它另外写成了一篇 [Mp3tag 替代品](/mp3tag-alternative)；第一条里响度那一面在 [ReplayGain](/replaygain) 那篇。
    .p3 = 如果你想要的是在 Linux 或 macOS 上原生的 foobar2000 那个形状，rox 就是答案：自己拼的面板、深度标签、作为单个可分享文件的主题，还有面对这么大的媒体库依然一秒之内出窗口。它很新，它的[插件](/plugins)也只到来源、歌词、标签查询和艺人信息为止，视觉上有渲染器，DSP 则什么都没有。这两条都是真实的代价。
    .aside = 上面那五条是底线，不是上限。评分通过 FMPS 和 POPM 进到文件本身，不是进一个你带不走的数据库；多值流派是作为媒体库的一种看法合并的，不是把你的标签改写掉。要是这类东西正是你一直想从媒体库那儿得到的，那就把它指向你的硬盘。

best-closer = 拿你自己的收藏去量
    .body = 真正算数的基准是你硬盘上的那个。自由开源，不用账号，不想安装的话直接从文件夹运行。

## MusicBee

musicbee-breadcrumb = MusicBee 替代品
musicbee-title = { $year } 年，Linux 和 macOS 上的 MusicBee 替代品
    .description = MusicBee 只有 Windows 版。rox 是一款面向大型本地媒体库的原生播放器，Linux、macOS 和 Windows 都有，带深度标签和你自己拼的布局。也写了 MusicBee 仍然做得更好的地方。
    .image-alt = rox 标志，下面是英文原句：a MusicBee alternative that isn't Windows-only。再下面是Metro 工作区里的 rox 播放器，一格格专辑封面，右侧是正在播放的专辑封面

musicbee-h1 = 一个不只在 Windows 上的 MusicBee 替代品
    .lede = 从一台 Linux 或 Mac 机器上看，MusicBee 的问题是：它很好，但它不在那儿。这一页说的是什么真的能搬过来，什么不能。

musicbee-good = MusicBee 擅长什么
    .p1 = 面面俱到。它把大媒体库管得很妥当，处理自动播放列表和队列自动化，同步到便携设备，做播客和网络电台，转换格式，也能换成你看着顺眼的皮肤。它免费、完成度高，对很多人来说是这辈子装的最后一个音乐播放器。
    .p2 = 它同时也只跑在 Windows 上。Wine 能跑出一个版本，附带那句老话：能用，直到某次更新决定它不能。

musicbee-gaps = rox 不做什么
    .body = 先说这个，因为对很多人来说这部分就决定了答案，埋起来只会浪费你时间。
    .close = 四件真事，这个清单没有为了显得诚实而注水。要是其中两件属于你用播放器的方式，那就到此为止。

musicbee-gap-sync = **不做设备同步。** 如果你是通过播放器把音乐搬到手机或者随身听上的，rox 完全没有答案。
musicbee-gap-radio = **没有播客。** 网络电台能放，也能顺手录下来，但 rox 不会去订阅播客源。
musicbee-gap-plugins = **插件不改变播放器。** 一个[插件](/plugins)添加的是可以浏览和播放的来源，或者为整个媒体库提供歌词、标签查询和艺人信息，渲染器则负责画画。改变播放器本身工作方式的扩展，必须是 rox 里本来就有的。
musicbee-gap-ffmpeg = **转换需要 ffmpeg。** rox 能在格式之间转换，但它驱动的是你自己装的 ffmpeg，而不是自带一个编码器；它也不会在送去设备的路上重编码，因为根本没有同步这回事。

musicbee-transfers = 什么能搬过来，什么更好
    .p1 = 媒体库在 MusicBee 用户常见的规模上撑得住。并行扫描器读的是完整标签、真实时长和每个文件自己的编码、采样率和位深，不是扫一眼文件头；标签读不出来的文件会按文件名索引进来，而不是悄悄消失。标签编辑是正经的编辑器，带批量修改、逐文件表格，还有一条写入路径：[先复制再校验](/mp3tag-alternative)，而不是就地改你的原文件。
    .p2 = 界面才是更大的差别。MusicBee 给的是一个好布局加一点换肤空间；rox 给的是五十来种面板，自己排布、带着各自的配置复制、弹出成真正的系统窗口。一整套外观是一个文件，装着布局、调色板和外观，也就是说定下来的那套排布可以递给别人，也可以搬到另一台机器上，而不是只活在某一次安装里。
    .p3 = 自动播放列表能搬。rox 里的智能播放列表是一段保存下来的查询，语法和搜索框一样，可以带排序和上限，面板每次刷新都会重跑，而不是攥着一个过期快照。编辑器里可以写成文字，也可以用一行行规则拼出来，并随时预览这段查询取到什么，所以规则写错了，在存成一个名字之前就看得出来。
    .p4 = 队列自动化也在：队列空了 rox 会补上，来源可以是你的浏览顺序、老是轮不到的那些曲目，或者当前这首听起来是什么样。最后这一条靠的是在你自己机器上分析你的文件，所以哪怕整个互联网都没听说过你的媒体库，它照样有效。

musicbee-size = 规模这个问题
    .body = MusicBee 在 Windows 那张表里，和这里的其他播放器一样，在同一台机器上用同样两个媒体库跑的。在一万首和六万首曲目之间切换，看看你这种规模的媒体库在每个播放器里要付出多少代价。

musicbee-split = 诚实的分界
    .p1 = 留在 Windows，用 MusicBee 同步手机、喂播客？这里没有任何东西能替掉它，换过来会丢掉两个功能，而 rox 对这两个连近似的说法都没有。
    .p2 = 要搬去 Linux 或 Mac，或者已经在那儿、正对着 MusicBee 留下的空缺？这就是这个东西存在的全部理由，交易也很具体：你放弃同步和播客，换来一个原生播放器，标签更深、布局自己搭，六万首曲目下媒体库依然利索。
    .aside = 把一个面板弹进它自己的系统窗口，或者把整套布局作为单个文件递给别人，这两件事在功能对比表里没有行，因为对面没有可比的东西。要是你一直想要的就是这个，rox 就在这儿。

musicbee-closer = 拿你自己的媒体库试试
    .body = 自由开源，采用 AGPL，不用账号，不想安装的话直接从文件夹运行。要是你其实正要离开的是那套配置，这里还有一篇 [foobar2000 对比](/foobar2000-alternative)。

## CaTRoX

catrox-title = CaTRoX，重制成原生播放器
    .description = CaTRoX 这套 foobar2000 主题、是谁做的，以及要让那副样子在 Linux 和 macOS 上原生跑起来、底下不垫 Windows 也不垫 Wine，得付出什么。
    .image-alt = rox 标志，下面是英文原句：CaTRoX, without Windows underneath it。再下面是CaTRoX 工作区里的 rox 播放器，光盘形状的专辑封面旁边是按专辑分组的曲目列表

catrox-h1 = CaTRoX，底下不再垫着 Windows
    .lede = rox 随附一套 CaTRoX 工作区。这一页说的是为什么，以及它站在谁的工作之上。

catrox-credit = 该归谁就归谁
    .body = CaTRoX 是一套 foobar2000 主题。原始设计和配色是 eXtremeHunter1972 的，而大多数人实际在跑的那个版本是 [CaTRoX_QWR](https://theqwertiest.github.io/CaTRoX_QWR/)，由 TheQwertiest 重建和维护。rox 与两者都没有关联，这里也没有他们的任何代码。下面这套工作区是对他们做出来的那副样子的重现。

catrox-was = CaTRoX 是什么
    .p1 = 一套给 foobar2000 用的密集、深色、信息优先的布局：封面渲染成 CD，一侧是一列元数据字段，曲目按专辑分组并带评分小点，菜单栏就在菜单栏该在的地方。人们说 foobar2000 也能好看的时候，指的就是它，而当初大家愿意忍受配置 foobar2000，大半也是因为它。
    .p2 = 它从来不是音乐播放器通常意义上的那种皮肤。CaTRoX 是一堆组件、面板脚本和配置拼起来的。这让它很强，也让它难搬、难分享、容易坏。

catrox-nekorox = NekoRoX 是从哪儿进来的
    .p1 = rox 的作者维护过它的一个分支，前后好几年。[NekoRoX](/nekorox) 是 CaTRoX 加上一堆自定义面板、插件和体验模块：树形和筛选导航、迷你和微型播放器模式、同步歌词面板、封面流、Discord 状态、Last.fm 工具。现在它的 README 顶上有一句话，说它不再维护了，并指向这里。
    .p2 = 那句话的理由就是这一页诚实的内容。全职搬到 Linux 意味着整套东西都要过 Wine，而那个栈是靠一层层变通手段撑起来的，某些地方还在面板里渲染 Internet Explorer，这种东西对翻译层非常不友好。它能跑。它也让人觉得离彻底停下只差一次更新，而里面装着十年的配置。

catrox-recreation = 这次重现
    .body = rox 里的 CaTRoX 工作区，是那套布局用原生面板重新搭出来的：圆形封面渲染、元数据字段列表、按专辑分组带评分小点的曲目列表、菜单栏。它是一副样子的重现，不是任何东西的移植。CaTRoX 的代码一行都不在 rox 里，也不可能在，因为 rox 是 Rust 加 [gpui](@gpui)，而 CaTRoX 是跑在 foobar2000 里的面板脚本。跟 foobar2000 更大范围的那场争论，包括它仍然领先的那些行，在[它自己那一页](/foobar2000-alternative)。
    .after = 变了的是拥有它的代价。在 rox 里，一整套外观是一个文件，布局、调色板和外观装在一起，所以 CaTRoX 工作区在欢迎窗口上点一下就有，而你在它基础上搭出来的东西同样是一个文件，随手就能递给别人。没有组件清单，没有安装顺序，也没有只在原来那台机器上才拼得回来的配置。

catrox-shot-alt = rox 里的 CaTRoX 工作区：封面渲染成圆形 CD，左侧一列元数据字段，写着标题、艺术家、专辑、编码和比特率，右侧是按专辑分组、带评分小点的曲目。

catrox-limits = 你拿不回来的东西
    .aside = 换到的是这样一套布局：在 Linux 和 macOS 上打开，底下不垫 Wine，扛得住系统更新，还能作为一个文件流通。维护了十年原版之后，这笔交易就是 rox 存在的全部理由。

catrox-limit-panels = 不是每个 CaTRoX 面板都有对应物。rox 有自己那五十来种面板，但不是同一批五十种。
catrox-limit-youtube = 没有 YouTube 播放。CaTRoX 和 NekoRoX 都通过组件有过；rox 放的是你硬盘上的东西。
catrox-limit-plugins = 插件能添加来源、歌词、标签查询和艺人信息，渲染器能画画，但两者都不能处理音频，也不能添加新类型的面板。你打算用这类 foobar2000 组件解决的事，要么 rox 里已经有，要么就没有。
catrox-limit-fidelity = 这是一次从外面看着做出来的重现。细节会有出入，逐像素一致从来不是目标。

# $others 是随附工作区的总数减掉这一套。以前写的是字面上的“五套”，两套
# 工作区之前就不成立了。
catrox-closer = 试试看
    .body = CaTRoX 工作区随附在盒子里，在欢迎窗口上点一下就有。另外 { $others } 套也一样，其中包括[一套 Foobar 布局和一套 WinAmp 形状的](/#looks)。

## Cue 表

cue-breadcrumb = Cue 表
cue-title = 一首一首地播 FLAC 加 CUE 整轨
    .description = 整张碟的镜像加旁边的 cue 表，索引成真正的曲目：每一段都能拖动进度、排序、scrobble，也能无缝接进下一段，而你的播放列表永远不会知道有三行共用同一个文件。

cue-h1 = Cue 表，以及能当专辑听的整轨
    .lede = 如果你在拆轨成为默认做法之前就在抓 CD，那你媒体库里有一块是一碟一个 FLAC，旁边配一个文本文件。大多数播放器要么无视这个表，要么把它描述的东西当二等公民。下面是 rox 拿它怎么办。

cue-what = cue 整轨到底是什么
    .p1 = 一个装着整张碟的音频文件，加一个列出每首曲目从哪儿开始的 `.cue` 表。这是保存 CD 的准确做法，因为曲目之间的间隙也是这张碟的一部分，拆轨会把它们扔掉。它也打破了每个媒体库赖以成立的那个假设：一个文件就是一首曲目。
    .p2 = 播放器解决这件事的方式有三种。无视这个表，显示一首七十分钟的曲目。显示表里的曲目，但把它们和真正的媒体库分开，于是搜索、排序和播放列表对它们的行为都不一样。或者把这个断口当真，一次性把它吸收掉。

cue-rows = 真正的行，不是碎片
    .p1 = rox 把表里的每一段索引成媒体库里一个普通的行，用它的文件加它的曲目号来标识。下游的一切都把它读作一首曲目，因为对下游来说它就是。播放列表给它拍快照，收听记录挂在它上面，搜索找得到它，排序列也排得了它，而它们谁都不知道有十一行指向同一个 FLAC。
    .p2 = 大多数实现选的另一条路是合成路径，`album.flac#3`，这让数据库看着整齐，也把问题推给了之后每一段要打开这个路径的代码。哪儿漏剥一次，就是一个静默 bug，从空气里读出标签字节。而一张 cue 表都没有的媒体库，为这一切付出的是零：这些分段住在一张副表里，热路径上没有任何东西会去读它们。

cue-playing = 像播一个文件那样播一段
    .p1 = 引擎把一段当成那首曲目的整个世界：精确定位到它的起点、两端做采样级的裁切，还有一个结束边界，走的和真正的文件末尾是同一条路。无缝、交叉淡化、播完即停和循环全都能用，不需要知道分段这回事。
    .p2 = 头部裁切是关键的那个细节。精确定位落在包边界上而不是精确的采样点上，所以如果不丢掉落点到分段起点之间的那些帧，每首曲目开头都会带着上一首的尾巴。那就是没做完的 cue 实现听起来的样子。
    .p3 = 同一个整轨里连续的曲目共用一个专辑分组，这让交叉淡化不会横跨一张碟自身的无缝接缝。一个整轨播起来就是它当初那张唱片的样子。

cue-scanning = 扫描，以及改主意
    .p1 = 表会认领它的镜像。只要有 cue 列着某个文件，那个文件就不会有自己的行，所以不会出现十一首曲目再加一个七十分钟的重复项。新鲜度按两者中较晚修改的那个算，所以改表或者改音频，下次扫描都会重新切这个整轨。把表删掉，镜像就折回成普通的一行。
    .p2 = 元数据优先用表，读不到就退回镜像自己的标签。在 UTF-8 还不成规矩的年代写的表会有 cp1252 兜底，因为老整轨恰恰就是这个功能面向的人群。

cue-ratings = 不会给整张碟盖同一个章的评分
    .p1 = rox 平时把评分写进文件本身，在一个文件就是一首曲目的时候这是对的。在 cue 整轨上就不对了：镜像属于全部十一首曲目，所以逐曲目写入会给它们每一首都盖上同样的星。
    .p2 = 写入器对这些行拒绝写文件那一半，数值由数据库保管。标签编辑则写进 cue 表本身：标题、艺术家和作曲者写在该曲目的行里，专辑字段作用于整张表。整轨上拿到的是逐曲目评分，而镜像出来时字节完全没变。

cue-outstanding = 暂时还没做的
    .body = 波形峰值和声学分析仍然读整个镜像，而不是那一段。歌词是按文件走的，所以整个整轨共用一份。逐段的 ReplayGain 测量和 FLAC 内嵌的 CUESHEET 块，都还没处理。这些都是叠在分段标识方式之上的增量，谁都不会改变它。

cue-later = 你要过一阵才会注意到的那些部分
    .aside = 衡量这件事的标准不是整轨能不能播。是一个月之后，媒体库里还有没有什么东西因为出自一个镜像而行为不同。

cue-later-m3u = m3u 导出把分段写成 `path#N`，导入优先精确路径匹配，所以一份列表在别的软件里转一圈回来，不会塌成那个镜像。
cue-later-scrobble = Scrobble 和“正在播放”按这一对去重，所以一张碟的十一首曲目 scrobble 成十一首，而不是一首很长的。
cue-later-listens = 重新扫描后收听记录按段重新挂上，所以哪怕每一段带着完全相同的标签，一张碟也能保住逐曲目的播放历史。
cue-later-replaygain = 只有 ReplayGain 的专辑那一对数值会带过来。针对整张碟镜像写的曲目数值描述的是这张碟，所以会被忽略而不是被采信。

cue-closer = 让它指向你从没拆过的那批
    .body = 扫描器第一遍就会把这些表连同其他一切一起收进来。更多内容见[规模上来之后什么会崩](/best-music-player)。

## foobar2000

fb-breadcrumb = foobar2000 替代品
fb-title = { $year } 年，Linux、macOS 和 Windows 上的 foobar2000 替代品
    .description = foobar2000 把面板布局、深度标签和主题社区做对了，又把其中大半困在了 Windows 上。rox 是一款原生、开源的播放器，把这三样都带到了 Linux 和 macOS。
    .image-alt = rox 标志，下面是英文原句：a foobar2000 alternative that runs everywhere。再下面是Foobar 工作区里的 rox 播放器，艺术家和专辑两列旁边是按专辑分组的曲目列表

fb-h1 = 一个到处都能跑的 foobar2000 替代品
    .lede = foobar2000 同时做对了三件几乎没有别的东西能同时做对的事，又把其中两件困在了 Windows 上。rox 就是把三件全带过来的那次尝试。

fb-right = foobar2000 做对了什么
    .p1 = 界面是你用面板拼起来的，而不是开发者给什么就收什么。在这之上还长出一个主题社区，CaTRoX、[NekoRoX](/nekorox) 和 Georgia 之所以存在全靠它。还有一套标签和媒体库管理，收藏深到几万个文件也不会垮。
    .p2 = 做到其中一件的播放器不少。做到两件的很少。三件全做到的那一套，实际上已经二十年只在 Windows 上，而每一次想把它搬走，都意味着要放弃其中一件。

fb-leaves = 它在哪儿撂下你
    .p1 = 在 Linux 上没有官方的 foobar2000 构建，所以诚实的选项是 Wine 或者别的东西。Wine 能用，直到它不能用为止。像 CaTRoX 这样的皮肤靠的是一层层变通手段，某些地方还在面板里渲染 Internet Explorer，把它放进翻译层里跑，有多少是靠运气撑着就看得非常清楚了。每一次，它都离系统更新一步之遥。
    .p2 = macOS 比过去好。foobar2000 v2 出了真正的 Mac 版，布局可以自定义，也有一些组件已经支持它。但让 Windows 版值得花一个周末配置的组件和皮肤生态，大部分仍然只在 Windows 上。
    .p3 = 至于 Windows 本身，没什么不对。这句话值得明说：如果你在 Windows 上，你的 foobar2000 好好的，rox 不是什么紧急情况。

fb-does = rox 为此做了什么
    .p1 = 三个平台上都是原生的，每个平台一个可执行文件，用 Rust 写在 [gpui](@gpui) 上。五十来种面板由你自己排布、带着各自独立的配置复制、弹出成真正的系统窗口。媒体库扫描器读的是完整标签、真实时长和每个文件自己的编码、采样率和位深，不是扫一眼文件头，而且在六万首曲目下撑得住。
    .p2 = 变化最大的是主题这一块的答案。一套工作区就是一个文件，布局、调色板和外观装在一起。随你改、随你玩坏，再递给别人，对方拿到的和你手上的一模一样。盒子里那 { workspace-count } 套里有一套是 [CaTRoX 重现](/catrox)，这就是最诚实的意图声明。

fb-shot-alt = rox 里的 CaTRoX 工作区：foobar2000 皮肤的原生重现，封面渲染成圆形 CD，左侧一列元数据字段，右侧是按专辑分组、带评分小点的曲目。

fb-table = 并排看
    .caption = foobar2000 和 rox 在平台支持、主题、许可和成熟度上的对比
    .area = 方面
    .method = 有三行归 foobar2000，而且正是那种要花好几年才追得平的三行。一张某一列全赢的对比表是广告，不是对比。

fb-row-linux = Linux 原生
    .fb = 没有官方构建。只能 Wine。
    .rox = 一等公民，x86_64。

fb-row-macos = macOS 原生
    .fb = 从 v2 起有官方构建。
    .rox = 一等公民，Apple Silicon。

fb-row-windows = Windows 原生
    .fb = 它的主场。二十多年。
    .rox = 一等公民，x86_64。

fb-row-panels = 自己拼的面板
    .fb = 有。默认界面带布局编辑，Columns UI 还有自己的面板。
    .rox = 五十来种面板，内置，不用装组件。

fb-row-sharing = 分享一套外观
    .fb = 一套皮肤是组件、配置加脚本。出了名的难伺候。
    .rox = 一个文件，装着布局、调色板和外观。

fb-row-source = 源码可得
    .fb = 闭源免费软件。
    .rox = AGPL-3.0，一行不落。

fb-row-components = 组件生态
    .fb = 一代接一代往上垒。你想得到的都有。
    .rox = 插件管来源、歌词、标签查询和艺人信息，渲染器管视觉。没有 DSP，没有界面。

fb-row-maturity = 成熟度
    .fb = 从 2002 年起。它不会给你意外。
    .rox = 从 2026 年起。它偶尔会。

fb-row-footprint = 体积
    .fb = 出了名的小。
    .rox = 一个 166 MB 的可执行文件，下载包 56 MB，Linux 上六万首曲目下常驻 164 MB。

fb-not = 谁不该换
    .p1 = 如果你在 Windows 上，组件都配好了，这套东西稳定了十年，那这里没有任何值得你折腾的东西。如果你依赖某个 foobar2000 组件来做 DSP 或者提供它自己的界面面板，rox 替不了它：它的插件只能添加来源、歌词、标签查询和艺人信息，它的渲染器只能画画，到此为止。如果你想要的是一个已经把所有错都犯完了的软件，rox 还差二十年火候。
    .p2 = 如果你搬去了 Linux，把那套配置留在了身后，或者你在 Mac 上，用不了当初依赖的大多数组件，那这个东西造出来对着的就是这个空缺。
    .p3 = 来得晚也有另一面，值得说清楚。rox 里没有任何东西必须跟 2002 年做的某个决定保持兼容，正因如此，一整套外观最后是一个可分享的文件而不是一张组件依赖图；一份代码覆盖三个平台；四十来种面板随包一起来，而不是一次一个下载地攒出来。这也是曲目标识从一开始就没跟文件路径绑死的原因，而那正是以后能把本地媒体库和别的东西合起来的关键。那 166 MB 里大部分讲的是同一个故事。
    .aside = 面板能弹进真正的系统窗口，调色板能跟着正在播放的封面重新染色，这两件事从来没进过上面那张表。另一列里没有东西可填。要是你想要的正是这类差别，rox 就是该去的地方。

fb-closer = 拿你自己的媒体库试试
    .body = 免费，开源，采用 AGPL，不用账号，不想安装的话直接从文件夹运行。把它指向那个能把别的播放器搞垮的收藏。
    .fine = 或者先读[源码](@repo)。播放器既然要你给出标签写入权限，这么评估它是合理的。还在掂量？[把媒体库播放器分开的那些标准](/best-music-player)另外写了一篇，附带基准测试。

## Mp3tag

mp3tag-breadcrumb = Mp3tag 替代品
mp3tag-title = { $year } 年，Linux 和 macOS 上的 Mp3tag 替代品
    .description = 从 MP3、FLAC 到 APE、Musepack 的批量标签编辑，给乱七八糟的导入准备的逐文件表格，写进文件本身的评分，还有一条永远不会就地改原文件的写入路径。
    .image-alt = rox 标志，下面是英文原句：a tag editor you can point at ten thousand files。再下面是选中了八首曲目的 rox 播放器，旁边打开着标签编辑器

mp3tag-h1 = 一个标签编辑器，敢让你对着一万个文件跑
    .lede = 大多数人说标签编辑器时指的就是 Mp3tag，而它没有 Linux 版。rox 内置了一个完整的编辑器，还有一条为“批量大到‘一般都没事’不够用”这种情况准备的写入路径。

mp3tag-isnt = 先说它不是什么
    .p1 = rox 是音乐播放器，里面装着一个正经的标签编辑器。Mp3tag 是专职的标签工具，而在“做一个专职标签工具”这件事上它更好：脚本、动作、可以拼装的格式串，还有二十年磨掉的棱角。如果你要的是独立工具，在 Windows 上对着某个文件夹跑一遍就关掉，那就用它。
    .p2 = 在 rox 里做这件事的理由是，给媒体库整理标签通常不是一件做得完的任务。它发生在听歌途中，顺手改掉刚发现有问题的那个文件，所以编辑器挂在播放器和媒体库上正是重点，而不是妥协。

mp3tag-write = 写入路径
    .p1 = 就算你永远不装 rox，这一部分也值得一读。大多数标签写入器是就地改你的文件：打开原文件，重写元数据区域，然后祈祷。这样做几万次都没事，出一次事就是灾难，因为中途崩溃、磁盘满了或者硬盘被拔掉，留下的那个文件再也解析不了，而你的音频还在里面。
    .p2 = rox 从不往原文件里写。每一次编辑都会复制文件、在副本上应用改动、把元数据读回来校验、对音频流做哈希确认和进去时逐字节一致，然后才原子地把副本重命名覆盖原文件。任何一步失败就删掉副本，你的文件毫发无损，因为它从头到尾就没以写入方式打开过。
    .p3 = 每个文件也是隔离的，所以四千个文件里冒出一个特别有病的，失败的就它一个，不会把整批拖下水。

mp3tag-cost = 代价
    .body = 复制、校验、重命名意味着每次编辑都要短暂占用和文件等大的空闲空间，而且比就地写慢。在几千个 FLAC 的批量上，那是实打实的时间和磁盘。这是 rox 有意做的取舍，也正因如此，这个编辑器敢对着一整个媒体库跑，而不只是一个文件夹。

mp3tag-batch = 批量编辑，但不把它压平
    .p1 = 选任意数量的曲目，编辑器会打开成一份共享表单。每个文件都一致的字段显示它的值；不一致的字段留空，下面标着“多个值”。只有你真的动过的字段才会写入，所以没碰过的字段永远不会重写文件；而那些盖到整个选区上会变成胡说八道的字段，也就是标题、曲目号和碟号，在批量里会自己锁上。
    .p2 = 批量里有某个文件不对时，表单会换成表格：一行一首曲目，一列一个字段，那些锁住的逐曲目字段可以就地编辑。这就是给“每个标题和编号都错得各不相同”的那种导入准备的视图，比一个个字段点进去强。两个视图走同一条写入路径，作为一个批次提交，结果不用重新扫描就落进媒体库。

mp3tag-specs = 它读什么、写什么
mp3tag-spec-formats = **格式。** ID3v2、Vorbis comment、MP4 atom 和 APEv2 都在一个编辑器后面，所以 MP3、FLAC、Opus、M4A、WavPack、Monkey's Audio 和 Musepack 都是同一块屏幕。Ogg Vorbis、WAV、AIFF、CAF、Matroska 音频和裸 AAC 文件能播放也能进媒体库，但 rox 没法往里面写标签。
mp3tag-spec-ratings = **评分。** 通过 FMPS 和 POPM 写进文件本身，不是写进一个你带不走的数据库。
mp3tag-spec-genres = **多值流派。** 真正的列表，合并是作为媒体库的一种看法保存的，不是把你的标签改写掉。
mp3tag-spec-art = **封面。** 多图专辑封面，添加和替换走同一条原子路径。
mp3tag-spec-lookup = **查询。** 标签和封面来自 MusicBrainz、iTunes 和 Deezer，通过同一套差异视图应用，写入之前先看到会变什么。
mp3tag-spec-repair = **修复。** 针对标签以特定已知方式损坏、而不只是写错了的文件跑一遍，也就是别的标签工具会把它显示成一个文件名加零时长的那些。
mp3tag-spec-patterns = **模式，两个方向。** 像 `%artist% - %title%` 这样的格式串能从文件名里读出标签，同一个模式反过来跑就能按标签重命名文件。两个方向都会在写入任何东西之前逐曲目预览。
mp3tag-spec-replace = **查找和替换。**批量选择里值不一致的任何字段都能填一个查找和一个替换，纯文本或者带 `$1` 的正则，预览会在写入任何东西之前数出有多少曲目会变。
mp3tag-spec-sortnames = **排序名称和读音。**文件自带的排序标签决定一个名字排在哪。没有的地方，MusicBrainz 补上艺人的排序名称，日文、韩文和中文名字会得到一个拉丁字母读音，喂给搜索和字母栏。两者都存在 rox 的数据库里，你的文件不动。
mp3tag-spec-health = **媒体库健康。**一个由方块组成的窗口，每个标签一块，各自打开筛选到缺这个标签的曲目的媒体库：流派、年份、评分、排序名称、ReplayGain，再加封面、重复和曲目编号的缺口。

mp3tag-stay = 谁该继续用 Mp3tag
    .p1 = 如果你在 Windows 上，而且靠动作、脚本或者更花哨的格式串工作，rox 没有对应物，换过来是降级。如果你要的标签工具不该兼做播放器，那这个形状整个就不对。
    .p2 = 如果你在 Linux 或 Mac 上，或者标签整理是在听歌途中发生的，而不是当成一件单独的活儿，那这就是它填的那个空缺。
    .aside = 写入路径是那个没有对手可比的部分。覆盖原文件之前先校验音频流的哈希，标签工具一般不这么干，除非它早就打算对着你全部的收藏跑。要是你想在一次编辑和你的文件之间垫上这么一层谨慎，这里就有。

mp3tag-closer = 让它指向你一直在躲的那个文件夹
    .body = 自由开源，不用账号，不想安装的话直接从文件夹运行。[媒体库那一面](/best-music-player)另外写了一篇；如果你是从一套 Windows 配置里出来的，这里还有 [MusicBee](/musicbee-alternative) 和 [foobar2000](/foobar2000-alternative) 的对比。

## 可视化

viz-breadcrumb = 音乐可视化
viz-title = 长在播放器里的音乐可视化效果 - rox
    .description = 频谱、波形和 VU 面板，放在面板里或整个应用背后的 Milkdrop 预设，加上由你从正在播放的音频里取出、并随意路由的具名信号驱动的 WGSL 着色器。
    .image-alt = rox 标志，下面是英文原句：a visualizer that lives in the player。再下面是一个 Milkdrop 预设，在发光的地平线周围画出琥珀色的圆环

viz-h1 = 住在播放器里的可视化效果
    .lede = 大多数播放器给一个频谱分析器就到此为止。rox 有那些面板，有一个能跑二十年预设的 Milkdrop 引擎，而在它们下面还铺了一层调制：从音频里取出的具名信号，路由进你自己写的着色器输入，跟主题的其余部分存在同一个文件里。

viz-panels = 先说普通面板
    .p1 = 频谱面板有柱状、方块和线条三种样式，还有渐变、带自己重力的峰值帽、频率标签，以及分区功能：在你选的频率上下用不同的窗口大小分析，让频率范围的两端各自决定要反应快还是分辨细。波形画的是整首曲目，按声道分开，点哪儿就跳到哪儿。还有一个 VU 表，和一个用真正 3D 转封面的封面架。这些全都不用写一个字的代码，也是大多数人真正会用的。
    .p2 = 暂停会把柱子冻在原处，而不是让它们落到地板上。听起来是小事，直到你想看清刚才暂停的到底是哪一瞬间。

viz-milkdrop = Milkdrop，在面板里，也在一切的背后
    .p1 = Milkdrop 面板在自己的线程里通过 libprojectM 渲染预设，再把结果走跟其他东西一样的着色器链画出来，所以它像任何面板一样能停靠、成标签页、弹出成窗口，表面着色器也照样能盖在上面。rox 自带十八个预设。把预设包放进“预设”页面写明的文件夹里，Cream of the Crop 或者原版 MilkDrop 那一套都行，然后点重新扫描。包里自带的贴图会自己被找到。
    .p2 = “选择预设”在单独的窗口里打开浏览器：文件夹树或缩略图网格、筛选、收藏开关和键盘导航。点一个预设，它马上就在窗口背后加载，所以你看到的是真实渲染，不是预览。轮换决定“下一个”“上一个”和定时切换在哪一组里转，锁定则跨曲目守住一个预设。
    .p3 = 同一个引擎也当作背景跑在每个窗口后面，按你设定的强度合成在模糊的封面上。预设可以保留自己的颜色、为浅色主题翻转、用调色板来画，或者取正在播放的封面的颜色而留下预设自己的细节，专辑染色还会把色相往封面那边推。队列停下时它会淡出，渲染线程也停掉，所以闲着的画面不花任何东西。

viz-shaders = 着色器，铺满 rox 的每一块表面
    .p1 = rox 的着色器就是一个 WGSL 片元阶段。它可以跑在单个面板的主体上，可以自己占一个着色器面板，可以铺成盖住整个窗口的覆盖层，可以当画在封面之上、所有面板之下的背景，也可以是画布上的一个项目。覆盖层和背景各带一个开关，能扩展到 rox 打开的每一个窗口。它们的语言、uniform 块和路由都一样。
    .p2 = 每个着色器都拿得到时钟、分辨率、指针，还有八个描述当下的元浮点数：音量、播放头在曲目里的位置、音频是不是真的在动、曲目的长度，以及当前调色板渲染得有多暗，这样着色器能自己适配浅色和深色，而不是只服务它写出来时对着的那个主题。
    .p3 = 面板着色器还能读到面板实际画了什么。遮罩绑定会把面板自己的绘制重放到透明底上交给它，面板也会公布自己内容的形状，所以阴影或者辉光跟着那张加了黑边的封面走，而不是跟着它两侧的空白走。
    .p4 = 一个阶段不够用时，一条 `// @pass` 注释会把文本拆成一条链，最多八个阶段，每个阶段都能按名字读取它之前的阶段。模糊金字塔或者两级泛光要的就是这个。一行 `// @asset` 指定一张要采样的图片，而 `// @asset art: @cover` 绑定的是正在播放曲目自己的封面，换曲时重新绑定。应用随附十个示例，各自演示这套约定的不同部分，而不是十种等离子变体。
    .p5 = 把面板指向硬盘上的一个文件，rox 会盯着它。在编辑器里一保存，窗口就拿到了。保存后编译不过，屏幕上留着上一个能用的版本，错误显示在面板里，因为让画面整个消失是发现自己敲错一个分号的糟糕方式。

viz-signals = 信号才是不一样的那部分
    .p1 = 里面只有时钟的着色器是屏保。让它变成可视化效果的是你喂给它什么，而在 rox 里那是一池全应用共享的具名信号。信号在一个独立窗口里搭，位置在“应用”下面、均衡器旁边，窗口带着一个频谱和一套播放控制，理由和均衡器一样：挑频段得对着真正在放的东西，眼睛耳朵一起用。
    .p2 = 来源有七种。**频段**是两个频率之间的能量，一次渐强靠的就是这个信号。**电平**是整个混音。**起音**在某个频段跳过它自己最近的均值时脉冲一下，一次击打走的就是这个信号。**节拍**在某个频段的每一拍上脉冲，音乐又密又响的时候也照样找得到拍子。**触发**在某个频段越过你画的那条线时脉冲，适合那种移动均值一直降不下来、起音过了第一小节就没声了的素材。**累加**把另一个信号随时间加起来并在 1 处回绕，这样着色器可以把它读作一个相位：音乐响时往前走，不响时停住。**新曲目**在另一首曲目开始时脉冲一下。
    .p3 = 每一种都带响应平滑和一个门限。门限是那个真正对得起自己位置的设置：频段要是贴着房间底噪，挂在它上面的每个旋钮就永远稍稍偏离静止位置，而带曲线的阈值会在击打之间交出真正的静默。表盘画的是没过门的值，阈值横标在上面，因为柱子一旦在自己门限下面消失掉，对摆放这个门限就毫无帮助了。
    .p4 = 一条路由把一个信号接到一个参数上，再带一个输出区间和一条曲线：这个信号、这个目标、从这儿到那儿、按你选的方式弯曲。路由能通到每个着色器都有的十六个槽位，以及画布项目的位置、旋转、缩放和不透明度。没有路由的着色器槽位就是一个普通滑块，所以一套外观可以一半是演出、一半是手动摆好的。

viz-canvas = 画布
    .p1 = “画布”面板在同一台相机下按纵深摆放项目：装着普通面板的网格、图片、文字、着色器，以及把它们编在一起、一起移动和倾斜的组。图片、渲染目标和简单的着色器有真正的透视。面板和文字始终正对屏幕保持平面，但仍然保留纵深顺序和视差。一张画布可以铺满整个窗口。
    .p2 = 路由按一个信号，或者按画布自己的时钟上运转的时间周期，移动项目的位置、旋转、缩放或不透明度。点击一个项目可以运行 rox 命令列表里的一条命令，就是“自定义控件”按钮从中挑选的那份列表。文字可以用带 `%field%` 占位符的模式显示正在播放的内容，项目也可以随播放器状态改变样子或者隐藏，这些都从列表里选。项目也可以一直藏着，等指针移动或悬停在上面时才出现。
    .p3 = “导出对象”把一个项目，通常是一个组，连同它用到的图片、着色器和信号存成一个 `.roxo` 文件。这样别人外观里的一个时钟或者一枚徽章，就能放到你的画布上，而不用替换掉你自己的外观。

viz-renderers = 渲染器
    .body = 渲染器是 rox 之外的一个程序，为“渲染器”面板、画布上的渲染目标或者窗口背景画图。这就是 Spout 和 Syphon 在 VJ 软件里普及开来的分工，一个程序画、另一个程序显示，在这里通过 rox 交给渲染器的共享内存来完成。rox 把音乐的信号和播放位置发给它，再显示它写回来的帧，所以它能画出单个 WGSL 阶段画不了的东西，比如视频或者 3D 场景，而它的代码一行也不在 rox 里面运行。它以 `.roxr` 包的形式安装，通过一张卡片打开，跑在沙盒里。[渲染器怎么安装和运行](/plugins#renderers)。

viz-tap = 在音量旋钮之前取的
    .body = 视觉读取的那个采样点在输出音量之前。把音乐调小，画面不会跟着变轻，在某个音量下调好的信号换成任何音量都照样成立。均衡器和 ReplayGain 仍然会体现出来，因为它们在上游，也是你听到的一部分。

viz-critters = Critters，作为论据
    .body = 盒子里有一套工作区，是把整个播放器渲染成 1 位印刷品：每一块表面上的有序抖动、跟着超低频压碎的色调，还有面板后面一面随歌移动的噪点墙。它就是一个文件，里面五个信号加四个着色器，没有任何一处是应用里的特例。
    .caption = 从欢迎窗口加载它，然后打开设置，把它拆开看。[其余那些](/#looks)。

viz-trust = 跑陌生人的着色器
    .p1 = 着色器是装在工作区文件和对象文件里流通的，也就是说导入进来的一套外观带着别人的代码。
    .p2 = 在你点头之前什么都不会跑。每个着色器的源码都会做指纹，批准列表只在本机，而且只有直接操作才写得进去：选了文件、点了重新加载、选了预设、按了“批准”。随包裹到来的那套外观就停在那儿，下面挂个按钮，直到那一刻为止。rox 随附的示例天生受信任，因为它们是编译进可执行文件的。
    .p3 = 打开它会弹一个确认窗口，等你回答，不倒计时，而这个窗口本身永远不会被着色。不管着色器把屏幕其余部分弄成什么样，退出去的那条路一直看得清。

viz-limits = 没有处理的部分
    .aside = 从“我想让整个播放器跟着底鼓闪”到真的做到，中间是一个频段、一个门限和一条路由，三样都不需要重新编译。

viz-limit-routes = 路由通到着色器槽位和画布项目。面板自己的设置，比如频谱的频率范围，还是手动调的旋钮，所以一个跟着音乐动的面板，就是放在画布上的面板。
viz-limit-canvas = 在画布上，面板和文字始终正对屏幕保持平面。读取屏幕、图片或者自己上一帧的着色器，或者有不止一个通道的着色器，也保持平面。
viz-limit-avs = 是 Milkdrop 预设，不是 AVS。Winamp 的 AVS 没有导入器。而且预设是你磁盘上的文件，所以加载了哪一个只留在这台机器上，不会跟着工作区走。
viz-limit-midi = 没有 MIDI 或 OSC 控制器支持。驱动画面运动的是音频、指针和画布自己的时钟。
viz-limit-battery = 整窗通道每一帧都是一次实打实的 GPU 通道，而渲染器背景或者带时间路由的画布，在音乐停下时也会让窗口一直重画。笔记本用电池时，这是你自己做的选择。

viz-closer = 拿你自己的媒体库试试
    .body = 这里没有任何东西往外打电话：分析的就是已经在过播放器的那段音频。更多内容见[一套工作区都装了什么](/#exchange)。

## NekoRoX

neko-title = NekoRoX，那套 foobar2000 主题，重制成原生
    .description = NekoRoX 曾是 foobar2000 上的一个 CaTRoX 分支：自定义面板、同步歌词、Discord 状态、Last.fm 工具。它现在归档了，而 rox 是它作者转而造出来的原生播放器。
    .image-alt = rox 标志，下面是英文原句：NekoRoX, the foobar2000 theme, and where it went。再下面是在 foobar2000 里运行的 NekoRoX 主题，封面流旁边是带星级评分的曲目列表

neko-h1 = NekoRoX，那套 foobar2000 主题，以及它后来去哪儿了
    .lede = NekoRoX 是一套 foobar2000 主题：CaTRoX 的一个分支，上面堆了十年的面板、插件和修补。我以 [catlinman](https://github.com/catlinman) 的身份维护它，直到它不再维护得动。rox 是我转而造出来的东西，它的默认外观就是那套布局从头重搭的版本。

neko-shot-alt = NekoRoX 这套 foobar2000 主题：深色布局，带 INF、BIO、LYR、ART 和 LIB 标签页，左侧是封面墙，右侧是按专辑分组、带星级评分的曲目，底部横着一条琥珀色波形和一个频谱分析器。
neko-shot-caption = 2022 年，Windows 上跑在 foobar2000 里的 NekoRoX。

neko-was = NekoRoX 是什么
    .p1 = 一套现成的 foobar2000 配置，解压进 `%appdata%` 就是一个搭好的播放器。深色、密集，有信息、简介、歌词、封面和媒体库的标签页，一侧是封面墙，曲目按专辑分组带评分小点，底部横着一条琥珀色波形。底下是 Columns UI、一堆 JScript 面板、一个 `.fcl` 布局文件，还有一个字体文件夹，得手动安装。
    .p2 = 它起源于 [CaTRoX](/catrox)，eXtremeHunter1972 的主题，后来由 TheQwertiest 接着做下去。NekoRoX 加上了树形和筛选导航、迷你播放器模式、同步歌词面板、封面流、Discord 状态和 Last.fm 工具，一路上也把 TheQwertiest 的不少工作合了回来。底层脚本没有一份是我的，README 从来都是这么写的。

neko-where = 去哪儿找它
    .body = 仓库还在 [github.com/catlinman/foobar2000](https://github.com/catlinman/foobar2000)，文件也还能用。它不再维护，只有 Windows，而且它依赖的好几个组件已经陈旧，或者从原来的托管处消失了。想跑就跑，只是要知道没人在修它了。

neko-alpha = AlphaRoX，浅色的那个
    .body = 同一套主题，调色板反过来，发在这个账号下叫 [AlphaRoX](https://github.com/zealsprince/foobar2000)。它是 NekoRoX 的分支，而 NekoRoX 是 CaTRoX 的分支，这基本上就说明了用这种方式分发一套外观有什么问题。现在的状态和 NekoRoX 一样：还在，还能用，没人维护。
    .alt = AlphaRoX 这套 foobar2000 主题：NekoRoX 的浅色版，白色背景，左侧是封面墙，右侧是按专辑分组、带星级评分的曲目，底部横着一条蓝色波形和频谱分析器。

neko-stopped = 它为什么停了
    .p1 = 我全职搬到了 Linux，也就意味着整套东西都要过 Wine。它能跑。它也在面板里渲染 Internet Explorer，而那个栈是靠一层层变通手段撑起来的，最受不了的就是翻译层。每一次 foobar2000 更新，每一次 Wine 更新，都是拿十年配置在抛硬币。
    .p2 = 更深的问题是格式。一次 NekoRoX 安装不是一个文件，是一份组件清单、一个安装顺序，外加一组路径，只在原来那台机器上才拼得回来。这就是为什么 README 要让人把四个目录复制到两个不同的地方。分享一套外观不该需要一页说明书。

# $others 是随附工作区的总数减掉默认那套和 CaTRoX，这两套句子里已经点名了。
# 以前写的是“另外四套”。
neko-rox = rox 拿它做了什么
    .body = rox 是一款用 Rust 写的原生播放器，跑在 Linux、macOS 和 Windows 上，底下没有 foobar2000，也没有 Wine。它的默认工作区是 NekoRoX 布局用原生面板重搭出来的，这也是那两张截图看起来像亲戚的原因。盒子里还有一套 [CaTRoX 工作区](/catrox)，另外还有 { $others } 套。

neko-default-alt = 默认的 rox 工作区，NekoRoX 布局的原生重建：封面网格旁边是带星级评分的播放列表，底部一条琥珀色波形进度条，还有简介、歌词和元数据的标签页。

neko-carried = 功能清单，一条一条
    .after = NekoRoX 做不到的那件事，是我最在意的。在 rox 里，一整套外观是一个文件，布局、调色板和外观装在一起，所以递给别人一套工作区，你的配置就在他手上了。没有组件清单，没有安装顺序，没有字体目录。

neko-had-nav = 树形和筛选导航
    .now = 文件夹树面板，加上一个跨艺术家、专辑、流派和年份的级联筛选面板。
neko-had-mini = 迷你和微型播放器模式
    .now = 每套工作区带一个迷你布局，从播放控制里切换，窗口大小自己算一份。
neko-had-ontop = 总在最前
    .now = 窗口控件里的“置顶”按钮能让窗口保持在其他窗口之上，“迷你播放器置顶”则在迷你布局下自动置顶。在 Wayland 上需要 KWin，并且不能是 Flatpak 安装。
neko-had-ratings = 评分和播放次数视图
    .now = 五星或十分制评分，写入 POPM 和 FMPS，还有一个可排序的播放次数列。
neko-had-youtube = YouTube 音频搜索和播放
    .now = 没有。rox 放的是你硬盘上的文件。
neko-had-covers = 封面查看器和封面流
    .now = 一个封面面板，再加一个专辑转盘，把两侧的邻居缩小压暗。
neko-had-lyrics = 实时同步歌词
    .now = LRC 歌词跟着播放头高亮，歌词带逐字时间时逐字跟随，点一行就跳过去，从 lrclib 获取。
neko-had-viz = 可视化效果和振幅进度条
    .now = 一条可以拖动的整曲波形、一个 FFT 频谱、一个 VU 表，还有用 projectM 跑的 Milkdrop 预设。
neko-had-discord = Discord 富状态
    .now = 正在播放、播放状态和已播时间，走 Discord IPC。
neko-had-bio = 实时简介查询
    .now = 艺术家简介，带艺人图片、标签、听众数和相似艺术家。
neko-had-lastfm = Last.fm 集成
    .now = Scrobble、正在播放、红心同步为喜爱，还有喜爱曲目导入。

neko-closer = 去拿 rox
    .body = 免费、开源，每个平台一个可执行文件。[首页](/#looks)展示随附的 { workspace-count } 套外观，[foobar2000 对比](/foobar2000-alternative)写了 foobar2000 仍然领先的地方。

## ReplayGain

rg-title = 讲清楚 ReplayGain，以及打开它的代价
    .description = ReplayGain 到底做了什么、曲目增益和专辑增益的区别、峰值为什么重要、没人测过的文件怎么办，以及 ReplayGain 和位完美播放为什么不能兼得。

rg-h1 = ReplayGain，以及它让你付出什么
    .lede = 为什么一张专辑比下一张响一倍、这个修正实际对你的音频做了什么，以及它和位完美播放为什么没法兼得。

rg-problem = 它解决的问题
    .p1 = 唱片不是按同一个响度做母带的。同一张专辑的 1985 年 CD 和 2005 年重制版可能差十分贝甚至更多，那是“舒服”和“伸手去够音量旋钮”之间的差别。把跨四十年的媒体库打乱来听，每三首就得调一次音量。
    .p2 = ReplayGain 解决这件事，不碰你的音频。分析会量出一首曲目离参考响度有多远，把那个数字以分贝写进文件的标签，播放时播放器读到它、施加它。没有重新编码，也毁不掉任何东西，因为修正住在一个标签里，底下的音频还是你原来那份。

rg-modes = 曲目增益和专辑增益
    .p1 = 每个测过的文件都带着两个数字，在它们之间怎么选，是唯一一个真正改变听感的设置。
    .track = **曲目增益**给每首曲目单独定电平。每首歌到达时都是同一个响度，随机播放要的就是这个。它也会把那些有意做出动态的专辑压平：大结局之前那段安静的间奏会被抬到和它一样响，制作人想要的效果就没了。
    .album = **专辑增益**给整张唱片的每首曲目施加同一个数值，这个数值是从整张专辑算出来的。专辑内部的相对差异完全按母带保留下来，而这张专辑作为一个整体和别的专辑齐平。整张从头听到尾的话，这是正确的默认值。
    .setting = rox 把这个做成设置项，打开每首曲目时施加所选的那个数值，所以它是一项偏好，不是烤进文件里的东西。

rg-peak = 峰值，以及提升为什么会削波
    .p1 = 除了增益，测量还会记下曲目里最响的采样。那个数字重要，是因为 ReplayGain 的修正是双向的：安静的录音会拿到正增益，而已经接近满刻度的采样再乘上去，就被推过了头。过了满刻度无处可去，波形削平，你听到的是文件里本来没有的失真。
    .p2 = 拦住它的就是峰值。rox 拿标签报告的峰值给提升封顶，所以安静的曲目只抬到不削波的那个程度。结果是有些安静的曲目会略低于目标响度，这是正确的取舍，也是峰值要存下来的全部理由。

rg-unmeasured = 没人测过的那些文件
    .p1 = ReplayGain 只对带着这些标签的文件有效，而在一个攒了二十年的真实媒体库里，很大一部分不带。历史上这意味着播放器能用之前，先得拿一个单独的标签工具把所有东西跑一遍。
    .p2 = rox 会读已有的标签，用的是它索引的每种格式里的标准名字：ID3v2 里的 TXXX 帧、FLAC 里的 Vorbis comment、MP4 里的自由格式 atom、WavPack、Monkey's Audio 和 Musepack 里的 APEv2 标签，还有 Opus 自带的 R128 增益标签，读入时换算到 ReplayGain 的参考值。其余的它自己用 EBU R128 响度分析测，把结果存到媒体库里并标记为“测得”，这样以后重新扫描能把 rox 自己的数字和标签工具写的区分开。要是你更希望这些数字住在文件里，有一个设置会把它们写回去，走的是标签编辑器那条同样带校验的写入路径。
    .p3 = 这一轮分析可以自己跑。打开自动测量之后，导入结束、文件夹监视稳定下来，文件就会测一次；而往一张已经测过的专辑里丢进一首曲目，整张唱片都会送回去重测，因为专辑增益说的是这张唱片，不是这个文件。

rg-skip = 大多数页面跳过的那部分
    .p1 = ReplayGain 把你的采样乘上一个数字。那就是处理。不是无损，也不是直通，所以播放器要是声称 ReplayGain 和位完美输出同时成立，它描述的是一件不可能发生的事。
    .p2 = 如果你有一台精挑细选的 DAC，这件事就重要。位完美意味着到达转换器的采样就是文件里的采样，未经修改，所以任何缩放它们的东西都终结了这个说法：低于单位增益的音量控制、均衡器、ReplayGain。响度归一化没有任何一种版本能不碰这些比特，因为改变响度就是在改变比特。
    .choice = 这两个要哪一个是个真实的选择，不是脑筋急转弯。位完美重要，是在你对着好硬件认真听一张专辑的时候。ReplayGain 重要，是在其余每一个小时里，媒体库在随机播放，而你宁愿不去碰音量。大多数人应该开着 ReplayGain 然后别再操心。重点是知道现在开着的是哪一个。

rg-bitperfect = 在 rox 里位完美是什么意思
    .body = 三个条件，直说不修饰：处理链为空或已禁用、音量在 100%、设备跑在源文件自身的采样率上。三条都满足，转换器收到的就是逐比特相同的采样。缺任何一条就不是，rox 会直接说出来，而不是挂个徽章上去。ReplayGain 开着就是处理开着，读出来也是处理开着。

rg-exclusive = 独占输出，单独说
    .p1 = 位完美还需要把操作系统从路径里拿掉，这正是独占输出模式的用途。rox 直接拿下设备：Linux 上的 ALSA `hw:` 名字，路上没有 dmix、没有 plug、也没有声音服务器；Windows 上的 WASAPI 独占；macOS 上通过 CoreAudio 的 hog 模式。设备允许时它跟随源采样率，并回报硬件实际答应了什么，而不是当初要的是什么。
    .p2 = 代价和独占在哪儿都一样：rox 握着这个设备的时候，机器上别的东西都不能从它发声。设备拿不下来，rox 会回退到共享模式并把状态显示出来，而不是没了声音让你自己去猜。

rg-limits = 没有处理的部分
    .aside = 肯明说此刻位完美和 ReplayGain 哪个成立，也肯去测那些标签工具从没顾上的文件，这样的播放器没几个。要是这就是你想从媒体库和 DAC 之间那个东西身上要的诚实，rox 算一个。

rg-limit-itunes = iTunes 的 `iTunNORM` 不在范围内。没有别的东西写它，而且它那些逐声道的数值也不是分贝增益。
rg-limit-rate-switch = 在独占模式下跟随源采样率，会在两首采样率不同的曲目之间付出一段听得见的间隙，因为流要重开。同一采样率内的无缝不受影响。

rg-closer = 让它指向你的媒体库
    .body = 测量会在后台把所有缺增益的东西跑一遍，设置窗口关掉也接着跑。更多内容见[媒体库规模上还有什么要紧](/best-music-player)。

## Control

ctl-title = 从外部控制 rox：套接字、MCP 和 Icecast
    .description = rox 的机器接口：一个带事件推送的本地 JSON-RPC 套接字、随附的命令行客户端、面向 AI 工具的 MCP 代理，还有往外推的 Icecast 流。每一块各做什么，拼起来又是什么。

ctl-h1 = 一台可以在上面搭东西的播放器
    .lede = 别的播放器要内置一台 web 服务器才有的东西，rox 直接有：一个本地 JSON-RPC 套接字、事情一变就推过来的事件、一个 MCP 代理，还有往外推的 Icecast 流。

ctl-refused = rox 拒绝成为的那台服务器
    .p1 = 桌面播放器把自己开放出去的常规做法，是内嵌一台 web 服务器。它买来的是远程控制，赔进去的是其余一切：你机器上的一个端口、一整套鉴权、一个抛弃播放器自己长相的 web 界面，还有一个音乐播放器根本不该有的攻击面。所有用户一起买单，只为了让少数写脚本的人用得上。
    .p2 = rox 留下能力，拒绝这种交付方式。它的机器接口是一个本地套接字，Linux 和 macOS 上是 Unix 域套接字，Windows 上是命名管道，并且绑定到数据文件夹，两个便携实例永远不会串线。鉴权就是文件系统权限：能读你音乐的东西，本来就能做套接字允许的事。没有任何东西在端口上监听，可执行文件里也不带 HTTP 服务器。

ctl-socket = 一个套接字，整台播放器
    .p1 = 协议是 JSON-RPC 2.0，一行一个对象，先做一次版本握手。`transport.*` 操作播放：播放暂停、拖动进度、音量、A-B 区段。`queue.*` 按稳定的条目 id 编辑播放顺序，你挪的那一行始终是你想挪的那一行。`library.*` 负责搜索、返回正在播放曲目的完整标签，也能交出封面。`library.rescan` 和 `tasks.*` 启动、查看和停止重新扫描与分析任务，启动的回复里带着窗口本来会给你看的曲目数和时间估计。每个方法读的、驱动的都是面板背后的同一台播放器和同一个媒体库，所以套接字永远说不出界面不会说的话。
    .files = `library.add_folder` 和 `library.remove_folder` 编辑媒体库读取的文件夹。`settings.*` 读取和设置设置窗口里那些开关所设置的东西，账号、rox 用的文件夹和程序、音频设备以及每一项批准都留给窗口。`workspace.import`、`plugins.install` 和 `renderers.install` 做的是双击文件会做的事，`workspace.export`、`objects.export` 和两个 `pack` 动词写出的是窗口里“导出”和“打包”会写出的东西。`plugins.browse`、`plugins.search` 和 `plugins.action` 以插件面板的方式访问插件的来源。它们都不会应用外观、批准着色器或者打开插件。
    .p2 = 先例是 mpv 的 JSON IPC 和 mpd 的协议，代价也是它们的：原本服务器可以直接给你一个 curl 就能用的接口，现在使用方得有一个套接字客户端。`rox ctl` 用播放器自己的二进制文件补上了 shell 这一种情况。它是开发者工具，要先在“设置 > 应用”里打开“启用 rox ctl”才能用。之后每次调用就是一次命令，脚本读取时加 `--json`，所以不用写任何代码，`rox ctl next` 和 `rox ctl search miles davis` 就能用。

ctl-events = 主动推送，所以你永远不用轮询
    .p1 = 订阅不了的前端就只能轮询，所以事件从第一版起就写在契约里。调用 `subscribe`，套接字就会在事情变化时把帧推过来：换曲时是 `event.track`，播放状态、音量或静音变了是 `event.playback`，顺序变了是 `event.queue`。
    .p2 = 跟不上的消费者会被掐掉而不是被等着，所以卡住的读取端永远堵不回播放本身。`rox ctl watch` 会把事件流边到边打出来，状态栏要的“正在播放”显示，一个 shell 循环就解决了。

ctl-mcp = MCP，别的播放器都没有的那块
    .p1 = 应用旁边站着 `rox-mcp`，一个很薄的可执行文件，一头在 stdio 上说 [MCP](@mcp-spec)，另一头连着套接字。把 Claude 或任何 MCP 客户端指向它，播放器就变成了一组工具：正在放什么、搜媒体库、读队列、控制播放、启动重新扫描或分析任务。“来点七十年代安静的歌”不再是 rox 得自己长出来的功能，而是你的助手能直接照办的一句话。
    .p2 = 每个工具都只是代理一个套接字方法，MCP 这一面从构造上就是套接字所提供内容的子集，永远跑不到它前头。而且它要点头两次才开：一个默认关闭的“启用 AI 功能”开关会让 MCP 设置页出现，那页还有自己的开关，每次工具调用应答之前都会去正在运行的应用里把这两个开关再查一遍。关着就是明明白白的拒绝，不是挂起。

ctl-broadcast = 音频那一半
    .p1 = 控制只是前端的一半，另一半是得听见声音。rox 作为源客户端往外连一台 [Icecast](@icecast) 服务器，把处理后的流编码成 MP3 推到你起名的挂载点。取流点在处理链之后，所以广播出去的和音箱里出来的一模一样，均衡器也算在内。
    .p2 = 方向就是重点。rox 只往外连，从不对外服务：挂载点、听众和对外的网络那一面都归 Icecast。服务器连不上，数据块就地丢掉，绝不去碰本地播放；只要配置还在，这个输出端就按自己的节奏一直重连。

ctl-build = 这打开了什么
    .p1 = 每一块单拿出来都有用。媒体键守护进程或者状态栏部件，就是套接字加几行代码。硬件控制器，不管是 stream deck 还是单片机上的一个旋钮，就是任何摸得到套接字的东西发 `transport.*`。给听音室当点播台，就是队列方法加上 `event.track` 驱动一块显示屏。
    .p2 = 拼在一起，rox 就是一套个人流媒体方案的后端：播放和队列走套接字，音频从 Icecast 挂载点嵌进来，前端用你喜欢的任何东西写，你的媒体库就在存着它的那台机器上播放。

ctl-honest = 线在哪里
    .body = 套接字只留在本地；这就是安全模型。远程访问由你按自己的条件去加，SSH 转发也好，Icecast 前面架个反向代理也好。还有两件事要提前想到：rox 一暂停，流就断粮，直到播放恢复；Icecast 要单独装，这是 rox 不带服务器的代价。

ctl-closer = 带上一个套接字客户端
    .body = rox 运行的地方，套接字都是开着的，`rox-mcp` 随应用一起装好，设置里的 MCP 页有给你的客户端用的配置行。`rox ctl` 也在应用里，由“设置 > 应用”里它自己的开关控制。

## Plugins

plg-title = rox 的插件：把任何音乐来源都带进你的播放器
    .description = rox 的插件把外面的音乐来源带进播放器，渲染器在里面画画。两者怎么安装，沙盒拦住了什么，你批准的是什么，以及怎么写你自己的。
    .image-alt = rox 标志，下面是英文原句：bring the rest of your music in。再下面是正在浏览 Internet Archive 插件的 rox 播放器，一排下载最多的发行
plg-breadcrumb = 插件
plg-h1 = 把你其余的音乐都带进来
    .lede = 一个插件把一个外部音乐来源带进 rox。rox 浏览这个来源、搜索它、无缝播放它，还能按你的要求留下来，用的是跟硬盘上文件一样的面板和队列。

plg-what = 插件是什么
    .p1 = 插件是一份清单加一个程序，打包成一个 `.roxp` 文件。这个程序可以是带解释器的脚本，比如 Python 3 或 Node，也可以是原生的可执行文件，它通过标准输入输出跟 rox 对话。第一次有东西需要它时，rox 会启动它；它崩溃了，rox 会重启它。十分钟里崩溃五次，它就会停下来，直到你把它关掉再打开。
    .p2 = 插件能做的事就那么几样：列出并搜索一个目录，把收藏同步进你的媒体库，提供音频，跑一个电台，链接到它自己的网页，往它的曲目菜单里加条目，在它名下加几块预设面板。它还可以为你媒体库里的任何曲目提供歌词、标签查询和艺人信息，有没有自己的来源都行。它不能在 rox 的窗口里运行代码，不能改 rox 的样子，也够不到别的面板。画画是渲染器的活，见本页下文。

plg-install = 安装一个
    .p1 = 在“设置 > 插件”顶部打开“启用插件”，点“安装”，选中插件的 `.roxp`。从文件管理器打开这个文件，或者把它拖到 rox 窗口上，效果一样。插件会以关闭状态出现在“插件”页上，安装本身不运行任何东西。
    .p2 = 要更新一个插件，就安装它新的 `.roxp`。新的会替换旧的，插件随之关闭，直到你重新打开。那时卡片会显示改了什么。“卸载”，也就是它那一行上的垃圾桶，会把包移到系统回收站，并删掉这个插件的曲目、同步的收藏和设置。插件存在它自己数据文件夹里的东西会保留。
    .p3 = 插件也可以是插件文件夹里的一个普通文件夹，“显示文件夹”会打开那里。这是写插件的路子：rox 加载文件夹的方式和加载包一样，准备好分享时，打包按钮会把它做成一个包。

plg-browse = 浏览一个来源
    .p1 = 每个正在运行的插件，都会在“添加面板”里的“插件”下面占一个位置，点开就是一个针对它那个来源的外部来源面板。这块面板列出插件的文件夹、播放列表和专辑，能搜索，显示封面，滚动的时候还会加载更多。服务自己的主页就列在面板的最上层，不用点一下就在那儿。
    .p2 = 面板里还有什么，看插件自己。列表上方的标签能在插件的几种视图之间切换，比如把搜索收窄到专辑。一架架封面横向滚动，一整页全是封面的话就折成网格。像下载量这种服务知道、你的标签不知道的列，点一下表头就能排序。插件的某首曲目在播的时候，最上层会显示它，还有接下来是什么。
    .shot = 外部来源面板里的 Internet Archive 示例插件：顶部一条通知，可浏览的行，一排发行封面，以及下载量和年份两列。
    .caption = [Internet Archive 示例](@plugin-archive)，浏览这家档案馆 netlabel 合集里的知识共享许可发行版。它就在 rox 的仓库里，随时可以复制来用。

plg-play = 播放和留存
    .p1 = 插件的曲目跟你自己的文件一样进队列、进播放列表、进历史，一首接一首无缝播放。放到一半断线的曲目会重新连上，从原来的地方接着放。插件给的直播流跟电台一样，能暂停，也有回拨缓冲。
    .p2 = 播放一首曲目不会把它加进媒体库，“加入媒体库”才会。把鼠标停在一个收藏上，点它的对勾就能把整个收藏留下来。它会同步进你的媒体库，跟着这个收藏的变化走，插件停了或者没网的时候，也能从媒体库里打开。
    .p3 = “在浏览器中打开”和“复制链接”，不管这首曲目在 rox 里哪儿出现，都会带你去它在这家服务上的曲目页或专辑页。scrobble 默认关闭，除非插件自己要求打开，那时候插件那一行会多出一个开关。

plg-radio = 电台
    .p1 = 带电台功能的插件，会给它的曲目、专辑、播放列表和艺术家加上“播放相似曲目”。专辑、播放列表和艺术家会先播放自己的曲目；曲目只是电台的起点，本身不会在电台里播放。之后快放完的时候，就用这家服务挑的曲目接着填队列。随机播放会切到“相似”，插件的曲目不需要先对媒体库做声学分析。从面板里播放的一张专辑，放完之后也会这样接着放，而不是接到你本地的媒体库里。
    .p2 = 电台的曲目跟其他曲目一样，走的是 rox 自己的播放引擎。它们不会加进媒体库，电台会跳过这一次已经放过的曲目，重启之后接着放。在“设置 > 播放”里关掉“继续播放”，队列放完就会停。

plg-trust = 你在批准什么
    .p1 = 新装的插件一开始是关着的。打开它本身就是批准，你确认的那张卡片会说清楚这个插件给 rox 添加了什么、用了哪些程序以及这台电脑上有没有，还有它怎么运行：在沙盒里，沙盒之外要的每样东西各占一行；或者以你的权限运行。
    .p2 = 批准覆盖的是包里的文件，靠的是每个文件各自的哈希，以及卡片所说的运行方式：沙盒级别、每一项请求，以及这个系统的内核能强制执行到什么程度。其中任何一样变了，插件都会关闭，直到你再次批准；主机列表变了也一样。它的文件变了时，它那一行会显示“磁盘上已改动”，卡片会告诉你清单里改了什么。批准按机器分别保存，所以复制过来的设置文件不会带上别人的决定。

plg-sandbox = 沙盒
    .p1 = 插件跑在沙盒里，除非它的清单要求在沙盒外运行。它可以读取和执行自己的文件，把文件存在 rox 为它建的数据文件夹和主文件夹里，也可以用系统的库和程序。它不能读你的文件或 rox 的数据，不能用网络，碰不到你的桌面，也不能给 rox 发信号。在 Linux 上由内核通过 Landlock 和一个 seccomp 过滤器强制执行这些限制，在 macOS 上靠 Seatbelt 配置文件，在 Windows 上靠插件自己的 AppContainer。
    .p2 = 除此之外的一切，插件都要在清单里请求，每一项请求都是它卡片上的一行：网络、你媒体库的文件夹、你自己的文件夹比如“音乐”或“图片”，或者你在它设置里选的一个文件夹。文件夹都是只读的。需要网络的插件通常会写明它要连的主机。这时 rox 只给它留一个出口，就是 rox 里的一个代理。代理只放它去这些主机，别的哪儿都不行；列表里的某个名字如果指向你自己网络里的地址，代理也会拒绝。插件想连哪里、为什么被拒，都会显示在它那一行上。
    .p3 = 请求整个网络的插件能连到任何一台电脑，它的卡片也会这么说。在网络那一行下面，卡片还会说明插件可能往那里发送什么，依据的是 rox 交给它的东西，比如你通过它的来源搜索和播放的内容、你在它设置里输入的内容，以及让它去查的曲目的标签。
    .p4 = 插件也可以反过来请求在沙盒外以你的权限运行。它的卡片会用最醒目的横幅说明这一点，它那一行会显示“无沙盒”。这是给沙盒装不下的东西准备的，比如需要钥匙环或某个设备的辅助程序。
    .p5 = 在 Linux 上，内核太旧、撑不起沙盒的某一部分时，其余部分照样强制执行，卡片会写明它拦不住的每一件事，包括内核没法给插件一个单独的网络时，插件能连到列表之外的主机。没有 Landlock 的内核什么都隔离不了，这时卡片会说插件将以你的权限运行。在 Windows 上，rox 的数据文件夹如果在 FAT、exFAT 或网络磁盘上，rox 就什么都隔离不了，卡片在那里也会这么说。

plg-elsewhere = 在 macOS 和 Windows 上
    .body = 在 Linux、macOS 和 Windows 上，沙盒都一样把插件限制在卡片列出的范围内，它没写明的主机在三个系统上都连不到。Windows 有两个缺口，卡片会把两个都写明：在那里，沙盒拦不住插件读取注册表或 FAT、exFAT 磁盘上的任何东西。rox 不为任何服务自带插件，仓库里那四个是示例。

plg-renderers = 渲染器
    .p1 = 渲染器是一个在 rox 里画图的程序。这个思路来自 Windows 上的 Spout 和 macOS 上的 Syphon，VJ 软件用它们把实时视频从一个程序交给另一个程序：一个程序画帧，另一个程序显示。rox 用自己的通道传这些帧，所以渲染器是专门为 rox 写的。它拿到一块用来画帧的共享内存，以及音乐的信号和播放位置，rox 再把它画的东西显示出来。它以 `.roxr` 文件的形式出现，列在设置里它自己的“渲染器”页上，有一个“启用插件”管不到的独立开关。它不往你的媒体库里加任何东西，也从不碰音频。
    .p2 = 它画在三个地方之一。“渲染器”面板能像任何面板一样停靠、合成标签页、拆出来。渲染目标是[画布](/music-visualizer)上的一个项目，跟其他东西一起移动、缩放和倾斜。“设置 > 外观”里的“渲染器背景”把一个渲染器放在所有面板后面当窗口背景。每个面板和每个目标都各自运行一份渲染器，只在它出现在屏幕上时运行，rox 启动时从不运行渲染器。
    .p3 = 安装和打开跟插件一样，用的是同一张卡片。渲染器跑在同一个沙盒里，能用显卡和一个属于它自己的缓存文件夹，还可以请求网络或只读文件夹。卡片也会列出 rox 会给它什么：信号、播放位置、指针在画面上方时的指针位置；如果它请求，还有你主题的颜色、正在播放的封面，以及音乐的频谱和速度。频谱是每个频率有多响，从来不是声音本身。
    .p4 = [仓库](@renderer-examples)里有两个示例。bars 是只用标准库的单个 Python 文件，plasma 是一个 Rust 程序，带有可以在渲染目标上修改的设置。[渲染器指南](@renderer-guide)讲了清单、协议和共享内存。

plg-addons = 附加组件
    .p1 = rox 里的“应用 > 附加组件”可以浏览工作区、渲染器和插件，它们在上架前都经过审核。“安装”会下载一个包，按列表给出的大小和 SHA-256 校验和核对，然后让它走和从磁盘打开的文件同样的路，用同样的卡片。在你点头之前，什么都不会被应用或打开。
    .p2 = “渲染器”和“插件”两个标签页列出的是在沙盒里运行的包，每个条目都标出了网络访问。以你的权限运行的包只出现在一个计数的筛选器后面，每次打开窗口时这个筛选器都是关着的。
    .p3 = 同一份列表也在网上，地址是 [addons.rox.music](@addons)，每个包都有一个安装链接。这个链接会在 rox 里打开“附加组件”窗口并定位到这个包，点“安装”的事留给你。打开“检查更新”后，rox 每天检查一次你从那里装的东西有没有新版本。

plg-write = 自己写一个
    .p1 = 插件说的是 JSON-RPC，通过标准输入输出一行一条消息，所以任何能读写文本行的语言都能用。[插件指南](@plugin-guide)讲了清单、沙盒、每个方法、超时设置，还有音频是怎么到播放器的。“插件”页上的“插件指南”按钮会为你正在跑的这个版本打开它。
    .p2 = [仓库](@plugin-examples)里有四个示例，全用 Python 写的，除了标准库什么都没多用，每一个都跑在沙盒里，只请求自己用到的东西。tones 生成正弦音和和弦，什么都不请求，是用来学协议的那个。Internet Archive 用上了协议里所有可选的部分，对着一个真实的目录：主页的封面架、多种视图、列、电台和链接，并列出它要连的主机。Lyrics Folder 自己没有曲目，它从一个装着 `.lrc` 文件的文件夹里，为你媒体库里的任何曲目提供歌词，这个文件夹在它的设置里指定。Tone Lists 是一个带播放列表的来源，列表可以新建、改名和编辑，存在一个充当服务的文件里。
    .p3 = 把插件写成插件文件夹里的一个文件夹。它那一行上的“开发者模式”会在你退出 rox 之前自动批准你自己的改动，每次保存都会重启插件，不过改动清单声明的内容仍然会让它关闭。旁边的打包按钮会把这个文件夹写成一个用来分享的 `.roxp`。
    .p4 = `rox --check` 按安装时的方式读取一个包，把它的沙盒级别、请求和卡片以文本打印出来，不打开任何窗口。协议里较新的每一部分都是可选加入的。插件启动的时候，rox 会告诉它自己支持哪些，所以插件永远不用发一个老版本 rox 会拒绝的东西。

plg-limits = 插件到哪儿就不管了
plg-limit-scope = 插件能带来来源、歌词、标签查询、艺人信息和菜单操作，渲染器能画画。两者都不处理音频，也不在 rox 的窗口里运行代码，所以添加 DSP 或新类型面板的 foobar2000 组件没有对应的东西。
plg-limit-signin = 沙盒里的插件不能打开浏览器，不能用钥匙环，也不能在本地端口上等待登录。你点插件的链接时，rox 会在你的浏览器里打开它们，所以登录要通过链接、设备码，或者你粘贴到它设置里的令牌。
plg-limit-python = 脚本类插件需要这台机器上有 Python 3。大多数 Linux 装机自带，Windows 和 macOS 通常没有。
plg-limit-flatpak = Flatpak 看不到宿主机上装的程序。它自带 Python 3，所以只依赖标准库的插件能直接跑。别的都得放进插件自己的 `bin` 文件夹里。
plg-limit-macos = 从 Finder 或程序坞启动的 Mac 应用拿不到你 shell 的 PATH，所以用 Homebrew 装的程序会显示成缺失，除非你在“设置 > 插件”的“程序文件夹”里加上 Homebrew 的文件夹。
plg-limit-windows = 在 Windows 上，以文件夹形式存放的原生插件运行时没法替换它的文件，所以更新这个文件夹之前，先把插件关掉。包不需要这样：新版本会解压到正在运行的那份旁边。

plg-closer = 试一个看看
    .body = 下载 rox，在“设置 > 插件”里打开“启用插件”，点“显示文件夹”，把 [Internet Archive 示例](@plugin-archive)的文件夹复制进去。它只需要联网，不用账号，而且只能连到 Internet Archive 自己的主机。

## Stream

strm-title = rox 里的流媒体：Subsonic、电台和 Icecast
    .description = rox 如何在你自己的文件旁边播放 Subsonic 服务器和网络电台，如何回退并保存电台播过的歌、对它们 scrobble，以及如何把自己的输出推流到 Icecast。
    .image-alt = rox 标志，下面是英文原句：music that isn't on your disk。再下面是一个电台的缓冲，画成一排歌曲，播放位置比直播落后 4 分 48 秒

strm-h1 = 不在你硬盘上的音乐
    .lede = Subsonic 服务器、电台和插件的曲目目录，和你的文件一样进同一个媒体库、队列和历史。rox 播放的内容也可以再送出去，推到 Icecast 服务器上。

strm-server = Subsonic 服务器，放进媒体库
    .p1 = 打开“设置 > 媒体库”，在“来源”下点“添加”，选“Subsonic 服务器”。填上地址和账号，点“连接”，rox 就会把服务器的曲目目录读进你的媒体库。它的专辑可以和本地专辑一起排序、筛选和搜索。只要支持 Subsonic API 的服务器都能用，比如 Navidrome、Gonic 或 Airsonic，也可以添加不止一个。
    .p2 = 播放一首曲目时，rox 向服务器要的是原始文件，从不转码，所以解码的就是你放在服务器上的那个文件。
    .p3 = 红心和评分双向同步。上次同步以来哪一边改过，就以哪一边为准，两边都改过时以 rox 为准。服务器上的播放列表和电台会随曲目目录一起进来。打开“报告播放”后，服务器会知道你在播什么，并按 scrobble 用的同一个阈值记一次播放。

strm-radio = 电台
    .p1 = 把流地址粘贴到“设置 > 电台”，它就成了一个电台。“查找电台”会搜索 [radio-browser](https://www.radio-browser.info) 目录，“导入电台”则从 M3U、PLS 或 XSPF 文件里读取列表。
    .p2 = 电台有自己的面板。电台播放时，它报出的歌曲会显示在播放控制条里，并记进你的历史和 scrobble。

strm-rewind = 回退直播流
    .p1 = rox 在内存里保留电台最近十五分钟，所以你中途进来的那首歌，可以跳回它的开头。暂停时连接不会断，缓冲继续填充。“播放”从你停下的地方接着走，“跳到直播”回到当前。
    .p2 = “设置 > 播放”下的“直播缓冲”决定能往回走多远，从三十秒到十二小时，而且最多只占机器内存的十分之一。暂停满三十分钟后 rox 会挂断，再按“播放”就重新接入直播。

strm-capture = 留住电台播过的歌
    .p1 = 在“设置 > 电台”里打开“保存流媒体来源的歌曲”。电台从头到尾播完的每首歌，都会按到达时的样子写进一个文件夹，打上电台的标签，找得到封面的话封面放在旁边。“添加到曲库”会把这个文件夹变成媒体库的一个来源，这些歌就和其他歌一起出现了。
    .p2 = 歌曲的起止来自电台报出的标题，而它们和音频会差几秒，所以保存下来的歌可能带着上一首的尾巴。比直播缓冲还长的歌不会被保存，因此一场串烧或一期播客会照常播出。

strm-plugins = 其余的一切，通过插件
    .body = 插件带来 rox 自己不认识的来源。它能浏览和搜索目录，从里面播放，还能让一个收藏和你的媒体库保持同步。插件提供的直播流，暂停和回退的行为和电台一样。[插件是怎么工作的](/plugins)。

strm-scrobble = Scrobble
    .body = Last.fm、Libre.fm 和 ListenBrainz 内置在“设置 > 集成”里，共用一个阈值，也就是一首曲目要播多少才算一次。电台上的歌按电台报出的内容 scrobble。插件的曲目只有在插件声明了、并且你没有关掉它的开关时才会 scrobble。

strm-out = 送出去
    .p1 = “设置 > 集成”底部的“推流到 Icecast”让 rox 成为一个源客户端。它主动连到你的 [Icecast](@icecast) 服务器，把正在播的内容以 96 到 320 kbps 的 MP3 推上去，每首歌带上艺术家和标题。挂载点、听众和网络那一侧都归 Icecast 管。
    .p2 = 推流取自 ReplayGain、交叉淡入淡出和均衡器之后、音量滑块之前，所以不管你自己的音量多大，听众听到的都是处理过的、满电平的声音。连不上服务器时，rox 每五秒重试一次，本地播放从不受影响。[控制页面](/control)介绍了套接字，以及前端会一并用到的事件。

strm-limits = 不支持的部分

strm-limit-hls = 不能播放 HLS 流。电台必须是走 http 或 https 的一条连续的流。

strm-limit-offline = 服务器和插件的曲目不会存下来供离线播放。没有网络时目录仍可浏览，音频在曲目开始播放时才去取。

strm-limit-transcode = rox 从不要求 Subsonic 服务器转码，也没有码率设置。网速慢时拿到的也和平时一样是完整文件。

strm-limit-out = 推出去的流是发给 Icecast 的 MP3，打开“加密连接”后走 TLS。没有 Opus 或 FLAC 流，也没有 AirPlay、Chromecast 或 DLNA 输出。

strm-aside = 这里的一切都不经过 rox 的账号，因为它没有账号。这里的每项服务都是你自己选的服务器，凭据留在你的机器上。

strm-closer = 指向你的服务器
    .body = rox 免费、开源，Linux、macOS 和 Windows 各有一个构建。[rox 是怎么做出来的](/how-rox-is-made)列出了它会往网络上发的所有东西。

## Setups

setup-title = rox 的配置：标签整理台、迷你播放器、视觉装置
    .description = 为一件事配置 rox 的六种方式：标签整理台、听音室、迷你播放器、视觉装置、可遥控的播放器和便携副本，以及各自用到的面板、窗口和设置。
    .image-alt = rox 标志，下面是英文原句：six ways to set it up。再下面是标签整理台里的媒体库健康面板，显示媒体库有多少曲目标签完整，以及每个字段缺了什么

setup-h1 = 六种配置方式
    .lede = rox 由面板、窗口和布局搭成，自带的工作区只是起点。下面每一种配置都只做一件事，并列出搭成它的面板、窗口和设置。

setup-tag = 标签整理台
    .p1 = 从“媒体库”菜单下的“媒体库健康”开始。它统计整个收藏里缺了什么：标题、艺术家、专辑、流派和年份，封面，专辑里曲目编号的缺口，重复项，ReplayGain 和排序名。点某个磁贴上的“显示这些”，就会列出它那个数字背后的曲目。
    .p2 = 选中它们，选“编辑标签”，或者按 Alt+Enter。“表格”视图把每个文件放在一行。“猜测”按 `%artist% - %title%` 这样的模式从文件名填字段，查找替换支持正则，“查询”会拿一首曲目去 [MusicBrainz](@musicbrainz) 核对，并让你逐个字段确认后才写入。每次保存都先写到一个副本，读回来验证通过之后才替换你的文件。
    .p3 = “重命名文件”收尾。它的默认模式是 `%albumartist%/%album%/%track% - %title%`，模式里的 `/` 会从媒体库根目录起建出文件夹。
    .tiles-alt = 媒体库健康。一个环形图显示 30% 的曲目标签完整，条形图覆盖标题、艺术家、专辑、流派和年份，磁贴统计没有流派、年份、评分、排序名称、ReplayGain 或速度的曲目，附带列出这些曲目或补上空缺的按钮。
    .form-alt = 标签编辑器里一张专辑各曲目的表单。艺术家、专辑艺术家、专辑和年份各有一个值，标题和曲目号显示“多个值”。

setup-listen = 听音室
    .p1 = Default 工作区里有一个 Cinema 布局，有自己专门的按钮。它把面板换成一块 1920 乘 1080 的画布，上面是 Milkdrop、同步歌词和封面，媒体库收在一个抽屉里，指针碰到底边就会打开。同一个按钮再按一下就回去。
    .p2 = Milkdrop 播放 `.milk` 预设，rox 自带十八个预设。它的预设窗口列出了三个值得一看的预设包，“预设文件夹”可以指向你已经存放预设的任何文件夹。Diffuse 是更安静的一间：正在播的专辑压在它自己封面晕开的底色上，媒体库收在右边的抽屉里。
    .alt = Cinema 布局。一个 Milkdrop 预设铺满窗口，位于正在播的专辑封面后面，下方是进度条、频谱和波形。

setup-mini = 屏幕的一角
    .p1 = 自带的工作区里有六个带迷你布局，菜单栏里的迷你播放器按钮可以在它和完整布局之间切换。每个布局都记着自己的窗口大小，所以迷你布局回来时还是你上次留下的尺寸。Llama 的是一条 510 乘 216 的细条，Metro 的是一张 320 乘 440 的封面加上控制按钮。
    .p2 = “设置 > 应用”下的“迷你播放器置顶”让它始终在其他窗口之上。在 Wayland 上，这需要 KWin，并且要装在 Flatpak 之外。
    .metro-alt = Metro 的迷你布局：封面在曲目标题上方，下面是进度条和三个播放控制按钮。
    .llama-alt = Llama 的迷你布局：滚动的标题，一张小封面旁边是频谱，然后是进度条、播放控制按钮和音量滑块。

setup-stage = 视觉装置
    .p1 = 在布局里放一个“画布”面板，用图片、文字、着色器、实时面板和渲染器在上面搭出画面，舞台起始大小为 1920 乘 1080。从音频里做出信号，比如频段、电平、起音或节拍，再把它们接到某个元素的位置、旋转、缩放或不透明度上。打开“设计模式”后，“弹出为窗口”会给这个面板一个自己的窗口。在“子窗口也去掉装饰”打开的情况下，再关掉“系统窗口装饰”和“子窗口标题栏”，这个窗口就完全没有边框了。
    .p2 = 在 Windows 和 macOS 上，面板可以直接送进另一个程序。面板设置里的“发送到 Spout”或“发送到 Syphon”会让它带着透明背景出现在 OBS 里，rox 最小化后也继续发送。歌词、封面、曲目信息、频谱和着色器面板都能发送。Linux 上没有对应的东西，所以在那边由 OBS 捕获弹出的窗口。
    .alt = 画布布局里的“设计模式”。封面元素被选中，手柄显示出来，“画布”检查器列出所有元素，下方是所选元素的锚点、位置和大小。

setup-remote = 可遥控的播放器
    .p1 = rox 从启动那一刻起就监听一个本地套接字，任何能打开套接字的东西都可以驱动它：状态栏小部件、Stream Deck、定时跑的脚本。媒体键在 Linux 上通过 MPRIS 传来，在 Windows 和 macOS 上走系统自己的控制。“留在托盘”让音乐在所有窗口都关闭后继续播放。
    .p2 = [控制页面](/control)里有协议、它推送的事件和 MCP 服务器。

setup-portable = 装在 U 盘里的播放器
    .body = 在“设置 > 应用”下打开“便携模式”，rox 会把设置、媒体库和缓存复制到可执行文件旁边的 `rox-data` 文件夹里，下次启动就从那个文件夹运行。可执行文件旁边放一个名为 `portable` 的空文件，效果一样，`--portable` 则只对这一次运行生效。[下载页面](/download)有不需要安装程序的构建。

setup-share = 交给别人
    .p1 = “工作区”菜单里的“导出工作区”会把屏幕上的这套外观写成一个 `.roxw` 文件，里面有它的布局、调色板、字体、图片、着色器和信号，还有最多六张给它的卡片用的截图。已保存的工作区，用“设置 > 工作区”里它那一行上的“导出”。从别人的作品改出来的外观，会导出为派生版本，并注明原作。
    .p2 = 有些东西留在你的机器上：媒体库、键位映射、窗口大小和固定项，以及把面板发送到另一个程序的那个开关。插件和渲染器只在文件里记名字，别人打开时 rox 会提议去找它们。

setup-closer = 从自带的一套开始
    .body = rox 自带 { workspace-count } 套工作区，本页底部的那一栏可以让本站换成其中任何一套的样子。

## /benchmarks

benchmarks-title = rox 与其他音乐播放器的基准测试对比
    .description = rox 和另外十款音乐播放器在 Linux 和 Windows 上的启动时间、内存、空闲 CPU 和首次导入，分别用一万首和六万首曲目测试。每次运行都可以下载 CSV。

benchmarks-h1 = rox 的实测表现
    .lede = Linux 上七个播放器，Windows 上五个，用的是一万首和六万首曲目，放在 SSD 和机械硬盘上。每一个都是我自己在同一台电脑上、用同一套测试流程跑的。选好系统和媒体库，再指向任意一个播放器，就能看到它的每次运行。

# 下面五条各是一个指标的小节。小节标题用的是上面那一块里指标本身的名称。
benchmarks-window = 从启动播放器到它的第一个窗口。媒体库已经导入好，所以这就是每次普通启动要花的时间。
benchmarks-loaded = 出了窗口还不等于能用。这一项从启动算起，到第一个连续三秒的开头为止，这三秒里播放器占单核不到 5%、从磁盘读取不到 1 MB。
benchmarks-memory = 启动半分钟后的内存，媒体库已加载，没有播放任何东西。Linux 上是播放器启动的所有进程的 PSS。Windows 上是专用工作集。两者是不同的度量，所以只在同一个系统内比较播放器。
benchmarks-idle = 窗口可见、没有播放任何东西时，播放器在 30 秒里占单个核心的比例。你什么都不做它还在不停重绘或轮询的，会在这里露出来。这半分钟紧接着加载结束开始算，所以播放器推迟到这时才做的工作也会算进去。rox 用这段时间检查每张专辑存好的缩略图，所以它的数字随媒体库增大。做完之后，在六万首曲目下它只占一个核心的 0.002%。
benchmarks-import = 让播放器指向一个它从没见过的媒体库。CPU 和磁盘安静满十秒，计时就停止。测试前先把音乐文件从内存缓存里清掉，所以每个播放器都要从硬盘读。它们读的东西并不一样：有的跳过封面，有的找不全曲目。

# 每张图表上方的一行。$value 是 rox 的数值，$rank 是 benchmark-rank，$player 是相邻的播放器，$other 是它的数值。
benchmarks-verdict-first = rox：{ $value }，{ $rank }。下一个：{ $player }，{ $other }。
benchmarks-verdict-behind = rox：{ $value }，{ $rank }。排在它前面的：{ $player }，{ $other }。

benchmarks-reads = 一次导入读了什么
    .body = 导入得快却漏了曲目，就不算导完。这里再列一遍每个播放器的首次导入，附上它读了多少数据、最后得到多少首曲目。Linux 在机械硬盘上的预读量比在 SSD 上大，所以同样的导入从机械硬盘读取的数据更多。
    .time = 导入
    .cpu = CPU 时间
    .read = 从硬盘读取
    .tracks = 找到的曲目

benchmarks-method = 测量方法
benchmarks-method-machine = **机器。**一台 Ryzen 9 5950X 电脑，运行 Linux 和 Windows 11。在 Linux 上，播放器跑在 1920x1080 的 Wayland 屏幕上，没有网络，也没有声音服务器。在 Windows 上，播放器跑在 5120x1440、240 Hz 的屏幕上。
benchmarks-method-libraries = **媒体库。**大的是 59,879 首曲目。小的是从中随机抽出的 812 个完整文件夹，共一万首曲目。它有 107 GB：79.4% MP3、13.6% M4A、7.0% FLAC。
# 句子后面接 .all、.both、.one 中的一个，然后接 .linux。$system 是 Linux 或 Windows。
benchmarks-method-drives = **硬盘。**一块 SSD 和一块机械硬盘，存着同样的文件。
    .linux = 在 Linux 上，小媒体库和大媒体库所在的 SSD 是两块 NVMe 硬盘，其中第二块是加密的。
    .windows = 在 Windows 上，SSD 是一块 USB 外接硬盘。
    .all = 每个播放器都用两个媒体库在两块硬盘上测过。
    .both = 在 { $system } 上，每个播放器都用两个媒体库在两块硬盘上测过。
    .one = 在 { $system } 上，小媒体库放在 SSD 上，大媒体库放在机械硬盘上。
benchmarks-method-launches = **启动。**每个数值都是媒体库已导入后五次启动的中位数。在任意图表里指向一个播放器，就能看到全部五次。
benchmarks-method-imports = **导入。**各跑一次，用全新的配置。在 Linux 上，从启动开始计时。在 Windows 上，播放器已经开着，从扫描开始的那一刻算起。
# $versions 是播放器名称和版本号的列表。
benchmarks-method-versions = **版本。**{ $versions }。

benchmarks-data = 数据
    .summary = 每个播放器、系统、媒体库和硬盘各一行：本页所有图表所依据的中位数，附导入数据和每个播放器的版本。
    .runs = 每次运行一行：五次启动和那次导入，各带时间戳。

## How rox is made

made-title = rox 是怎么做出来的
    .description = rox 用什么写成，怎么测试、度量和发布，它会往网络上发什么，以及是谁在写它。

made-h1 = rox 是怎么做出来的
    .lede = rox 是一份 Rust 代码库，面向 Linux、macOS 和 Windows，从公开仓库发布，采用 AGPL。本页讲里面有什么、一个构建怎么到你手上、它会往网络上发什么，以及是谁在写它。

made-who = 一个人，加上 AI 工具
    .p1 = rox 是一个人写的，而且是借助 AI 工具写的。我做它，是因为想要一个自己愿意用的音乐播放器，也正因为这样，一个人才能保持这样的发布节奏，并且很快回应反馈。产品和体验由我定，每一个合进来的改动，都先在我自己的媒体库上跑过。
    .p2 = 如果这一点让你没法接受，那也没关系。欢迎提交 pull request，手写的也好，用你自己的代理写的也好，审查时一视同仁。

made-stack = 它由什么搭成
    .p1 = 界面用的是 [gpui](@gpui)，也就是 [Zed](@zed) 编辑器背后那套由 GPU 绘制的工具包，固定在某一个版本上，上游还没发布而 rox 又需要的地方，就直接在代码树里打补丁。里面没有浏览器引擎。
    .p2 = 解码用 Symphonia，Opus、WavPack、Monkey's Audio 和 Musepack 另有纯 Rust 写的解码器。输出走 cpal，独占模式分别针对 ALSA、WASAPI 和 CoreAudio 写成。媒体库是一个 SQLite 文件，读进内存里按列存放，所以排序和搜索从不碰磁盘。标签由 Lofty 读写。Milkdrop 是 libprojectM，从源码构建并链接进来。

made-measure = 先量，再写下来
    .p1 = [基准测试](/benchmarks)是我自己做的：十一个播放器在同一台机器上，Linux 上七个、Windows 上五个，用同样两个媒体库和同一套测试程序。每次运行都在那个页面上以 CSV 文件提供。
    .p2 = 仓库里还有一套自己的规模测试，对一个生成出来的、一百万首曲目的媒体库做加载、搜索、筛选和排序。

made-gates = 从一次提交到一次下载
    .p1 = 每个 pull request 和每次推送到 main，都会经过格式化、把警告当作错误的 lint，并在 Linux 上跑完整套测试。发布从一个全绿的 main 开始。它为三个平台构建，给 macOS 和 Windows 的构建签名，对 macOS 的那个做公证，并为每个文件发布校验和。rox 内置的更新器会拒绝校验和对不上的下载。
    .p2 = 候选版本走同样的步骤，作为预发布发布。只有打开“包含候选版本”，它才会到你手上。

made-sandbox = 附加组件在沙箱里运行
    .body = 插件或渲染器是一个单独的程序，rox 把它启动在沙箱里：Linux 上是 Landlock 和 seccomp，macOS 上是 Seatbelt 配置，Windows 上是 AppContainer。除非它的卡片上写明，否则它读不了你的文件，也联不了网，而且在你打开它之前什么都不会运行。打开它，就是按哈希批准里面的这些文件，一旦有文件变了，它就会再次被关掉。[插件，以及它们带来什么](/plugins)有详细说明，包括 Windows 上的两处缺口。

made-network = 它会发什么
    .p1 = rox 没有账号，没有遥测，也没有崩溃上报。播放和浏览你自己的文件从不碰网络。
    .p2 = 它每天向 GitHub 询问一次有没有新版本，欢迎窗口和设置里都能关掉这一项，而且在你点头之前它什么也不下载。歌词、封面和标签的查询，只在你要求时才会运行，除非你为歌词打开“曲目开始时查找”，或者打开“推荐缺少的封面”。Scrobble、Subsonic 服务器、电台和插件，各自只和你连接的那项服务通信。
    .p3 = “相似”背后的声学分析在你的机器上运行，控制套接字也只在本地。AI 功能和 MCP 服务器在你打开之前都是关着的。

made-languages = 十种语言
    .body = 应用和本站提供英语、德语、法语、意大利语、西班牙语、巴西葡萄牙语、俄语、乌克兰语、日语和简体中文。翻译少了某个字符串、用了不同的变量，或者缺了该语言需要的复数形式，测试就会失败。翻译在 [Weblate](https://hosted.weblate.org/projects/rox/app/) 上编辑，以 pull request 的形式合进来。

made-licence = 许可证
    .body = rox 是自由软件，采用 [GNU AGPL 第 3 版](@license)。libprojectM 是 LGPL，链接进来，并且可以获取它的源码，随附的字体和图标则把各自的许可证放在仓库里它们旁边。[源码](@repo)全都在那儿，包括对依赖项打的补丁。

made-closer = 读一读，或者跑起来
    .body = [仓库](@repo)里有代码、issue，以及插件和渲染器的指南。构建只是一次下载。
