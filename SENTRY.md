# Sentry diagnostics

Dependencies are pinned to sentry_flutter 10.3.0 and sentry_dart_plugin 3.4.0.
The local [sentry_flutter_tvos adapter](packages/sentry_flutter_tvos/pubspec.yaml)
provides tvOS integration for that SDK version.

## Build and enable

The project DSN (US region) is built in as the default in
`lib/data/diagnostics/diagnostics_bootstrap.dart`. Override it with
`--dart-define=SENTRY_DSN=...`, or pass `--dart-define=SENTRY_DSN=` to build
without diagnostics. Build with values matching the actual artifact, for example:

```sh
flutter build macos --release \
  --dart-define=SENTRY_DSN=https://PUBLIC_KEY@HOST/PROJECT_ID \
  --dart-define=SENTRY_ENVIRONMENT=staging \
  --dart-define=SENTRY_RELEASE=openplayx@0.0.1+1 \
  --dart-define=SENTRY_DIST=macos-arm64-1 \
  --split-debug-info=build/symbols
```

`SENTRY_ENVIRONMENT` defaults to `production` in release builds and
`development` otherwise. `SENTRY_RELEASE` and `SENTRY_DIST` are optional;
when omitted, the application leaves them to the SDK. The release and dist in
the example are placeholders and must match the artifact and symbol upload.

Error reporting is enabled whenever a DSN is configured. There is no runtime
preference, configuration database lookup or Settings switch. Old diagnostic
settings are unused. Missing/invalid SDK configuration or initialization failure
must not prevent application startup. If SDK initialization fails before the
application starts, the bootstrap continues without diagnostics. If application
startup itself fails, the error propagates without starting the application again.

## SDK configuration and reports

The integration follows the [Sentry Flutter basic setup](https://pub.dev/packages/sentry_flutter).
It uses `SentryFlutter.init` with `appRunner`, DSN, environment
and optional release/dist overrides, plus the hook and platform configuration
described below. The main engine initializes the native SDK. Player and background engines skip native
initialization and scope synchronization and use the Dart HTTP transport, so
they do not reinitialize process-wide native state.

The application installs a `beforeSend` hook in
[diagnostics_bootstrap.dart](lib/data/diagnostics/diagnostics_bootstrap.dart).
For each event reaching this hook it asynchronously calls
`AnalyticsService.capture` with a PostHog `$exception` event, passing only the
exception type (falling back to `Exception`) and `engine_role`. The analytics
service applies its own sanitization, context enrichment and readiness checks;
it does not receive the original exception message or stack through this hook.
Feedback uses a separate `beforeSendFeedback` hook that returns the feedback
event unchanged, so user feedback does not produce a PostHog `$exception`.
The error hook returns the original Sentry event unchanged, without filtering or
redacting it. This hook is not evidence that every native crash produces a
matching analytics event.

Caught playback command and metadata batch failures send the original exception and stack via
`Sentry.captureException`, tagged with the engine role. Uncaught errors are
handled by SDK integrations. SDK defaults (including default PII behavior) and
Sentry project-side processing still apply; raw error messages, paths and
breadcrumb data are no longer removed by an application allowlist.

## User feedback

Settings → Application → User feedback opens the SDK's `SentryFeedbackForm`.
The form follows the app language (English, Simplified Chinese, Traditional
Chinese), requires a description, and accepts an optional name and email.
General feedback is not associated with the last error event. Screenshot
capture and automatic Sentry user prefill are disabled. Submission errors keep
the entered text available for retry. When Sentry is disabled, the entry shows
an unavailable message instead of opening the form.

The widget tests use a synthetic DSN and an in-memory transport:

```sh
flutter test --dart-define=SENTRY_DSN= test/features/settings/user_feedback_test.dart
```

These verify navigation, required description, feedback envelopes, submission
failure/retry, and the disabled SDK message. Production feedback ingestion
still needs verification in the Sentry project from an actual application build.

## Platform configuration

### tvOS

When `Platform.operatingSystem` is `tvos`, initialization supplies
[`tvosSentryOptions()`](packages/sentry_flutter_tvos/lib/sentry_flutter_tvos.dart).
Sentry 10.3.0 has no tvOS platform enum, so the local adapter selects the iOS-family
native integration while native contexts retain the tvOS name. Secondary engines
still skip native initialization and scope synchronization as described above.

### Android native crashes

The [application manifest](android/app/src/main/AndroidManifest.xml) explicitly
sets `io.sentry.tombstone.enable` and `io.sentry.tombstone.attach-raw` to `true`.
These settings enable system tombstone reporting on Android 12+ on the next
launch, including the raw tombstone attachment. They supplement the in-process
native crash handler; they are explicit application configuration, not merely
SDK defaults. Verify delivery, attachment contents and native stack readability
on an actual Android release build after a crash and restart.

## Symbols

Run `dart run sentry_dart_plugin` only after the exact release build, with
SENTRY_AUTH_TOKEN, SENTRY_ORG, SENTRY_PROJECT, SENTRY_RELEASE and SENTRY_DIST
provided securely to that process. Add `--dart-symbol-map-path=build/symbols`
for split debug output. Source and source-map upload are disabled by default.
Never pass AUTH_TOKEN as a dart-define. sentry.properties is ignored.
Retain the original artifact, debug files and architecture together. The plugin
does not guarantee that prebuilt libVLC symbols are available or match.

## Verification and remaining acceptance

Run automated tests with `--dart-define=SENTRY_DSN=` to avoid live reporting.
The focused diagnostics suite is:

```sh
flutter test --dart-define=SENTRY_DSN= test/app/diagnostics_test.dart
```

It checks startup with an empty DSN, propagation of application startup errors,
reuse of an existing Sentry client, and original exception messages, stack
locations and engine tags. Capture tests use a synthetic DSN and a no-op
transport without network requests. They do not exercise the bootstrap's
PostHog hook or prove native capture.

For tvOS, follow the toolchain and model preparation steps in
[docs/tvos.md](docs/tvos.md), then run the native plugin smoke entry point:

```sh
flutter-tvos run -d <Apple-TV-simulator-id> -t tool/tvos_plugins_smoke.dart
```

This broader smoke check also requires the other native plugin prerequisites.
Its Sentry portion sends `tvos_native_sentry_smoke` to a local loopback collector
and records `sentry_native_capture` in `tvos-plugins-smoke.json` in the application
support directory. A passing result confirms message delivery through this
integration, not native crash capture or production ingestion.

Live acceptance remains: inspect received events from main/player/background,
check native capture and duplicate reports across engines, offline/restart
behavior, release symbol readability and overhead. Also check the analytics
`$exception` hook and Android tombstone delivery and attachments. Native/libVLC
symbol coverage must be checked on actual builds and devices.
