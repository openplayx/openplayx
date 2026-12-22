# OpenPlayX Agent Instructions

## Git 与 Worktree

- 默认在仓库的主工作目录中工作，不使用 Git Worktree，也不主动创建或切换到 Worktree。
- 只有用户明确要求，或当前会话已明确授权时，才使用 Worktree。
- 保留现有 Worktree 及其内容，不自动删除、清理、迁移或提交其中的改动。
- 操作前确认当前仓库、分支和 Git 状态；保留与当前任务无关的修改。
- 多仓库任务分别验证和提交，推送时注明实际更新的仓库与分支。
- 每次为 `openplayx/openplayx` 创建 Git 提交前，先打开 `README.md` 中 CI 徽章链接的 GitHub Actions 工作流（`.github/workflows/ci.yml`），确认远端 `main` 最新一次运行的结果。若仍在运行，等到结果明确；若失败，默认授权直接排查和修复，无需另行确认。修复后在本地运行失败项对应的检查，验证通过后再提交并推送。

## 连接名称展示

- 所有面向用户的 `SourceConfig` 连接名称（列表、侧边栏、页面标题、选择器、弹窗、播放器、媒体详情及辅助功能标签）必须使用 `SourceConfig.displayName`。
- 统一规则：非空自定义名称去除首尾空白后展示；否则展示「类型 · 地址」。禁止在调用处自行拼接或另设展示规则。
- `configuredName` 是原始配置字段，仅限模型持久化、同步和编辑表单回填，不得直接用于展示。构造参数及 JSON 的 `name` 保持为原始配置名称，不得写入展示名称代替原始值。
- 文件名、文件夹名、文件源名称、尚未创建连接的发现服务名称不属于连接名称，不套用此规则。
- 修改相关代码后运行连接名称测试及 `test/architecture_test.dart`，不得通过放宽检查来绕过规则。

## 平台接入与设备身份

- 新增平台必须同步更新 `lib/core/app_platform.dart`、`DeviceIdentity.sourceFor`、`DeviceIdentity.persistenceFor` 和 `test/data/remote_access/device_identity_platform_test.dart` 的独立测试样例。不得用默认分支静默跳过未知平台。
- 系统 ID 暂不可用时可以回退到本地安装 ID；尚未配置的平台应明确报错。Web 等没有系统 ID 的目标也必须声明明确策略。
- `test/architecture_test.dart` 从 Flutter 元数据及原生工程发现平台并核对身份策略。新的自定义工程格式必须同时扩展 `test/support/platform_catalog.dart` 的发现规则及其测试，不能排除该平台来通过检查。
- 修改平台身份逻辑后，运行 `test/data/remote_access/device_identity_platform_test.dart`、`test/data/remote_access/device_identity_test.dart` 和 `test/architecture_test.dart`。每个平台都要覆盖有效 ID、不可用时稳定兜底及无效占位 ID。

## 钥匙串使用约定

- 默认禁止新增钥匙串（Keychain）用途；唯一允许的用途是设备 ID 方案中设备标识的保存与读取。此例外不包括登录会话、密码、Token、API Key、空间密钥或配对私钥。
- 设备 ID 方案可以使用钥匙串，但不强制使用；本约定不要求立即修改当前设备 ID 实现。
- 其他功能不得直接调用钥匙串，也不得通过 `flutter_secure_storage`、安全存储封装或第三方插件隐式引入钥匙串依赖。
- 现有非设备 ID 的钥匙串用途暂作为遗留问题保留，不扩大用途，不因本规则自动删除、迁移或停用。等用户逐项讨论确认清理方案后，再分别处理。

- 空间扫码配对的临时证明和私钥使用本地 SQLite，完成、取消及过期后清理；不得重新引入配对钥匙串依赖。当前业务钥匙串访问仅限设备 ID。
