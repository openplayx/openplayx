# 数据流与代码证据

源码路径相对 App 仓库根目录；结论以当前代码为准，发行构建、平台兼容和真实网络行为仍须实机验证。

| 阶段 | 数据/目的地 | 证据 | 结论 |
| --- | --- | --- | --- |
| 平台账号登录 | Google ID token 供平台验证；scope 为 openid/email/profile | `lib/data/remote_access/social_sign_in.dart`；网站 `web/src/account-session.mjs` | 不授予 Drive 权限 |
| 连接 Drive | 系统浏览器授权；code+S256 PKCE；客户端直连 Google token endpoint；offline refresh | `lib/data/sources/cloud_oauth.dart` | 原生授权与网站登录独立；代码中同一 iOS client 被多个平台复用，需发行验证，不应宣称各平台均已验证 |
| 本地令牌 | access/refresh token、过期时间保存在 configuration.sqlite3 的 source secret | `lib/data/configuration/source_credential_broker.dart`、`source_configuration_service.dart`；`SourceManager.cloudTokenSession` | 不是 Keychain，不是全库加密；需如实披露设备/备份风险 |
| Drive 列目录 | about.user.permissionId；files 的 id/name/mimeType/size/parents/trashed；按父目录翻页 | `lib/data/sources/google_drive_source.dart` | 只读浏览 My Drive 普通文件和文件夹，排除 Docs/shortcuts 等 Drive-native 类型 |
| 文件读取 | files/{id}?alt=media；Range 请求；文件字节/附件供客户端使用 | 同上；`lib/data/sources/cloud_file_source.dart` | 读取原始文件，不调用 Drive 写入接口 |
| 本地播放 | 设备直连 Google → 127.0.0.1 随机路径 → 本机播放器 | `CloudFileSource.resolve/content`；`lib/data/sources/stream_gateway.dart` | loopback gateway 是本机代理，不是公网 Relay；Bearer 只发给精确的 API 主机 |
| 文件夹限制 | 每次操作复核所选根目录祖先链 | `CloudFileSource.checked` | 属于应用内限制，OAuth 仍是整个 Drive 的 read-only，不能描述为 Google 只授权该目录 |
| 空间连接同步 | connection kind/address/name、cloud_drive_id、cloud_root_id 等到平台；每设备重新登录 | `lib/capabilities/sources/source_space_sync.dart` | `sharesSecret` 对 OAuth 为 false；账号/根目录标识仍是服务器可处理的数据，不能误称全量 E2EE |
| 媒体目录同步 | source_uid、item_id、name、metadata_key；观看记录另行同步到平台 | `AccountSyncService.registerResource`（`lib/data/sync/sync_service.dart`）；`sync_data_upload.dart`、`sync_local_data.dart` | Google 派生元数据会上服务器；令牌不上传不等于无受限数据上服务器 |
| AI 上下文 | 工具返回媒体标题/文件名/资源引用；模型可为平台或用户配置服务 | `lib/assistant/plugins/library/media_tools.dart`；`lib/assistant/model/langchain_model.dart` | safeText 隐藏 URL/路径并截断，不会消除所有文件信息；本轮未完成所有模型/工具出口审计，不能声称 Drive 信息不进入 AI |
| 在线字幕 | 源音轨可被提取；选用在线 backend 时可上传音频片段；存在远程清理状态 | `lib/capabilities/speech/subtitle_generation_service.dart`，backend.transcribe/deleteRemote | 未发现通用服务对 Drive 的独立排除，应纳入演示、披露和评估范围；需实测失败/取消后的清理 |
| Connector/Relay | 普通 Drive source 是直接 API 路径；Connector scan 支持协议列表不含原生 googledrive | `openplayx-connector/src/scan.go`；App source factory | 不能据此保证所有二次分享、LAN Web 播放或通用媒体路由永不转发 Drive 内容；需扩展运行时审查 |
| 删除连接 | 删本机配置行（含 secret），关闭当前云盘 session | `SourceConfigurationService.remove`；`SourceManager.remove` | 不等于撤销 Google grant，也不证明已删平台副本/备份 |
| Google 撤权 | 用户可通过 Google 账号第三方连接管理撤权 | https://myaccount.google.com/connections | 当前连接删除路径未发现自动 Google revoke 请求；应分别说明本地删除与 Google 撤权 |
| 诊断与统计 | 统计 allowlist；错误报告的原始异常可能含数据 | `lib/data/analytics/analytics_service.dart`、`test/analytics_privacy_test.dart`；`docs/docs/help/data-and-privacy.md` | 不能把“统计事件不含文件名”扩大为“所有诊断都不含 Google 数据” |

## 审核判断

按当前空间同步事实，必须向 Google 如实申报服务器处理的 Drive 派生数据；是否要求 CASA 由 Google 审核决定，不能以播放器是原生 App 为由自报豁免。若保留在线 AI、语音/字幕和远程分享，还需列出实际接收方、数据类别、保留与删除规则，以及用户如何明确同意。

## 已发现的文档偏差

- 网站 `web/i18n/en/site.json` 的 privacyIntro 将网站描述为纯介绍页，未充分覆盖账号和同步服务；Inside the app 也未准确描述现有同步。
- 帮助页 `docs/docs/help/data-and-privacy.md` 声称云盘令牌在 OS secure storage，与当前配置 SQLite 行实现不一致。其他语种也需逐项复核。
- 本地删除配置行不保证 WAL、设备备份、同步历史或服务端备份已安全抹除。不能承诺“断开立即从所有位置永久删除”。

本次为准备材料，未改变产品数据路径，也未删除数据。
