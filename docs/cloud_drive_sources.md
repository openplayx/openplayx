# Cloud drive sources / 云盘来源

Implementation: 2026-11-17. Account acceptance is pending. These are built-in
source adapters, accessed through the existing source/library AI tools.

## User setup / 用户配置

- **坚果云 / Jianguoyun**: Sources → Add → WebDAV → preset 坚果云.
  The default endpoint is `https://dav.jianguoyun.com/dav/`. Enter your account
  and a **third-party application password**, not your main password. Change
  the directory under Advanced when needed.
- **123 云盘 / 123 Cloud Drive**: Sources → Add → WebDAV → preset 123 云盘.
  Confirm that your account has WebDAV access, then copy the endpoint and
  credentials from the official console. No endpoint or unlimited-speed claim
  is supplied by the app; account plans and transfer limits require validation.
- **OneDrive**: Sources → Add → OneDrive → Sign in with browser. This build
  supports personal Microsoft accounts only. The publisher must configure its
  public OAuth app first; users do not supply developer keys.
- **Dropbox**: Sources → Add → Dropbox → Sign in with browser. The publisher
  must configure a Scoped App with Full Dropbox content access first.
- **Google Drive**: Sources → Add → Google Drive → Sign in with browser. Only
  "My Drive" is browsed; Google Docs/Sheets/Slides and shortcuts are not
  listed because they have no media bytes. The publisher must configure its
  Google OAuth client first.

For OneDrive/Dropbox/Google Drive, open a folder to select it as the root, then save. The
current folder is selected; Back returns to the preceding selection. Opening
Selected root folder loads its children when editing a saved connection.
Signing in again to the same account keeps the selected root folder; an account
that cannot open that folder starts at its own root. Add a file source
under the saved connection to scan it into the library. Multiple instances have
separate credentials and resource namespaces.

坚果云、123 云盘位于 WebDAV 的预设中。OneDrive、Dropbox、Google Drive 使用浏览器登录，
打开文件夹即可选为根目录，再保存连接。编辑连接时点击“已选根目录”加载子目录；
用同一账号重新登录会保留已选根目录，换成打不开该目录的账号则从其根目录重新选择。保存后在连接下添加文件来源，再扫描入库。
每个来源实例单独保存凭据，可添加多个账号。

Editing an OAuth connection, connection tests and playback share one account
session. Token rotation is persisted immediately even if a form is cancelled.
Access is checked against the selected root again for restored library refs;
moving a file outside the root makes that reference inaccessible.

**Disconnect account** in the cloud form removes the source, exactly like
deleting it, after the same confirmation: local requests stop, the local
credential and the source's library records are erased, and files in the drive
stay untouched. Also remove OpenPlayX in your
Microsoft account permissions / Dropbox Settings → Apps to revoke the platform
grant. The app does not revoke an external grant automatically. Disconnecting
interrupts current cloud playback. Disabling a source retains its credential.

断开账号等同于移除来源，会先弹出同样的确认：停止本地请求、中断播放，并清除凭据和该来源的
影视库记录，云盘里的文件不受影响；禁用来源会保留凭据。
还需在微软账号权限页面或 Dropbox 设置的“应用”中移除 OpenPlayX，解除平台授权。

## Publisher setup / 开发者后台配置

Register apps owned by the publisher, rather than asking users to register.
Never supply a client secret to a native app (the one exception is Google's
desktop client, see Windows and Linux). Public client IDs are build-time
values, not secrets; real account credentials must not be committed.

### OneDrive

1. Register a Microsoft identity public/native app supporting personal accounts.
2. Register the native redirect URI used by the build. The default is
   `com.openplayx.client://oauth/onedrive`.
3. Grant delegated `Files.Read` and `offline_access`. The adapter uses the
   `/consumers` authority and rejects drives whose `driveType` is not `personal`.
4. Set `ONEDRIVE_CLIENT_ID` when building. If the registered redirect differs,
   set `ONEDRIVE_REDIRECT_URI` and update native callback configuration together.

### Dropbox

1. Create a Scoped App; choose **Full Dropbox**, not App Folder.
2. Enable only `files.metadata.read` and `files.content.read`; allow public
   clients/PKCE. Request offline access to obtain a refresh token.
3. Register the exact redirect used by the build. The default is
   `com.openplayx.client://oauth/dropbox`. Validate the URI in the actual console
   and on each target platform before release. If registration requires a
   different URI, update the build setting and native handling together.
4. Set `DROPBOX_CLIENT_ID` (the app key); optionally `DROPBOX_REDIRECT_URI`.
   Complete Dropbox production approval before public rollout as required.

### Google Drive

1. In Google Cloud Console, enable the **Google Drive API** and configure the
   OAuth consent screen with the restricted scope
   `https://www.googleapis.com/auth/drive.readonly` (browsing existing files
   needs it; `drive.file` only sees files the app created).
2. Create an OAuth client of type **iOS** with bundle ID `com.openplayx.client`.
   Its reverse client ID scheme is the redirect on every platform:
   `com.googleusercontent.apps.<id>:/oauth2redirect`. No client secret is used.
3. Set `GOOGLE_DRIVE_CLIENT_ID` (the full `….apps.googleusercontent.com` ID).
   Android derives its callback scheme from this dart-define at build time;
   iOS/macOS authentication sessions need no registration. Override with
   `GOOGLE_DRIVE_REDIRECT_URI` only together with native callback handling.
4. Until Google verifies the app (restricted scopes also require a yearly
   security assessment), only listed test users can sign in.

Example (replace placeholders with publisher public client IDs):

```sh
flutter build macos --debug \
  --dart-define=ONEDRIVE_CLIENT_ID=MICROSOFT_PUBLIC_CLIENT_ID \
  --dart-define=DROPBOX_CLIENT_ID=DROPBOX_APP_KEY \
  --dart-define=GOOGLE_DRIVE_CLIENT_ID=GOOGLE_IOS_CLIENT_ID
```

No configured client ID produces an explicit unavailable-in-this-build error.
It never falls back to a password/token or asks users for a developer secret.

### Platforms

- macOS/iOS use `ASWebAuthenticationSession`; Android uses the system browser
  auth flow. Android's callback activity handles `com.openplayx.client` and the
  Dart callback verifier additionally checks exact host/path, state, duplicate
  parameters and errors. iOS/macOS authentication sessions handle the custom
  callback scheme directly. No login embedded in the app is used.
- macOS already has Keychain access entitlements. iOS Runner now declares
  its Keychain group. Signing/provisioning must match `com.openplayx.client`.
- The project uses Android Gradle Plugin 9. The OAuth plugin is pinned to
  `flutter_web_auth_2 6.0.0-alpha.11`, which supports built-in Kotlin. This is
  a prerelease dependency and requires native platform regression before release.
- Windows and Linux open the system browser and receive the redirect on
  `127.0.0.1` for the duration of one sign-in (see below). A drive whose
  settings are missing from the build is shown as unavailable in the add page
  and in the source form; drives already set up stay listed.
- Tizen, webOS and Vega have no browser to return from. OneDrive shows a code
  and QR code there, entered on another device (device authorization grant),
  with the same client ID and scopes. Android uses it too when it reports that
  no browser is installed.
- Google does not allow `drive.readonly` in its device flow and Dropbox
  documents none. On every television, including Android TV and Apple TV, these
  two are signed in from an iPhone, iPad, Android phone or Mac of the same
  Space: the television shows a QR code and a pairing code, and the other
  device opens the scan icon at the top right of Settings, signs in once for
  that television and hands the tokens over. They are sealed for a one-time key
  that stays in the memory of the television (X25519, HKDF, AES-256-GCM), so
  neither the API nor the Space can read them, and the other device keeps
  nothing. A request lives ten minutes. Windows and Linux use another OAuth
  client, whose tokens a television could not refresh, and therefore cannot
  help. The API routes are `/v1/spaces/devices/sign-ins` (`api/docs/sync.md`);
  while the API does not offer them, both entries stay hidden and the
  television says that it cannot sign in.
- Web does not offer native cloud sign-in. WebDAV retains its existing platform
  behavior.

### Windows and Linux

Nothing is enabled by default: a redirect the provider does not know ends on
an error page in the browser. Register it first, then pass it to the build.
Redirects must be `http` on `127.0.0.1` or `localhost`; the app always listens
on `127.0.0.1` only. OneDrive and Dropbox accept several, separated by commas:
the next one is used when a port is taken.

| Drive | Provider console | Build settings |
|---|---|---|
| Google Drive | An OAuth client of type **Desktop app** in the project of the Drive setup above. Any port is accepted | `GOOGLE_DRIVE_DESKTOP_CLIENT_ID`, `GOOGLE_DRIVE_DESKTOP_CLIENT_SECRET` |
| OneDrive | A **Mobile and desktop applications** redirect in the existing app. The port is ignored for `localhost` only; `http://127.0.0.1` can only be added in the app manifest | `ONEDRIVE_DESKTOP_REDIRECT_URI`, e.g. `http://localhost/oauth/onedrive` |
| Dropbox | The exact redirect including its port, in the existing app | `DROPBOX_DESKTOP_REDIRECT_URI`, e.g. `http://localhost:47823/oauth/dropbox` |

For OpenPlayX's registered Dropbox app, set `DROPBOX_DESKTOP_REDIRECT_URI` to
`http://localhost:47823/oauth/dropbox,http://localhost:47824/oauth/dropbox,http://localhost:47825/oauth/dropbox`.
The app tries these ports in order. Set `ONEDRIVE_DESKTOP_REDIRECT_URI` to
`http://localhost/oauth/onedrive` for the registered OneDrive app.

Google issues a secret even for desktop clients, which cannot keep it
confidential. It is the only one the app takes, and only from the build.

For the Jenkins Windows x64 and Linux amd64/arm64 builds, use the managed
**Secret file** credential `desktop-cloud-oauth`. On the controller, put the JSON
in `build/deploy/secrets/desktop-cloud-oauth` and apply the build deployment.
Its JSON object uses the build setting
names in the table as keys and their configured values as strings. For a local
build, pass the same file to `flutter build windows` or `flutter build linux`
with `--dart-define-from-file=/path/to/desktop-cloud-oauth.json`. Keep the file
outside version control. If a provider's settings are omitted, that provider stays
unavailable in the build.

The same Jenkins credential file can also enable Google sign-in for the
OpenPlayX account (OPENP-289). Add `GOOGLE_DESKTOP_CLIENT_ID` and
`GOOGLE_DESKTOP_CLIENT_SECRET`. These can use the same desktop client as Google
Drive. Append the account sign-in client ID to the API's comma-separated
`GOOGLE_OAUTH_CLIENT_IDS`, keeping the existing client IDs. Account sign-in
requests `openid email profile`. Verify on Windows that the welcome page shows
the Google button, sign-in returns to the app, and cancelling returns without
an error.

On Windows and Linux, sign in with a real account for each provider, browse and
select a folder, play a file, then verify playback or browsing again after the
access token expires to check that the session refreshes.

## Storage, transport and limits

OAuth access/refresh tokens and new branded WebDAV app passwords are stored
using OS secure storage. SQLite's existing secret column contains an opaque,
random, instance-scoped reference for those sources. Configuration JSON and AI
source listings contain neither credentials nor signed content URLs. Existing
non-cloud source credentials keep their prior storage behavior. Secure writes
are staged before configuration commit; token rotation uses compare-and-set
against both the old reference and source revision. Configuration conflicts
remove the staged value. Local deletion removes the referenced credential.

OneDrive refs encode drive ID plus item ID. Dropbox refs use `id:` identities.
Names and paths are presentation/ancestry data, never media identity. Cloud
sources use only the selected root; per-path include/exclude policies of
path-addressed sources are not supported. API cursors translate to the host's
offset paging contract and can be reconstructed after restart. Cloud sources
do not advertise search or write capabilities.

File details, ancestry and folder listings are reused for at most one minute,
so a scan, its NFO/artwork lookups and playback do not ask for the same page
twice. A hit does not extend that minute. Opening a folder always lists it
afresh. An open stream checks its ancestry again, with fresh answers, once a
minute. A new account or root replaces the provider, and its answers with it.

Folders come first, in natural name order. The provider APIs have no such order,
so up to five API pages are read and sorted together; a larger folder is ordered
within each such batch and is never read to its end just to be sorted.

Playback uses the controlled, loopback-only gateway. A temporary content link is
reused for up to ten minutes. Range is forwarded, including 64-bit offsets;
401/403/410 at a signed content URL triggers one renewed link attempt. API calls
never follow redirects with bearer authorization; content redirects receive
no bearer header. No video passes through an OpenPlayX public server.

Attachments use existing bounded NFO/image reads and adjacent artwork discovery,
with API metadata checks for filename, size and selected-root ancestry. Ancestor
NFO discovery follows provider parents for stable-ID sources. NFO-relative
nested image paths are not resolved as cloud paths; adjacent named artwork is
supported. Existing user-selected external subtitle files remain available.
Once a film plays, subtitle files named after it, beside it or in a folder such
as `Subs`, are listed as well (up to 20 MiB each) and read when they are shown.

429 honors numeric or HTTP-date `Retry-After`, with bounded retries. Once the
waits would add up to more than half the source timeout, the caller is told that
the source is busy. Google Drive's 403 is read for its reason: a rate limit is
retried like 429, a used-up quota is reported as such, and only the rest means
that access is denied.
Disconnection cancels pending retries and closes provider clients. A broken
transfer or revoked account requires a user retry/re-authorization; uninterrupted
playback across arbitrary network changes is not claimed.

## Validation record / 验收记录

Automated checks use fake provider HTTP responses, in-memory OS storage, real
local gateway HTTP requests, and Flutter widget tests. They do **not** prove
real provider access, entitlement availability, real libVLC seek behavior, or
mobile callbacks.

| Source | macOS | Android | iOS |
|---|---|---|---|
| Jianguoyun | Preset/form + existing WebDAV regression; real account pending | Real account/device pending | Real account/device pending |
| 123 Cloud Drive | Empty endpoint/preset help + WebDAV regression; entitlement/account pending | Real account/device pending | Real account/device pending |
| OneDrive | Fake API/OAuth/Range tests; native app build passed; account/registration pending | Callback config implemented; build/device/account pending | Keychain/session config implemented; build/device/account pending |
| Dropbox | Fake API/OAuth/Range tests; native app build passed; account/registration pending | Callback config implemented; build/device/account pending | Keychain/session config implemented; build/device/account pending |

Completed automated checks on 2026-11-17:

```sh
flutter test test/data/sources test/features/sources test/metadata/metadata_test.dart --reporter expanded
# 117 tests passed (includes 13 cloud-specific tests).
flutter analyze --no-pub --no-fatal-infos
# No errors or warnings; existing informational/deprecation diagnostics remain.
flutter build macos --debug --no-pub
# Built OpenPlayX.app, including native OAuth and secure-storage plugins.
```

The cloud tests cover callback denial/invalid state, refresh merging and rotation,
late 401 responses, persistent shared sessions, revision conflicts, disconnection,
OS-storage reference isolation, multi-level library scanning and rename identity,
pagination/Unicode/large sizes, root boundaries, Retry-After cancellation,
HEAD/Range and signed-link renewal. The WebDAV regression also verifies that
neither its redirect probe nor playback sends credentials across origins.

Before release, execute the design's account matrix: add → restart → browse →
scan → play → seek; nested/paged/Unicode directories; >4 GB media; subtitles;
wrong passwords and denied folders; browser cancellation; bad callbacks;
expired/rotated/revoked tokens; multiple accounts; disconnect during requests;
offline recovery; 429; signed-link expiry and cross-origin authorization checks.
Record actual provider plan/limits and devices. No real account or OAuth
application ID was supplied for this implementation session.

## Official references

- [Jianguoyun WebDAV and app passwords](https://help.jianguoyun.com/?p=2064)
- [123 Cloud Drive console/site](https://www.123pan.com/)
- [Microsoft authorization code / PKCE](https://learn.microsoft.com/en-us/entra/identity-platform/v2-oauth2-auth-code-flow)
- [Graph folder pagination](https://learn.microsoft.com/en-us/graph/api/driveitem-list-children?view=graph-rest-1.0)
- [Graph content download](https://learn.microsoft.com/en-us/graph/api/driveitem-get-content?view=graph-rest-1.0)
- [Dropbox OAuth and app permissions](https://docs.dropboxapi.com/dropbox-api/docs/oauth)
