# 播放器交互改造验收记录

更新日期：2026-12-22。对应任务 OPX-01 至 OPX-22，起点 `f13e164`，代码截至 `79b19d3`；OPX-22 的改动为 `e50c7e7`。

- “自动化通过”只表示单元测试和 Widget 测试通过，使用受控假后端和虚拟时钟，不代表真机、真实引擎或网络下的表现。
- 本轮没有做任何真机、模拟器、录屏或截图验收。标 NOT RUN 的项目不得当作通过。

## 任务与证据

路径省略前缀：实现文件在 `lib/presentation/player/`（注明的除外），测试文件在 `test/features/player/`（注明的除外）。`playback/` 指 `lib/capabilities/playback/`。

| 任务 | 状态 | 主要实现 | 主要测试 | 提交 |
| --- | --- | --- | --- | --- |
| OPX-01 基线与事件日志 | 自动化通过；无基线数值与截图 | `playback/models/playback_intent.dart` | `test/support/player_harness.dart`、`player_interaction_baseline_test.dart` | `f359016` |
| OPX-02 定位预览与取消 | 自动化通过，待实机 | `state/seek_session.dart` | `seek_session_test.dart`、`player_seek_session_test.dart` | `7f8c7b7` |
| OPX-03 快速定位与失败恢复 | 自动化通过，待实机 | `playback/controllers/seek_dispatcher.dart`、`playback/models/seek_status.dart` | `player_seek_dispatch_test.dart`、`player_seek_status_test.dart` | `8e91e1d` |
| OPX-04 统一操作反馈 | 自动化通过，待实机 | `state/player_osd.dart` | `player_osd_test.dart` | `7f9040c` |
| OPX-05 桌面边缘唤出控件 | 自动化通过，待实机；默认仍为经典模式 | `state/desktop_chrome.dart`、`adaptations/desktop/player_desktop.dart` | `desktop_chrome_test.dart`、`player_desktop_chrome_test.dart` | `db17fd0` |
| OPX-06 桌面点击仲裁 | 自动化通过，待实机 | `adaptations/desktop/player_desktop.dart` | `player_pointer_test.dart` | `d7d1751` |
| OPX-07 电视直接短跳与播放暂停 | 自动化通过，待实机 | `state/tv_input_mode.dart`、`adaptations/tv/player_tv.dart` | `player_tv_input_test.dart` | `8207800` |
| OPX-08 电视长按与媒体键 | 自动化通过，待实机 | `input/remote_hold.dart` | `remote_hold_test.dart`、`player_tv_hold_test.dart` | `b96f852` |
| OPX-09 手机双击后连续单击 | 自动化通过，待实机 | `input/tap_burst.dart` | `tap_burst_test.dart`、`player_tap_burst_test.dart` | `ce5c116` |
| OPX-10 临时倍速 | 自动化通过，待实机 | `playback/controllers/playback_tools_controller.dart` | `player_boost_test.dart` | `f172970` |
| OPX-11 缩略图预览 | 自动化通过，待实机；仅 Jellyfin Trickplay | `playback/controllers/media_preview_controller.dart`、`widgets/media_preview_image.dart`、`lib/data/sources/media_server_sources.dart` | `player_media_preview_test.dart`、`test/capabilities/playback/media_preview_controller_test.dart`、`test/data/sources/jellyfin_trickplay_test.dart`、`test/app/player_window_preview_test.dart` | `7ea9de3` |
| OPX-12 精细定位与原点撤销 | 自动化通过，待实机 | `state/seek_session.dart`、`widgets/player_widgets.dart` | `player_precise_seek_test.dart` | `320d2ad` |
| OPX-13 滚轮与触控板 | 自动化通过，待实机 | `input/scroll_steps.dart`、`input/scroll_region.dart` | `scroll_steps_test.dart`、`player_scroll_test.dart` | `f1da4f8` |
| OPX-14 电视面板焦点 | 自动化通过，待实机；电视长列表无搜索或翻页 | `adaptations/tv/player_tv.dart` | `player_tv_panel_test.dart` | `9bbc4fc` |
| OPX-15 键盘焦点、帮助与 Esc | 自动化通过，待实机 | `input/player_keymap.dart`、`player_actions.dart` | `player_focus_test.dart`、`player_shortcut_help_test.dart`、`player_keyboard_test.dart` | `53e5275` |
| OPX-16 播放交互偏好 | 自动化通过，待实机 | `state/player_prefs.dart`、`lib/presentation/settings/player_prefs_section.dart` | `player_prefs_test.dart`、`player_prefs_interaction_test.dart`、`player_window_prefs_test.dart`、`test/features/settings/player_prefs_settings_test.dart` | `a6da842` |
| OPX-17 章节、选集与片段提示 | 自动化通过，待实机；章节来源有限 | `player_navigation.dart`、`playback/models/{chapter_list,episode_queue}.dart`、`playback/adapters/file_chapters.dart` | `player_chapters_test.dart`、`player_episodes_test.dart`、`test/capabilities/playback/{chapter_list,episode_queue,file_chapters}_test.dart`、`test/capabilities/skip_segment_choice_test.dart`、`test/data/sources/server_chapters_test.dart` | `0f499e0` |
| OPX-18 音量、布局与无障碍 | 自动化通过，待实机 | `widgets/player_chrome.dart`、`widgets/player_widgets.dart` | `player_volume_test.dart`、`player_layout_test.dart`、`player_accessibility_test.dart` | `77cce71` |
| OPX-19 恢复播放回退 | 自动化通过，待实机；默认关闭 | `playback/controllers/playback_history.dart` | `player_resume_rewind_test.dart` | `dd6af29` |
| OPX-20 Siri Remote 圆盘 | **Blocked**：没有真实遥控器日志；只有默认关闭的采集日志，保留原有导航 | `lib/platform/input/tvos_remote_input.dart`、`lib/platform/input/tvos_remote_log.dart` | `test/platform/tvos_remote_input_test.dart` | `b2f3f38` |
| OPX-21 列表搜索、数字键与改键 | 自动化通过，待实机；逐帧未做；数字键默认关闭 | `widgets/player_search_list.dart`、`input/player_keymap.dart`、`lib/presentation/settings/player_keys_page.dart` | `player_list_search_test.dart`、`player_percent_keys_test.dart`、`player_keymap_test.dart`、`test/features/settings/player_keys_settings_test.dart` | `2b66be9`、`79b19d3` |
| OPX-22 回归与发布门槛 | 自动化部分完成；真机和性能部分 NOT RUN，不能据此发布验收 | 复查修复见下节 | `player_thresholds_test.dart` 及下节所列 | `e50c7e7` |

## 复查修复

| 问题 | 修复 | 测试 |
| --- | --- | --- |
| 暂停时跳转尚未完成就退出，若引擎停止前才报告目标，观看进度被存为 0 | 退出时固定要保存的位置 | `player_resume_rewind_test.dart`：leaving with a late seek |
| 下一集仍在请求时改播其他内容，上/下集和选集一直不可用，直到旧请求结束 | 打开新媒体或停止时放弃旧请求 | `player_episodes_test.dart`：a request left behind |
| 切换媒体时，旧文件在新文件打开前又报告一次状态，新媒体显示旧文件的章节 | 新文件打开后才读取章节 | `test/capabilities/playback/file_chapters_test.dart` |

## 真机清单

全部 NOT RUN。每项记录系统版本、播放引擎、来源类型、操作次数与结果；不记录设备标识、主机地址、媒体名称或凭据。

### H1 桌面

- [ ] NOT RUN：Windows 鼠标、macOS 鼠标与触控板、Linux 鼠标的单击、双击、右键和拖动
- [ ] NOT RUN：滚轮、惯性滑动、高 DPI 下的跳转与音量幅度
- [ ] NOT RUN：边缘唤出、光标离开窗口、窗口与全屏切换、标题栏和系统菜单
- [ ] NOT RUN：只用键盘操作，焦点可见，Esc 逐层退出；独立播放窗口

### H2 移动

- [ ] NOT RUN：iOS、Android 横竖屏连续点击、长按倍速、边缘持握与多指
- [ ] NOT RUN：拖回原点的吸附与触感、精细定位的单手可达性
- [ ] NOT RUN：锁定、来电或切后台时取消；iPad 外接键盘
- [ ] NOT RUN：VoiceOver、TalkBack

### H3 电视

- [ ] NOT RUN：Android TV 实体方向键遥控器的隐藏态短跳、确认键短按与长按、返回键
- [ ] NOT RUN：长按 5 秒的步进与释放、媒体专用键、手机遥控重复按键
- [ ] NOT RUN：Apple TV 遥控器触摸开与关、面板焦点、2–3 米可读性
- [ ] Blocked：圆盘定位，先取得两代遥控器的原始日志（见 [tvOS 文档](../tvos.md)）

### H4 媒体

- [ ] NOT RUN：本地 MP4/MKV、SMB、WebDAV、HTTP 的目标位置误差、暂停定位、切源与重试
- [ ] NOT RUN：Jellyfin 有与没有 Trickplay；图集边界与回退
- [ ] NOT RUN：高码率 4K 与弱网下的定位首帧、缓冲，以及预览开关前后对比

### H5 边界

- [ ] NOT RUN：无时长、不可定位的直播，片头片尾，缺少章节，最后一集
- [ ] NOT RUN：20 条以上字幕或音轨，画中画、后台与失焦

## 数值门槛

以下时间都是虚拟时钟，只说明应用自身没有等待引擎，不是设备延迟。

| 门槛 | 自动化证据 | 未测部分 |
| --- | --- | --- |
| 输入到首个反馈 p95 ≤ 100 ms | `player_thresholds_test.dart`：桌面、电视各 42 次、手机 40 次短跳，拖动 30 次，每次都在下一帧（虚拟 16 ms）更新；引擎接受命令 400 ms、确认 900 ms 时相同 | 真机 p50/p95：NOT RUN |
| 连续短跳目标正确率 100% | 同上，三端在即时与慢引擎下每次目标都正确，最后一次提交等于目标，同时最多一个命令 | 真实媒体的关键帧误差：NOT RUN |
| 取消不提交，退出无计时器 | `player_seek_session_test.dart`：100 次更新提交 0 次、松手提交 1 次，取消提交 0 次，切换媒体不沿用旧目标；`player_thresholds_test.dart`：三端在操作中途停止或离开，不留计时器 | 真机后台与系统手势：NOT RUN |
| 反馈不重复，焦点可见 | `player_osd_test.dart`、`player_focus_test.dart`、`player_tv_panel_test.dart` | 真机可读性：NOT RUN |
| 电视长按最多每秒 5 步 | `player_tv_hold_test.dart`：任意 200 ms 内不超过一步，时间轴预览同样限制 | 真实遥控器的重复频率：NOT RUN |
| 预览防抖 100 ms、单请求、32 MiB | `media_preview_controller_test.dart`：100 次快速移动只发一次请求，同时最多一个，缓存有上限；`player_media_preview_test.dart` | 服务器实际请求量、与基线比较：NOT RUN |
| 缓冲与定位首帧 p50/p95 | 无。假后端只能证明首帧信号会被记录 | 全部 NOT RUN；`f13e164` 没有留下可比数据 |
| 各类设备操作成功率 | 无 | 全部 NOT RUN |

## 已知限制

- 章节：Jellyfin、Emby 由服务器提供，文件内章节只在 libmpv 引擎下读取；Plex、libVLC 和 Smart TV 引擎没有章节。
- 缩略图：只有 Jellyfin 已生成的 Trickplay；其他来源只显示时间。
- 逐帧：`PlayerBackend` 没有该接口，不提供。
- 选集只覆盖媒体库中同一季的剧集，没有通用播放队列。
- 长列表搜索只在桌面端。
- 恢复回退只在从观看历史打开时生效，长时间暂停后继续播放不回退。

以下问题在 `f13e164` 已存在，本轮未修复（第一项已用临时测试复现，其余由代码路径确认）：

- 播放中断流后自动重连会从头播放，并用新位置覆盖观看进度。
- 恢复观看的定位失败或超时后继续播放，会用实际位置覆盖原进度。
- 睡眠定时到点后，页面仍每秒刷新一次，直到停止或离开。
- 统计信息面板因锁定或切换媒体而关闭时，统计轮询不停止。
- 锁定播放器时仍可用 Ctrl/Command+O 打开文件。
- 手机上下滑动调音量时逐次直接发送命令，不经过音量队列。

## 自动化结果

- `flutter test`：2840 通过，15 跳过。
- `flutter analyze --no-fatal-infos`：463 项，没有错误；其中 2 条警告来自被忽略的 `tizen/flutter/generated_main.dart`，因此命令返回非零，与改造前一致。
