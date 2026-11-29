# Pixel 9 大库性能验证

日期：2026-11-29。Flutter profile、Android 真机、独立包名 `com.openplayx.benchmark`。

## 实测结果

最终整轮测试通过，原始报告：[pixel9-library-performance.json](pixel9-library-performance.json)。

| 指标 | 数值 | 单位 |
| --- | ---: | --- |
| 10 万库首页可见 | 740 | ms |
| 100 次 SQL 分页合计 | 528 | ms |
| 第 100 页 SQL | 6 | ms |
| 包含搜索 | 17 | ms |
| 100 页 UI 滚动（并行元数据整理） | 14860 | ms |
| 元数据全量整理 | 10857 | ms |
| 详情可见 | 111 | ms |
| 暂停 | 87 | ms |
| 跳转至 4 秒 | 3 | ms |
| 本地进度落盘 | 3 | ms |
| SMB 客户端冷首页 | 10114 | ms |
| SMB 后续页 | 2 | ms |
| SMB 完整目录项 | 100001 | 项 |
| 配额 / 实际海报字节 | 610824 / 534471 | bytes |
| 进程 RSS / 已观测峰值 | 448.7 | MiB |
| 滚动端到端帧 P50 / P95 / 最差 | 16.303 / 23.004 / 43.972 | ms |
| UI build 平均 / P90 / P99 | 13.966 / 18.852 / 22.821 | ms |
| raster 平均 / P99 | 1.676 / 3.348 | ms |
| 新生代 / 老生代 GC 次数 | 248 / 78 | 次 |

共观测 199 个滚动帧，其中 92 帧端到端耗时超过 16.7 ms；仍有 UI 帧超预算，不能称为全程满帧。这是分页跳转压力场景，含测试调度，不能直接换算为连续手势滚动 FPS。RSS 包含 SQLite、Flutter 与原生库等整个进程内存；没有改造前同机基线，因此不作百分比提升结论。

海报排空 20572 ms、显式 trim 13 ms。`playback_open_ms=0` 仅代表命令返回，实际播放另等待进度超过 500 ms 和视频尺寸，暂停等待状态确认，跳转确认实际位置为 4000 ms。

## 场景与边界

- 10 万电影，每片一个资源、完整展示字段和海报选择；使用真实 SQLite 文件、首页、海报墙和详情组件。
- 冷海报使用生成的 480×720 PNG、独立缓存键，配额仅允许约 24 张；验证发布、解码、淘汰及容量统计。素材重复且在本机，不代表互联网图片下载或复杂图片的解码成本。
- 连续请求 100 页，每页 60 项，滚动同时执行全量元数据 reconcile。自动化使用跳到列表底部触发分页，帧统计包含图片和后台整理；不是手指匀速拖动的 FPS 测试。
- 播放使用真实 libVLC 和 12 秒 160×90 合成视频，在全量整理期间执行暂停、定位与进度落库；不代表高码率或网络视频播放。
- SMB 使用真实协议客户端和 10 万合成文件，USB ADB 转发至电脑 loopback 只读服务。服务端目录属性预热以避开 Impacket 重建每个协议页目录的行为；手机客户端首列举为冷缓存。不能视为真实 NAS/Wi-Fi 延迟。
- 首次精确计数、迁移/索引回填、全局目录排序仍有与数据量相关的工作；改造把这些重活移出 UI isolate，没有消除实际 I/O。

## 重跑

在项目目录准备 Python 临时 venv 并安装 `impacket`，运行：

```sh
python test_performance/fixtures/smb_fixture.py /tmp/openplayx-smb-fixture
python test_performance/fixtures/smb_fixture_server.py /tmp/openplayx-smb-fixture
adb reverse tcp:445 tcp:1445
```

在 `build/performance/device-defines.json` 写入（不提交真实凭据）：

```json
{"MOVIE_SMB_ADDRESS":"smb://127.0.0.1/benchmark","MOVIE_SMB_USER":"","MOVIE_SMB_PASSWORD":""}
```

解锁手机、保持测试应用前台：

```sh
ORG_GRADLE_PROJECT_openplayxApplicationId=com.openplayx.benchmark flutter drive --no-pub --no-dds --profile --driver=test_performance/test_driver/library_performance.dart --target=test_performance/test_integration/large_library_performance_test.dart --dart-define-from-file=build/performance/device-defines.json -d DEVICE_ID
```

`--no-dds` 允许 integration_test 在设备端连接 VM 服务采集 GC；驱动将报告保存到 `build/performance/pixel9-library-performance.json`。完成后移除 `adb reverse --remove tcp:445` 并停止合成 SMB 服务。

## 回归

`flutter test --no-pub`：855 通过，6 跳过。独立进度请求、共享令牌刷新及远程连接专项回归 54 项通过。`flutter analyze --no-pub --no-fatal-infos`：无 error/warning；现有及新增风格/弃用 info 尚未整体清理。
