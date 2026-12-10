# S1–S3 account sync

> 当前身份入口（2026-11-30）：邮箱登录、注册与退出统一位于同步空间管理。Remote Access 不提供独立账号入口，不再用未关联 Space 的旧账号会话登记 Relay 设备；空间设备登记统一使用 `/v1/spaces/devices/register`。匿名 Space 和已关联 Space 的邮箱身份均可自动获取空间服务。退出已配对空间后保留的旧邮箱不会接管远程访问。本文早期版本记录中的独立 Relay 身份描述不再代表当前行为。


Implementation added on 2026-11-28. Requires a compatible OpenPlayX API deployment; source implementation and local tests are not production or physical-device acceptance.

## Shared settings navigation (2026-12-10)

Space management has five permanent destinations: overview, devices and viewing
groups, shared content, connections, and account/recovery. The overview shows
background sync state and outstanding data without manual sync/pause buttons.
Upload counters and the coverage explanation expand in place under Sync details.
Devices are grouped on one page; device details and group/revoke actions use a
dialog. Shared content includes source rules and a searchable, paged resource
list, with history opened from a resource. Connections expand to show their
services; unassigned services remain visible, and diagnostics expand in place.
Account technical details are collapsed under Advanced. Admin-only sections and
other devices remain protected when cached roles change. Login, pairing,
recovery and quota enrollment remain contextual workflows.

## Device identity and enrollment (2026-12-10)

Device registration sends both the existing local random `installId` and an
optional app/environment-scoped HMAC of the system identifier: IDFV on iOS and tvOS,
IOPlatformUUID on macOS, ANDROID_ID on Android/Android TV, MachineGuid on Windows,
and machine-id on Linux. On iOS/tvOS, the derived ID is retained in a dedicated,
device-only, non-synchronizing Keychain item. Its initial seed is the existing
IDFV-derived key, so upgrading preserves the current server record. Later reads
reuse the saved key even if IDFV changes after reinstall, when the OS retains
that Keychain item. Keychain access is restricted to device identity;
Space pairing proofs and temporary private keys are stored in SQLite. No Keychain access is
introduced on Android, macOS, Windows, Linux or Web by this identity flow.

A locked/unavailable Keychain is never treated as empty and never overwritten.
Failed reads/writes, or an empty Keychain with unavailable IDFV, use the existing
local installation alias for that attempt; persistence is retried later.
tvOS reads IDFV through TVServices' native channel, registered in foreground and
background engines, rather than relying on the iOS-only device_info_plus plugin.

Cloud/preset connection credentials and custom voice API keys use local SQLite.
There is no legacy Keychain lookup or migration for these values: old cloud/preset
references require reauthorization and old voice keys require re-entry. Recovery
keys are also SQLite-only; legacy Keychain recovery-key migration was removed.
This removes App access to those old entries, without deleting entries already
present in a user's system Keychain.

Pairing proof and private-key seed are stored under the device-local
`sync_space_pairing_secrets` namespace. Start retries reuse the exact proof and
public key after restart. Claim commits the Space key, authenticated session and
temporary-data cleanup in one SQLite savepoint; failures roll back for retry.
Cancel clears local state before the network call, including in-flight starts.
Expired/partial material is removed on access or coordinator startup. No pairing
secrets enter QR codes or sync documents. Old Keychain-only unfinished pairings
are discarded locally and must be restarted; no compatibility reads occur.

The API matches either alias so upgrading does not allocate another device.
Unknown devices register automatically while capacity remains. On `device_limit`
or a revoked identity, setup opens a device enrollment screen. It reads dynamic
capacity from the server and requires explicit selection/confirmation to replace
a device; recent administrator authentication is required. Reauthentication uses
email/social sign-in or the same Space's recovery key. Replacement requests are
persisted for exact retry after a lost response. Revoked devices are excluded
from active device/watch-group lists; viewing history remains intact.

Deploy the compatible API before releasing this client: device endpoints strictly
validate fields. Physical-device acceptance must cover reinstall, multiple same-
model devices, revoked sessions, and system-ID lookup failures on each platform.

Platform coverage is enforced by `core/app_platform.dart` and exhaustive identity
source/read switches. An unknown runtime OS raises `UnsupportedError` rather than
silently dropping to the installation alias. The Web scaffold explicitly uses a
local installation ID; it does not claim a persistent browser hardware identity.
iPadOS shares the iOS policy, and Android TV shares the Android policy.

`test/architecture_test.dart` discovers targets independently from Flutter's
`.metadata` and native runner projects, including custom tvOS runners. Every target
must appear in the platform catalog. `device_identity_platform_test.dart` maintains
separate fixtures for every catalog entry and every identity source, exercising
valid values, unavailable lookups, stable fallback and invalid placeholder IDs.
It also verifies that adding a synthetic new runner or metadata target fails the
coverage gate. New custom runner formats must extend discovery and its tests.
These checks run in the existing CI unit-test suite (`flutter test test`).

Device QR approval and Connector binding entries depend on the confirmed Space
administrator role, regardless of anonymous, email or social login. Device pairing
lookup/approval/rejection uses the current authenticated account while creation
and joining keep their dedicated Space transport. Approval seals the key using
the resolved Space ID and rejects an account change during preparation.

## Space architecture boundary (2026-12-01)

Connector folder sharing (2026-12-02): an administrator's explicitly selected
folders publish relative `scan_roots` in the service's stable source document.
Other Space devices automatically create the connection only when the matching
enabled Connector service is present in their authenticated directory. Routes
come from that directory, and passwords are opened from its Space-sealed service
account; neither endpoint nor plaintext credentials are copied through source
configuration. Hidden and locally removed sources remain excluded. Projected
folders reuse the shared media catalog without starting a directory scan; empty
folders are represented too. Watching groups continue to isolate progress.

Screens and feature controllers use `capabilities/space/space_model.dart` through
`LibraryService.space`. They must not import or export `data/sync/`, access sync
tables, call the transport, or handle Space keys. `test/architecture_test.dart`
enforces the dependency boundary for both imports and exports.

`SpaceModel` exposes business operations and detached, recursively read-only data
snapshots. It forwards data/status change notifications without exposing the
coordinator, store, identity manager or authenticated transport. Device setup,
recovery, pairing verification and Connector key envelopes belong to this layer;
screens own input, confirmation dialogs, navigation and polling lifetimes.
Connector approvals capture their model and Space, so confirmation after an
identity switch cannot approve a binding in a different Space.

`LibraryService` privately owns `AccountSyncService`, creates the Space model and
detaches it before closing the coordinator. Background library workers apply
shared catalog/progress through explicit library operations. The coordinator
continues to upload, pull and project shared changes without any screen dependency.

Ordinary Space writes end at the local commit. Playback start/progress, shared
configuration, subtitle rules, watch-state changes, history restore, imports,
source connections, directory scans and replacement requests never wait for the
central service. `SpaceModel` calls the local command API in
`data/sync/sync_local_data.dart`; the architecture test rejects direct calls to
transport/upload APIs from that command file and from the model's ordinary writes.

The background uploader sends durable pending configuration and data commands,
and derives source/catalog updates from persisted connections and scan results.
A failed upload preserves the local save and retry identity across restarts.
`config_remote` keeps the confirmed baseline separately from the local `config`
projection. Pending progress actions likewise protect local values from incoming
pulls. Ordinary concurrent edits resolve automatically by their effective operation
clock; an older write is acknowledged and removed from the queue, with the
server winner projected locally. Space settings no longer asks the user to choose
between local and cloud values.

Only identity and authorization operations, such as Space creation/recovery,
pairing, Connector approval and device revocation/reactivation, wait for remote
confirmation. Explicit refresh/history browsing may fetch remote data, but a
post-edit UI refresh reads the local model. The existing playback protocol upload
helpers remain internal to the data layer; foreground playback uses the local
session/queue API rather than its online lookup path.

## Operation clocks and automatic resolution (2026-12-01)

Every ordinary edit keeps an operation ID and its original device timestamp.
The local commit returns before clock or data requests. A fresh online edit
asynchronously obtains `/v1/data/clock` with a stable `clock_<operationId>` request
ID; the result is bound to the authenticated device. If the clock cannot be
obtained within two seconds, the original device time remains the fallback.
A reachable clock-service failure may request server time atomically in the data
transaction (`prefer_server`). That clock is persisted under the same operation
ID, so batching or retrying it cannot assign a newer time.

A restarted queue never probes for fresh time merely because it is now online.
Pending writes freeze their wire clock before sending data. Server replay lookup
precedes clock selection, and returns the original committed result when a reply
was lost. Existing legacy queue entries use their persisted creation time; legacy
requests that already committed can replay with clock metadata without executing
again. API deployment must precede the corresponding App release.

The public `writeClock` contains `id`, UTC epoch milliseconds `time`, and `source`.
`source=local` accepts the supplied device time, including incorrect future times.
`source=server` must match the device's issued clock. `prefer_server` is a request
policy; committed clocks are always local or server clocks. Equal timestamps use
the random operation ID as a fixed tie-breaker, independent of delivery order.

Configuration has per-field `fieldClocks`, including deletion tombstones.
Existing fields without clocks inherit their last server update time. Playback
position, duration and completed state form one timestamped snapshot. Newer
reports may override watched/clear/restore actions regardless of session age,
epoch or sequence ordering; session ownership and sample-ID deduplication remain
enforced. Scan availability observations carry their completed scan's clock and
preserve resource/generation identity. Version counters remain useful for change
feeds and caching, but do not choose a winner for timestamped ordinary writes.
Legacy clients retain their original version protocol until upgraded.

## Using it

1. Open **Settings → Account sync**, confirm sharing consent, then create an anonymous space, join one from a new device, recover with a key, or optionally use the existing email account.
2. Enable sync explicitly. Existing local watch records stay unclaimed.
3. Associate a device connection with a new logical source, or an existing source whose server/account namespace/shared root you verified. Keep endpoint addresses, credentials and directory grants on this device. Compatible path protocols may use an explicit root mapping.
4. Sync. Scanned resources register in batches of at most 25 and below the JSON body limit. A second device can associate its own endpoint with the same source and materialize the cached catalog.
5. To import old local watch records, use the separate explicit import action. A nonzero remote baseline/reset is protected; conflicting imports become history/candidates.
6. Watch history is available from movie/file/TV detail actions and Account sync. Restore retains the old point, creates a new server session and uses the existing playback entry.

设备与账号：同步设备独立于 Relay。撤销同步设备不清除共享账号登录；撤销 Relay 不清除同步账号。恢复被撤销的本设备需重新密码登录后显式恢复，旧会话不能自行更换安装 ID 绕过撤销。

## 免邮箱同步空间（2026-11-29）

新用户无需注册邮箱或密码。创建空间后显示恢复密钥，用户自行保存。新设备选择“新设备加入”，显示 5 分钟有效的二维码和 10 位配对码；已有设备选择“连接新设备”，扫码或输入配对码，核对设备名称和屏幕配对码后明确批准。申请被批准前不能读取共享配置。关闭配对页会取消申请，迟到响应不会激活已取消身份。

二维码仅含配对码，不含恢复密钥、join proof、访问令牌或刷新令牌。Android、iOS、macOS 可在 App 内扫码；电视、Linux、Windows 使用手动配对码。摄像头拒绝授权时保留手动输入。摄像头原生权限和真实扫码仍需真机验收。采用 [mobile_scanner](https://pub.dev/packages/mobile_scanner) 与 [qr_flutter](https://pub.dev/packages/qr_flutter)，tvOS 不引入原生摄像头插件。

恢复密钥使用 `OPX1.<space UUID>.<256-bit secret>` 格式。恢复密钥的 secret 存入本机 `configuration.sqlite3` 的 `settings` 表，命名空间为 `sync_space_recovery_keys`；创建、恢复和更换密钥的待重试证明也使用此存储。配对证明继续通过 `SourceSecureStore` 使用系统安全存储。读取旧恢复密钥时先提交 SQLite 副本，再删除系统存储旧条目；删除失败保留清理标记，后续重试，不影响已迁移密钥的读取。会话令牌仍沿用现有 SQLite 会话机制，不能据此声称整个本机数据库已加密。首次创建或恢复的网络重试保留原始请求 ID 和证明，避免重复创建空间。

已配对设备可显式更换恢复密钥，旧密钥立即失效，已配对设备继续使用。App 在线核对密钥版本，不把其他设备已更换的旧本机密钥展示为当前密钥。普通配对不分发恢复密钥。所有设备与恢复密钥都丢失时无法找回；未绑定邮箱，不存在邮件找回流程。

匿名会话使用独立 `sync_space` 命名空间，只授权同步服务，不获得 Relay、账号管理或其他产品权限。资料库进度、字幕选择、外观及同步缓存随当前数据身份隔离；邮箱平台会话保留，切换身份不合并历史。断开空间会暂停同步、撤销本机会话并保留该空间的本机缓存。邮箱登录仍可作为原有同步方式；匿名空间与邮箱账号的绑定/合并未在此版本自动执行。

API 统一使用 `/v1/sync`，按 `identity`、`devices`、`settings`、`catalog`、`playback` 分类（旧 `/v1/sync-space` 等 URL 已移除），通过 `SYNC_IDENTITY` / `SyncIdentity` 和追加的 `v5-sync-identity` migration 持久化身份、配对及加密重放结果。仍使用现有 `SYNC_ACCOUNT` 处理 S1–S3 数据，无需修改已有邮箱账号记录。发布时必须先部署 API 的新绑定与迁移，再发布 App。

### 本次验证记录（2026-11-29）

- App 全量回归：847 项通过、5 项跳过。
- 恢复密钥版本完善后的同步／账号专项：36 项通过；最后的空值与格式整理后，11 项新增身份／页面用例再次通过。
- `flutter analyze --no-pub --no-fatal-infos` 无错误或警告；当前工作区仍有 209 条信息级诊断，包括 SDK `material.dart` 弃用和现有风格提示，严格分析不是零诊断。
- API 完整单测：165 项通过，行覆盖率 99.24%；实际 workerd 集成行覆盖率 76.84%，独立 70% 门禁通过。
- Worker dry-run 和两仓库 `git diff --check` 通过；iOS/macOS 摄像头权限 plist 与 entitlement 语法校验通过。
- 未执行生产部署、真实账号导入或摄像头真机扫码验收。App 工作区原有的其他改动保留。

### 路由整理（2026-11-29）

App 的公开 HTTP 路径集中在 `data/sync/sync_routes.dart`：匿名空间 `/identity/spaces`，匿名会话 `/identity/sessions`，密钥 `/identity/recovery`，设备配对 `/devices/pairings`，配置 `/settings`，目录 `/catalog`，播放 `/playback/resources`，统一以 `/v1/sync` 开头。设备管理与增量仍为 `/devices` 和 `/changes`。

旧公开 URL 不再可用，没有兼容别名。现有本机队列记录保留领域操作名，在发送时生成新 URL；操作 ID、基线、正文和私有服务端幂等标识不改变。App 与 API 需配套发布，邮箱账号继续独立于 `/v1/auth`，其路径已按 registrations/sessions/accounts/passwords 分类；Relay 不变。

## Modules and persistence

| Module | Responsibility |
| --- | --- |
| `data/sync/sync_store.dart` | Account-keyed cache, immutable queued requests, transaction helper and random UUIDs |
| `data/sync/sync_service.dart` | Account checks, incremental pull, config proposals, source/resource identity, catalog projection and playback queue |
| `data/remote_access/relay_subscription.dart` | Shared first-party authenticated transport; fixed origin, no redirects, shared refresh queue and cross-engine refresh lease |
| `presentation/settings/account_sync_page.dart` | Consent, source association, shared rules/overrides, conflict proposals, devices, history and recovery |
| `capabilities/playback/controllers/playback_history.dart` | Local checkpointing, cloud session start, 15-second reporting and critical events |
| `capabilities/playback/controllers/subtitle_controller.dart` | Resolve rules against current tracks; automatic restoration does not save a manual override |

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


## 统一空间归属

同步服务与 API 统一使用 spaceId。邮箱账号是空间的可选关联；App 通过 /v1/sync/spaces/current 获取可信映射，升级时复制本地缓存、离线队列及历史到空间分区，完成标记支持中断重试和重新登录。保留旧缓存作恢复副本，发生目标冲突时停止。同步空间页面提供关联邮箱入口，需最近一次邮箱登录和当前有效设备的双重证明；账号已有其他空间时不自动合并。API 表结构及物理存储寻址迁移见 ../api/docs/storage.md（同级 API 仓库）。

## 来源连接同步与端到端加密（2026-11-30）

启用同步后，SMB / WebDAV / FTP / SFTP 连接自动进入空间，无需手动“关联来源”；其他设备自动创建同一连接。已有相同服务器与账号的本机连接会被复用，不会重复创建。本地文件夹、OAuth 网盘、媒体服务器和 Connector 提供的来源不参与。连接信息（类型、地址、用户名、域、浏览方式）以明文同步；密码只以空间密钥加密后的形式同步，API 无法解密。双方以“上次一致状态”判断方向：本机修改上传，远端修改应用，同时修改以空间为准。某设备删除已同步连接只影响该设备，不删除空间和其他设备上的连接。实现见 `capabilities/sources/source_space_sync.dart`。

空间密钥（32 字节随机值）由设备生成，保存在本机 SQLite（与恢复密钥同级，恢复密钥本身即可解开它）。分发方式：

- 创建空间：API 只收到由恢复密钥派生的认证值，以及用恢复密钥派生的另一把密钥加密的空间密钥备份。恢复时先认证、再在本机解开备份。
- 配对：新设备生成 X25519 密钥对，公钥放进二维码。已有设备扫码后直接拿到公钥（与 API 转发的公钥比对，不一致即终止），将空间密钥加密给它。手动输入配对码时，两端显示由公钥计算的 6 位安全码供核对。
- 已在空间但没有密钥的设备：账号同步页显示“从已有设备获取”，再走一次配对。
- 旧空间升级：持有恢复密钥的设备在同步时登记空间密钥，并用同一恢复密钥轮换为派生认证值和备份。用户保存的恢复密钥保持不变。旧客户端恢复时先尝试派生值，失败后回退为原值。

加密原语见 `data/sync/space_crypto.dart`：HKDF-SHA256、AES-256-GCM（附加数据绑定空间、来源与密钥 ID）、X25519。API 侧新增 `/v1/spaces/keys/establish`（首个登记者胜出）、配对 `publicKey` / `keyEnvelope`、创建与轮换的 `keyId` / `keyBackup`，以及来源配置文档的 `connection` / `secret`。

已知限制：停用设备后不会轮换空间密钥（被停用设备已无法访问 API，但仍持有旧密钥）；仅以邮箱会话使用同步的设备不获取空间密钥，只同步连接、不同步密码。
