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
