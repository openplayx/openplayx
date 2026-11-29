# Jellyfin 数据源优化（2026-11-29）

## 已实现

- 列表每页最多返回 200 项，额外读取 1 项判断末页，关闭 `EnableTotalRecordCount`，避免每一页重复计算全库数量。偏移按服务端原始项推进，过滤非音视频不改变游标；空页终止，不产生相同 offset 的死循环。兼容仍返回有效总数的服务端。
- 列表仅请求 `MediaSourceCount`，完整 `MediaSources` 留到选择版本和播放时读取；保留扫描所需 ParentId、简介、分类和外部身份。多版本仍是可展开节点，不把版本错误合并成一个播放地址。
- 同一实例内相同在途分页/搜索请求合并；详情复用列表提供的元数据，缓存最多 400 项、有效期 30 秒，未命中详情请求也合并。重新浏览始终访问服务端，不保存无限增长的目录快照；播放解析始终读取当前服务端详情。
- Jellyfin/Emby 大于等于 64 Ki 字符的 JSON 在独立 isolate 中解析，小响应直接处理。
- 海报请求最大宽度 780、背景图最大宽度 1920、质量 85；保留原有实例鉴权、固定源站/路径约束及字节上限。既有磁盘缓存不会主动清空，新缓存未命中时使用尺寸限制。
- Emby 共用 MediaBrowser 实现并完成兼容回归。

## 验证

最终全量回归：858 项通过、6 项跳过。静态分析无 error/warning；仓库原有风格和弃用 info 保留。

`test_performance/test/sources/jellyfin_performance_test.dart` 启动回环 HTTP 合成服务，提供 100,000 条电影，使用实际 SourceHttp/JellyfinPlugin 完成 500 页遍历。断言无重复、无遗漏、每页不请求总数、不下载完整版本信息；另覆盖八个并发请求合并、元数据缓存淘汰、刷新重新请求、多版本选择和图片尺寸/鉴权。

一次本机运行 500 页约 1.28 秒。这个数字包括合成服务生成响应和本机客户端处理，不是真实 Jellyfin 大库吞吐、不代表手机帧率，也没有改造前同机对照基线。

真实临时 Jellyfin 和 Emby 服务均通过 `tool/source_services/probe_test.dart`：浏览到测试影片、读取完整视频（35,155 bytes）与 `bytes=1024-2047` Range（1,024 bytes），内容与原素材一致。验证脚本每轮登录临时测试账号，避免服务器重启后的旧令牌导致伪失败。

重跑：

```sh
flutter test --no-pub test_performance/test/sources/jellyfin_performance_test.dart test/data/sources/jellyfin_playback_test.dart
flutter test --no-pub tool/source_services/probe_test.dart --dart-define=PROBE_KINDS=jellyfin,emby
```

真实服务验证需要 `tool/source_services/defines.local.json` 中已有的测试环境地址；凭据和令牌不写入报告。此次没有重装手机应用或修改真实媒体文件。

## 接口依据

- [Jellyfin Items 查询参数](https://typescript-sdk.jellyfin.org/interfaces/generated-client.LibraryApiGetItemsRequest.html)：总数开关、用户数据开关与图片信息上限。
- [Jellyfin ItemFields 定义](https://github.com/jellyfin/jellyfin/blob/master/MediaBrowser.Model/Querying/ItemFields.cs)：版本数量与完整版本为独立字段。
- [Jellyfin 图片参数](https://typescript-sdk.jellyfin.org/interfaces/generated-client.ImageApiGetItemImageRequest.html)：最大宽度与质量。
