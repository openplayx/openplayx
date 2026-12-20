# 使用统计接入

PostHog Flutter SDK 5.61.0，美国区项目 748276。实现位于 `lib/data/analytics/analytics_service.dart`，正式构建启动时默认启用统计，不提供统计设置项，独立于 Sentry。旧版 `analytics/enabled` 值不再控制采集。

Release 默认包含公开 Project Token；debug 默认不配置。Personal API Key 不进入本仓库或安装包。

```sh
flutter test test/analytics_privacy_test.dart
python3 ../test-integration/app/native/run.py device --device macos analytics_smoke_test.dart -- \
  --dart-define=POSTHOG_PROJECT_TOKEN=YOUR_PUBLIC_PROJECT_TOKEN \
  --dart-define=ANALYTICS_ENVIRONMENT=validation
```

配置了公开 Project Token 的构建启动时自动初始化 SDK。显式事件包括首次可观测、会话开始、来源连接、媒体库扫描、播放请求/开始/失败、Agent 与字幕任务完成。上报仅允许有限枚举和布尔业务属性；禁止路径、文件名、来源地址、对话和密钥。回放、原生自动生命周期、问卷、用户画像和功能旗标均关闭。

桌面播放器子窗口只向主窗口转交白名单事件，由主窗口统一检查初始化状态与发送，避免重复 SDK 实例。业务异常、SDK 不可达和上报失败不影响播放。

macOS debug 构建和原生真实上报已验证；其他平台的 SDK 及多窗口行为需各自验收。原生测试覆盖旧版关闭偏好与 SDK opt-out 状态下自动启动统计。首次可观测是 SDK 首次记录到的安装标识，不能当作准确安装量；网络、构建配置和初始化失败都可能造成观测缺失。

运维、后台看板和采集说明见兄弟仓库 `build/docs/posthog.md`；完整设计见 `design/engineering/posthog_growth_analytics.md`。

2026-12-05：新增支付埋点 `pricing_viewed`、`plan_selected`、`checkout_failed`、`checkout_cancelled`。仅允许有限枚举 provider/plan_id；购买意向可携带匿名 SDK UUID 与统计环境，让服务端验单后的成交连接到本安装的漏斗，不上传账号/Space/邮箱。统计未初始化或读取身份失败仍可正常购买。成交由 API 服务端记录，客户端商店回调和 Stripe 返回页不直接报告成交。完整部署及计数边界见 `../build/docs/posthog.md` 的支付转化漏斗章节。

2026-12-19：`source_added` 在新来源保存成功后记录，来源编辑和连接测试使用各自的流程。Space 配对在加入设备完成后记录 `space_pairing_completed`，管理员批准 Connector 绑定后记录 `connector_binding_approved`。`source_added` 与 `playback_started` 可按布尔属性 `connector_source` 筛选 Connector 来源及其成功起播，现有 `route` 可进一步区分直连和 Relay。

AI 和插件激活漏斗使用七天转化窗口。AI 从本安装第一次接受的请求到第一次成功返回可见回复，后续重试可以完成转化。MCP 从用户保存的 MCP 配置到该配置下首次成功工具调用，连接探测不计入调用。内置插件从新建或重新启用的来源实例、或选择本机 Whisper 开始，分别在首次成功的来源操作或交付转录结果时转化。默认始终开启且没有用户启用动作的插件没有进入漏斗。MCP 配置和内置启用使用独立随机 ID，设备本地仅保存配对状态。事件不包含请求或回复、服务地址、凭据及工具参数。

诊断事件记录 AI 失败分类、用户发起的 MCP 探测和实际调用结果，以及远程起播所处的路径、阶段和失败分类。字幕任务标记本机、平台或自建 HTTP 后端。Tizen 使用 PostHog 的 Dart 上报实现，平台填 `tizen`，会话回放关闭。

2026-12-20：新增 `playback_video_decoding`，每次视频播放累计播满 3 秒后记录一次实际解码方式，音频和音频封面图不记录。硬解、软解和未知都上报，硬解率 = `decode_mode=hardware` ÷（`hardware` + `software`），`unknown` 单独观察。libVLC 从自身日志识别解码器，但 Android 版绑定不提供日志，和 Tizen 系统播放器一样固定为 `unknown`；播放不足 3 秒及报告后才发生的软解回退不在统计内。

- 影片技术参数：`video_codec`、`video_profile`、`video_width/height`、`video_fps`、`video_bit_depth`、`video_bitrate_kbps`、`pixel_format`、`dynamic_range`、`dolby_vision_profile`、`container`，读不到的字段省略。不含片名、文件名和路径，用 `playback_id` 关联同次播放的其他事件。
- 解码器：`hardware_decoder`（如 `videotoolbox`、`mediacodec`）、`playback_engine`。
- `software_reason`：mpv 走软解的原因，由 mpv 日志归类为固定枚举，不上传日志原文。libVLC 软解不带此字段。
  - `codec_not_allowed`：编码不在 `hwdec-codecs` 白名单，是我们自己的策略（如 Android 上的 AV1、MPEG-4）。
  - `no_decoder` / `no_usable_decoder`：本次构建没有该编码的硬解器 / 有但都不适用于当前输出。
  - `device_unavailable`：硬解设备创建失败或被禁用，多与驱动有关。
  - `format_unsupported`：显卡硬解器不支持这个编码、Profile、位深或色度格式（如 Radeon RX 560 解 AV1）。
  - `init_failed` / `decode_failed`：硬解初始化失败 / 解码中途出错后回退。
  - `disabled`：没有请求硬解；`unknown`：日志无法归类。
  - 原因取 mpv 最后尝试的硬解器。Windows 内嵌播放时 `d3d11va` 必然拿不到窗口设备，mpv 随后改试 `d3d11va-copy`。package-media 修复前只记第一个失败，所以显卡不支持该编码的情况会被误标为 `device_unavailable`，比如 2026-12-21 前 Windows AV1 的软解。
- `video_level`：FFmpeg 的 Level 编号，如 H.264 的 41（4.1）、HEVC 的 153（5.1）。需要带 `codec-level` 补丁的 libmpv，否则省略。
- 设备：`device_model`、`device_identifier`、`device_chip`、`gpu_model`、`gpu_driver`（Windows 为驱动版本，多显卡时与 `gpu_model` 同序；Linux 为驱动名加驱动或内核版本）、`os_version`、`physical_device`（仅 iOS/Android，用于排除模拟器）。不含用户起的设备名、计算机名和序列号。Linux 的 `gpu_model` 是 PCI `vendor:device` 编号；Tizen 无设备字段。
