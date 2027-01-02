# 单元测试与 Widget 测试

`test/` 是 Flutter/Dart 默认的测试目录，主要存放能够快速执行的单元测试、Widget 测试及小型测试素材，用于验证业务逻辑、界面状态和交互行为。

## 一般存放什么

| 内容 | 用途 |
| --- | --- |
| 单元测试 | 验证模型、业务规则、状态转换、服务逻辑等，不需要启动完整应用 |
| Widget 测试 | 在 Flutter 测试环境中构建页面或组件，模拟点击、拖动等操作，检查界面和状态是否符合预期 |
| Fake、Mock 和辅助工具 | 替代原生播放器、网络或文件访问等外部依赖，让测试可控且不依赖真实设备 |
| `fixtures/` | 小型、自有或允许分发的测试数据和媒体素材，也可供原生集成测试复用 |

新增测试文件使用 `_test.dart` 后缀。按被测代码的功能组织目录，文件名说明被测对象，例如 `features/player/player_page_test.dart`，避免继续使用含义宽泛的 `widget_test.dart`。

## 当前内容

```text
test/
├── README.md
├── features/
│   └── player/
│       └── player_page_test.dart
└── fixtures/
    └── test_video.mp4
```

- `player_page_test.dart`：使用模拟播放后端，验证播放器页面的按钮状态、取消选择、暂停、错误恢复、进度条交互和后端释放调用，不启动真实 VLC。
- `test_video.mp4`：原创的约 12 秒、160×90 H.264 测试视频，带一条静音 AAC 音轨，供原生集成测试使用；生成工具位于主项目的 `tool/generate_test_video.swift`（`swift tool/generate_test_video.swift test/fixtures/test_video.mp4`）。音轨不可省略：iOS 与 Android 上 VLC 经网络播放无音轨视频会停在 0.25 秒。更换素材后需同步到测试 VM 的 `/opt/openplayx-source-test/test/fixtures/` 并重新运行 `tool/source_services/bootstrap.py`。

## 元数据测试

`metadata/` 使用临时目录、内存数据库与模拟 Provider，验证 NFO 安全导入、字段合并与锁定、作品候选确认、季集关系、来源权限、缓存配额和宽窄屏操作。不会访问个人目录、个人凭据或真实 TMDB。

## 运行方式

在主项目根目录运行：

```bash
# 自动发现并执行 test/ 中的测试
flutter test

# 只运行播放器页面测试
flutter test test/features/player/player_page_test.dart
```

## 文字与图标可见性检查

`flutter_test_config.dart` 给所有 Widget 测试挂上 `support/contrast_guard.dart`。测试中每个稳定的画面（包括随后关闭的弹窗和菜单）都会按渲染像素检查文字和图标与背景的对比度，低于标准时测试失败，并给出内容、颜色、比值和代码位置。新测试自动纳入，无需额外代码。

| 内容 | 最低对比度 |
| --- | --- |
| 文字 | 4.5:1 |
| 大字（24 px 起，粗体 18.66 px 起）、图标 | 3:1 |
| 禁用的控件（自动识别） | 1.5:1 |

- 修法是改颜色，不是降低标准。获得焦点的行会换成相反的底色，行内的次要文字用这一行自己的颜色加透明度，不要写固定的灰色。
- 禁用状态从 `Semantics(enabled: false)` 识别，shadcn 的禁用样式也算。自绘的控件要写上它，否则按普通文字检查。
- 只有背景变化（获得焦点、选中）时也会重新检查。电视播放器的每个面板由 `features/player/player_entry_parity_test.dart` 逐行移动焦点，新面板不登记会失败；其他电视页面由下面的遥控焦点检查走到。
- 画面上有一直转动的进度圈时，其余内容连续三次不变就检查。
- App 默认主题为深色。用 `OPENPLAYX_TEST_THEME=light flutter test` 换主题运行，CI 会跑深色和浅色。可选值见 `AppPalette`。
- 单独测试组件时，给它真实的底色：页面组件放进 `Scaffold` 或 `Material`，播放器组件（始终为深色）放进 `PlayerTheme` 和黑色背景。
- 不检查：动画过程中的画面、被遮挡或只露出一部分的文字、模糊层下面的内容。确有理由时，在测试中调用 `ContrastGuard.instance.skip('原因')`。
- `_undecided` 列出等待外观决定的位置（文件、颜色、现在的比值和任务号），只能减少，不能为了让测试通过而增加。
- `OPENPLAYX_CONTRAST_REPORT=<目录>` 只记录全部测量结果，不判失败；低于标准的还会存下画面。
- 没有任何 Widget 测试打开的页面不在检查范围内。

## 电视遥控焦点检查

规则在 `TvTraversalPolicy`（方向键去哪）和 `TvFocusGuard`（页面打开时焦点在哪），由以下测试固定：

- `ui/tv_focus_rules_test.dart`：规则本身。上下去最近的一行，左右不离开本行，反方向回到原处；包含随机混合按键。
- `ui/tv_remote_pages_test.dart`：从每个主页签进入能打开的所有页面和菜单，在每个控件上按四个方向。有控件被越过、左右换行、焦点丢失、控件到不了、默认焦点落在页头或弹窗的 X 上，都会失败。已有入口下的新页面自动纳入。
- `ui/tv_remote_more_pages_test.dart`：上一项走不到的页面。这类新页面需要手动加入，并写明默认焦点。
- `features/player/player_tv_*_test.dart`：播放器控制栏（默认在播放键）和各面板。

页面的默认焦点不是第一个控件时，用 `TvDefaultFocus` 包住目标控件；不该首先获得焦点的按钮用 `TvPageChrome`。Apple TV 上用 `tool/tvos_focus_check.dart` 检查。

## 与其他测试的边界

- 性能基准、压力与性能回归测试集中在 [`test_performance/`](https://github.com/openplayx/test-performance/blob/main/app/README.md)，仅通过显式入口运行，默认单元测试与覆盖率不包含它们。

- 需要真实 libVLC、原生插件或平台构建环境的测试放在 [`test_integration/`](https://github.com/openplayx/test-integration/blob/main/app/native/README.md)。
- 主应用完整用户流程及跨平台系统验收在私有 test-integration 仓库维护；播放引擎及浏览器播放验证在 `package-media`，共享素材在同级 `materials`。
- Widget 测试通过只能说明被覆盖的页面逻辑正确，不能据此认定真实音视频已经正常输出。

真实 TMDB 联调为显式启用的测试，运行时读取被 Git 忽略的 `../design/.env` 中的 `TMDB_READ_ACCESS_TOKEN`，不通过编译参数携带令牌：

```sh
python3 ../test-integration/app/native/run.py host live/tmdb_live_test.dart -- \
  --dart-define=OPENPLAYX_TMDB_LIVE_DIR=/tmp/openplayx-tmdb-live
```

输出真实图片解码报告、隔离的测试数据库和宽窄屏截图；不修改用户的媒体库或读取私人视频。默认测试套件不会联网运行此项。

## AI 助手测试

`flutter test test/ai` 覆盖模型事件适配、有限工具循环、Schema 校验、UI 确认、取消与预算、操作去重和持久化、密钥轮换、多来源搜索、过期播放会话及共享会话界面。SDK 协议测试只访问本地 HTTP/SSE 替身，不调用真实云服务或使用个人 API Key。真实供应商能力通过应用设置中的三项独立连接测试按需验证。

## 公网网页与联网搜索

`test/services/web_tools_test.dart` 覆盖公网地址策略、网页转 Markdown、分段读取和工具调用；
`test/ai/stream_text_smoother_test.dart` 覆盖流式文本平滑。默认测试不访问真实互联网。
需要真实网页和预置 MCP 搜索服务时，显式运行：

```sh
WEB_LIVE=1 python3 ../test-integration/app/native/run.py host live/live_web_test.dart
```

这会请求第三方网站和搜索服务，请按当前网络及服务额度选择是否运行。
