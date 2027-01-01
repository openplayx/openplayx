# OpenPlayX

[English](../../README.md) | [简体中文](README.zh-CN.md) | 繁體中文 | [Русский](README.ru.md)

[![CI](https://github.com/openplayx/openplayx/actions/workflows/ci.yml/badge.svg)](https://github.com/openplayx/openplayx/actions/workflows/ci.yml)
[![CodeFactor](https://www.codefactor.io/repository/github/openplayx/openplayx/badge)](https://www.codefactor.io/repository/github/openplayx/openplayx)
[![Quality Gate Status](https://sonarcloud.io/api/project_badges/measure?project=openplayx_openplayx&metric=alert_status)](https://sonarcloud.io/summary/new_code?id=openplayx_openplayx)
[![Coverage](https://img.shields.io/sonar/coverage/openplayx_openplayx?server=https%3A%2F%2Fsonarcloud.io)](https://sonarcloud.io/summary/new_code?id=openplayx_openplayx)
[![Release](https://badgen.net/github/release/openplayx/openplayx/stable)](https://github.com/openplayx/openplayx/releases)
[![Dart SDK](https://badgen.net/badge/Dart/%5E3.13.7/0175C2)](../../pubspec.yaml)
[![License](https://badgen.net/badge/license/MIT/green)](../../LICENSE)
[![Docs](https://badgen.net/badge/docs/openplayx.com/blue)](https://openplayx.com/docs/zh-Hant/)
[![Repo Size](https://img.shields.io/github/repo-size/openplayx/openplayx)](https://github.com/openplayx/openplayx)
[![Code Size](https://img.shields.io/github/languages/code-size/openplayx/openplayx)](https://github.com/openplayx/openplayx)

**你的片庫，**<br>
**多螢幕接著看。**

[OpenPlayX](https://openplayx.com/zh-Hant/) 是為個人媒體庫打造的開源 AI 原生播放器，支援跨平台播放和跨裝置續播。

應用程式以 Flutter 開發，支援本機檔案、NAS、雲端硬碟及 Jellyfin、Plex、Emby 等媒體伺服器，並提供本機媒體庫、AI 字幕產生和 MCP 工具。已打包的平台預設使用 **libmpv**，並由共用的引擎路由提供 **libVLC 備援**。

**關鍵字：** 媒體播放器、影片播放器、NAS、SMB、WebDAV、Jellyfin、Plex、Emby、AI 字幕、Whisper、MCP、Android TV、Apple TV。

[官網](https://openplayx.com/zh-Hant/) · [下載](https://openplayx.com/zh-Hant/download/) · [使用指南](https://openplayx.com/docs/zh-Hant/) · [Releases](https://github.com/openplayx/openplayx/releases) · [社群討論](https://github.com/openplayx/openplayx/discussions)

專案仍在開發。本概覽依據目前原始碼，已發布安裝檔可能尚未包含個別功能，請以所下載版本的資源和說明為準。原生播放、雲端硬碟授權和電視行為仍需在目標裝置上驗證。

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../assets/architecture/openplayx-ecosystem-zh-Hant-dark.png" />
  <source media="(prefers-color-scheme: light)" srcset="../assets/architecture/openplayx-ecosystem-zh-Hant-light.png" />
  <img alt="OpenPlayX：讓人到內容的路更短——多種來源、Relay 與 Connector、空間同步、AI 和成員裝置" src="../assets/architecture/openplayx-ecosystem-zh-Hant-light.png" width="1600" />
</picture>

## 功能

| 模組 | 目前實作 |
| --- | --- |
| 播放 | 引擎路由及備援、定位、倍速、音軌與字幕選擇、鍵盤控制和各平台的子母畫面 |
| 來源 | 本機資料夾、SMB、WebDAV、FTP、SFTP、S3、Plex、Jellyfin、Emby、DLNA；能力因轉接器而異 |
| 雲端硬碟 | 堅果雲/123 WebDAV 預設及 OneDrive、Dropbox、Google Drive 唯讀整合；OAuth 需要發布者設定 |
| 媒體庫 | 掃描、搜尋、篩選、觀看進度、季與集、花絮和資源版本 |
| 中繼資料 | 檔名解析、NFO/圖片匯入、TMDB 比對、候選確認、欄位鎖定與海報選擇 |
| AI 與工具 | OpenAI 相容模型、串流對話、受限基礎能力工具、MCP 連線與敏感操作確認 |
| 字幕與處理 | FFmpeg、本機 whisper.cpp 或線上 ASR、完整字幕任務、本機產物和保守的 SRT 時間軸對齊 |
| 同步 | 可選用匿名空間或電子郵件登入；同步所選偏好、目錄識別資訊、續播點與歷史，需要相配的平台 API |
| 遠端存取 | 內嵌 sing-box、平台 Relay 設定及 [Connector](https://github.com/openplayx/openplayx-connector) 服務對應 |
| 區域網路網頁播放 | 電腦為明確分享的已掃描目錄提供瀏覽器播放器；Direct Play，不轉碼 |
| 介面 | 首頁/媒體庫、來源、AI、設定；桌面/行動/電視自適應導覽、shadcn_ui、Lucide 和多語言 |

本機播放無需 OpenPlayX 帳號或 AI 訂閱。線上中繼資料、模型、MCP 服務、雲端硬碟授權、同步和遠端存取各有前置條件。直播/IPTV/EPG，以及同步傳輸影片或字幕檔案，不在目前實作範圍內。

## 安裝與初次使用

[下載頁](https://openplayx.com/zh-Hant/download/)列出可用的 macOS、Windows、Linux、Android 和 Android TV 安裝檔。iPhone、iPad 和 Apple TV 請從 [App Store](https://apps.apple.com/app/openplayx/id6844934668) 安裝；三星電視（Tizen）為開發人員預覽版。請選擇相符的架構並閱讀版本說明；存在平台原始碼目錄不代表一定提供安裝檔。

1. 開啟本機影片，或在**來源**設定連線後瀏覽播放。
2. 將目錄加入為檔案來源並掃描，建立**首頁**媒體庫。掃描建立索引，不會下載永久影片副本。
3. 人工檢查有歧義的中繼資料比對結果，選擇資源播放。
4. 視需要在 **AI** 中設定模型及外部能力，檢查資料傳送授權和操作確認卡片。
5. 在**設定**管理外觀、字幕、同步、遠端存取與桌面 Web 播放。

入門見[播放第一個影片](https://openplayx.com/docs/zh-Hant/getting-started/first-video/)、[來源設定](https://openplayx.com/docs/zh-Hant/sources/media-servers/)及[媒體庫設定](https://openplayx.com/docs/zh-Hant/library/home/)。

## 支援的格式、封裝與編碼

| 類別 | 主要涵蓋 |
| --- | --- |
| 影片封裝 | MP4/M4V/MOV/QT、MKV/MK3D/WebM、AVI/DivX/Xvid、MPG/MPEG/VOB、TS/M2TS/MTS/M2T/TP、FLV/F4V、ASF/WMV、RM/RMVB、OGV/OGM、3GP/3G2、MXF/DV/WTV |
| 影片編碼 | H.264/AVC、H.265/HEVC、AV1、VP8/VP9、MPEG-1/2/4、H.263、Theora、WMV/VC-1、RealVideo、ProRes，以及部分老影片／遊戲編碼 |
| 常見／無損音訊 | MP3、AAC/HE-AAC、FLAC、ALAC、APE、WavPack、TTA、WAV/PCM、AIFF、Ogg/Vorbis、Opus、WMA、MP2、DSF/DSD |
| 影院音軌 | AC-3/E-AC-3、DTS/DTS-HD MA、TrueHD；涵蓋 Atmos、DTS:X 解碼素材，不代表普遍支援原始位元流直通／物件音訊輸出 |
| 字幕 | SRT、ASS/SSA、WebVTT、SAMI、VobSub、PGS、內嵌字幕和隱藏式字幕素材；SRT 智慧對齊是範圍更窄的功能 |
| 光碟／引用 | DVD/BDMV 目錄、本機 ISO/IMG/NRG/BIN（桌面版可選擇標題、點選 DVD 選單）、IFO、M3U/PLS/ASX/CUE/STRM，以及本機連續 `.001` 分卷媒體 |
| 特殊音訊 | Musepack MPC/MPP/MP+、ADX/AST/ADP/AFC、MOD/XM/IT/S3M 等 Tracker 模組、NSF/GYM 及已設定的其他 libgme 遊戲機音樂格式 |
| 畫面規格 | 8/10-bit、1080p/4K/8K、HDR10/HDR10+/HLG、Dolby Vision P5/P8.1/P8.4 素材；實際輸出和效能取決於硬體與建置版本 |

完整副檔名、字幕類別、掃描行為及平台限制見[格式與編碼相容指南](https://openplayx.com/docs/zh-Hant/playback/formats/)。支援封裝不代表每種編碼組合都能播放；目前未涵蓋 AC-4、MPEG-H、IAMF 呈現、VIV/DVF/MSV 及特定 RealAudio 樣本。不能據此推斷原生 HDR 顯示、流暢 8K、DRM 解密或音訊直通；瀏覽器／電視區域網路播放使用用戶端自己的解碼器。

共用的 [414 項格式迴歸測試基準](https://github.com/openplayx/package-media/blob/main/formats/material-tests.json)記錄各平台預期與已知例外，不等於所有裝置均已認證。

## 播放與字幕

SMB 播放可在裝置上快取已下載的資料與 MP4 索引，並提前讀取目前位置之後的內容；上限預設隨裝置可用空間自動調整（最多 2 GiB），始終為系統保留 1 GiB；在 **設定 → 影片快取** 中固定容量或清除，系統也可能回收快取。遠端詳情頁預準備會依現有存取政策消耗網路流量，見[快取行為與限制](../implement/video_cache.md)。啟動診斷區分首次輸出與播放狀態，見[測量邊界](../implement/playback_startup_telemetry.md)。

詳情頁在手機、桌面和電視上共用播放、續播進度與版本選擇邏輯，並分別針對觸控、滑鼠和遙控器調整版面配置。手機與桌面播放器採用玻璃質感控制項；電視播放器將控制項集中在底部，支援焦點導覽和確認後跳轉的進度預覽。

首頁和詳情頁在兩種主題下均使用深色媒體背景。手機獨立搜尋按鈕與桌面、電視側欄可搜尋片庫。電視導覽展開時模糊背後頁面，收起時顯示目前位置。桌面寬視窗保留分類與編輯器雙欄。電視設定概覽使用深色背景、大圖示說明和精簡入口清單，詳細編輯器進入下一頁並遵循使用者主題；窄視窗繼續逐頁導覽。

引擎路由優先使用已打包的 libmpv；指定格式覆寫、平台未提供 libmpv 或開啟失敗時改用 libVLC。桌面無需額外安裝 VLC 或 mpv。子母畫面行為取決於平台與引擎，見[播放引擎與子母畫面](https://openplayx.com/docs/zh-Hant/playback/engines-and-pip/)。

語音辨識可選擇平台 Groq 代理、本機 whisper.cpp 模型或自訂轉錄 API。線上辨識向所選服務傳送音訊分塊，本機辨識不上傳音訊。完整字幕產生使用可接續的分塊檢查點，支援 SRT/VTT 匯出。可用性取決於建置版本和平台，見[字幕產生](https://openplayx.com/docs/zh-Hant/playback/subtitles/)與[實作說明](../implement/full_subtitle_generation.md)。

時間軸校準：桌面開啟**音軌與字幕 → 字幕智慧對齊**，行動裝置開啟**字幕 → 字幕智慧對齊**。手動延遲為 0.25 秒步進；參考對齊比較對白語言相同的本機 UTF-8 SRT，推算固定偏移或線性漂移，結果需要手動預覽或套用。產生的副本不修改原件，支援本次播放內撤銷。每份輸入最多 4 MB、12,000 條；內嵌/圖片字幕、跨語言或模糊比對、分段剪輯校正尚不支援。評分閾值未經真實基準校準，不表示正確機率。分析在本機執行，可取消；切換媒體使舊任務失效，關閉面板不會停止分析。模擬版面配置測試不代替原生播放器驗收。

## 同步與遠端存取

在**設定 → 共享空間**閱讀授權並啟用，可不用電子郵件和密碼就建立空間、用 QR 碼或十位配對碼加入，或使用已儲存的金鑰復原；電子郵件登入仍可選。所有裝置在空間內同步，電子郵件只是空間的可選關聯。關聯後空間 ID、裝置及資料保持不變；舊電子郵件同步快取依伺服器端空間 ID 遷移，並保留復原副本。配對五分鐘有效，需已有裝置核准。首次建立後的金鑰對話框也支援更換金鑰，此時只註冊目前裝置，不啟動資料同步。復原金鑰請私下儲存：所有已配對裝置與金鑰都遺失時，匿名空間無法找回。

將每台裝置的連線關聯到已核對的共享來源和根目錄。同步共享所選目錄中繼資料、偏好、字幕規則及觀看記錄，不上傳憑證、系統授權或媒體位元組。原有本機觀看記錄需要明確匯入；離線佇列持久儲存，衝突需人工處理，還原歷史記錄會啟動新的工作階段。切換身分不會合併歷史。詳見[使用指南](https://openplayx.com/docs/zh-Hant/library/account-sync/)與 [API 及部署要求](../implement/account_sync.md)。目前空間身分與裝置 API 位於 `/v1/spaces`，同步資料位於 `/v1/data`，已移除的舊 URL 沒有相容別名，App 與 API 需同步發布。

加入 Space 後自動獲得空間內託管 Relay 媒體服務的存取權，無需再次以電子郵件登入；每台裝置使用獨立網路憑證，撤銷時同時收回同步與 Relay 權限。空間管理員負責核准加入及綁定 Connector。電子郵件登入、註冊和退出統一在共享空間中管理；遠端存取頁只顯示空間服務、連線狀態與網路設定，並提供空間管理入口。遠端存取統一使用 Space 下發的設定，不再提供 Cloud/Local 模式選擇或手動連線匯入。請先更新 Relay 與 Connector，再部署相配的 API 和 App；空間節點策略要求 schemaVersion 2。見 [Connector 設定](https://openplayx.com/docs/zh-Hant/remote-access/connector/)。

## 瀏覽器與電視用戶端

| 用戶端 | 使用方式與目前限制 |
| --- | --- |
| Android TV / Google TV | 專用電視 APK 與遙控器介面；依對應版本說明安裝 |
| Apple TV | 從 [App Store](https://apps.apple.com/app/openplayx/id6844934668) 安裝；需要 tvOS 17 或更高版本；[安裝與限制](https://openplayx.com/docs/zh-Hant/getting-started/apple-tv/) |
| 三星電視（Tizen） | 面向相容電視的 ARMv7 TPK 開發人員預覽版；需開啟開發人員模式，並用自己的三星憑證重新簽署；[安裝說明](https://openplayx.com/docs/zh-Hant/getting-started/samsung-tv/) |
| 區域網路瀏覽器 | macOS/Windows/Linux 開啟**設定 → Web 播放服務**，選擇私有 IPv4 網路卡和已掃描的分享目錄，用六位碼配對 |

區域網路瀏覽器服務使用 HTTP 與 Direct Play，格式支援取決於用戶端，無 HLS、重新封裝、轉碼或字幕轉換。電腦必須保持執行且不休眠，服務啟用與配對不跨重啟保留。僅在可信任區域網路分享。見[區域網路網頁播放](https://openplayx.com/docs/zh-Hant/playback/web-playback/)。

完整 Flutter Web App 尚不支援；[openplayx.com](https://openplayx.com/zh-Hant/)是獨立的專案官網，區域網路網頁播放由電腦版服務提供。

## AI 與外部下載

在 **AI** 中設定支援工具的模型及可信任 MCP 端點。網路搜尋預設項目可移除，刪除後不會自動重新加入。內建公網網頁讀取在本機執行並拒絕本機或私有位址；搜尋請求傳送至您設定的搜尋服務。外部服務可能在自己的伺服器處理或下載檔案。

MCP 下載完成後，助手可呼叫 `external_file_save_to_source(service_id, job_id, file_index, target_instance_id, folder?, transfer_mode?)`。為 SMB、WebDAV 或 SFTP 目標啟用 **source.write**，並核准確認卡片。同名時加數字尾碼，不覆寫現有檔案。預設目錄是相對來源根目錄的 `OpenPlayX/Downloads`；空目錄表示根目錄，SMB 位址需包含共享名。

`stream` 經 App 直接寫入目標，不產生本機檔案；`cache` 先下載到私有暫時目錄，保留 64 MiB 可用空間餘裕，再上傳。成功或取消後刪除快取；失敗或中斷快取可重試，超過 24 小時後在後續快取任務中清理。兩種模式都消耗裝置頻寬。

任務卡片及 `task_get`、`task_list`、`task_cancel`、`task_retry` 提供進度與控制。下載使用主機組成的服務檔案路徑，拒絕重新導向，並以 HEAD、強 ETag 和位元組範圍驗證續傳；權杖和檔案內容不傳送給模型。HTTP 中斷可續傳，快取下載在 App 重啟後可重試並重新檢查權限。SMB/SFTP 可在任務中重連，處理程序結束後直接寫入需重新獨佔建立目標；WebDAV 斷線需重新上傳。SFTP 失敗或取消會嘗試清理未完成檔案。系統暫停 App 時，相關工作也會暫停。見 [MCP 指南](https://openplayx.com/docs/zh-Hant/ai/mcp/)。

## 資料與隱私

- `configuration.sqlite3` 儲存設定、來源憑證、金鑰/權杖與同步佇列。空間復原金鑰及暫時配對證明/私鑰使用本機 SQLite，配對材料在完成、取消或過期後清理。目前業務的鑰匙圈存取僅限裝置 ID。沒有整個資料庫的應用層加密，請保護裝置和備份。
- `library.sqlite3` 儲存媒體、進度、對話、任務和產物。帳號進度與未認領本機進度分開；版本 5 的同步表以增量方式新增，不支援的舊媒體庫會保留並拒絕開啟，不再自動清空。
- 模型請求可能包含對話及已授權工具上下文。線上中繼資料、字幕辨識和遠端服務各自傳送資料到對應端點。原生 App 預設啟用 Sentry 錯誤回報，見 [SENTRY.md](../../SENTRY.md)。
- 保護 App 資料目錄及備份，不要公開資料庫、復原金鑰、綁定檔案或含憑證的日誌。見[資料、隱私與備份](https://openplayx.com/docs/zh-Hant/help/data-and-privacy/)及[安全性回報](../../SECURITY.md)。

## 從原始碼建置

需要 Dart 滿足 `^3.13.7` 的 Flutter、目標平台 SDK（Apple 平台需要 Xcode/CocoaPods）及原生 Go/C 工具鏈。準備同層儲存庫：

```sh
git clone https://github.com/openplayx/openplayx.git
git clone https://github.com/openplayx/package-libvlc.git
git clone https://github.com/openplayx/package-media.git
git clone git@github.com:openplayx/package-media-kit.git
git clone git@github.com:openplayx/package-media-kit-video.git
git clone https://github.com/openplayx/package-whisper.git
git clone git@github.com:openplayx/package-sqlite3.git
git clone https://github.com/openplayx/package-ffmpeg.git ffmpeg-package
git clone git@github.com:openplayx/package-recognition.git
cd openplayx
flutter doctor
flutter pub get
flutter run -d macos
```

`package-recognition` 是私有儲存庫，Dart 套件名稱為 `openplayx_recognition`；目前從原始碼建置需要該儲存庫的讀取權限，並依上述名稱放在同層目錄。公開 GitHub Actions 尚待接入私有相依套件存取方案。

FFmpeg 本機目錄需保留為 `ffmpeg-package`，與 pubspec path 一致。SMB 透過 HTTPS 從 [package-smb](https://github.com/openplayx/package-smb) 的固定提交取得。相依套件來源與版本見 [pubspec.yaml](../../pubspec.yaml)、[pubspec.lock](../../pubspec.lock)。還需準備原生函式庫，`flutter pub get` 不會完成這些編譯。見[原生播放設定](../implement/libvlc_basic_player.md)、[遠端存取](../implement/remote_access_singbox_frp.md)及[雲端硬碟發布者設定](../cloud_drive_sources.md)。涉及私有建置相依套件時仍需另外取得存取權限。

## 開發與文件

```sh
flutter analyze
flutter test
```

見[單元/Widget 測試](../../test/README.md)、[原生整合測試](https://github.com/openplayx/test-integration/blob/main/app/native/README.md)、[效能測試](https://github.com/openplayx/test-performance/blob/main/app/README.md)及[測試服務準備](../../tool/source_services/README.md)。真實連網整合和效能套件需明確啟用，模擬測試不代表所有裝置和格式均通過驗收。

`lib/presentation/` 集中頁面與公共 UI，`capabilities/` 提供業務能力，`platform/` 封裝系統整合，`app/` 負責應用組裝。詳見[程式碼目錄說明](../code_structure.md)，其中列出遷移對應及後續待拆分的組裝邊界；`test/architecture_test.dart` 檢查相依關係。播放引擎及路由位於 [package-media](https://github.com/openplayx/package-media)（`media_kit` 和 `media_kit_video` 分支分別位於 [package-media-kit](https://github.com/openplayx/package-media-kit) 和 [package-media-kit-video](https://github.com/openplayx/package-media-kit-video)），libVLC 橋接位於 [package-libvlc](https://github.com/openplayx/package-libvlc)。

使用設定見[公開使用指南](https://openplayx.com/docs/zh-Hant/)，實作說明見[儲存庫文件索引](../README.md)。過往的驗證記錄可能描述早期設計。公開指南維護在 [openplayx/docs](https://github.com/openplayx/docs)，官網獨立維護在 [openplayx/web](https://github.com/openplayx/web)。

使用提問和功能建議請到[社群討論](https://github.com/openplayx/openplayx/discussions)，可重現的 Bug 請提交 [Issue](https://github.com/openplayx/openplayx/issues)。歡迎 PR，見 [CONTRIBUTING.md](../../CONTRIBUTING.md)。安全性漏洞依 [SECURITY.md](../../SECURITY.md) 私下報告。

## 授權條款與致謝

原創 App 程式碼及文件採用 **MIT**，見 [LICENSE](../../LICENSE)、[NOTICE.md](../../NOTICE.md)。App 連結了 sing-box 並保留其 GPL 與命名聲明；原創程式碼的 MIT 不替代組合建置的 GPL 義務。第三方程式碼仍適用各自條款，見 [THIRD_PARTY_NOTICES.md](../../THIRD_PARTY_NOTICES.md) 與[遠端存取授權條款](../../native/remote_access/LICENSE)。私有相依套件不會因本授權自動公開。

感謝 Flutter、mpv、VideoLAN/libVLC、FFmpeg、whisper.cpp、shadcn_ui、Lucide 等專案；它們的授權條款與分發義務繼續適用。
