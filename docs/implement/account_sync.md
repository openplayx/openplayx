# S1–S3 account sync

Implementation added on 2026-11-28. Requires a compatible OpenPlayX API deployment; source implementation and local tests are not production or physical-device acceptance.

## Using it

1. Open **Settings → Account sync** and sign in with the shared platform account.
2. Enable sync explicitly. Existing local watch records stay unclaimed.
3. Associate a device connection with a new logical source, or an existing source whose server/account namespace/shared root you verified. Keep endpoint addresses, credentials and directory grants on this device. Compatible path protocols may use an explicit root mapping.
4. Sync. Scanned resources register in batches of at most 25 and below the JSON body limit. A second device can associate its own endpoint with the same source and materialize the cached catalog.
5. To import old local watch records, use the separate explicit import action. A nonzero remote baseline/reset is protected; conflicting imports become history/candidates.
6. Watch history is available from movie/file/TV detail actions and Account sync. Restore retains the old point, creates a new server session and uses the existing playback entry.

设备与账号：同步设备独立于 Relay。撤销同步设备不清除共享账号登录；撤销 Relay 不清除同步账号。恢复被撤销的本设备需重新密码登录后显式恢复，旧会话不能自行更换安装 ID 绕过撤销。

## Modules and persistence

| Module | Responsibility |
| --- | --- |
| `data/sync/sync_store.dart` | Account-keyed cache, immutable queued requests, transaction helper and random UUIDs |
| `data/sync/sync_service.dart` | Account checks, incremental pull, config proposals, source/resource identity, catalog projection and playback queue |
| `data/remote_access/relay_subscription.dart` | Shared first-party authenticated transport; fixed origin, no redirects, shared refresh queue and cross-engine refresh lease |
| `features/settings/account_sync_page.dart` | Consent, source association, shared rules/overrides, conflict proposals, devices, history and recovery |
| `features/player/controller/playback_history.dart` | Local checkpointing, cloud session start, 15-second reporting and critical events |
| `features/player/controller/subtitle_controller.dart` | Resolve rules against current tracks; automatic restoration does not save a manual override |

`configuration.sqlite3` adds `account_sync` and `account_sync_outbox`. They are independent of media-cache foreign keys and scan cleanup. Every row is keyed by account. Account changes invalidate in-flight results and are checked again **inside** the serialized authenticated transport before sending a queued operation. Network work never holds a SQLite write transaction.

`library.sqlite3` adds `account_progress` and `account_subtitle_choices` without changing existing progress rows. Queries use the current account's progress; signed-out local records remain local. Account-derived catalog scopes carry the account identity and are hidden for other accounts. Shared manual metadata/artwork is applied as an account overlay over automatic scraping.

The existing layout version stays **5**, because these are additive tables; existing binaries can still open the library. Unsupported pre-v5 libraries are refused and preserved instead of silently erased. Never delete a user's database to bypass this check. A separate explicit importer is required for unsupported older layouts.

## S1 behavior

- Appearance/language, source templates and relative scan rules, hidden flags, manual metadata, artwork intent and subtitle rules use independent cloud documents.
- Configurations take effect after successful online commit. Offline playback continues using cache; temporary subtitle changes are not automatically promoted later.
- A transport retry keeps its exact mutation and baseline. Original baseline values are stored with each proposal; background refresh cannot erase the evidence needed for conflict detection.
- Different-field conflicts can rebase with a new mutation. Same-field conflicts preserve proposals and require a choice. Proposals are stored per mutation so concurrent editors cannot erase one another's pending writes.
- Subtitle order: resource override → confirmed series rule → account default → device fallback. A series choice stores a matching rule, never a track index or another episode's subtitle file.
- Automatic restoration does not persist a resource override. “This resource only” affects the current resource; switching to another video restores the default scope.
- The initial matcher uses reliably reported language attributes. Unsupported bilingual/source/file attributes do not cause a guessed match. S5 subtitle-file transfer is excluded.

## S2 behavior

Keep local IDs; map them to account UUIDs. Account source identity and root mappings are explicit; IP changes do not create a new resource. Metadata association correction updates media grouping without changing resource UID. Different content generations retain independent progress and history.

Cached catalog projection only uses a connection associated on this device. It cannot grant OS directory access or copy credentials. Missing scans and unreachable devices never request account deletion. Confirmed replacement creates a new resource and atomically changes the server's locator; former history stays with the original resource.

Identity remains conservative: there is no automatic whole-video hash, inferred merge by similar filename, or automatic merge of previously duplicated sources. Source association is a user verification of namespace/root, not a claim that the App has cryptographically proven two servers equal. Ambiguous first-offline content records remain local/pending rather than being assigned to a different confirmed generation.

## S3 behavior

- An online start requests a new server epoch and session. Samples capture increasing seq values; retries never invent new seq values or checkpoint IDs.
- Local progress retains its existing resource/session fence. Cloud projection replaces that fence when the player is closed or a restore/reset takes control, preventing late local callbacks from undoing it.
- Cloud heartbeats are coalesced to about 15 seconds. Pause, exit, completion and observed large jumps retain key points. Background callers force checkpointing through the existing lifecycle hooks.
- Before a resource has a cloud UID, first-offline samples are persisted locally. After identity registration they can be registered as an offline session with baseline zero, never bypassing cloud reset/deletion.
- A start whose response is lost is retried exactly. Samples waiting on its epoch are finalized **before their first upload**; later retries preserve the finalized body.
- Old sessions append history but cannot replace the current point. Current sessions can seek backwards.
- Offline candidates require an explicit user decision. History recovery and watched/unwatched/clear operations are version checked, idempotent and allocate new epochs.
- Background pulls do not seek the current player. Runtime leases expire after a crashed player; normal shutdown closes them.

## Validation and delivery

API unit tests and actual workerd SQLite/eviction tests cover the protocol. App tests cover migration, account separation, catalog projection, immutable retries, configuration rebasing, first-offline registration, cursor rollback, subtitle restoration and settings/history interaction. These use synthetic fixtures, mocked HTTP and player backends.

Run relevant Flutter tests and static analysis before packaging; API publication retains both independent coverage gates. Physical iPhone/Android/Apple TV acceptance and production deployment are separate release steps. API must be released before enabling these routes in an installed App.

### Local verification (2026-11-28)

- Full App suite: **840 passed, 6 skipped** (`flutter test --no-pub --concurrency=4`).
- After lint cleanup: **25 sync/account/settings tests passed**.
- `flutter analyze --no-pub --no-fatal-infos`: **no errors or warnings**; 174 informational diagnostics remain, including the current SDK's `material.dart` deprecation and existing style lints. This is not a claim that strict analysis is clean.
- API full suite: **158 passed**, line coverage **99.23%**.
- Actual workerd integration: **75.08%** line coverage, independent 70% gate passed; SQLite account sync and eviction recovery exercised.
- Worker `npm run check`: dry-run passed. Both repositories pass `git diff --check`.
- No production publication, real-account import, or physical-device acceptance was performed.

## Source specifications

- [Background: data and ID audit](https://app.notion.com/p/4264e18f84438100a635db65c788e70b)
- [S1 configuration and preferences](https://app.notion.com/p/4264e18f844381a7b67fd7f33472eb4a)
- [S2 resource identity and source mapping](https://app.notion.com/p/4264e18f844381e7bb41f3f0ff9451ba)
- [S3 resume, history and restoration](https://app.notion.com/p/4264e18f8443818092dff6e715e8a34d)
