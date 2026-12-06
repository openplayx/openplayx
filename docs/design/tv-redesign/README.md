# 三端详情页与播放器

基于 learn-app 的 Apple TV 调研和本目录 mockup，沿用公共逻辑与平台适配分层。

- 详情页的续播目标、进度、版本、来源和元数据由 `MediaDetailController` 与 `DetailSummary` 统一提供。手机居中排版；桌面与 TV 采用左侧标题和播放操作、右侧简短演职信息。分集采用横向剧照卡片。
- 仅多个版本时显示版本选择入口；单版本的已知画质作为元数据展示。详情页不提供标记已观看操作。
- 手机与桌面共用播放、快退、快进内容和 `GlassSurface` 控制表面，各自管理触摸或键鼠输入。TV 保留遥控器焦点、进度预览后确认、返回取消、菜单焦点隔离及关闭后的焦点恢复。
- 首页、详情和电视导航通过 `MediaCanvas` 保持深色媒体画布，避免浅色主题造成海报上的导航图标不可读。设置、来源和表单仍遵循用户主题。
- 手机底栏提供独立搜索按钮；桌面和电视侧栏提供同一个分页片库搜索入口。
- 手机的更多设置与问问入口继续并排。横屏菜单使用有安全区边距的圆角浮层。TV 的标题与操作集中在底部，字幕菜单区分当前选项和焦点。
- 时间分列在进度条两端，默认显示剩余时间。读取速度保留在统计和远程流量提示中；标题上方显示媒体类型、来源和分辨率，避免长文件名占满控制区。
- TV 收起时显示顶部当前位置入口，展开时显示全高侧栏并模糊背后内容。上下键留在导航列表内，右键进入页面；首页左键可以回到导航。

- 桌面宽窗口与 TV 设置采用分类和编辑器双栏，账号、同步和播放等编辑器沿用现有状态与操作。窄窗口继续使用逐页导航。

实际页面截图见 [渲染页](renders/index.html)。配图和片库均为合成测试内容，播放器通过假后端显示静态帧；仍需在真实设备上验证原生引擎、平台视频表面的玻璃效果和遥控器输入。

重新生成截图：

```sh
flutter test test/features/design_preview_test.dart \
  --dart-define=OPX_PREVIEW_DIR=/tmp/opx-previews \
  --dart-define=OPX_PREVIEW_ART_DIR=docs/design/tv-redesign/mockup/art \
  --dart-define="OPX_PREVIEW_FONT=/Library/Fonts/Arial Unicode.ttf"
```

截图测试会从首页进入详情、开始播放并打开菜单，同时检查页面异常。完整自动测试执行 `flutter test`，静态检查沿用 CI 的 `flutter analyze --no-fatal-infos`。
