# Google data privacy supplement — draft, not published

This text describes observed implementation. It is not sufficient for submission until the owner resolves the retention, recipient and Limited Use items below and the actual UI supports the disclosures.

## English proposed text

### Google sign-in and Google Drive are separate

OpenPlayX account sign-in requests your basic Google account identity, email address and profile. Connecting Google Drive is an additional action in the App and requests read-only access to your Drive. Google grants this scope across Drive; the folder chosen in OpenPlayX limits what the App browses and indexes, rather than narrowing the Google permission itself.

### What the Drive integration reads and stores

The App reads Drive account identifiers, folder/file identifiers, file names, types, sizes, parent relationships and media bytes to browse, index and play your existing files. This integration does not write, upload, edit or delete files in Google Drive. Access and refresh tokens are stored in the App's local configuration SQLite database. OpenPlayX does not encrypt the entire local database. Protect your device and backups.

### Synchronization and optional processing

When Space synchronization is used, source/account and selected folder identifiers, file identifiers and names, media associations, playback progress and related preferences may be transmitted to the OpenPlayX platform to provide cross-device access to your catalog and state. Google Drive access and refresh tokens are not synchronized; each device authorizes separately. Ordinary direct Drive playback fetches media on the device and uses a local playback gateway.

AI or external tools may receive library context when used, and online subtitle generation may send extracted audio to the selected recognition service. Actual recipients and retention must be disclosed before these features are used. Do not interpret this policy as a promise that all Google-derived information is confined to the device. Diagnostics and remote-sharing paths are being reviewed before the final policy is published.

### Disconnecting and revoking access

Removing a Drive connection removes its locally saved connection and token row and closes its active cloud session. This does not by itself revoke Google's authorization or guarantee removal of synchronized records or backup copies. You can revoke access at https://myaccount.google.com/connections. Synchronized data, account deletion, service-provider copies and backups require their respective deletion processes and published retention rules.

## 中文对应说明

Google 账号登录和连接 Google Drive 是两次独立授权。登录仅请求基本身份、邮箱与资料；App 连接 Drive 才请求整个 Drive 的只读权限。App 中选择的目录是应用访问限制，不是 Google 只授权该目录。

App 为浏览、扫描和播放读取账号标识、文件/文件夹 ID、名称、类型、大小、父目录关系及媒体内容。Drive 接入不写入、上传、修改或删除 Drive 文件。访问令牌与刷新令牌存在本机配置 SQLite 数据库；整个数据库没有由 App 加密，请保护设备和备份。

使用空间同步时，连接及账号/目录标识、文件 ID/名称、媒体关联、播放进度及相关偏好可上传到平台。Drive 令牌不参与同步，每台设备分别授权。普通直连播放在本机读取 Drive，并通过本地播放网关交给播放器。

使用 AI 工具时，媒体库上下文可能发送给所选模型；在线字幕可能把提取的音频发送给识别服务。必须在使用前准确披露接收方及保留方式。不能承诺所有 Google 派生信息只在本机；诊断及远程分享路径仍须审查。

删除连接会移除本机连接/令牌行并关闭会话，不等于 Google 立即撤权，也不等于同步记录和所有备份立即删除。用户可以到 Google 账号的第三方连接管理页面撤权。平台、第三方及备份的删除需要各自流程。

## Owner declarations and operational facts still needed

- Confirm and implement Google API Services User Data Policy / Limited Use commitments, including no sale/advertising uses and no prohibited generalized model training; verify provider contracts/settings, not just App code. Candidate statement only after confirmation: “OpenPlayX's use and transfer of information received from Google APIs will adhere to the Google API Services User Data Policy, including the Limited Use requirements.”
- Publish a real support/deletion contact and process. Do not invent a help mailbox. The Google project support mailbox exists, but owner approval is needed to place it in public policy.
- Specify retention/deletion for catalog, watch history, AI conversations, audio jobs, diagnostics and backups; identify subprocessors and user-configured endpoints separately.
- Verify Google-derived data handling through analytics/error reports, metadata lookup, AI, subtitles and any re-sharing routes; strengthen consent/redaction/exclusion where required.
- Correct stale storage descriptions across English, Simplified Chinese and Traditional Chinese documentation. Do not advertise encryption or remote deletion guarantees that are not implemented.
- Have the owner approve final business/policy commitments; then publish the exact multilingual policy and repeat brand verification. This draft does not itself change the current policy.
