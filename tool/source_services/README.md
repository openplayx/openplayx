# 临时媒体源服务

为 SMB、WebDAV、FTP、SFTP、S3、Plex、Jellyfin、Emby、DLNA 各起一个只读的临时测试服务，素材都是 `test/fixtures` 里的测试视频。

## 在本机运行

从 Flutter 工程目录执行：

```sh
docker compose -f tool/source_services/compose.yaml up -d
python3 tool/source_services/bootstrap.py
flutter test tool/source_services/probe_test.dart
python3 ../test-integration/app/native/run.py device --device macos sources_test.dart -- \
  --dart-define-from-file=tool/source_services/defines.local.json
# 完成后清理本项目的容器、网络与临时配置
docker compose -f tool/source_services/compose.yaml down -v
```

DLNA 服务使用 host 网络（SSDP 和媒体地址都需要本机真实地址），只能在 Linux 上运行；macOS 的 Docker Desktop 不支持，本机测试时 DLNA 会失败。

## 在局域网测试机上运行

把 `tool/source_services/` 和 `test/fixtures/` 按相同相对路径复制到测试机，在测试机上：

```sh
BIND=0.0.0.0 HOST_IP=<测试机地址> docker compose -f tool/source_services/compose.yaml up -d
```

然后在开发机上执行（`SOURCE_HOST` 写进 `defines.local.json`，probe 和集成测试都会用它）：

```sh
SOURCE_HOST=<测试机地址> python3 tool/source_services/bootstrap.py
flutter test tool/source_services/probe_test.dart  # 可只跑部分：--dart-define=PROBE_KINDS=webdav,ftp
python3 ../test-integration/app/native/run.py device --device macos sources_test.dart -- \
  --dart-define-from-file=tool/source_services/defines.local.json
```

## 服务与端口

| 类型 | 端口 | 地址 / 账号 |
| --- | --- | --- |
| SMB | 445 | `smb://HOST/media`，`openplayx-test` / `test-only-password` |
| WebDAV | 18080 | `http://HOST:18080/media`，`openplayx-test` / `test-only-password`（rclone） |
| FTP | 2121，被动 30000–30009 | `ftp://HOST:2121/media`，同上（rclone） |
| SFTP | 2222 | `sftp://HOST:2222/media`，同上（rclone） |
| S3 | 19000 | `http://HOST:19000/media`，Access Key `openplayx-test`，Secret `test-only-password`（rclone） |
| Plex | 13240 | `http://HOST:13240`，免登录 |
| Jellyfin | 18096 | `http://HOST:18096`，`openplayx-test` / `test-only-password` |
| Emby | 18097 | `http://HOST:18097`，同上 |
| DLNA | 8200 | `http://HOST:8200/rootDesc.xml`（MiniDLNA，host 网络） |

镜像按 digest 固定。SMB 使用标准 445 端口，若机器上已有文件共享服务，请换一台测试机，不要停止已有服务。媒体素材只读挂载，Jellyfin、Plex、Emby 的配置在容器 tmpfs 里，重建后需要重新 bootstrap。Plex 在这个独立临时容器中允许免登录访问，仅供测试。

SMB 的 `openplayx-test` 是协议验证和集成测试专用账号，只能读取 `media` 测试素材；VM 上的 `movie` 共享使用独立账号 `app-test`。旧测试账号 `openplayx` 已改为 `openplayx-test`，电影共享账号 `zyl` 已改为 `app-test`；已保存的 SMB 连接需要更新用户名，密码不变。WebDAV、FTP、SFTP、S3、Jellyfin 和 Emby 的测试账号也统一为 `openplayx-test`，原密码不变。Plex 免登录，DLNA 无账号；媒体服务器显示名称统一包含 `Test`。

`bootstrap.py` 创建 Jellyfin 和 Emby 测试账号，初始化 Jellyfin、Plex、Emby 的视频库并等待扫描完成，生成被 git 忽略的 `defines.local.json`。此文件包含临时令牌，不要提交。

`probe_test.dart` 是不依赖 Flutter UI 的协议验证（源插件引用了 `package:flutter/services.dart`，所以用 `flutter test` 运行，不能用 `dart run`）：逐个服务浏览到测试视频，比较完整视频和非零偏移 Range 的字节内容，并列出媒体服务器的“最近添加”。原生集成测试另外验证 libVLC 视频尺寸、播放进度、暂停和 Seek。集成测试把这些服务当作必需依赖：缺少 `SOURCE_HOST` 或服务连不上时直接失败（见 [test_integration/README.md](https://github.com/openplayx/test-integration/blob/main/app/native/README.md)）。服务配置与 probe 共用 App 的 `test/support/source_services.dart`。

## 特殊目录名

`special_paths.sh` 检查把带空格、中文、`%`、`#`、`+` 的目录地址粘贴进来源表单后，能否保存、浏览并读取视频。它为 SMB、WebDAV、FTP、SFTP、S3 各起一个临时容器，使用单独的端口和临时素材，结束后自动清理，不影响已在运行的服务：

```sh
tool/source_services/special_paths.sh
```

## 没有权限的子文件夹

`restricted_folders.sh` 检查来源里有一个打不开的子文件夹时，扫描能否跳过它并收录其余视频。它同样使用临时容器和单独的端口，覆盖 SMB、FTP、SFTP、S3、本地文件夹，以及 WebDAV 的三种拒绝方式（403、要求换账号的 401、文件系统权限）：

```sh
tool/source_services/restricted_folders.sh
```

## 视频旁的字幕

`sidecar_subtitles.sh` 检查来源能否列出并读取视频旁的字幕文件。它同样使用临时容器和单独的端口，覆盖 SMB、WebDAV、FTP、SFTP、S3、Jellyfin、Emby、Plex 和 DLNA：

```sh
tool/source_services/sidecar_subtitles.sh
```

## 蓝光和 DVD 目录

`disc_folders.sh` 检查来源里解开的蓝光和 DVD 目录能否以正片或剧集入库，而不是拆成一堆碎片文件。光盘是合成的，文件大小用空洞撑出来，不占磁盘空间。它同样使用临时容器和单独的端口，覆盖 SMB、WebDAV、FTP、SFTP、S3 和 DLNA，需要本机有 `ffmpeg`：

```sh
tool/source_services/disc_folders.sh
```

## SMB 自动封面诊断

`cover_probe_test.dart` 验证 SMB 视频探测与自动封面生成，需要真实 SMB 服务及本机 FFmpeg 动态库。
将 [示例配置](cover_probe.env.example) 中需要的变量**追加**到同级设计仓库的 `../design/.env`（相对于 App 工程目录），填写自己的地址、账号、密码和媒体路径。
不要直接覆盖已有 `.env`。脚本按 `../design/.env` → 进程环境变量的顺序读取，后者覆盖前者；空账号和密码表示访客访问。

```sh
# 先准备本机 FFmpeg 动态库（或配置 COVER_PROBE_FFMPEG_LIBRARY）
(cd ../ffmpeg-package && tool/build_host_lib.sh)
flutter test tool/source_services/cover_probe_test.dart
```

运行该测试时默认执行两组用例，没有启用开关或跳过分支。缺少任一组必需地址/路径会立即报错，
仅列出缺失变量名，在加载 FFmpeg 或访问 SMB 之前终止。依赖缺失、连接失败或生成失败也会导致测试失败。
两组配置均必需；每组独立配置凭据，不从别组借用。默认图片输出在系统临时目录的
`opx-cover-probe/case_1.jpg`、`case_2.jpg`，可用 `COVER_PROBE_OUTPUT_DIR` 修改。
测试日志不输出配置、媒体路径或完整异常。`design/.env` 已被 Git 忽略，仅提交测试脚本与无真实数据的示例配置。
