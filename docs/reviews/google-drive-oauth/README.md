# Google Drive OAuth 审核准备包

核查日期：2026-12-13（Australia/Sydney）。状态：准备完成，未提交审核；其中声明草案不是已生效的隐私政策，也不是合规或安全评估结论。

## 已确认

- Google Cloud 项目 `openplayx` 已切换为正式版。网站登录只请求 `openid email profile`；App 添加 Google Drive 单独请求 `drive.readonly`。
- Web 和原生客户端在同一项目中，范围声明在项目级；不能把网站登录与 Drive 文件访问混为一谈。
- Drive 的普通浏览和播放由客户端直接访问 Google；令牌在本机 SQLite，未发现云盘令牌被空间同步发送。
- 空间同步会上传 Drive 派生数据：账号/根目录标识、文件 ID、名称、媒体关联和观看记录。因此不能声称 Google 数据完全不上服务器，不能先承诺免安全评估。
- 当前公开隐私政策缺少 Google 数据专项披露；帮助文档关于云盘令牌使用 OS secure storage 的描述与当前 SQLite 实现不一致。
- 材料不包含令牌、客户端密钥、用户文件名或个人 Drive 数据。

## 文件

1. [数据流与证据](data-flow.md)：代码证据、实际边界、尚未验证项。
2. [英文表单草案](submission-draft.md)：权限理由、较小权限不足的原因及 reviewer 说明。
3. [隐私政策增补草案](privacy-draft.md)：英文/中文，对外发布前需确认真实处理与保留规则。
4. [演示脚本](demo-script.md)：实机录屏顺序、英文旁白、隐私处理和验收标准。
5. [提交门槛](submission-checklist.md)：哪些可继续准备，哪些必须由负责人确认或实际登录验证。

## 当前阻塞顺序

先确认含空间同步和可选在线处理的数据处理路线及隐私承诺，再发布准确的政策并完成品牌验证；然后录制真实授权演示并提交范围审核。Google 若要求安全评估，等待其通知后再选择评估方，不先采购。

本包选择保留现有完整媒体库功能准备审核，不擅自删权限、不删同步数据、不禁用 AI、不改 OAuth 客户端。

## 官方依据

- [Drive scopes 与适用应用类别](https://developers.google.com/workspace/drive/api/guides/api-specific-auth)
- [品牌验证](https://developers.google.com/identity/protocols/oauth2/production-readiness/brand-verification)
- [受限权限与服务器安全评估](https://developers.google.com/identity/protocols/oauth2/production-readiness/restricted-scope-verification)
- [审核材料及视频要求](https://support.google.com/cloud/answer/13464321?hl=en)
- [提交入口和流程](https://support.google.com/cloud/answer/13461325?hl=en)

## 复核基线

App HEAD：`b841a8b6c161d65e69b02978248d1a6fc33b6f44`。工作区有其他既存产品修改，本次未修改这些文件。测试与源码审查不代表实际 Google 账号授权或 Google 审核已通过。
