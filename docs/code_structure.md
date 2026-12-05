# App 代码目录

本轮整理统一 UI 代码的位置，并区分播放能力与系统适配。运行行为和现有
desktop/mobile/TV 实现保持不变；后续再讨论界面状态、布局和输入的进一步拆分。

## 目录职责

```text
lib/
├── main.dart                 启动入口
├── app/                      根组件、应用组装、调试启动与截图流程
│   └── navigation/           导航目标与路由协调
├── presentation/             页面和界面交互
│   ├── shared/
│   │   ├── foundations/      theme、tokens、icons
│   │   ├── components/       通用组件
│   │   ├── adaptive/         页面容器与设备交互模式
│   │   ├── input/            公共输入机制
│   │   └── tv/               电视焦点控件与样式
│   ├── shell/                App 导航外壳
│   ├── player/               播放页面、面板、控件及界面状态
│   ├── library/              首页、媒体详情与元数据页面
│   ├── sources/              来源配置与文件浏览
│   ├── assistant/            AI 对话、输入、消息和插件配置界面
│   ├── settings/             设置、账号、同步等页面
│   └── design_system/        组件展示页
├── platform/                 系统能力适配
│   ├── window/               原生窗口全屏
│   ├── picture_in_picture/   系统画中画
│   └── device/               播放方向状态与系统方向控制
├── capabilities/             App 与 AI 可复用的业务能力
│   └── playback/
│       ├── controllers/      播放流程、字幕、音轨和播放历史
│       ├── models/           播放会话与能力状态
│       └── adapters/         引擎创建、播放控制器的 AI 适配
├── assistant/                AI 会话、工具、插件和语音业务
├── core/                     公共模型与能力契约
├── data/                     存储、网络与数据实现
└── l10n/                     多语言
```

## 放置原则

- 界面状态、输入草稿、页面刷新和表单交互放在对应页面模块的
  `controllers/`、`state/`；组件放在 `widgets/`。
- 跨页面通用组件放在 `presentation/shared/`，只依赖公共 UI、core 和文案，
  不依赖具体页面或业务服务。
- 播放、扫描、字幕等业务流程归入 `capabilities/`；操作系统调用归入
  `platform/`。业务层不得反向依赖 `presentation/`。
- 目前控制器与服务之间保留已有依赖，暂未抽取新的接口或独立 package。
- 有实际差异时才增加 `layouts/desktop/`、`layouts/mobile/`、`layouts/tv/`；
  窗口尺寸、输入方式与系统能力应分别判断。现有播放器和电视的 `part`
  文件暂时保留，下一轮再拆成独立 Widget。

## 迁移对应

| 原位置 | 新位置 |
| --- | --- |
| `lib/ui/` | `lib/presentation/shared/` |
| `lib/ui/theme/`、`tokens/`、`icons/` | `lib/presentation/shared/foundations/` 下对应目录 |
| `lib/features/*/view/` | `lib/presentation/*/` |
| 页面 controller、model | 对应页面模块的 `controllers/`、`state/` |
| 播放业务 controller、model、adapters | `lib/capabilities/playback/` 下对应目录 |
| 全屏、画中画、方向控制 | `lib/platform/` 下对应目录 |
| `lib/app/app_shell.dart` | `lib/presentation/shell/app_shell.dart` |
| `lib/app/app_navigation.dart`、`app_destination.dart` | `lib/app/navigation/` |

## 后续边界

`AppShell` 仍包含服务初始化与应用协调；播放器仍引用截图流程。
架构测试明确列出这五处现有的 presentation → app 依赖，阻止新增例外，
后续通过应用组装和依赖注入消除。这里只整理目录，不在同一轮重写这些行为。

测试的 `test/features/` 和 `test/ui/` 路径暂时保留，以兼容现有 CI、脚本和
验证说明；测试中的源码引用已更新。主题生成器及其校验也使用新的输出路径。

`test/architecture_test.dart` 继续检查目录层级、业务依赖和共享 UI 的边界。

## 私有集成与性能测试

原 `test_integration/` 与 `test_performance/` 已分别移入相邻私有仓库
`test-integration/app/native/` 和 `test-performance/app/`。App 的 Makefile
保留显式委托入口。运行期间临时准备测试源码，成功、失败或中断后清理；
不会把这些套件纳入默认单元测试。共用的素材和辅助代码保留在 `test/`。
