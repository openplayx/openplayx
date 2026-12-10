# Server environment isolation

Developer mode can select production or `api-local`. The saved selection takes
effect on a full app restart; changing it does not change the running process.
The production directory and keychain names remain compatible with existing
installations. No data or user media files are deleted on a switch.

## Boundaries

| Resource | Production | Test |
| --- | --- | --- |
| First-party API | `api.openplayx.com` | `api-local.openplayx.com` |
| Configuration and library | Existing support directory | Support directory `/environments/test` |
| Artwork cache | Existing cache directory `/artwork` | Cache directory `/environments/test/artwork` |
| OS secure storage | Existing key names | Keys prefixed with `environment.test.` |

Login sessions, space keys and sync outboxes live in the isolated databases.
Custom provider endpoints remain user-configured within the corresponding
environment's configuration database. User-selected media files are external
resources and are not copied or deleted. Filesystem path sharing explicitly
chosen by a user (for example a media folder) is not prohibited.

The global `server-environment.txt` file contains only the next-launch target.
Only startup and the settings selector may access its unscoped root. A player
window inherits the parent engine's active target, including if a different
target has already been saved for the next launch.

## Rules for changes

- Build first-party URLs from `ServerEnvironment.origin`; never hardcode a
  first-party API hostname in a feature, provider or client.
- Use `appSupportDirectory()` and `appCacheDirectory()` for private app state
  and generated caches. Never place sessions or queues in the unscoped root.
- New Keychain usage is restricted to device identity, through its dedicated
  device-only store. Provider credentials, voice keys and temporary Space pairing
  proofs/private keys use SQLite. The shared OS credential store was removed.
- Do not mutate the active environment or implement live switching. Stop all
  app windows and reopen to initialize the chosen environment.
- New external services and native/plugin storage need an explicit isolation
  review. These checks cannot inspect storage inside a third-party SDK or
  prevent code that deliberately constructs a bypass.

## Automated checks

`test/server_environment_architecture_test.dart` scans all App Dart source to
reject new hardcoded API hosts, raw support/cache paths, direct secure-storage
access and unauthorized switching. The existing GitHub CI command
`flutter test test --coverage` includes it automatically.

`test/data/configuration/server_environment_test.dart` verifies pending versus
active targets, restart persistence, data preservation on a round trip, secure
key separation and platform client endpoints. Widget tests verify confirmation,
cancellation and restart messaging. Add equivalent coverage for new platform
clients rather than relying only on the hostname scan.

Run the isolation checks:

```sh
flutter test test/server_environment_architecture_test.dart \
  test/data/configuration/server_environment_test.dart \
  test/features/settings/server_environment_settings_test.dart
```

This is application-level isolation, not OS process/container isolation. The
two environments run under the same OS identity. Third-party telemetry, shared
user media, OS permissions and deliberate developer bypasses are outside these
boundaries.
