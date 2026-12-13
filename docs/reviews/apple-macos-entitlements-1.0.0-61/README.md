# macOS 1.0.0（61）权限审核素材

针对 Guideline 2.4.5(i) 要求说明的 camera 和 network.server 两项权限。

## 提交方法

1. 打开本次 App Store Connect 审核消息，粘贴 `reply-en.txt` 的全部内容。
2. 附上 `submission/` 中的英文 PNG 和 `screenshot-notes-en.txt`；截图用于展示入口，审核员仍需现场执行回复中的步骤。
3. 以本次消息要求为准，先回复用途说明继续审核；这套素材没有修改权限或生成新送审包，也没有代为发送。
4. 如需补充视频，按 `demo-script-zh.md` 录制。视频未生成，不要声称已附视频。

## 版本核验

已在本地 Jenkins 归档定位到构建 61：`8b0b246c3ccc996948c7ce4e0de49e99b3fbf95b`。归档标记为 `notarized_and_uploaded_appstore`。从 App Store PKG 解出的应用 Info.plist 确认版本为 1.0.0、构建号为 61，签名包含 camera 和 network.server。

配对页、扫码实现、Web 播放实现、网络流网关、英文文案及 Release.entitlements 共 9 个文件，与该提交逐文件比较无差异。详见 `version-evidence.json`、`archive-entitlements.txt`、`source-comparison.diff`（空文件表示所列文件没有差异）。

截图来自当前工作区的 macOS debug 构建，采用项目默认的 Flutter 渲染层截图。它们不是直接从送审二进制 61 采集的截图；相关页面源代码与构建 61 一致。附带英文说明已明确截图来源。

## 验证范围

- 已验证：送审归档版本及签名权限、PKG SHA256、相关源码一致性、实际运行中的两个配对功能入口和 Web 播放设置页面。
- 未执行：摄像头实际扫码、第二设备完成配对、浏览器端实际播放。`demo-script-zh.md` 给出这些步骤，没有将其写成已通过的实测。
- 截图没有使用显示状态替换（spaceOverride）；设备配对页通过临时演示空间的真实流程进入。未拍摄恢复密钥页面或摄像头画面。
- 第一轮采集有两个辅助步骤失败：桌面嵌入设置页没有可返回路由；结束时等待的父容器不是可点击控件。四张截图均已成功输出，原始日志和结果保留用于追溯。补拍 Web 服务开启页面未成功：首次脚本未等到 Browser address；重试时框架复制（rsync renameat）失败，因此不把它解释为服务功能故障，也不声称已验证服务启动。附件使用第一轮实际采集的服务关闭状态页面。后续采集结果见 `capture-web-result.json`。

## 文件范围

`submission/` 和 `submission.zip` 是给审核员的素材；其余文件为本地核验、采集记录和中文操作指南，不需要上传源码、构建日志或内部归档路径。
