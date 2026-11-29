# OpenPlayX

English | [简体中文](README.zh-CN.md)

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

A Flutter and libVLC media player for local files, network storage and media
servers, with a local media library and an optional AI assistant.

The project is under active development. macOS is the main development
platform. Android and Apple Silicon macOS installers are published on
[GitHub Releases](https://github.com/openplayx/openplayx/releases); platform
projects and shared Dart code do not imply full device coverage.

## Features

| Area | Current implementation |
|---|---|
| Playback | Local and remote media, seeking, speed, volume, audio tracks, external subtitles and keyboard controls |
| Sources | Local folders, SMB, WebDAV, FTP, SFTP, S3, Plex, Jellyfin, Emby and DLNA adapters; capabilities vary by source |
| Library | Scanning, search, filters, watch progress, seasons/episodes, extras and resource versions |
| Metadata | Filename parsing, NFO/artwork import, TMDB matching, review, field locks and artwork selection |
| AI | Configurable OpenAI-compatible models, streaming conversations, bounded tools and confirmation for actions |
| External tools | User-configured MCP services, a removable web-search preset and built-in public-page reading |
| Media processing | In-process FFmpeg and whisper.cpp integration, subtitle generation and local artifacts; availability depends on platform/build |
| Remote access | Embedded sing-box with optional [Home](https://github.com/openplayx/openplayx-home) and [Relay](https://github.com/openplayx/openplayx-relay) services |
| Account sync | Opt-in S1–S3 preferences, resource identity, resume/history and recovery; [requires compatible API deployment](docs/implement/account_sync.md) |
| Interface | Home/library, Sources, AI and Settings; adaptive navigation, shadcn_ui, Lucide and localized strings |

The app runs locally without an OpenPlayX server. Models, online metadata,
web search and remote services are optional network capabilities. Account sync
requires a compatible platform API; video/subtitle-file transfer and live TV/IPTV/EPG
are not included. An initial
[TV remote interface](docs/implement/tv_experience.md) covers library browsing,
details and playback; physical-device acceptance is pending.
An experimental [LG webOS TV client](docs/webos.md) can be packaged for
developer-mode sideloading (target: webOS 6.x+). It uses the desktop LAN Web
playback service and requires the desktop app to remain running; LG device
acceptance is pending.
An experimental [Samsung Tizen TV client](docs/tizen.md) targets Tizen 6.5+
and uses the same desktop LAN library. Unsigned widget sources and a signing
script are provided; a Samsung certificate and device acceptance are required.
The full Flutter Web app is not supported; [openplayx.com](https://openplayx.com)
is the separate project website.

Cloud sources include Jianguoyun/123 WebDAV presets and read-only OneDrive/Dropbox/Baidu Netdisk adapters. OAuth requires publisher app registration; real-account acceptance is pending. See [setup and validation](docs/cloud_drive_sources.md).

## Subtitle alignment

Open **Audio & subtitles → Subtitle alignment** on desktop, or **Subtitles → Subtitle alignment** on mobile. Desktop uses a docked side panel; mobile uses a bottom sheet in portrait and a side sheet in landscape. Manual delay supports 0.25-second steps, reset and session undo.

Reference alignment compares a selected local UTF-8 SRT with an already synchronized SRT in the same dialogue language. You can select a saved, complete ASR subtitle as the reference. Fixed offsets and linear timing drift are fitted on unique normalized dialogue matches, with held-out anchors, coverage and timestamp boundary checks. This is a conservative baseline; its thresholds are provisional, not calibrated correctness probabilities. Results require explicit preview/application. Generated copies are stored in application support, the original remains untouched, and undo restores the original selection and delay. Analysis can continue with the panel closed, is cancellable, and is invalidated when the media changes. History is limited to the playback session.

Each input is limited to 4 MB and 12,000 cues. Embedded/image subtitles, cross-language or fuzzy matching, VAD/FFT, segmented edits and LLM orchestration are not implemented by this baseline. It never uploads media. Mobile and desktop layout tests use fake playback; native VLC and device acceptance remain necessary.

## Download

Use the assets and installation notes on the
[release page](https://github.com/openplayx/openplayx/releases).
Only install builds for the listed platform and architecture. Windows,
Linux and iOS source trees are not a promise of a ready-to-install release.

## Build from source

Requirements: Flutter with Dart satisfying `^3.13.7`, platform development
tools (Xcode and CocoaPods for macOS/iOS), and Go/C toolchains for native
components. See [native playback notes](docs/implement/libvlc_basic_player.md)
and [remote access notes](docs/implement/remote_access_singbox_frp.md).

The app needs sibling checkouts named `ffmpeg-package`, `package-libvlc`,
`package-media` and `package-whisper`. The FFmpeg repository is public at
[openplayx/package-ffmpeg](https://github.com/openplayx/package-ffmpeg); keep its
local directory named `ffmpeg-package` for the pubspec path and CI checkout name.
SMB support is fetched automatically over HTTPS from the public
[openplayx/package-smb](https://github.com/openplayx/package-smb) repository,
pinned to an immutable commit. Prepare the source checkouts:

```sh
git clone https://github.com/openplayx/openplayx.git
git clone https://github.com/openplayx/package-libvlc.git
git clone https://github.com/openplayx/package-media.git
git clone https://github.com/openplayx/package-whisper.git
git clone https://github.com/openplayx/package-ffmpeg.git ffmpeg-package
cd openplayx
flutter doctor
flutter pub get
flutter run -d macos
```

`pubspec.yaml` and `pubspec.lock` record the dependency sources and versions. Native libraries and platform toolchains must also be available;
VLC desktop installation is not required. Source access and build access
are separate from installer availability.

## First use

1. Open a file, or add a connection under Sources and browse it directly.
2. Create a library and scan an authorized folder to organize its media.
3. Configure metadata lookup if wanted; review ambiguous matches.
4. Under AI, configure a model and its credentials, test the connection and
   review data-sharing consent. External MCP services are managed there too.
5. Use Settings for appearance, language, recognition and remote access.

Scanning does not download videos. Server-side download tools are separate
services, and actions require confirmation. Web search uses the bundled
mcp-tavily connection; removing it keeps it removed. Public-page reading
runs on the device and refuses local/private addresses.

## Data and privacy

- `configuration.sqlite3` stores settings, source credentials, API keys and
  service tokens on their configuration items. Some source credentials, anonymous
  recovery keys and pairing proofs use OS secure storage; other existing
  credentials keep their current storage. There is no application-level database
  encryption. Protect the app data directory and any backups.
- `library.sqlite3` stores media records, progress, conversations, jobs and
  artifacts. Account progress is separated from unclaimed local progress.
  Version-5 account tables are added without erasing existing data; unsupported
  older libraries are preserved and refused instead of rebuilt automatically.
- Enabling account sync uploads selected source identities/catalog metadata,
  shared preferences and watch records. Device credentials, local grants and
  video bytes are not uploaded by this feature. Its cache and upload queue
  persist locally in `configuration.sqlite3`.
- Model requests can include conversation and authorized tool context.
  Web searches go to the configured search service; page reading contacts
  the requested public site. Local playback does not require an AI model.
- Error reporting to Sentry is enabled by default;
  see [SENTRY.md](SENTRY.md) for collection and build settings. Never publish
  databases, debug seeds or logs containing secrets.

Anonymous sync is available under **Settings → Account sync**: create a space without email/password, approve a new device using a QR/pairing code, or recover with a saved key. Email sign-in remains optional. Recovery keys and pairing proofs use OS secure storage; existing session-token storage is unchanged. If every paired device and the recovery key are lost, the anonymous space cannot be recovered. Uses the grouped `/v1/sync` APIs; removed sync URLs have no compatibility aliases. Requires the matching API deployment; see [implementation and release notes](docs/implement/account_sync.md).

See [security reporting](SECURITY.md) and
[current implementation notes](docs/README.md).

## Development

```sh
flutter analyze
flutter test
```

Tests requiring native players, models, real services or devices have
additional requirements. Read [unit/widget tests](test/README.md),
[integration tests](test_integration/README.md) and
[test service setup](tool/source_services/README.md). Live checks are opt-in;
passing mocked tests does not verify every device or media format.

`lib/` is layered, each layer depending only on those below it (enforced by
`test/architecture_test.dart`): `core` (interfaces and plain models), `data`
(storage, source connectors), `capabilities` (abilities shared by the App and
the AI: sources, library, metadata, media processing, speech, playback
launch, and their App-wide switches), `assistant` (the AI: model access,
conversations, and plugins that wrap capabilities as AI tools), `ui` (design
system), `features` (screens, each split into `model`/`controller`/`view`) and
`app` (wiring and navigation). The libVLC playback bridge is the
sibling [package-libvlc](https://github.com/openplayx/package-libvlc), which
also holds the file format playback tests.

## Documentation and contributing

Start at the [documentation index](docs/README.md). The repository contains
implementation notes and dated validation records. Historical notes can
describe an earlier design; check the code and current overview first.
Internal deployment documents are maintained separately and are not required
to use the published installers.

Issues and pull requests are welcome. See [CONTRIBUTING.md](CONTRIBUTING.md).
Report vulnerabilities privately as described in [SECURITY.md](SECURITY.md).

## License and acknowledgements

OpenPlayX original application code and documentation are licensed under
**MIT**; see [LICENSE](LICENSE) and [NOTICE.md](NOTICE.md). The app
links sing-box, whose GPL and naming notices are preserved. The MIT grant
for original code does not replace the GPL terms applicable to combined
builds. Third-party code retains its own terms; see [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md) for
notices and release source requirements. Private build dependencies still
need separate access; this license does not make them public.

Thanks to Flutter, VideoLAN/libVLC, vlc_player, shadcn_ui, Lucide,
whisper.cpp, FFmpeg and the other dependencies. Their own licenses and
redistribution obligations continue to apply; see the relevant packages
and [`native/remote_access/LICENSE`](native/remote_access/LICENSE).

### Save external downloads to a source

After a download completes on a configured MCP service, the assistant can use
`external_file_save_to_source(service_id, job_id, file_index, target_instance_id,
folder?, transfer_mode?)`. Enable **source.write** for the target in plugin
management and approve the confirmation card. SMB, WebDAV and SFTP support new
files; existing names get a numeric suffix and are never replaced. `folder` is
relative to the configured source root: omitted means `OpenPlayX/Downloads`,
`""` means the root. Configure an SMB share, rather than only its server.

`transfer_mode: "stream"` (default) passes bytes directly to the source with
backpressure. `"cache"` first downloads to private temporary App storage, checks
available space with a 64 MiB reserve, then uploads the local file. Successful
or cancelled cache jobs delete their temporary files; failed/interrupted cache
files are retained for retry and expire after 24 hours on the next cache job.
The stream mode requires no local file storage. Traffic passes through the App.

Jobs return immediately and expose progress in the chat card. Use `task_get`
with `wait_seconds`, `task_list`, `task_cancel` or `task_retry`. Download requests
use only host-constructed `/files/{job_id}/{file_index}` paths under the configured
service root, preserve reverse-proxy prefixes, and refuse redirects. No token or
file content is passed to the model. `HEAD`, strong ETags, exact byte counts,
`Range` and `If-Range` protect resumed downloads against changed content.

HTTP read interruptions retry from the last delivered byte. Cached downloads
also survive an App restart through `task_retry`; restarted jobs recheck the
service address and source permission. SMB and SFTP reconnect and resume writes within a running task. After process
termination, direct writes start a fresh exclusive destination on retry. WebDAV
destination connection loss requires a fresh upload because portable WebDAV
PUT does not provide an append contract. SFTP uses exclusive destination
creation (a partial file can be visible while writing); errors/cancellation
attempt to remove it. OS suspension pauses App work until the App runs again.

Baidu Netdisk browser authorization, publisher setup and acceptance: [guide](docs/baidu_netdisk_source.md).

Platform Relay configuration is the default for new installations: sign in under Settings → Remote access to subscribe to enabled platform nodes and device-authorized services. Custom imports remain available and take priority until **Use platform default** is selected. Existing imports are preserved. Profiles refresh every minute and retain the last configuration when its freshness timestamp expires. The initial recommended node is fixed until the user changes it; TCP/TLS test results never switch nodes automatically. An empty node pool is shown as unavailable.

Apple TV: an experimental tvOS 0.0.4 IPA is available for re-signing and sideloading. See [installation, build and limits](docs/tvos.md).

Test suites: [`test/`](test/README.md) · [`test_integration/`](test_integration/README.md) · [`test_performance/`](test_performance/README.md). Performance runs require an explicit invocation.
