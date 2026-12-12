# OpenPlayX 品牌资源

本目录保存应用图标母版和来源服务标识。PNG 母版供脚本生成平台资源；SVG 标识通过 `pubspec.yaml` 注册，由 [`SourceKindIcon`](../../lib/presentation/sources/widgets/source_kind_icon.dart) 在数据源界面加载。

## 文件用途

| 文件 | 规格 | 用途 |
| --- | --- | --- |
| `app_icon.png` | 4096 × 4096，黑色背景 | 应用图标母版，生成各平台常规图标 |
| `app_icon_foreground.png` | 4096 × 4096，透明背景 | Android 自适应前景、tvOS 分层图标及 Top Shelf |
| `plex.svg` | SVG | Plex 数据源标识 |
| `jellyfin.svg` | SVG | Jellyfin 数据源标识 |
| `emby.svg` | SVG | Emby 数据源标识 |
| `onedrive.svg` | SVG | OneDrive 数据源标识 |
| `dropbox.svg` | SVG | Dropbox 数据源标识 |
| `googledrive.svg` | SVG | Google Drive 数据源标识 |

应用图标采用配套 [design 仓库](https://github.com/openplayx/design/tree/main/assets/icon) 中的 J 橙色 X 方案，保留黑底和播放三角形留白。设计源文件位于该仓库的 `assets/icon/`，不包含在本应用仓库中。

## 重新生成应用图标

需要 macOS 和可用的 Swift 工具链，脚本使用系统 AppKit。请在包含 `pubspec.yaml` 的 Flutter 工程根目录运行：

```sh
swift tool/generate_app_icons.swift
swift tool/generate_tvos_icons.swift
```

两个脚本分别生成以下资源，更换母版时应运行两者：

| 脚本 | 输出范围 |
| --- | --- |
| [`generate_app_icons.swift`](../../tool/generate_app_icons.swift) | iOS/macOS AppIcon 资源集、Android 启动图标与自适应前景、Windows 多尺寸 ICO、Linux PNG 与嵌入图标头文件、Web favicon 与 PWA 图标 |
| [`generate_tvos_icons.swift`](../../tool/generate_tvos_icons.swift) | `tvos/Runner/Assets.xcassets/AppIcon.brandassets/` 中已有的分层图标及 Top Shelf PNG，保留各文件现有尺寸 |

平台处理规则：

- iOS、普通 Android 和常规 PWA 图标使用黑底正方形母版。
- macOS、Windows 和 Linux 图标生成带透明外角的圆角黑底版本。
- Android 自适应前景和 PWA maskable 图标保留安全边距。
- tvOS 使用透明前景母版，分别绘制分层图标和 Top Shelf 的背景、前景。

母版 PNG 不作为 Flutter 运行时图片资产加载；应用使用生成后的平台资源。脚本会覆盖对应输出，更新后请检查 Git 差异、各平台预览和自适应裁切，再将母版与生成资源一起提交。tvOS 脚本依赖已有资源目录及 PNG 尺寸，更换母版时请保留这些文件。

重新构建应用后生效。桌面或启动器可能缓存旧图标；必要时退出旧应用后重启或重新安装新构建，无需删除应用业务数据。

## 第三方媒体服务器标识

`plex.svg`、`jellyfin.svg`、`emby.svg` 用于识别对应的数据源服务。以下链接用于识别品牌主体，不代表已核实本目录 SVG 的下载来源：

| 文件 | 对应项目或品牌 | 来源与授权记录 |
| --- | --- | --- |
| `plex.svg` | [Plex](https://www.plex.tv/) | 待核实；当前文件未附来源或许可证说明 |
| `jellyfin.svg` | [Jellyfin](https://jellyfin.org/) | 待核实；当前文件未附来源或许可证说明 |
| `emby.svg` | [Emby](https://emby.media/) | 待核实；当前文件未附来源或许可证说明 |

这些文件目前没有足以确认具体素材来源、修改过程或授权条款的随附记录，不能据此认定其属于官方原始素材或适用某项开源许可证。补充或替换标识时，应记录素材原始链接、适用条款、所作修改及要求保留的署名，并同步维护本说明和 [`THIRD_PARTY_NOTICES.md`](../../THIRD_PARTY_NOTICES.md)。

## 网盘品牌标识

- `onedrive.svg`：2026-12-02 下载自[微软产品图标 CDN](https://static2.sharepointonline.com/files/fabric/assets/brand-icons/product/svg/onedrive_48x1.svg)，保留原始路径和颜色。此品牌素材不受本项目 MIT 授权覆盖；使用遵循[微软商标与品牌指南](https://www.microsoft.com/en-us/legal/intellectualproperty/trademarks)。
- `dropbox.svg`：2026-12-02 下载自 [Simple Icons](https://github.com/simple-icons/simple-icons/blob/develop/icons/dropbox.svg)，路径未修改，仅设置蓝色填充 `#0061FF`。图形文件适用 [CC0 1.0](https://github.com/simple-icons/simple-icons/blob/develop/LICENSE.md)，品牌使用参见 [Dropbox 指南](https://www.dropbox.com/branding)。
- `googledrive.svg`：2026-12-05 下载自 [Simple Icons](https://github.com/simple-icons/simple-icons/blob/develop/icons/googledrive.svg)，路径未修改，仅设置绿色填充 `#1FA463`。图形文件适用 [CC0 1.0](https://github.com/simple-icons/simple-icons/blob/develop/LICENSE.md)，Google Drive 是 Google LLC 的商标，品牌使用参见 [Google 品牌指南](https://about.google/brand-resource-center/)。

## 登录标识

`google-signin.png` 为 Google 官方当前渐变 G 标识，原样取自
https://developers.google.com/static/identity/images/g-logo.png ，用于平台账号
登录按钮，保留原色与比例，并在图标周围使用白色背景。
规范：https://developers.google.com/identity/branding-guidelines 。
Apple 登录沿用 Flutter 内置 `Icons.apple`，随按钮前景色适配明暗主题。
品牌商标归各自所有者，此处仅标识对应登录方式。
