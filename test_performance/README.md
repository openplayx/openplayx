# 性能测试（仅显式运行）

性能测试、性能回归、真机压测、专用夹具和历史报告统一放在本目录。
默认 `flutter test` / `flutter test test` 只运行 `test/` 的单元与 Widget 测试；
常规 `test_integration/` 也不包含性能压测入口。

```text
test_performance/
  test/                # 可在宿主机运行的基准与性能回归
  test_integration/    # 十万库、2,000 张海报真机压测
  test_driver/         # 真机报告采集
  tool/                # SMB 网络专项测试
  fixtures/            # 只读合成 SMB 服务及素材生成
  reports/             # 已保存的性能报告、原始 JSON
  self_test/           # 运行入口及目录隔离的轻量自检
  run.py               # 必须指定场景的统一入口
```

所有命令从应用根目录执行。先正常准备 Flutter 依赖；性能入口不自动安装第三方服务、
查找/选择手机、读取个人数据库或启动所有场景。

## 宿主机性能测试

```sh
python3 test_performance/run.py local
# 等价快捷入口：make performance
```

包含十万库分页、Jellyfin 大分页、元数据队列、同步/索引/图片请求的性能回归。
真实库画像仅在显式设置 `OPENPLAYX_PERF_DB=/path/library.sqlite3` 时读取库的副本。

## 真机压测

```sh
python3 test_performance/run.py artwork-device --device DEVICE_ID
python3 test_performance/run.py library-device --device DEVICE_ID --defines build/performance/device-defines.json
```

必须明确指定设备。Android 使用独立 `com.openplayx.benchmark` 包名；设备应已解锁。
库压测需要配置 SMB 夹具，参见 [Pixel 9 记录](reports/pixel9-library-performance.md)。
图片压测生成 2,000 张不同图片并使用本地延迟 HTTP 服务，参见 [图片报告](reports/artwork-2000-performance.md)。
新产生的结果在被 Git 忽略的 `build/performance/`，历史审核记录在 `test_performance/reports/`。

## 网络专项与夹具

```sh
python3 test_performance/fixtures/smb_fixture.py /tmp/openplayx-smb-fixture
python3 test_performance/fixtures/smb_fixture_server.py /tmp/openplayx-smb-fixture
# 服务端临时 Python 环境需自行安装 impacket；固定只读、loopback 端口 1445。
python3 test_performance/run.py smb-fixture
python3 test_performance/run.py smb-directory --defines build/integration-defines.json
python3 test_performance/run.py smb-throughput --config /private/path/smb-config.json
```

文件中可能包含测试凭据，不应提交。入口只传配置文件路径，不输出内容。
任一场景加 `--dry-run` 仅显示将执行的命令；不连接设备或服务。

## Jenkins

相邻 `build` 仓库声明独立 `openplayx/performance` 目标（`kind: verify`）。
它不属于默认 dispatch、Nightly、单元测试、分析、打包或发布门禁。
仅主动构建该 Job 或显式指定 `TARGETS=performance` 时运行宿主机套件并归档报告。
真机与外部网络场景始终需要另外显式调用上面的命令，不会由该 Job 自动启动。
更新版本化配置后通过现有 Seed/JCasC 流程加载 Job；本目录迁移不会自行推送代码或重载运行中的 Jenkins。

入口自检：`python3 -m unittest discover -s test_performance/self_test`。
