# OpenPlayX

[English](../../README.md) | 简体中文 | [繁體中文](README.zh-TW.md) | [Русский](README.ru.md)

[![CI](https://github.com/openplayx/openplayx/actions/workflows/ci.yml/badge.svg)](https://github.com/openplayx/openplayx/actions/workflows/ci.yml)
[![CodeFactor](https://www.codefactor.io/repository/github/openplayx/openplayx/badge)](https://www.codefactor.io/repository/github/openplayx/openplayx)
[![Quality Gate Status](https://sonarcloud.io/api/project_badges/measure?project=openplayx_openplayx&metric=alert_status)](https://sonarcloud.io/summary/new_code?id=openplayx_openplayx)
[![Coverage](https://img.shields.io/sonar/coverage/openplayx_openplayx?server=https%3A%2F%2Fsonarcloud.io)](https://sonarcloud.io/summary/new_code?id=openplayx_openplayx)
[![Release](https://badgen.net/github/release/openplayx/openplayx/stable)](https://github.com/openplayx/openplayx/releases)
[![Dart SDK](https://badgen.net/badge/Dart/%5E3.13.7/0175C2)](../../pubspec.yaml)
[![License](https://badgen.net/badge/license/MIT/green)](../../LICENSE)
[![Docs](https://badgen.net/badge/docs/openplayx.com/blue)](https://openplayx.com/docs/zh/)
[![Repo Size](https://img.shields.io/github/repo-size/openplayx/openplayx)](https://github.com/openplayx/openplayx)
[![Code Size](https://img.shields.io/github/languages/code-size/openplayx/openplayx)](https://github.com/openplayx/openplayx)

**你的片库，**<br>
**多屏接着看。**

[OpenPlayX](https://openplayx.com/zh/) 是为个人媒体库打造的开源 AI 原生播放器，支持跨平台播放和跨设备续播。

应用基于 Flutter 开发，支持本地文件、NAS、网盘及 Jellyfin、Plex、Emby 等媒体服务器，并提供本机媒体库、AI 字幕生成和 MCP 工具。已打包的平台默认使用 **libmpv**，由共享引擎路由提供 **libVLC 回退**。

**关键词：** 媒体播放器、视频播放器、NAS、SMB、WebDAV、Jellyfin、Plex、Emby、AI 字幕、Whisper、MCP、Android TV、Apple TV。

[官网](https://openplayx.com/zh/) · [下载](https://openplayx.com/zh/download/) · [用户指南](https://openplayx.com/docs/zh/) · [Releases](https://github.com/openplayx/openplayx/releases) · [社区讨论](https://github.com/openplayx/openplayx/discussions)

项目仍在开发。本概览依据当前源码，已发布安装包可能尚未包含个别功能，请以所下载版本的资源和说明为准。原生播放、网盘授权和电视行为仍需在目标设备上验证。

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../assets/architecture/openplayx-ecosystem-zh-dark.png" />
  <source media="(prefers-color-scheme: light)" srcset="../assets/architecture/openplayx-ecosystem-zh-light.png" />
  <img alt="OpenPlayX：让人到内容的路更短——多种来源、Relay 与 Connector、空间同步、AI 和成员设备" src="../assets/architecture/openplayx-ecosystem-zh-light.png" width="1600" />
</picture>

## 功能

| 模块 | 当前实现 |
| --- | --- |
| 播放 | 引擎路由及回退、定位、倍速、音轨与字幕选择、键盘控制和平台相关画中画 |
| 来源 | 本地文件夹、SMB、WebDAV、FTP、SFTP、S3、Plex、Jellyfin、Emby、DLNA；能力因适配器而异 |
| 网盘 | 坚果云/123 WebDAV 预设及 OneDrive、Dropbox、Google Drive 只读适配；OAuth 需要发布者配置 |
| 媒体库 | 扫描、搜索、筛选、观看进度、季集、花絮和资源版本 |
| 元数据 | 文件名解析、NFO/图片导入、TMDB 匹配、候选确认、字段锁定与海报选择 |
| AI 与工具 | OpenAI 兼容模型、流式对话、受限基础能力工具、MCP 连接与敏感操作确认 |
| 字幕与处理 | FFmpeg、本机 whisper.cpp 或在线 ASR、完整字幕任务、本机产物和保守的 SRT 时间轴对齐 |
| 同步 | 可选匿名空间或邮箱登录；同步所选偏好、目录身份、续播点与历史，需要配套平台 API |
| 远程访问 | 内嵌 sing-box、平台 Relay 配置及 [Connector](https://github.com/openplayx/openplayx-connector) 服务映射 |
| 局域网网页播放 | 电脑为明确分享的已扫描目录提供浏览器播放器；Direct Play，不转码 |
| 界面 | 首页/媒体库、来源、AI、设置；桌面/移动/电视自适应导航、shadcn_ui、Lucide 和多语言 |

本地播放无需 OpenPlayX 账号或 AI 订阅。在线元数据、模型、MCP 服务、网盘授权、同步和远程访问各有前置条件。直播/IPTV/EPG，以及同步传输视频或字幕文件，不在当前实现范围内。

## 安装与初次使用

[下载页](https://openplayx.com/zh/download/)列出可用的 macOS、Windows、Linux、Android 和 Android TV 安装包。iPhone、iPad 和 Apple TV 请从 [App Store](https://apps.apple.com/app/openplayx/id6844934668) 安装；三星电视（Tizen）为开发者预览版。请选择匹配的架构并阅读版本说明；存在平台源码目录不代表一定提供安装包。

1. 打开本机视频，或在**来源**配置连接后浏览播放。
2. 将目录添加为文件源并扫描，建立**首页**媒体库。扫描建立索引，不会下载永久视频副本。
3. 人工检查有歧义的元数据匹配，选择资源播放。
4. 按需在 **AI** 中配置模型及外部能力，检查数据发送授权和操作确认卡片。
5. 在**设置**管理外观、字幕、同步、远程访问与桌面 Web 播放。

入门见[播放第一个视频](https://openplayx.com/docs/zh/getting-started/first-video/)、[来源配置](https://openplayx.com/docs/zh/sources/media-servers/)及[媒体库设置](https://openplayx.com/docs/zh/library/home/)。

## 支持的格式、封装与编码

| 类别 | 主要覆盖 |
| --- | --- |
| 视频封装 | MP4/M4V/MOV/QT、MKV/MK3D/WebM、AVI/DivX/Xvid、MPG/MPEG/VOB、TS/M2TS/MTS/M2T/TP、FLV/F4V、ASF/WMV、RM/RMVB、OGV/OGM、3GP/3G2、MXF/DV/WTV |
| 视频编码 | H.264/AVC、H.265/HEVC、AV1、VP8/VP9、MPEG-1/2/4、H.263、Theora、WMV/VC-1、RealVideo、ProRes，以及部分老视频／游戏编码 |
| 常见／无损音频 | MP3、AAC/HE-AAC、FLAC、ALAC、APE、WavPack、TTA、WAV/PCM、AIFF、Ogg/Vorbis、Opus、WMA、MP2、DSF/DSD |
| 影院音轨 | AC-3/E-AC-3、DTS/DTS-HD MA、TrueHD；覆盖 Atmos、DTS:X 解码素材，不代表普遍支持源码透传／对象音频输出 |
| 字幕 | SRT、ASS/SSA、WebVTT、SAMI、VobSub、PGS、内嵌字幕和隐藏式字幕素材；SRT 智能对齐是范围更窄的功能 |
| 光盘／引用 | DVD/BDMV 目录、本地 ISO/IMG/NRG/BIN（桌面端可选择标题、点击 DVD 菜单）、IFO、M3U/PLS/ASX/CUE/STRM，以及本地连续 `.001` 分卷媒体 |
| 特殊音频 | Musepack MPC/MPP/MP+、ADX/AST/ADP/AFC、MOD/XM/IT/S3M 等 Tracker 模块、NSF/GYM 及已配置的其他 libgme 游戏机音乐格式 |
| 画面规格 | 8/10-bit、1080p/4K/8K、HDR10/HDR10+/HLG、Dolby Vision P5/P8.1/P8.4 素材；实际输出和性能取决于硬件与构建 |

完整后缀、字幕类别、扫描行为及平台限制见[格式与编码兼容指南](https://openplayx.com/docs/zh/playback/formats/)。支持封装不代表每种编码组合都能播放；已知缺口包括 AC-4、MPEG-H、IAMF 呈现、VIV/DVF/MSV 及特定 RealAudio 样本。不能据此推断原生 HDR 显示、流畅 8K、DRM 解密或音频透传；浏览器／电视局域网播放使用客户端自己的解码器。

共享的 [414 项格式回归基线](https://github.com/openplayx/package-media/blob/main/formats/material-tests.json)记录各平台预期与已知例外，不等于所有设备均已认证。

## 播放与字幕

SMB 播放可在设备上缓存已下载的数据与 MP4 索引，并提前读取当前位置之后的内容；上限默认随设备可用空间自动调整（最多 2 GiB），始终为系统保留 1 GiB；在 **设置 → 视频缓存** 中固定容量或清空，系统也可能回收缓存。远程详情页预准备会按现有访问策略消耗网络流量，见[缓存行为与限制](../implement/video_cache.md)。启动诊断区分首次输出与播放状态，见[测量边界](../implement/playback_startup_telemetry.md)。

详情页在手机、桌面和电视端共用播放、续播进度与版本选择逻辑，并分别适配触摸、鼠标和遥控器布局。手机与桌面播放器采用玻璃质感控件；电视播放器将控件集中在底部，支持焦点导航和确认后跳转的进度预览。

首页和详情页在两种主题下均使用深色媒体背景。手机独立搜索按钮与桌面、电视侧栏可搜索片库。电视导航展开时模糊背后页面，收起时显示当前位置。桌面宽窗口保留分类与编辑器双栏。电视设置概览使用深色背景、大图标说明和精简入口列表，详细编辑器进入下一页并遵循用户主题；窄窗口继续逐页导航。

引擎路由优先使用已打包的 libmpv；指定格式覆盖、平台未提供 libmpv 或打开失败时回退到 libVLC。桌面无需额外安装 VLC 或 mpv。画中画行为取决于平台与引擎，见[播放引擎与画中画](https://openplayx.com/docs/zh/playback/engines-and-pip/)。

语音识别可选择平台 Groq 代理、本机 whisper.cpp 模型或自定义转录 API。在线识别向所选服务发送音频分块，本机识别不上传音频。完整字幕生成使用可恢复的分块检查点，支持 SRT/VTT 导出。可用性取决于构建和平台，见[字幕生成](https://openplayx.com/docs/zh/playback/subtitles/)与[实现说明](../implement/full_subtitle_generation.md)。

时间轴校准：桌面打开**音轨与字幕 → 字幕智能对齐**，移动端打开**字幕 → 字幕智能对齐**。手动延迟为 0.25 秒步进；参考对齐比较对白语言相同的本地 UTF-8 SRT，拟合固定偏移或线性漂移，结果需要手动预览或应用。生成副本不修改原件，支持本次播放内撤销。每份输入最多 4 MB、12,000 条；内嵌/图片字幕、跨语言或模糊匹配、分段剪辑校正尚不支持。评分阈值未经真实基准校准，不表示正确概率。分析在本机执行，可取消；切换媒体使旧任务失效，关闭面板不会停止分析。模拟布局测试不代替原生播放器验收。

## 同步与远程访问

在**设置 → 同步空间**阅读授权并启用，可免邮箱和密码创建空间、用二维码或十位配对码加入，或使用已保存密钥恢复；邮箱登录仍可选。所有设备在空间内同步，邮箱只是空间的可选关联。关联后空间 ID、设备及数据保持不变；旧邮箱同步缓存按服务端空间 ID 迁移，并保留恢复副本。配对五分钟有效，需已有设备批准。首次创建后的密钥弹窗也支持更换密钥，此时只注册当前设备，不启动数据同步。恢复密钥请私下保存：全部已配对设备与密钥都丢失时，匿名空间无法找回。

将每台设备的连接关联到已核对的共享来源和根目录。同步共享所选目录元数据、偏好、字幕规则及观看历史，不上传凭据、系统授权或媒体字节。原有本机观看记录需要明确导入；离线队列持久保存，冲突需人工处理，历史恢复会启动新会话。切换身份不会合并历史。详见[用户指南](https://openplayx.com/docs/zh/library/account-sync/)与 [API 及部署要求](../implement/account_sync.md)。当前空间身份与设备 API 位于 `/v1/spaces`，同步数据位于 `/v1/data`，已移除的旧 URL 没有兼容别名，App 与 API 需配套发布。

加入 Space 后自动获得空间内托管 Relay 媒体服务的访问权，无需再次登录邮箱；每台设备使用独立网络凭据，撤销时同时收回同步与 Relay 权限。空间管理员负责批准加入及绑定 Connector。邮箱登录、注册和退出统一在同步空间管理；远程访问页只显示空间服务、连接状态与网络设置，并提供空间管理入口。远程访问统一使用 Space 下发的配置，不再提供 Cloud/Local 模式选择或手动连接导入。请先更新 Relay 与 Connector，再部署配套 API 和 App；空间节点策略要求 schemaVersion 2。见 [Connector 设置](https://openplayx.com/docs/zh/remote-access/connector/)。

## 浏览器与电视客户端

| 客户端 | 使用方式与当前限制 |
| --- | --- |
| Android TV / Google TV | 专用电视 APK 与遥控器界面；按对应版本说明安装 |
| Apple TV | 从 [App Store](https://apps.apple.com/app/openplayx/id6844934668) 安装；需要 tvOS 17 或更高版本；[安装与限制](https://openplayx.com/docs/zh/getting-started/apple-tv/) |
| 三星电视（Tizen） | 面向兼容电视的 ARMv7 TPK 开发者预览版；需开启开发者模式，并用自己的三星证书重新签名；[安装说明](https://openplayx.com/docs/zh/getting-started/samsung-tv/) |
| 局域网浏览器 | macOS/Windows/Linux 开启**设置 → Web 播放**，选择私有 IPv4 网卡和已扫描的分享目录，用六位码配对 |

局域网浏览器服务使用 HTTP 与 Direct Play，格式支持取决于客户端，无 HLS、重新封装、转码或字幕转换。电脑必须保持运行且不休眠，服务启用与配对不跨重启保留。仅在可信局域网分享。见[局域网网页播放](https://openplayx.com/docs/zh/playback/web-playback/)。

完整 Flutter Web App 尚不支持；[openplayx.com](https://openplayx.com/zh/)是独立项目官网，局域网网页播放由电脑端服务提供。

## AI 与外部下载

在 **AI** 中配置支持工具的模型及可信 MCP 端点。联网搜索预置可移除，删除后不会自动重新添加。内置公网网页读取在本机执行并拒绝本地或私有地址；搜索请求发送至配置的搜索服务。外部服务可能在自己的服务器处理或下载文件。

MCP 下载完成后，助手可调用 `external_file_save_to_source(service_id, job_id, file_index, target_instance_id, folder?, transfer_mode?)`。为 SMB、WebDAV 或 SFTP 目标启用 **source.write**，并批准确认卡片。同名时加数字后缀，不覆盖已有文件。默认目录是相对来源根目录的 `OpenPlayX/Downloads`；空目录表示根目录，SMB 地址需包含共享名。

`stream` 经 App 直接写入目标，不生成本地文件；`cache` 先下载到私有临时目录，保留 64 MiB 可用空间余量，再上传。成功或取消后删除缓存；失败或中断缓存可重试，超过 24 小时后在后续缓存任务中清理。两种模式都消耗设备带宽。

任务卡片及 `task_get`、`task_list`、`task_cancel`、`task_retry` 提供进度与控制。下载使用主机构造的服务文件路径，拒绝重定向，并以 HEAD、强 ETag 和字节范围校验续传；令牌和文件内容不发送给模型。HTTP 中断可续传，缓存下载在 App 重启后可重试并重新检查权限。SMB/SFTP 可在任务中重连，进程退出后直接写入需重新独占创建目标；WebDAV 断连需重新上传。SFTP 失败或取消会尝试清理未完成文件。系统挂起时 App 工作暂停。见 [MCP 指南](https://openplayx.com/docs/zh/ai/mcp/)。

## 数据与隐私

- `configuration.sqlite3` 保存设置、来源凭据、密钥/令牌与同步队列。空间恢复密钥及临时配对证明/私钥使用本地 SQLite，配对材料在完成、取消或过期后清理。当前业务钥匙串访问仅限设备 ID。没有整个数据库的应用层加密，请保护设备和备份。
- `library.sqlite3` 保存媒体、进度、对话、任务和产物。账号进度与未认领本机进度分开；版本 5 的同步表增量添加，不支持的旧媒体库会保留并拒绝打开，不再自动清空。
- 模型请求可能包含对话及已授权工具上下文。在线元数据、字幕识别和远程服务各自发送数据到对应端点。原生 App 默认启用 Sentry 错误上报，见 [SENTRY.md](../../SENTRY.md)。
- 保护 App 数据目录及备份，不要公开数据库、恢复密钥、绑定文件或含凭据的日志。见[数据、隐私与备份](https://openplayx.com/docs/zh/help/data-and-privacy/)及[安全报告](../../SECURITY.md)。

## 源码构建

需要 Dart 满足 `^3.13.7` 的 Flutter、目标平台 SDK（Apple 平台需要 Xcode/CocoaPods）及原生 Go/C 工具链。准备同级仓库：

```sh
git clone https://github.com/openplayx/openplayx.git
git clone https://github.com/openplayx/package-libvlc.git
git clone https://github.com/openplayx/package-media.git
git clone git@github.com:openplayx/package-media-kit.git
git clone git@github.com:openplayx/package-media-kit-video.git
git clone https://github.com/openplayx/package-whisper.git
git clone git@github.com:openplayx/package-sqlite3.git
git clone https://github.com/openplayx/package-ffmpeg.git ffmpeg-package
git clone git@github.com:openplayx/package-recognition.git
cd openplayx
flutter doctor
flutter pub get
flutter run -d macos
```

`package-recognition` 是私有仓库，Dart 包名为 `openplayx_recognition`；当前源码构建需要该仓库的读取权限，并按上述名称放在同级目录。公开 GitHub Actions 尚待接入私有依赖访问方案。

FFmpeg 本地目录需保留为 `ffmpeg-package`，与 pubspec path 一致。SMB 通过 HTTPS 从 [package-smb](https://github.com/openplayx/package-smb) 的不可变提交获取。依赖来源与版本见 [pubspec.yaml](../../pubspec.yaml)、[pubspec.lock](../../pubspec.lock)。还需准备原生库，`flutter pub get` 不会完成这些编译。见[原生播放配置](../implement/libvlc_basic_player.md)、[远程访问](../implement/remote_access_singbox_frp.md)、[网盘发布者配置](../cloud_drive_sources.md)及[百度网盘授权](../baidu_netdisk_source.md)。涉及私有构建依赖时仍需单独访问权限。

## 开发与文档

```sh
flutter analyze
flutter test
```

见[单元/Widget 测试](../../test/README.md)、[原生集成测试](https://github.com/openplayx/test-integration/blob/main/app/native/README.md)、[性能测试](https://github.com/openplayx/test-performance/blob/main/app/README.md)及[测试服务准备](../../tool/source_services/README.md)。真实联网集成和性能套件需显式启用，模拟测试不代表所有设备和格式均通过验收。

`lib/presentation/` 集中页面与公共 UI，`capabilities/` 提供业务能力，`platform/` 封装系统适配，`app/` 负责应用组装。详见[代码目录说明](../code_structure.md)，其中列出迁移对应及后续待拆分的组装边界；`test/architecture_test.dart` 检查依赖关系。播放引擎及路由位于 [package-media](https://github.com/openplayx/package-media)（`media_kit` 和 `media_kit_video` 分支分别位于 [package-media-kit](https://github.com/openplayx/package-media-kit) 和 [package-media-kit-video](https://github.com/openplayx/package-media-kit-video)），libVLC 桥接位于 [package-libvlc](https://github.com/openplayx/package-libvlc)。

使用设置见[公开用户指南](https://openplayx.com/docs/zh/)，实现说明见[仓库文档索引](../README.md)。历史验证记录可能描述早期设计。双语公开指南维护在 [openplayx/docs](https://github.com/openplayx/docs)，官网独立维护在 [openplayx/web](https://github.com/openplayx/web)。

使用提问和功能建议请到[社区讨论](https://github.com/openplayx/openplayx/discussions)，可复现的 Bug 请提交 [Issue](https://github.com/openplayx/openplayx/issues)。欢迎 PR，见 [CONTRIBUTING.md](../../CONTRIBUTING.md)。安全漏洞按 [SECURITY.md](../../SECURITY.md) 私下报告。

## 许可证与致谢

原创 App 代码及文档采用 **MIT**，见 [LICENSE](../../LICENSE)、[NOTICE.md](../../NOTICE.md)。App 链接 sing-box 并保留其 GPL 与命名声明；原创代码的 MIT 不替代组合构建的 GPL 义务。第三方代码仍适用各自条款，见 [THIRD_PARTY_NOTICES.md](../../THIRD_PARTY_NOTICES.md) 与[远程访问许可证](../../native/remote_access/LICENSE)。私有依赖不会因本许可自动公开。

感谢 Flutter、mpv、VideoLAN/libVLC、FFmpeg、whisper.cpp、shadcn_ui、Lucide 等项目；它们的许可证与分发义务继续适用。
