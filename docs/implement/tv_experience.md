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

- `ui/tv/tv_action.dart`: one focus target per control, visible focus ring,
  single activation for Select / Enter / Space / gamepad A, and automatic
  scroll into view. Long-press repeat events never repeat activation.
- `app/app_navigation.dart`: compact top TV navigation using existing destinations.
- `features/library/view/home_tv.dart`: featured real library item when there is no playback history; shelves use
  larger artwork and captions. TV rows eagerly mount the bounded home shelf so
  off-screen tiles remain reachable by directional traversal. Stable item keys
  preserve focused tiles during reorder. Routes retain their scroll position.
- `features/library/view/media_detail_tv.dart`: remote-sized detail actions,
  season and episode selection, resource versions and loading feedback.
- `features/player/view/player_tv.dart`: remote controls and constrained audio,
  subtitle and speed panels. Desktop/mobile presentation files remain separate.

Navigation only activates on confirmation. Player arrows move focus; left/right
on the focused timeline preview a seek, confirmation commits, and Back cancels.
Other Back presses close a panel, hide controls, then exit playback. Android
system Back follows the same path. Panels exclude underlying controls from focus
and restore their originating control on close. Exiting playback restores the
detail/home control that launched it. Hidden tabs cannot receive focus.

## Validation and remaining acceptance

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

Android TV and Apple TV use the same Flutter television presentation. LG webOS
and Samsung Tizen use the same hosted/packaged LAN-player assets, with the same
visual contract. Platform detection and playback adapters do not select different
visual themes.

- `ui/tv/tv_style.dart`: 1280-wide logical canvas, 48-unit content gutters,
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
- `capabilities/web_playback/web_playback_tv_assets.dart` and
  `webos/launcher.css` use the same color and geometry values. Both TV web clients
  share the same details scene and Back/seek/focus logic. CSS remains compatible
  with Chromium 79; only platform API calls and connection transport differ.

The web clients display artwork and metadata supplied by the host. The artwork
endpoint accepts only a shared resource ID and a poster/backdrop type, requires
browser pairing or packaged-TV authentication, and never exposes upstream URLs,
source credentials or local paths. Unavailable artwork keeps a neutral placeholder.
LG/Samsung still use the existing desktop-host connection and direct-play support;
visual parity does not imply native Flutter feature parity.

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

The browser smoke flow covers both hosted LG and packaged Samsung paths, including
pairing, opening details, playing, previewing/committing a seek, returning to details,
and returning to the original tile. Real LG/Samsung devices and physical remotes
still require hardware acceptance.
