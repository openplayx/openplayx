# Google reviewer demo recording plan

状态：脚本就绪；未录制、未上传。必须使用真实发行候选版本、真实 Google 授权和自有/获授权测试媒体，不能把模拟 UI 当成功证据。

## 准备

- 使用专门测试 Drive 和无个人信息的文件，先记录授权的账号标识/测试文件列表于私有工作记录；不要把这些内容提交到 Git。
- 在测试 Drive 准备 `OpenPlayX review/` 文件夹、一个子目录和一段自有短视频，另准备目录外文件，用于展示根目录边界。不要声称这会将 OAuth 权限限制为目录级。
- App 与 Google 授权页使用英文。展示准确的 App 版本/commit、平台、名称以及 Cloud client 类型；客户端 ID 可展示，密钥、token、验证码、设备 pairing 信息不可展示。
- 当前只有 iOS 类型客户端，且代码默认在多个平台复用；先验证录制的平台授权成功。若不成功，修正平台配置后重录，不跳过失败画面后声称成功。
- 先完成准确政策与品牌信息。镜头中应能看到 Google 同意页真实的应用身份和 privacy 链接。

## 分镜与英文旁白

| 顺序 | 画面与操作 | 英文旁白/证据 |
| --- | --- | --- |
| 1 | App 关于页版本、官网、政策链接 | “OpenPlayX is a native media player. This demonstration uses our own test files.” |
| 2 | 平台 Google 登录入口，与添加 Drive 入口分别展示 | “Basic account sign-in does not request Google Drive access. Connecting Drive is a separate action.” |
| 3 | 添加连接 → Google Drive → 系统浏览器 | “The user explicitly connects their own Drive.” |
| 4 | 完整英文 OAuth 同意页，展开范围并显示 App/域名/政策 | “We request read-only access to browse folders and read original media. The permission is Drive-wide.” 未验证提示必须如实保留 |
| 5 | 回 App，选择审核根目录，浏览父子目录、列文件 | “The selected library root is enforced inside the App.” |
| 6 | 扫描、展示库条目，播放原始媒体、seek、暂停/恢复 | “Read-only API calls list files and stream media bytes. We do not modify Drive files.” |
| 7 | 展示空间同步相关设置与第二设备/服务端接收的数据类别 | “Synchronization can send file identifiers, names and playback state to our platform. Drive tokens are not synchronized.” 不展示 production DB/真实 token |
| 8 | 若保留 Drive 的 AI/在线字幕，完整展示前置披露、用户同意、实际处理及清理 | 逐项解释发给谁、发什么、用户如何取消；不能因可选就省略实际存在的出口 |
| 9 | 删除 Drive 连接，展示需重新登录；Google connections 页面说明撤权 | “Removing the local connection and revoking Google authorization are separate actions.” 不要在录屏中撤销其他项目或用户的正常授权 |
| 10 | 展示隐私政策的数据类别、接收方、保留、删除和联系渠道 | 文案与提交表和真实行为必须一致 |

## 录制和输出

- App 画面遵守仓库截图规范：优先 Flutter 渲染层。完整审核视频还必须包含系统浏览器的 Google OAuth 页；系统/桌面录制需用户明确授权后执行，或由用户自行录制该段。
- 预期约 4–7 分钟，是制作目标而非 Google 硬性时长要求。
- 使用英文字幕/旁白，保留完整授权过程；不要展示密码、验证码、cookie、access/refresh token 或真实个人文件。
- 不要在未获用户明确发布授权前上传 YouTube/Drive 或向审核人员分享。审核链接必须可以被审核员访问。
- Google 要求覆盖项目中的 OAuth 客户端/接入路线；网站仅身份登录与原生 Drive 授权都要说明，不能伪造 Web Drive 功能。

## 验收

授权真正完成、列表确为该测试 Drive、seek 读取真实媒体、根目录限制生效、连接删除后不复用旧 session、Google 撤权后可观察后续 token/请求失效。测试流量记录只保存 host/path/status 和数据类别，永远不保存认证头或 token body。完整清理/同步删除的结论须另行实测，不能由一次视频推断。
