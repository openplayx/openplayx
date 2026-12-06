# 三端详情页与播放器

基于 learn-app 的 Apple TV 调研和本目录 mockup，沿用公共逻辑与平台适配分层。

- 详情页的续播目标、进度、版本、来源和元数据由 `MediaDetailController` 与 `DetailSummary` 统一提供。手机居中排版；桌面与 TV 采用左侧标题和播放操作、右侧简短演职信息。分集采用横向剧照卡片。
- 仅多个版本时显示版本选择入口；单版本的已知画质作为元数据展示。详情页不提供标记已观看操作。
- 手机与桌面共用播放、快退、快进内容和 `GlassSurface` 控制表面，各自管理触摸或键鼠输入。TV 保留遥控器焦点、进度预览后确认、返回取消、菜单焦点隔离及关闭后的焦点恢复。
- 手机的更多设置与问问入口继续并排。TV 的标题与操作集中在底部，字幕菜单区分当前选项和焦点。

实际页面截图见 [渲染页](renders/index.html)。配图和片库均为合成测试内容，播放器通过假后端显示静态帧；仍需在真实设备上验证原生引擎、平台视频表面的玻璃效果和遥控器输入。

重新生成截图：

```sh
flutter test test/features/design_preview_test.dart \
  --dart-define=OPX_PREVIEW_DIR=/tmp/opx-previews \
  --dart-define=OPX_PREVIEW_ART_DIR=docs/design/tv-redesign/mockup/art \
  --dart-define="OPX_PREVIEW_FONT=/Library/Fonts/Arial Unicode.ttf"
```

截图测试会从首页进入详情、开始播放并打开菜单，同时检查页面异常。完整自动测试执行 `flutter test`，静态检查沿用 CI 的 `flutter analyze --no-fatal-infos`。
