# 播放时保持屏幕常亮（ALL-381）

`PlayerController` 根据统一的 `PlayerSnapshot.status` 管理
`ScreenAwakeSession`，与 libVLC / mpv 的选择无关。仅在有媒体、正在播放、
没有关闭或手机后台暂停时申请常亮；暂停、打开新流、结束、错误、停止和销毁时释放。
手机画中画沿用现有的播放生命周期；桌面窗口失去焦点或被遮挡时继续播放并保持常亮。

`ScreenAwakeCoordinator` 在同一 Flutter 引擎中计数播放会话，并串行执行平台调用，
防止迟到的申请覆盖暂停或退出后的释放。常亮调用失败只记录日志，不中断播放。

| 平台 | 实现 |
| --- | --- |
| iOS / tvOS | `UIApplication.isIdleTimerDisabled` |
| Android / Android TV | Activity 的 `FLAG_KEEP_SCREEN_ON`；后台由系统允许正常熄屏 |
| macOS | `kIOPMAssertionTypePreventUserIdleDisplaySleep`，每个窗口独立持有 assertion |
| Windows | 每个窗口独立的 `PowerCreateRequest`，同时请求 DisplayRequired 和 SystemRequired |
| Linux | GTK 会话管理器的 `INHIBIT_IDLE` 和 `INHIBIT_SUSPEND`；依赖桌面环境支持 |
| Web | Screen Wake Lock API；需要安全上下文和浏览器支持，隐藏标签页释放，返回后按播放状态重新申请 |

原生通道为 `openplayx/screen_awake.setEnabled(bool)`。桌面主窗口和独立播放窗口
都注册处理器；窗口关闭或原生对象销毁时另有释放保护。不引入 Flutter 插件依赖，
避免 tvOS 插件注册兼容性问题。Web 请求仍服从浏览器权限、电量和可见性策略。

## 自动化验证

```sh
flutter test --no-pub test/capabilities/screen_awake_test.dart \
  test/features/player/player_screen_awake_test.dart \
  test/features/player/player_stream_recovery_test.dart \
  test/features/player/player_page_test.dart
node tool/screen_awake_web_test.mjs
```

覆盖平台通道参数、多个会话共享、重复进度更新、快速申请/释放、平台失败恢复、
各播放状态、手机后台、关闭和销毁。
Web 检查编译并运行真实 Dart 桥接代码，在模拟浏览器对象上覆盖申请去重、暂停释放、
标签页隐藏/返回、拒绝后的恢复以及延迟申请完成后的释放。

## 独立真机验收入口

私有 `test-integration/app/native/screen_awake_probe.dart` 使用真实 `PlayerController` 和两种播放引擎，
循环播放仓库里的短视频，每个引擎连续运行 600 秒，逐秒检查实际原生常亮标志，
然后暂停观察系统自动熄屏。报告写入 App Documents 的
`screen_awake_acceptance.jsonl`。不要连接 Flutter test、XCTest、LLDB 或调试器运行，
避免测试工具自身持有常亮断言。

Android 使用独立包名，避免主 App 已保存的后台任务和配置干扰：

```sh
ORG_GRADLE_PROJECT_openplayxApplicationId=com.openplayx.awakeacceptance \
  python3 ../test-integration/app/native/run.py build screen_awake_probe.dart -- \
  apk --debug --target-platform android-arm64
python3 tool/screen_awake_device_check.py --android <serial> \
  --apk build/app/outputs/flutter-apk/app-debug.apk --output /tmp/awake-android
```

监控脚本临时关闭充电常亮、将自动熄屏时间设为 15 秒，并在退出或中断时恢复原值。
它从 ADB 独立读取屏幕电源状态；Pixel 的 AOD `Dozing` 作为恢复系统待机策略记录。
测试前需解锁设备；暂停后如有安全锁，需本人再次解锁以继续下一个引擎。

iOS 在专用测试设备上安装 profile 构建，使用 `devicectl` 启动和读取真实背光状态：

```sh
python3 ../test-integration/app/native/run.py build screen_awake_probe.dart -- ios --profile \
  --dart-define=SCREEN_AWAKE_PAUSE_SECONDS=90
python3 tool/screen_awake_ios_check.py --device <udid> \
  --app build/ios/iphoneos/Runner.app --output /tmp/awake-ios
```

iPhone 自动锁定设为 30 秒；脚本不改变该设置。这个入口替换安装主 App 的可执行文件，
保留数据容器，验收结束后应重新构建并安装正常 `lib/main.dart` 入口。
两种监控脚本只在播放时间、持续亮屏采样和暂停后系统熄屏的证据齐全时报告通过。
最后一个引擎已暂停并实际熄屏后，可直接运行证据核验器，不必再次解锁手机来等待
验收 App 返回前台：

```sh
python3 tool/screen_awake_review.py --platform android \
  --directory /tmp/awake-android --output /tmp/awake-android/result.json
python3 tool/screen_awake_review.py --platform ios \
  --directory /tmp/awake-ios --output /tmp/awake-ios/result.json
python3 -m unittest discover -s tool -p screen_awake_review_test.py
```

核验器同时检查实际经过时间、原生常亮标志、独立屏幕采样和两个引擎暂停后的熄屏证据；
缺失任一项、播放中熄屏或充电常亮造成干扰都会拒绝通过。

旧版 iOS 与新版 CoreDevice 的背光查询可能与实际锁屏状态不一致。
`screen_awake_ios_power_sample.py` 可通过只读诊断采集 `IOMFBBrightnessLevel`
和系统锁屏状态；使用该备用证据前，核验器要求播放期间取得正亮度且未锁屏的校准样本，
暂停后则必须同时满足背光亮度为 0 和系统已锁屏。迟于原观察窗口的补充确认会单独标记，
不当作精确的熄屏延迟。

```sh
python3 tool/screen_awake_ios_power_sample.py --device <udid> \
  --directory /tmp/awake-ios --cli-json '["uvx","pymobiledevice3"]'
```

## 验收进度（2026-12-04，AEDT）

| 检查 | 当前结果 |
| --- | --- |
| Dart / Widget | 28 项播放器相关测试通过；最终会话去重调整涉及的 7 项已复跑通过 |
| Web 桥接 | 8 项真实 Dart 编译后的模拟浏览器检查通过 |
| Android App | 独立验收包与正常 App 完整构建通过 |
| iOS App | Profile 真机签名构建通过 |
| macOS App | 正常 App 完整 Debug 构建通过 |
| Pixel 9 / libVLC | 连续播放 600 秒，逐秒原生常亮标志正常；暂停后约 22 秒进入系统 AOD 待机 |
| Pixel 9 / mpv | 连续播放 600 秒；暂停后约 22 秒首次观察到 AOD 待机；两引擎证据核验已通过，原系统设置已恢复 |
| iPhone XR / libVLC | 连续播放 600 秒通过；暂停时原生标志释放，系统自动锁屏，显示驱动亮度为 0；备用亮度读数待下一轮亮屏校准 |
| iPhone XR / mpv | 等待安全锁屏解锁后开始最后一轮 |
| Linux 原生代码 | Ubuntu 24.04、GCC C++17、真实 Flutter / GTK 3 头文件语法及类型检查通过；未做桌面运行验收 |
| Windows 原生代码 | MinGW-w64 C++17、当前 Flutter / Win32 头文件语法及类型检查通过；未做 Windows 运行验收 |
| tvOS | UIKit 常亮通道已通过 Swift 类型检查；未做 Apple TV 真机验收 |

Android 的外部采样确认充电常亮关闭，并将自动熄屏设为 15 秒；测试结束时恢复
原来的 300 秒自动熄屏和充电常亮设置。安全锁屏必须由设备本人解锁，脚本不绕过认证。

## 真机验收清单

- iOS 和 Android 分别使用 libVLC、mpv 连续播放至少 10 分钟，确认没有自动熄屏。
- 暂停后等待超过系统自动锁屏时间，确认恢复熄屏；恢复播放后再次保持常亮。
- 播放中退出页面、停止、结束或模拟播放错误，确认恢复系统休眠策略。
- macOS、Windows、Linux：分别验证主窗口和独立播放窗口；同时打开两个播放窗口，
  暂停或关闭一个不能释放另一个的常亮请求，关闭最后一个后应恢复休眠。
- tvOS / Android TV：播放期间不进入屏保，暂停后屏保正常出现。
- Web：HTTPS 播放、暂停、切换标签页后返回，以及不支持 API / 拒绝请求时正常播放。

ALL-381 的真机验收完成前，不应仅凭代码和单元测试将其标记为 Done。

## 平台参考

- [Android 屏幕常亮](https://developer.android.com/develop/background-work/background-tasks/awake/screen-on)
- [Apple idle timer](https://developer.apple.com/documentation/uikit/uiapplication/isidletimerdisabled)
- [Apple IOPM assertions](https://developer.apple.com/documentation/iokit/iopmlib_h/iopmassertiontypes)
- [Windows power requests](https://learn.microsoft.com/en-us/windows/win32/api/winbase/nf-winbase-powersetrequest)
- [GTK inhibit](https://docs.gtk.org/gtk3/method.Application.inhibit.html)
- [Screen Wake Lock 标准](https://www.w3.org/TR/screen-wake-lock/)
