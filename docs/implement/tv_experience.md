# Television presentation

The TV presentation lives in the main Flutter application alongside desktop and
mobile. It shares the library/detail controllers, source resolution, playback
session, progress storage, subtitle/audio selection and playback backend. It
does not introduce device synchronization or a separate TV database schema.

## Device selection

`AppExperience.initialize()` runs before app startup. tvOS selects TV directly;
Android queries the runner's UI mode / Leanback feature over
`openplayx/device_experience`. Window width and an attached keyboard do not select
TV mode. `AppExperience(television: ..., child: ...)` allows isolated widget tests.

Preview the TV presentation with a normal development runner:

```sh
flutter run -d macos --dart-define=OPX_TV=true
```

TV uses the shared dark television palette and an embedded player, including in this
desktop preview. Production tvOS builds continue to use the pinned FlutterTV
toolchain described in [tvos.md](../tvos.md).

## Views and focus

- `presentation/shared/adaptations/tv/tv_action.dart`: one focus target per control, visible focus ring,
  single activation for Select / Enter / Space / gamepad A, and automatic
  scroll into view. Long-press repeat events never repeat activation.
- `presentation/shell/navigation/app_navigation.dart`: compact top TV navigation using existing destinations.
- `presentation/library/adaptations/tv/home_tv.dart`: featured real library item when there is no playback history; shelves use
  larger artwork and captions. TV rows eagerly mount the bounded home shelf so
  off-screen tiles remain reachable by directional traversal. Stable item keys
  preserve focused tiles during reorder. Routes retain their scroll position.
- `presentation/library/adaptations/tv/media_detail_tv.dart`: remote-sized detail actions,
  season and episode selection, resource versions and loading feedback.
- `presentation/player/adaptations/tv/player_tv.dart`: remote controls and constrained audio,
  subtitle and speed panels. Desktop/mobile presentation files remain separate.

Navigation only activates on confirmation. In the player, `TvInputMode`
(`presentation/player/state/tv_input_mode.dart`) names what owns the remote, the
upper layer first:

| Mode | Left / right | Up / down | OK | Back |
| --- | --- | --- | --- | --- |
| `locked` | nothing | nothing | nothing | unlocks |
| `modal` (playback error) | focus in the card | focus in the card | focused button | hides controls, then exits |
| `panel` | focus in the panel | focus in the panel | focused option | closes it |
| `scrubbing` (timeline preview) | moves the preview | nothing | seeks once | drops the preview |
| `navigation` (controls shown) | focus; on the timeline starts a preview | focus | focused control | hides controls |
| `viewing` (only the video) | jumps `jumpBack` / `jumpForward` (10 s), controls stay hidden | shows controls, focus on play | play / pause | exits |

Pausing shows the controls with the focus on play, so OK resumes. One press in
`viewing` is one action, taken as the key goes down.
The lengths, the direct control, the boost and the idle time are settings of the
device (Settings › Player, `PlayerPrefs`); the times here are the defaults.
`PlayerPrefs.tvDirectControl` (default on) turns the direct actions off: any key
then first shows the controls. The same happens while media is opening or has
ended, and for left / right when it cannot seek.

`RemoteHold` (`presentation/player/input/remote_hold.dart`) owns the key that is
down. Left or right held in `viewing` jumps 10 s at once, then 30 s
(`tvFastJump`) at 500 ms and every 200 ms after that, from its own timer: the
system's repeats only prove that the key is still down. The hold ends with the
release, another key, the edge of the media, a failed seek, or anything that
leaves `viewing`; without a release it ends 2 s after the last repeat, or after
10 s when the remote sends none. Repeats never seek in the controls or a panel;
on the timeline they move the preview by 30 s, at most five times a second.

Controls that came up by themselves (a title starts, playback resumes) hide after
2 s. Once the viewer moves through them they stay for 15 s without a key
(`tvNavigationHideDelay`), and left / right within the second after they left
bring them back instead of seeking.

Media keys act on playback in every mode except an error or lock and leave the
focus alone: Play and Pause go one way, fast forward / rewind jump 30 s
(`tvFastJump`, repeated while held in `viewing`), Stop pauses at the start, audio
track and captions switch to the next track. Next / Previous do nothing, as there
is no queue. The player always takes these keys, so Android does not pass them on
to other apps. The app has no media session of its own, but the tvOS engine turns
`MPRemoteCommandCenter` commands into the same keys as the button: of two such
play / pause keys within 300 ms only the first counts.

On tvOS a swipe never seeks directly. `TvosRemoteInput` turns finger travel into
`TouchDirectionEvent`s and stops the engine's own swipe repeater, so every other
arrow comes from a UIPress; `remoteKeySource` tells them apart. Until the engine
has acknowledged that configuration the origin is unknown and arrows only show
the controls. A light tap that a remote reports as a UIPress cannot be told from
a click; which remotes do that needs a hardware check.
Circling the clickpad ring does not seek: that is blocked until
[a log from real remotes](../tvos.md#siri-remote-ring-blocked) shows it can be recognized.

Other Back presses close a panel, hide controls, then exit playback. Android
system Back follows the same path. Panels exclude underlying controls from focus
and restore their originating control on close. Exiting playback restores the
detail/home control that launched it. Hidden tabs cannot receive focus.

## Form and navigation focus

TV route scopes let directional traversal return to the parent scope so the top
navigation remains reachable from page content. Each branch also contains its
route semantics barrier; otherwise the nested Navigator hides sibling TV tabs
from the native accessibility tree. TV controls merge their button and focus
semantics into one native target. Selecting a tab retains focus on that tab
until the viewer moves into its content.

Shared text and secret inputs use `TvTextInput` only in TV mode: direction keys
move between controls, while Select / Enter opens or reopens the platform
keyboard. Settings menus move focus to their first option only when opened.
Desktop and mobile keep normal text-editing key behavior. Populated
home shelves autofocus the first recent item when there is no continue-watching
item, so removing a hero action does not leave the page without a focus target.

`test/ui/tv_remote_navigation_test.dart` covers SMB name/address/account/password
traversal, keyboard reopening, native button semantics and all four top tabs
under both iOS and Android platform overrides in TV mode. This is shared-framework
coverage; it does not replace physical Android TV remote acceptance.

## Validation and remaining acceptance

`test/features/player/player_tv_input_test.dart` covers the player's remote modes.
`test/features/tv_experience_test.dart` exercises repeat suppression, focus
restoration after route transitions, seek preview/cancel/commit, panel confinement,
the real in-memory library-to-player flow and Android system Back dispatch.
Existing navigation, source onboarding, media shelf and desktop/mobile player
tests cover shared-view regressions. These tests inject a playback backend.

Physical Apple TV / Android TV remotes, native playback, device UI-mode detection,
overscan and viewing-distance readability still require hardware acceptance.
Source forms and AI/settings pages currently reuse existing pages; TV-specific
onboarding, search, companion-device pairing and voice input are subsequent work.

## Shared television visual language

Android TV and Apple TV use the same Flutter television presentation. Platform
detection and playback adapters do not select different visual themes.

- `presentation/shared/adaptations/tv/tv_style.dart`: 1280-wide logical canvas, 48-unit content gutters,
  16-unit corners, background `#101419`, panel `#202730`, text `#f5f5f7`, muted
  text `#a7abb4`, primary action `#ff9f0a`. `TvViewport` scales the whole Flutter
  presentation so Android density and tvOS resolution produce the same proportions.
- `TvNavigation`: compact top navigation instead of a permanently reserved sidebar.
  Home prioritizes continue-watching shelves, or a featured real library title
  when there is no playback history. Captions sit under the artwork.
- Details use a full-bleed backdrop, a readable left gradient, a bounded title and
  synopsis column, an orange primary play action, then episodes, cast and versions.
- `TvAction`: white focus outline, restrained enlargement, translucent selection,
  and scrolling only when a control is outside its viewport. Confirmation activates
  once; Back restores the originating focus.

Reproducible fixture previews (synthetic artwork, not device/hardware acceptance):

```sh
flutter test test/features/library/media_detail_preview_test.dart \
  --dart-define=OPX_TV=true \
  --dart-define=OPENPLAYX_DETAIL_PREVIEW_DIR=build/reports/tv-refresh/details
flutter test test/features/tv_experience_test.dart \
  --dart-define=OPX_TV_PREVIEW_DIR=build/reports/tv-refresh/native \
  --dart-define=OPX_TV_PREVIEW_ART_DIR=build/reports/tv-refresh/details/art \
  --dart-define=OPX_TV_PREVIEW_FONT=/path/to/a/CJK-font.ttc
```

## Samsung TV (Tizen)

The Tizen runner selects the same `AppExperience.tv` and keeps the same
Dart pages, focus rules, dialogs, and Flutter player controls. The player uses
the Tizen `video_player` implementation and
device identity uses the app-local installation ID.

From the Flutter App directory, build with the vendor SDK on `PATH`. The
wrapper also accepts `FLUTTER_TIZEN` as a path to the CLI.

```sh
tool/build_smart_tv.sh tizen --release --target-arch arm --security-profile PROFILE
```

- **Samsung TV** packages are written to `build/tizen/tpk/`. Use a local
  development profile for test builds and the Samsung signing profile for
  store releases. Flutter-Tizen's TV profile supports `arm` for devices
  and `x64` for supported emulator images when the emulator build uses
  a manifest API version of 8.0 or higher. ARM packaging uses the Tizen
  6.0 ARM sysroot with Clang, CMake, Ninja and Go to build the FFmpeg bridge,
  CPU Whisper and the remote-access core. Set `TIZEN_SDK` to the installed
  SDK directory before building; `tool/tizen/build_native.sh` also accepts
  `ffmpeg`, `whisper` or `remote` to build a single library.
  The Tizen playback plugin uses the system decoder. Embedded SubRip,
  WebVTT, mov_text and ASS/SSA tracks from files and OpenPlayX loopback
  streams use the FFmpeg bridge and Flutter's text captions. External and
  generated SRT/WebVTT captions use the same renderer. VLC/mpv and bitmap
  subtitle rendering need Tizen playback adapters. The Tizen media plugin
  requires a physical TV for playback.

## LG TV (webOS)

The webOS runner in `webos/` also selects `AppExperience.tv`. LG's
[flutter-webos](https://github.com/lg-flutter-webos/flutter-webos) SDK supports
webOS 26 (Re:New) and later. It uses Flutter 3.47.9, so shared Dart code must
keep compiling with that version.

Build on x86-64 Linux, for example in LG's
[Dev Container](https://github.com/lg-flutter-webos/devcontainer), with webOS
NDK 11.4.0 for webOS 26 and Go on `PATH`. Installing the NDK requires accepting
the LG SDK License Agreement. Set `WEBOS_FLUTTER_NDK_ENV` to the NDK's
environment file; the Dev Container already does.

```sh
tool/build_smart_tv.sh webos --release
```

- The package is written to `build/webos/arm/release/ipk/`. Its version comes
  from `pubspec.yaml`.
- `tool/webos/build_native.sh` builds SQLite, the FFmpeg bridge, CPU Whisper and
  the remote-access core. It accepts `sqlite`, `ffmpeg`, `whisper` or `remote` to
  build a single library. flutter-webos leaves out Dart native assets, so
  `webos/runner/main.cc` loads the bundled SQLite before Dart starts.
- `WebosVideoPlatform` adapts LG's `video_player`: it scales the video area to
  the television canvas and ignores the unsupported player volume. The remote
  controls the television's volume. Text subtitles use the same renderer as
  Tizen. Audio track selection is not available.
- Back arrives as Escape. `RemoteBack` leaves one page at a time and asks webOS
  to confirm the exit on the first screen.
- Jenkins (`openplayx/webos-armv7`) publishes the package with the nightly and
  every release on GitHub as a developer preview.
- LG has no simulator for Flutter apps. Playback needs a television in
  Developer Mode. Apps for LG Seller Lounge must use an NDK version `X.0.0`,
  unless LG agreed otherwise.

## Vega OS (Amazon's new Fire TV system)

The app runs on the Vega Virtual Device (64-bit ARM, on a Mac with Apple
silicon). The 32-bit package for Fire TV sticks builds and passes Amazon's ABI
validation. Its engine, app code and libmpv ran in a 32-bit container, but the
package has not been tried on a stick.

```sh
tool/build_smart_tv.sh vega            # both; or: vega aarch64, vega armv7
vega virtual-device start
vega device install-app -d VirtualDevice --packagePath build/vega/vpkg/openplayx_aarch64.vpkg
```

- The build needs the Vega SDK (`~/vega` by default) and Docker. The first run
  calls `tool/vega/build_native.sh` for FFmpeg, libmpv, SQLite, the remote-access
  core and Whisper; armv7 is cross-compiled. Packing runs Amazon's ABI validation.
- Flutter publishes no release engine for embedders. The packages use the builds
  of the unmodified engine by `ardera/flutter-ci`, pinned in
  `tool/vega/engine.sha256`. Upgrading Flutter needs the new release's checksums.
- Jenkins builds both packages with the nightly and every release
  (`openplayx/vega`) and publishes them on GitHub as a developer preview.
- `vega/runner` hosts Flutter's embedder engine: `vega_window` has the window,
  OpenGL ES and keys, `flutter_host` the engine and lifecycle, `video_outputs`
  the native side of media_kit_video, and `audio_output` plays for
  `tool/vega/ao_vega.c`, libmpv's audio output for Vega.
- Vega ends an app that loads a system library outside its public list, such as
  GIO, libstdc++ or PulseAudio. The native libraries therefore link their
  runtime statically, and `lib/platform/vega` replaces path_provider and
  package_info_plus.
- Vega drops stderr. The runner keeps it in `/data/stderr.log` and logs it at the
  next start; the log of an app's first seconds can be missing.
- libmpv decodes in software. The virtual device's GPU cannot read 16-bit integer
  textures, so there, and only there, 10-bit video is converted to 8-bit.

Missing:

- A test on a real stick: graphics, sound, remote, speed and memory. On the virtual
  device the app takes about 320 MB while playing 1080p.
- The system keyboard is not connected, so text fields cannot be filled in.
  Joining a space by QR code needs no typing.
- Hardware decoding, HDR, surround sound, an app icon, in-app purchases and the
  store release. The API has no `vega` update channel.
