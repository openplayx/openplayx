# Submission readiness checklist

## 已完成

- [x] 区分网站/平台身份登录与 Drive scope。
- [x] 找到 Drive OAuth、API、原始媒体读取、本地播放网关和令牌存储实现。
- [x] 确认空间同步不共享 OAuth token，但发送账号/目录/文件标识、文件名及播放相关元数据。
- [x] 列出 AI、在线字幕、诊断及远程分享需要继续验证的数据出口。
- [x] 英文 scope 理由与 reviewer 说明草案。
- [x] 隐私政策中英文增补草案；未当成正式承诺发布。
- [x] 演示分镜、测试素材需求与录屏验收规则。

## 发布政策和提交之前

- [ ] 负责人确认完整 Drive 目录功能仍需保留，并如实接受服务器处理事实；不能宣称 local-only 豁免。
- [ ] 负责人确认 Google Limited Use 等业务承诺；核对平台及用户自选 AI/ASR 服务的数据使用规则。
- [ ] 完成 Drive 数据从同步、metadata lookup、AI/ASR、诊断、LAN/远程分享路径的运行时审计，列出真实子处理方和同意机制。
- [ ] 定义/实现并验证生产数据、账号、诊断、AI/ASR 作业和备份的保留/删除流程；不得用“本地删连接”替代。
- [ ] 批准公开 support/deletion 联系方式。当前 Google 项目支持邮箱可作为候选，但未擅自加到公开网页。
- [ ] 统一网站和三语帮助文档里的 SQLite、同步和 Google 数据披露；发布后检查政策 URL 可公开访问、无登录要求。
- [ ] Google Search Console 由项目关联账号拥有 openplayx.com；未知，未声称已验证。
- [ ] Google brand verification 完成并发布。当前 app 已正式发布不等于品牌已验证。
- [ ] 校对原生平台和 OAuth client 类型；实机演示，不以单一 iOS 配置证明 Android/macOS 都成功。
- [ ] 测试账号完成真实 Google 授权，有合法测试媒体；录制覆盖相关客户端与路线的视频。
- [ ] 对外演示链接发布前取得明确授权；内容不含秘密或个人文件。
- [ ] 对照最终 build 锁定所有声明，确认后才提交 verification。当前包不是可无修改提交的最终申请。
- [ ] Google 要求安全评估时，负责人确认费用/评估方后执行；不承诺免评估或固定费用。

## 测试证据边界

本次运行仓库已有 `cloud_sources_test.dart`、`source_space_sync_test.dart`、`analytics_privacy_test.dart`；结果见 `validation.md`。其中“cloud drive never syncs tokens”的具体样例使用 OneDrive，但实现 `sharesSecret` 对所有 OAuth kinds 禁止共享；不能把该样例描述成真实 Google 同步集成测试。

单元测试不证明 Google 品牌、scope 或生产审批已通过，不证明没有任何第三方数据出口，也不替代独立安全评估。
