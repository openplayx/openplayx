# 2,000 张网络海报加载测试与优化

日期：2026-11-29。设备：USB 连接的 Pixel 9，Android，Flutter profile，独立包 `com.openplayx.benchmark`。

## 快速滚动对照

同一组 2,000 张海报、相同网络延迟和滚动路径。单位 `ms` 是毫秒，1,000 ms = 1 秒。

| 指标 | 改造前 | 优化后复测 |
| --- | ---: | ---: |
| 停止滚动后末屏至少 6 张海报解码可见 | 193781 ms | 1095 ms |
| 等待队列峰值 | 1904 | 24 |
| 待处理请求峰值 | 1906 | 24 |
| 快速滚动期间及随后收尾的图片请求数 | 2000 | 125 |
| 传输字节数 | 93173326 | 5818219 |
| 冷场景结束时进程 RSS | 425.8 MiB | 350.4 MiB |
| 已解码图片缓存 | 30.9 MiB | 13.5 MiB |
| 末屏磁盘缓存命中时的新网络请求 | 0 | 0 |

改造前即使海报已经离屏，下载请求仍长期排队；改造后跳过不再需要的请求。这不是把所有 2,000 张都同时放入内存。原始数据：[改造前](artwork-2000-before.json)、[优化后完整复测](artwork-2000-after.json)。另保留[优化后首次快速滚动](artwork-2000-after-fast-scroll.json)，其可见等待为 1,201 ms、队列峰值为 24，结果接近。

优化后复测的滚动阶段端到端帧耗时 P95 为 12.034 ms（200 帧）。旧脚本的帧统计还包含约三分钟的等待，因此不使用旧的全阶段 P95 计算帧率提升。RSS 是整个进程的观测值，包含 Flutter、模拟服务、SQLite 和原生分配；不是纯图片内存。

## 全量下载与配额

另外逐批实际下载并发布了全部 **2,000 张**，共 93,173,326 bytes，耗时 215,757 ms。按 8 项窗口调度，待处理请求峰值 8，末尾进程 RSS 315.1 MiB、该阶段观测峰值 378.2 MiB。此阶段包括网络读取、图片头校验和缓存发布，不把 2,000 张同时解码显示。

下载完成后缓存为 66,870,260 bytes，低于 64 MiB 配额；改为 1 MiB 后 trim 至 937,613 bytes。全部图片都经历下载/发布，旧图片按配额淘汰，不要求 2,000 张同时保存在磁盘上。全量耗时仍受模拟网络限制，快速滚动优化的收益来自避免离屏队列占用当前可见项。

## 素材与网络条件

- 2,000 张 780×1170 的不同随机矩形 PNG，后台生成；优化后的脚本通过 SHA-256 验证内容互不相同。总素材 93,173,326 bytes。素材不是互联网电影海报，压缩率和内容复杂度不能代表全部真实图片。
- 手机本地 HTTP 服务模拟 Jellyfin 图片接口：响应前延迟 100 ms，每 4,096 bytes 再延迟 4 ms；客户端使用实际 JellyfinPlugin → SourceHttp → ArtworkService → MetadataArtwork 链路，包括鉴权与图片格式校验。不是 Wi-Fi、NAS 或公网带宽测量。
- 三列海报网格，按视口高度 75% 连续跳转，覆盖整个 2,000 项列表；结束后等待末屏至少 6 张解码可见。随后等待当前任务排空，再重建末屏验证磁盘缓存。
- 正常缓存上限 64 MiB；最后将配额收紧到 1 MiB 并验证淘汰。原应用和媒体文件不参与此测试。
- 不同运行的 native GC、温度和任务调度会影响时间。数字是单机单轮观测，不能当成所有用户的固定速度。

## 实现

- 图片组件持有可释放的请求；更新或销毁时减少使用者计数。最后一个界面使用者离开后，取消尚未开始的任务。其他界面或持久元数据任务仍在使用同一图片时继续共享。
- 每个 ArtworkService 最多 2 个活跃下载、64 个排队任务；可见图片优先于后台下载。达到容量时返回可重试的忙状态，界面延迟重试，避免永久占位。
- 来源中已经开始的图片请求受并发与超时约束，失去使用者后不再做无用解码和发布；不承诺所有来源都能立即中断已发出的网络传输。直接 TMDB 请求会尝试中止或在下一分块检查取消。
- 图片按布局宽度与设备像素比计算解码尺寸，按 64 像素分桶，并遵守调用者的最大宽度；显式 null 仍允许原分辨率。小卡片不再统一按 600 像素解码。
- 图片响应与读取设置超时。类型/大小拒绝和异常读取会释放连接；测试用单连接池验证后续图片可继续读取。

## 验证入口

最终 `flutter test --no-pub`：868 项通过、6 项跳过。静态分析无 error/warning；既有风格与弃用 info 保留。

```sh
flutter test --no-pub test_performance/test/artwork/artwork_loading_test.dart test/metadata/artwork_service_test.dart test_performance/test/sources/artwork_http_test.dart
ORG_GRADLE_PROJECT_openplayxApplicationId=com.openplayx.benchmark flutter drive --no-pub --no-dds --profile --driver=test_performance/test_driver/artwork_performance.dart --target=test_performance/test_integration/artwork_loading_performance_test.dart -d DEVICE_ID
```

真机脚本还包含完整 2,000 张下载/落盘的稳态阶段，按 8 项窗口调度，验证全部成功、请求有界、缓存不超过配额；该阶段是全量下载与文件验证，不把 2,000 张同时解码显示。驱动输出位于 `build/performance/artwork-loading-performance.json`。
