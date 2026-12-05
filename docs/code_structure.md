# App 代码目录

默认共用页面状态、业务流程与组件；已有明确差异的布局和输入方式放在对应功能的
`adaptations/mobile/`、`adaptations/desktop/`、`adaptations/tv/`。
仅创建实际使用的适配目录，不为每个页面复制三份实现。

## 目录职责

```text
lib/
├── main.dart                 启动入口
├── app/                      根组件、应用组装、调试启动与截图流程
│   └── bootstrap/            原生设备检测与 UI 交互模式的组装
├── presentation/             页面和界面交互
│   ├── shared/
│   │   ├── foundations/      theme、tokens、icons
│   │   ├── components/       通用组件
│   │   ├── adaptive/         页面容器与设备交互模式
│   │   └── adaptations/
│   │       └── tv/           跨功能复用的遥控输入、焦点控件与电视画布
│   ├── shell/                App 导航外壳
│   │   ├── navigation/       公共导航目标与导航组件选择
│   │   ├── state/            按宽度、文字缩放选择导航的公共策略
│   │   └── adaptations/      mobile 底栏、desktop 侧栏、tv 顶栏
│   ├── player/               播放页面、面板、控件及界面状态
│   │   ├── input/            各端可共用的键盘动作映射
│   │   ├── state/            公共状态、偏好和画面设置
│   │   ├── widgets/          共用播放控件与面板
│   │   └── adaptations/      mobile 手势、desktop 布局、tv 焦点与遥控
│   ├── library/              首页、媒体详情与元数据页面
│   │   └── adaptations/tv/   已有明确差异的电视首页和详情布局
│   ├── sources/              来源配置与文件浏览
│   ├── assistant/            AI 对话、输入、消息和插件配置界面
│   ├── settings/             设置、账号、同步等页面
│   └── design_system/        组件展示页
├── platform/                 系统能力适配
│   ├── window/               原生窗口全屏
│   ├── picture_in_picture/   系统画中画
│   ├── orientation/          播放方向状态、方向事件与系统方向控制
│   ├── experience/           原生电视设备识别
│   └── system_ui/            Android 系统栏初始化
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
- 有实际差异时才增加 `adaptations/desktop/`、`adaptations/mobile/`、
  `adaptations/tv/`。适配代码可以使用公共逻辑，不依赖另一端的适配实现。
- `AppExperience` 统一判断手机、桌面、电视交互模式，原生识别由 App 启动时注入。
  公共 UI 不直接发起原生通道调用。播放器缓存自己的交互模式，销毁时不访问上下文。
- 窗口尺寸与交互模式分别判断：桌面窄窗口可以使用底栏，手机宽窗口可以使用侧栏；
  电视明确使用电视导航和焦点。文字放大后的有效宽度也会影响导航布局。
- 全屏、画中画和屏幕方向的系统差异由对应 `platform/` 能力处理。公共系统栏
  配色留在主题层，Android edge-to-edge 初始化归系统适配层。
- 导航的三种实现已是独立 Widget。播放器和媒体库的现有适配仍通过 `part`
  使用同一页面状态，避免在目录调整时复制业务逻辑；它们尚未全部变成独立 Widget。
- 播放时间标签和 A-B 循环文案由公共播放器逻辑生成，适配只负责摆放控件。
  分段标签控件位于 `player/widgets/player_segmented_tabs.dart`，不依赖任何端。
- 演员头像使用 `library/widgets/person_portrait.dart` 统一图片身份、加载、缓存和
  解码尺寸；普通详情与电视详情仅提供各自的占位样式和外层布局。
- 三端播放器共享 `player_panels.dart` 中的播放设置菜单及引擎能力判断。手机
  保留紧凑快捷操作；桌面在设置侧栏提供公共菜单入口；电视在控制栏提供设置入口。
  睡眠、单曲循环、A-B 循环、画面模式/比例/缩放、音频/字幕延迟、字幕大小和
  媒体信息不再因电视布局遗漏入口。延迟、字幕大小和媒体信息仍由引擎能力控制。
- 电视使用 `player/adaptations/tv/player_panel_controls.dart` 渲染公共菜单行与
  选项；增减按钮也支持遥控确认键。信息行可获得焦点以滚动阅读；关闭面板后
  恢复到原控制栏按钮。触摸锁定、鼠标悬停等仍保留各端适配。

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
| App 导航目标与组件 | `lib/presentation/shell/navigation/` 与 `adaptations/` |
| 播放器 desktop/mobile/tv 文件 | `lib/presentation/player/adaptations/` 下对应目录 |
| 媒体库电视首页与详情 | `lib/presentation/library/adaptations/tv/` |
| 公共电视控件与遥控输入 | `lib/presentation/shared/adaptations/tv/` |

## 后续边界

`AppShell` 仍包含服务初始化与应用协调；播放器仍引用截图流程。
导航已归入 Presentation，原先五处 presentation → app 依赖已减少到三处；
架构测试明确列出剩余依赖并阻止新增例外，后续通过应用组装和依赖注入消除。

测试的 `test/features/` 和 `test/ui/` 路径暂时保留，以兼容现有 CI、脚本和
验证说明；测试中的源码引用已更新。主题生成器及其校验也使用新的输出路径。

`test/architecture_test.dart` 检查目录层级、业务依赖、跨端适配边界，以及公共 UI
不得调用原生通道的约束。`test/ui/adaptive_experience_test.dart` 覆盖交互模式与
窗口宽度相互独立、电视优先于移动系统身份，以及文字缩放下的导航选择。
`test/features/player/player_feature_parity_test.dart` 通过遥控确认键验证实际的
重播、A-B 回跳、延迟写入、字幕缩放、画面选择、睡眠状态和能力限制，并检查
桌面公共菜单能打开对应的嵌套面板。这些是 Widget/控制器验证，不替代真机验收。

## 私有集成与性能测试

原 `test_integration/` 与 `test_performance/` 已分别移入相邻私有仓库
`test-integration/app/native/` 和 `test-performance/app/`。App 的 Makefile
保留显式委托入口。运行期间临时准备测试源码，成功、失败或中断后清理；
不会把这些套件纳入默认单元测试。共用的素材和辅助代码保留在 `test/`。
