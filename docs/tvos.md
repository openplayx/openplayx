# Apple TV (tvOS) — v0.0.5

TV-specific Flutter presentation and remote navigation are documented in
[Television presentation](implement/tv_experience.md), including desktop preview
and the boundary between widget coverage and physical-device acceptance.

The dedicated tvOS runner reuses the OpenPlayX Dart app. Minimum OS: **tvOS 17**,
ARM64. Flutter upstream does not support tvOS; this target uses FlutterTV CLI
1.12.2, commit `1540a52432331d9bf998a51f34eb2d006ef362f6`, Flutter 3.50.1,
Dart 3.14.0 and Xcode 27.2.

## Included functionality

- Device registration reads native IDFV through TVServices, derives a tvOS- and
  environment-scoped ID, and uses the shared registration/quota replacement flow.
  The derived ID is retained in a dedicated device-only Keychain item with iCloud
  sync disabled; later reads reuse it even when IDFV changes. If secure storage
  is unavailable, or no saved identity/IDFV is available, the local installation
  ID remains the fallback. Physical-device reinstall acceptance is still required.

- TVVLCKit 3.7.3 playback, the package-ffmpeg FFmpeg 9.1 codec set and sing-box
  1.12.12 remote-access core.
- Native Sentry Cocoa 9.32.0 and PostHog iOS SDK 3.98.2 adapters. Neither is
  disabled by build defines. Sentry maps tvOS to its Darwin/iOS native integration
  because its Dart platform enum has no tvOS value; Cocoa supplies tvOS contexts.
  PostHog events, identity/session and errors use its official tvOS SDK. Upstream
  iOS-only replay, surveys and push APIs are not advertised as tvOS features.
- Native ASWebAuthenticationSession nearby-device authentication, using the
  existing OAuth state/PKCE checks and publisher client configuration. Apple TV
  does not provide an embedded browser. Provider acceptance requires configured
  publisher client IDs and a nearby device; it is not verified by the smoke test.
- A remote-compatible native file/folder picker for real app-owned local files.
  tvOS does not expose iPhone's system document picker or unrestricted storage.
- Audio recording through record_ios 1.2.0's native AVAudioRecorder/AVAudioEngine
  implementation, with Apple's Continuity device picker before voice recording.
  Connect a compatible iPhone/iPad microphone. This does not access the Siri
  Remote's private Siri microphone stream. iPhone speaker-route/muted-interruption
  flags have no tvOS equivalents; TV audio output remains system-managed.
- BGTaskScheduler processing with an independent Flutter engine and metadata
  queue dispatcher. Foreground metadata continues immediately; unfinished work
  is scheduled on suspension. The OS controls execution and expiry. The simulator
  returns background scheduling unavailable, so OS-launched background execution
  remains a physical-device acceptance item.
- whisper.cpp 1.9.5 with Metal, Core ML and Accelerate compiled for tvOS. Device
  builds enable Metal. MTLSimDevice traps on Whisper weight buffer uploads, so
  simulator builds use Core ML/CPU instead. CUDA/Vulkan are not Apple TV backends.
- Speech models use the shared on-demand download flow. Fresh installations
  select tiny but do not install or download weights until the user requests it
  in Settings → Subtitles → Speech recognition. Downloaded models are verified
  and can be used offline. Neither tiny nor its optional Core ML encoder ships
  in the app; whisper.cpp falls back to Metal/CPU without a Core ML encoder.
  tvOS may purge cached models; a missing model requires another user download.

- Native StoreKit purchases through `packages/in_app_purchase_storekit_tvos`, the
  tvOS build of in_app_purchase_storekit 0.4.17. Dart keeps using `in_app_purchase`
  as on iOS (flutter-tvos reports `TargetPlatform.iOS`); tvOS uses the `apple`
  billing provider with the same bundle ID and server-created purchase intents.
  The App Store's subscription-management and offer-code sheets do not exist on
  tvOS. Sandbox purchase, restore, renewal and refund on Apple TV are unverified.

Physical Apple TV installation, OS-scheduled task execution, nearby-device OAuth,
Continuity microphone capture and physical remote interaction remain unverified.
The APIs and plugins are compiled and wired; this is not a claim of hardware tests.
Continuity input requires Apple TV 4K (2nd generation or later), tvOS 17+, and a
compatible iPhone/iPad with iOS/iPadOS 17+.

## Downloads and signing

GitHub Releases offers the normal `*-tvos-arm64-*.ipa` for user re-signing and
`*-tvos-appstore-arm64-*.ipa`, exported with a verified Apple Distribution
signature and App Store profile. The latter is for Apple distribution and cannot
be installed merely by tapping a download link. It is not an ad-hoc profile for
arbitrary devices, and an exported IPA alone is not a public TestFlight release.

The build first compiles an unsigned staging app, then signs during App Store
export. `codesign --verify --deep --strict` and the Apple Distribution authority
are checked on the actual exported IPA. Before export, linker-generated ad-hoc
framework signatures are normalized to their Info.plist identifiers; otherwise
Sentry’s static resource framework can pass local verification but fail Apple’s
upload validator. No tester invitations or notifications
are sent by the signing script.

The Jenkins tvOS target continues after signing: it uploads the archive to App
Store Connect, waits for the exact tvOS version/build number to finish processing,
and submits it to external TestFlight review when eligible. The build number comes
from Jenkins, so retries produce distinct uploads. Apple review may remain pending;
the manifest records the platform, public invitation URL, expiry and current state.
The app declares `ITSAppUsesNonExemptEncryption=false` as instructed by its owner.

## Reproduce

Sibling FFmpeg, Whisper and SMB checkouts are required as described in README.
Use the pinned FlutterTV toolchain above, CocoaPods, CMake, pkg-config, Go, Python,
OpenSSL and Xcode with tvOS SDKs.

```sh
bash tool/prepare_tvos_licenses.sh
FLUTTER_TVOS_BIN=/path/to/flutter-tvos/bin/flutter-tvos \
OPX_TVOS_SIGNING_BUNDLE=/private/path/asc-api-bundle.zip \
bash tool/build_tvos.sh
```

Omit the credential variable to build only a re-signable IPA. Credentials are not
committed or embedded. Outputs go to `build/tvos-artifacts/`, outside FlutterTV's
asset staging tree. The script rejects an IPA with an invalid Payload layout,
missing native bridges or non-tvOS frameworks. Build source is `lib/main.dart`.

## Verification

`tool/tvos_smoke.dart` exercises SQLite/cache, VLC decode/pause/seek/resume,
FFmpeg probe/snapshot and remote-core lifecycle. `tool/tvos_plugins_smoke.dart`
checks native services and file-picker registration, authentication URL validation,
WAV encoder availability, on-demand model download, offline model reuse, backend reporting,
real transcription and native Sentry/PostHog capture into a local HTTP collector.
It explicitly downloads tiny from the model CDN if absent, then reopens the model
store with networking disabled and transcribes locally. No Core ML model is
required. It does not contact production telemetry or authorize a real cloud account.
Hardware-dependent checks are reported explicitly, not fabricated as passed.

```sh
flutter-tvos run -d <Apple-TV-simulator-id> -t tool/tvos_plugins_smoke.dart
```

`tool/tvos_billing_smoke.dart` checks that the native StoreKit plugin answers
(`isAvailable` and a product query) without purchasing or signing in. The simulator
has no StoreKit configuration, so an unknown-product response is the expected pass.

Reports are written under `Library/Caches/OpenPlayX/`. tvOS may purge configuration,
indexes and generated artifacts in that directory; use server sources as the
recoverable source of media.

## Sources, licenses and models

Native adapters preserve upstream licenses in their package directories. Runtime
license copies are generated into the tvOS license resource bundle and sideload IPA
by `prepare_tvos_licenses.sh`, without downloading model weights. App and exported
IPA checks reject bundled Whisper weights or Core ML models, including stale build
resources. Runtime model URLs, sizes and SHA-256 checksums are pinned in
`lib/capabilities/speech/asr_model_store.dart`. Downloads occur only on explicit
user action; installed files stay local for offline use. Existing installed models
are preserved across upgrades. Core ML encoder downloads are not currently part
of the shared model catalogue; the compiled engine supports operation without one.

- Model source: https://huggingface.co/ggerganov/whisper.cpp ; OpenAI Whisper weights
  retain their upstream MIT terms: https://github.com/openai/whisper .
- TVVLCKit source: https://code.videolan.org/videolan/VLCKit/-/tree/319ed2c0
  and https://code.videolan.org/videolan/vlc/-/tree/79128878 .

## TestFlight installation

The tvOS 0.0.4 (4) archive was uploaded to App Store Connect on 2026-11-22.
Upload success is separate from processing, export compliance and beta review;
check TestFlight before announcing that a build is installable.

For the existing public group, use https://testflight.apple.com/join/qFCPsKf4.
Install TestFlight on an iPhone/iPad and the Apple TV, using the same App Store
account. Accept the invitation on the iPhone/iPad, then open TestFlight on the
Apple TV and install OpenPlayX when an eligible tvOS build is available. An email
invitation instead supplies a redemption code for TestFlight’s Redeem screen.
The current TestFlight client requires tvOS 18+, even though the app targets
17+. See [Apple’s installation instructions](https://testflight.apple.com/).
