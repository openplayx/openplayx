# OpenPlayX

English | [简体中文](docs/readme/README.zh-CN.md) | [繁體中文](docs/readme/README.zh-TW.md) | [Русский](docs/readme/README.ru.md)

[![CI](https://github.com/openplayx/openplayx/actions/workflows/ci.yml/badge.svg)](https://github.com/openplayx/openplayx/actions/workflows/ci.yml)
[![CodeFactor](https://www.codefactor.io/repository/github/openplayx/openplayx/badge)](https://www.codefactor.io/repository/github/openplayx/openplayx)
[![Quality Gate Status](https://sonarcloud.io/api/project_badges/measure?project=openplayx_openplayx&metric=alert_status)](https://sonarcloud.io/summary/new_code?id=openplayx_openplayx)
[![Coverage](https://img.shields.io/sonar/coverage/openplayx_openplayx?server=https%3A%2F%2Fsonarcloud.io)](https://sonarcloud.io/summary/new_code?id=openplayx_openplayx)
[![Release](https://badgen.net/github/release/openplayx/openplayx/stable)](https://github.com/openplayx/openplayx/releases)
[![Dart SDK](https://badgen.net/badge/Dart/%5E3.13.7/0175C2)](pubspec.yaml)
[![License](https://badgen.net/badge/license/MIT/green)](LICENSE)
[![Docs](https://badgen.net/badge/docs/openplayx.com/blue)](https://openplayx.com/docs/)
[![Repo Size](https://img.shields.io/github/repo-size/openplayx/openplayx)](https://github.com/openplayx/openplayx)
[![Code Size](https://img.shields.io/github/languages/code-size/openplayx/openplayx)](https://github.com/openplayx/openplayx)

**Your media library.**<br>
**Keep watching across devices.**

[OpenPlayX](https://openplayx.com/) is an open-source, AI-native player for your personal media library, with cross-platform playback and progress synced across devices.

Built with Flutter, it plays local files and connects to NAS, cloud storage and media servers such as Jellyfin, Plex and Emby. It combines a local media library, AI subtitle generation and MCP tools. Playback uses **libmpv by default where bundled**, with **libVLC fallback** through the shared engine router.

**Keywords:** media player, video player, NAS, SMB, WebDAV, Jellyfin, Plex, Emby, AI subtitles, Whisper, MCP, Android TV, Apple TV.

[Website](https://openplayx.com/) · [Download](https://openplayx.com/download/) · [User guide](https://openplayx.com/docs/) · [Releases](https://github.com/openplayx/openplayx/releases) · [Discussions](https://github.com/openplayx/openplayx/discussions)

OpenPlayX is under active development. This overview follows the current source; published installers may predate individual features. Check the assets and notes for your exact release. Native playback, cloud authorization and TV behavior still require validation on the target device.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/assets/architecture/openplayx-ecosystem-en-dark.png" />
  <source media="(prefers-color-scheme: light)" srcset="docs/assets/architecture/openplayx-ecosystem-en-light.png" />
  <img alt="OpenPlayX: closer to content — sources, Relay and Connector, Space Sync, AI and member devices" src="docs/assets/architecture/openplayx-ecosystem-en-light.png" width="1600" />
</picture>

## Features

| Area | Current implementation |
| --- | --- |
| Playback | Engine routing/fallback, seek, speed, audio/subtitle selection, keyboard controls and platform-specific Picture-in-Picture |
| Sources | Local folders, SMB, WebDAV, FTP, SFTP, S3, Plex, Jellyfin, Emby and DLNA; capabilities vary by adapter |
| Cloud drives | Jianguoyun/123 WebDAV presets and read-only OneDrive, Dropbox and Google Drive; OAuth requires publisher configuration |
| Library | Scan, search, filters, watch progress, seasons/episodes, extras and resource versions |
| Metadata | Filename parsing, NFO/artwork import, TMDB matching, candidate review, field locks and artwork selection |
| AI and tools | OpenAI-compatible models, streaming chat, bounded capability tools, MCP connections and confirmation for sensitive actions |
| Subtitles and processing | FFmpeg, local whisper.cpp or online ASR, full subtitle jobs, local artifacts and conservative SRT timing alignment |
| Sync | Optional anonymous spaces or email sign-in; selected preferences, catalog identities, resume points and history; matching platform API required |
| Remote access | Embedded sing-box, platform Relay configuration and [Connector](https://github.com/openplayx/openplayx-connector) service mappings |
| LAN Web playback | Desktop-hosted browser player for explicitly shared scanned folders; Direct Play without transcoding |
| Interface | Home/library, Sources, AI and Settings; adaptive desktop/mobile/TV navigation, shadcn_ui, Lucide and localized strings |

Local playback requires neither an OpenPlayX account nor an AI subscription. Online metadata, models, MCP services, cloud authorization, sync and remote access each have separate requirements. Live TV/IPTV/EPG and sync transfer of video/subtitle files are outside the current implementation.

## Install and first use

The [download page](https://openplayx.com/download/) lists available macOS, Windows, Linux, Android and Android TV packages. For iPhone, iPad and Apple TV, install OpenPlayX from the [App Store](https://apps.apple.com/app/openplayx/id6844934668). Samsung TV (Tizen) is a developer preview. Use the matching architecture and release instructions; source platform directories do not guarantee an installer.

1. Open a local video, or configure a connection under **Sources** and browse it.
2. Add a folder as a file source and scan it to build **Home**. Scanning indexes media; it does not download a permanent video copy.
3. Review ambiguous metadata matches and choose a resource to play.
4. Configure models and external capabilities under **AI** only if wanted. Review data-sharing consent and action confirmation cards.
5. Use **Settings** for appearance, subtitles, sync, remote access and desktop Web playback.

Start with [your first video](https://openplayx.com/docs/getting-started/first-video/), [sources](https://openplayx.com/docs/sources/media-servers/) and [library setup](https://openplayx.com/docs/library/home/).

## Supported formats

| Category | Main coverage |
| --- | --- |
| Containers | MP4/M4V/MOV/QT, MKV/MK3D/WebM, AVI/DivX/Xvid, MPG/MPEG/VOB, TS/M2TS/MTS/M2T/TP, FLV/F4V, ASF/WMV, RM/RMVB, OGV/OGM, 3GP/3G2, MXF/DV/WTV |
| Video codecs | H.264/AVC, H.265/HEVC, AV1, VP8/VP9, MPEG-1/2/4, H.263, Theora, WMV/VC-1, RealVideo, ProRes and selected older/game codecs |
| Common / lossless audio | MP3, AAC/HE-AAC, FLAC, ALAC, APE, WavPack, TTA, WAV/PCM, AIFF, Ogg/Vorbis, Opus, WMA, MP2, DSF/DSD |
| Cinema audio | AC-3/E-AC-3, DTS/DTS-HD MA, TrueHD; Atmos and DTS:X decoding samples are covered, without a general passthrough/object-audio guarantee |
| Subtitles | SRT, ASS/SSA, WebVTT, SAMI, VobSub, PGS, embedded subtitles and caption samples; SRT timing alignment is a narrower feature |
| Discs / references | DVD/BDMV directories, local ISO/IMG/NRG/BIN (title selection and clickable DVD menus on desktop), IFO, M3U/PLS/ASX/CUE/STRM and consecutive local `.001` split media |
| Specialist audio | Musepack MPC/MPP/MP+, ADX/AST/ADP/AFC, tracker modules (MOD/XM/IT/S3M and others), NSF/GYM and other configured libgme console formats |
| Picture scenarios | 8/10-bit, 1080p/4K/8K, HDR10/HDR10+/HLG and Dolby Vision P5/P8.1/P8.4 samples; output quality and performance depend on hardware/build |

See the [full format, codec and compatibility guide](https://openplayx.com/docs/playback/formats/) for rare extensions, subtitle types, scanning behavior and platform limits. Container support does not guarantee every codec combination. Known gaps include AC-4, MPEG-H, IAMF presentation, VIV/DVF/MSV and specific RealAudio samples. Native HDR display, smooth 8K, DRM decryption and audio passthrough are not implied. Browser/TV LAN playback uses its own client codecs.

The shared [414-case regression baseline](https://github.com/openplayx/package-media/blob/main/formats/material-tests.json) records per-platform expectations and known exceptions, rather than universal device certification.

## Playback and subtitles

SMB playback can retain downloaded ranges and MP4 indexes in a device-local cache that sizes itself to the free space of the device (up to 2 GiB) and always leaves 1 GiB free. It also reads ahead of the current position. **Settings → Video cache** sets a fixed limit or clears it; the operating system may also remove cached data. Remote detail-page preparation can use network traffic under the existing access policy. See [cache behavior and limits](docs/implement/video_cache.md). Startup diagnostics distinguish first output from the playing state; see [measurement boundaries](docs/implement/playback_startup_telemetry.md).

Detail pages share playback, resume progress and version selection across phone, desktop and TV, with layouts tailored to touch, mouse and remote input. Phone and desktop players use glass controls; TV keeps its controls near the bottom with focus navigation and seek preview/confirmation.

Home and detail pages keep a dark media canvas in either theme. Library search is available from the separate phone search button or the desktop/TV sidebar. TV navigation expands over a blurred page and collapses to the current destination. Wide desktop windows keep settings categories beside the selected editor. TV uses a dark overview with a large icon and a short entry list; detailed editors open on separate pages and follow the selected theme. Compact windows use stacked navigation.

The engine router prefers bundled libmpv and uses libVLC for explicit format overrides, unsupported libmpv platforms or open failures. Desktop users do not need to install VLC or mpv separately. PiP behavior varies by platform and engine; see [engines and PiP](https://openplayx.com/docs/playback/engines-and-pip/).

Speech recognition can use the platform Groq proxy, a local whisper.cpp model or a custom transcription API. Online recognition sends audio chunks to the chosen service; the local backend keeps audio on-device. Full generation uses checkpointed chunks and exports SRT/VTT. Availability depends on the build and platform; see [subtitle generation](https://openplayx.com/docs/playback/subtitles/) and [implementation](docs/implement/full_subtitle_generation.md).

For timing correction, open **Audio & subtitles → Subtitle alignment** on desktop or **Subtitles → Subtitle alignment** on mobile. Manual delay uses 0.25-second steps. Reference alignment compares local UTF-8 SRT files in the same dialogue language, fits fixed offsets or linear drift, and requires explicit preview/application. It saves a copy, leaves originals untouched and supports session undo. Each input is limited to 4 MB and 12,000 cues. Embedded/image subtitles, cross-language/fuzzy matching and segmented edits are outside this baseline; its provisional scores are not calibrated correctness probabilities. Alignment is local, cancellable and invalidated on a media change; closing its panel does not cancel analysis. Native/player acceptance is separate from mocked layout tests.

## Sync and remote access

Under **Settings → Sync space**, consent and enable sync, then create a space without email/password, join with a QR/ten-character pairing code or recover with a saved key. Email sign-in is optional. All devices synchronize within a space; email is an optional link to that space. Linking preserves its ID, devices and data. Existing email sync caches migrate to the server-provided space ID, retaining a recovery copy. Pairing expires after five minutes and requires an existing device's approval. Recovery keys can also be replaced during initial setup; this registers the current device without starting data sync. Save the recovery key privately: losing every paired device and the key makes an anonymous space unrecoverable.

Associate each device's connection with a verified shared source/root. Sync shares selected catalog metadata, preferences, subtitle rules and watch history, while credentials, OS grants and media bytes remain outside sync. Existing local watch records need explicit import. Offline queues persist; conflicts require review and history restore starts a new session. Switching identities does not merge histories. See the [user guide](https://openplayx.com/docs/library/account-sync/) and [API/deployment requirements](docs/implement/account_sync.md). The current transport uses `/v1/spaces` for identity/device access and `/v1/data` for synchronized data; removed URLs have no compatibility aliases, so App/API releases must match.

Joining a Space automatically grants access to its managed Relay media services without another email login. Each device has its own network credential, and revocation removes sync and Relay access together. Space administrators approve devices and bind Connectors. Email sign-in, registration, and sign-out are managed in Sync Space settings. Remote Access shows Space services, connection status, and network settings, with a link to Space management. Remote Access always uses the Space configuration; Cloud/Local selection and manual connection import have been removed. Update Relay and Connector before deploying the matching API and App; Space node policies require schema version 2. See [Connector setup](https://openplayx.com/docs/remote-access/connector/).

## Browser and TV clients

| Client | How it works / current limits |
| --- | --- |
| Android TV / Google TV | Dedicated TV APK and remote interface; use the release's installation notes |
| Apple TV | Install from the [App Store](https://apps.apple.com/app/openplayx/id6844934668); requires tvOS 17 or later; [installation and limits](https://openplayx.com/docs/getting-started/apple-tv/) |
| Samsung TV (Tizen) | Developer preview ARMv7 TPK for compatible TVs; requires Developer Mode and re-signing with your own Samsung certificate; [installation](https://openplayx.com/docs/getting-started/samsung-tv/) |
| LAN browser | On macOS/Windows/Linux, enable **Settings → Web playback**, select a private IPv4 interface and shared scanned folders, then pair using the six-digit code |

The LAN browser service uses HTTP and Direct Play: codec support comes from the client, with no HLS, remuxing, transcoding or subtitle conversion. The desktop must remain awake/running; service enablement and pairing do not survive a restart. Share only on a trusted LAN. See [LAN Web playback](https://openplayx.com/docs/playback/web-playback/).

The full Flutter Web App is not supported. [openplayx.com](https://openplayx.com/) is the separate project website, and LAN Web playback is a desktop service.

## AI and external downloads

Configure a tool-capable model and trusted MCP endpoints under **AI**. The web-search preset can be removed and stays removed. Built-in public-page reading runs on-device and refuses local/private addresses; search queries go to the configured search service. External services may process or download files on their own servers.

After an MCP download completes, the assistant can call `external_file_save_to_source(service_id, job_id, file_index, target_instance_id, folder?, transfer_mode?)`. Enable **source.write** for an SMB, WebDAV or SFTP target and approve the confirmation card. Names receive numeric suffixes instead of replacing existing files. The default folder is `OpenPlayX/Downloads` relative to the source root; an empty folder selects the root. SMB needs a share, not just a server address.

`stream` passes bytes through the App to the destination without a local file. `cache` downloads to private temporary storage first with a 64 MiB free-space reserve, then uploads. Success/cancellation removes cache files; failed/interrupted cache files remain retryable and expire after 24 hours on a later cache job. Both modes use device bandwidth.

Task cards and `task_get`, `task_list`, `task_cancel`, `task_retry` expose progress and control. Downloads use host-constructed service file paths, refuse redirects and validate resumed content using HEAD, strong ETags and byte ranges. Tokens and file content are not passed to the model. Interrupted HTTP reads resume; cached downloads can retry after an App restart and recheck permissions. SMB/SFTP can reconnect within a task; direct writes after process termination create a fresh exclusive destination. WebDAV connection loss needs a new upload. SFTP attempts to remove incomplete files on error/cancel. OS suspension pauses App work. See [MCP guide](https://openplayx.com/docs/ai/mcp/).

## Data and privacy

- `configuration.sqlite3` stores settings, source credentials, keys/tokens and sync queues. Space recovery keys and temporary pairing proofs/private keys are stored in local SQLite; pairing material is cleaned up after completion, cancellation or expiry. Current business Keychain access is limited to device identity. There is no whole-database application encryption; protect the device and backups.
- `library.sqlite3` stores media, progress, conversations, jobs and artifacts. Account progress is separate from unclaimed local progress. Version-5 sync tables are additive; unsupported older libraries are preserved and refused rather than silently cleared.
- Model requests may include conversations and authorized tool context. Online metadata, subtitle recognition and remote services send data to their respective endpoints. Native App Sentry error reporting is enabled by default; see [SENTRY.md](SENTRY.md).
- Protect the app data directory and backups. Never publish databases, recovery keys, enrollment files or logs containing credentials. See [data, privacy and backups](https://openplayx.com/docs/help/data-and-privacy/) and [security reporting](SECURITY.md).

## Build from source

Use Flutter with Dart satisfying `^3.13.7`, the target platform's SDK (Xcode/CocoaPods for Apple targets), and the native Go/C toolchains. Prepare sibling checkouts:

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

`package-recognition` is private (Dart package `openplayx_recognition`). Building the real App requires read access and a sibling checkout with that directory name. Public GitHub Actions uses the [fixture-backed recognition mock](test/support/recognition_mock/README.md), without private credentials. It keeps the App tests and coverage gates, but does not certify private recognition policies. Normal development, Jenkins and release builds use the real package; the production pubspec and lock file are unchanged.

Keep the FFmpeg directory named `ffmpeg-package` for the pubspec path. SMB is fetched over HTTPS from [package-smb](https://github.com/openplayx/package-smb) at an immutable commit. Dependency sources and versions are recorded in [pubspec.yaml](pubspec.yaml) and [pubspec.lock](pubspec.lock). Native libraries must also be prepared; `flutter pub get` alone does not build them. See [playback native setup](docs/implement/libvlc_basic_player.md), [remote access](docs/implement/remote_access_singbox_frp.md), [cloud publisher setup](docs/cloud_drive_sources.md) and [Baidu authorization](docs/baidu_netdisk_source.md). Private build dependencies require separate access where applicable.

## Development and documentation

```sh
flutter analyze
flutter test
```

Read [unit/widget tests](test/README.md), [native integration tests](https://github.com/openplayx/test-integration/blob/main/app/native/README.md), [performance tests](https://github.com/openplayx/test-performance/blob/main/app/README.md) and [test services](tool/source_services/README.md). Real-network integration and performance suites are opt-in; mocked tests do not certify every device or media format.

`lib/presentation/` contains screens and shared UI; `capabilities/` contains shared business abilities, and `platform/` contains system adapters. `app/` assembles the application. See [code organization](docs/code_structure.md) for the directory map and remaining composition boundaries. `test/architecture_test.dart` checks dependencies. Playback engines and routing live in [package-media](https://github.com/openplayx/package-media) (with the `media_kit` and `media_kit_video` forks in [package-media-kit](https://github.com/openplayx/package-media-kit) and [package-media-kit-video](https://github.com/openplayx/package-media-kit-video)), and the libVLC bridge in [package-libvlc](https://github.com/openplayx/package-libvlc).

Use the [public user guide](https://openplayx.com/docs/) for setup and [repository documentation index](docs/README.md) for implementation notes. Historical validation records may describe earlier designs. Bilingual public guides are maintained in [openplayx/docs](https://github.com/openplayx/docs); the website is maintained separately in [openplayx/web](https://github.com/openplayx/web).

Ask questions and suggest ideas in [Discussions](https://github.com/openplayx/openplayx/discussions); report reproducible bugs in [Issues](https://github.com/openplayx/openplayx/issues). PRs are welcome; see [CONTRIBUTING.md](CONTRIBUTING.md). Report vulnerabilities privately using [SECURITY.md](SECURITY.md).

## License and acknowledgements

Original App code and documentation are **MIT**; see [LICENSE](LICENSE) and [NOTICE.md](NOTICE.md). The App links sing-box and preserves its GPL and naming notices. MIT for original code does not replace GPL obligations for combined builds. Third-party code keeps its terms; see [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md) and [remote-access license](native/remote_access/LICENSE). Private dependencies are not made public by this license.

Thanks to Flutter, mpv, VideoLAN/libVLC, FFmpeg, whisper.cpp, shadcn_ui, Lucide and the other dependencies; their licenses and redistribution obligations continue to apply.
