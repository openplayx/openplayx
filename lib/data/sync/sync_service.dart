import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' show Random, min;

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:sqlite3/sqlite3.dart';

import '../analytics/analytics_service.dart';
import '../analytics/onboarding_analytics.dart';
import '../remote_access/relay_subscription.dart';
import '../metadata/metadata_queue.dart';
import '../library/library_database.dart';
import '../library/library_repository.dart';
import '../library/library_search_index.dart';
import '../library/scan_status.dart';
import '../library/source_visibility.dart';
import '../library/library_work_executor.dart';
import 'sync_store.dart';
import 'sync_routes.dart';
import 'sync_space_identity.dart';
import '../configuration/configuration_database.dart';
import '../configuration/watch_record_store.dart';
import '../updates/app_update_installation.dart';

part 'sync_local_data.dart';
part 'sync_data_upload.dart';
part 'sync_operation_clock.dart';
part 'sync_watch_records.dart';
part 'sync_events.dart';

String _canonical(Object? value) {
  Object? sorted(Object? v) {
    if (v is Map) {
      final keys = v.keys.cast<String>().toList()..sort();
      return {for (final k in keys) k: sorted(v[k])};
    }
    if (v is List) return v.map(sorted).toList();
    return v;
  }

  return jsonEncode(sorted(value));
}

/// One budget for the entire foreground resume lookup, including catalog,
/// credentials, subtitle rules and start. Late HTTP replies may finish, but
/// cannot resume this chain or replace the fallback playback session.
class _PlaybackStartDeadline {
  _PlaybackStartDeadline() {
    _timer = Timer(const Duration(seconds: 2), () => _expired.complete());
  }
  final _expired = Completer<void>();
  late final Timer _timer;
  Future<T> run<T>(Future<T> Function() action) {
    if (_expired.isCompleted) {
      return Future<T>.error(TimeoutException('playback_start_timeout'));
    }
    return Future.any([
      Future<T>.sync(action),
      _expired.future.then<T>(
        (_) => throw TimeoutException('playback_start_timeout'),
      ),
    ]);
  }

  void close() => _timer.cancel();
}

// Copy first so a crash between the two databases never strands an old
// client's consent/outbox. Equal retry copies are harmless; conflicts fail closed.
void _copyLibrarySpace(LibraryWriteScope scope, (String, String) a) {
  for (final table in ['account_progress', 'account_subtitle_choices']) {
    _copySpacePartition(scope.library, table, 'account_id', a.$1, a.$2);
  }
}

// A Space created from this device takes the local partition along.
void _moveLibraryPartition(LibraryWriteScope scope, (String, String) a) {
  for (final table in ['account_progress', 'account_subtitle_choices']) {
    scope.library.execute(
      'UPDATE OR REPLACE $table SET account_id=? WHERE account_id=?',
      [a.$2, a.$1],
    );
  }
}

void _deleteLibraryPartition(LibraryWriteScope scope, String owner) {
  for (final table in ['account_progress', 'account_subtitle_choices']) {
    scope.library.execute(
      'DELETE FROM $table WHERE account_id=? OR substr(account_id,1,length(?))=?',
      [owner, '$owner:watch:', '$owner:watch:'],
    );
  }
}

void _copySpacePartition(
  Database db,
  String table,
  String column,
  String old,
  String space,
) {
  final info = db.select('PRAGMA table_info($table)');
  final columns = info.map((r) => r['name'] as String).toList();
  final keys = info
      .where((r) => (r['pk'] as int) > 0 && r['name'] != column)
      .map((r) => r['name'] as String)
      .toList();
  final values = columns.where((c) => c != column).toList();
  final join = keys.map((c) => 'a.$c=b.$c').join(' AND ');
  final different = values.map((c) => 'a.$c IS NOT b.$c').join(' OR ');
  if (db.select(
    'SELECT 1 FROM $table a JOIN $table b ON $join WHERE a.$column=? AND b.$column=? AND ($different) LIMIT 1',
    [old, space],
  ).isNotEmpty) {
    throw StateError('space_cache_conflict');
  }
  final projection = columns.map((c) => c == column ? '?' : c).join(',');
  db.execute(
    'INSERT OR IGNORE INTO $table (${columns.join(',')}) SELECT $projection FROM $table WHERE $column=?',
    [space, old],
  );
}

/// Shared per-library sync coordinator. Only explicitly bound sources participate.
/// All delayed work captures its account; it never reassigns queued mutations.
class AccountSyncService extends ChangeNotifier {
  AccountSyncService(
    this.configuration,
    this.library, {
    RelaySubscription? account,
    RelaySubscription? spaceAccount,
    RelaySubscription? platformAccount,
    this.executor,
    this.writer,
  }) : store = SyncStore(configuration),
       _injectedAccount = account,
       _platformAccount =
           platformAccount ?? account ?? RelaySubscription(configuration),
       _spaceAccount =
           spaceAccount ??
           RelaySubscription(configuration, namespace: 'sync_space'),
       _ownsSpaceAccount = spaceAccount == null,
       _ownsAccount = account == null && platformAccount == null {
    spaces = SyncSpaceIdentity(
      configuration,
      _spaceAccount,
      approvingAccount: () => this.account,
    );
  }
  final Database configuration, library;
  final LibraryWorkExecutor? Function()? executor;

  /// The engine's library writer when it is another connection; null when
  /// [library] itself writes (the writer isolate, in-memory libraries).
  final LibraryWriter? Function()? writer;
  late final _localScope = LibraryWriteScope(library, configuration)
    ..register<AccountSyncService>(this);

  /// Runs [operation] on the library writer, here when [library] writes.
  Future<R> writeLibrary<A, R>(LibraryWrite<A, R> operation, A arguments) {
    final target = writer?.call();
    if (target == null) {
      return Future.value(
        LibraryDatabase.transaction(
          library,
          () => operation(_localScope, arguments),
        ),
      );
    }
    return target.write(operation, arguments);
  }

  /// A library projection write that callers need not wait for: it runs at
  /// once when [library] writes, else in order on the writer.
  void _queueLibrary(String sql, List<Object?> parameters) {
    final target = writer?.call();
    if (target == null) {
      library.execute(sql, parameters);
      return;
    }
    unawaited(
      target.write(LibraryStatements.execute, (sql, parameters)).catchError((
        Object _,
      ) {
        // A projection: the next pull or restore writes it again.
      }),
    );
  }

  String get watchGroupId =>
      accountId == null ? 'default' : store.watchGroup(accountId!);
  String progressOwner(String owner, [String? group]) =>
      ConfigurationDatabase.progressPartition(
        owner,
        group ?? store.watchGroup(owner),
      );
  List<Map<String, dynamic>> get watchGroups => accountId == null
      ? []
      : (store.get(accountId!, 'meta', 'watch_groups')?['items'] as List? ?? [])
            .map((v) => Map<String, dynamic>.from(v as Map))
            .toList();
  Future<void> loadWatchGroups() async {
    final owner = accountId!;
    store.put(
      owner,
      'meta',
      'watch_groups',
      await request(owner, '/watch-groups'),
    );
  }

  Future<void> setDeviceWatchGroup(
    String device,
    String group, {
    String? name,
  }) async {
    final owner = accountId!;
    if (name != null)
      await mutation(owner, '/watch-groups', SyncStore.newId(), {
        'watch_group_id': group,
        'name': name,
      });
    final result = await mutation(
      owner,
      '/devices/$device/watch-group',
      SyncStore.newId(),
      {'watch_group_id': group},
    );
    if (device == localDeviceId)
      _cacheDevice(owner, {...?store.get(owner, 'meta', 'device'), ...result});
    await loadSpaceOverview();
    await replayProgress(owner);
    notifyListeners();
  }

  final SyncStore store;
  final RelaySubscription? _injectedAccount;
  final RelaySubscription _platformAccount, _spaceAccount;
  late final SyncSpaceIdentity spaces;

  /// Optional email proof is owned by Space management, not Remote Access.
  RelaySubscription get emailAccount => _platformAccount;
  RelaySubscription get account {
    if (_injectedAccount != null) return _injectedAccount;
    _spaceAccount.load();
    return _spaceAccount.signedIn ? _spaceAccount : _platformAccount;
  }

  bool get usesSpaceSession =>
      account.namespace == 'sync_space' && accountId != null;
  bool get hasLinkedAccount =>
      accountId != null &&
      store.get(accountId!, 'meta', 'space')?['accountLinked'] == true;
  bool get spaceAdmin =>
      accountId != null &&
      store.get(accountId!, 'meta', 'device')?['role'] == 'admin';
  bool get anonymous => usesSpaceSession && !hasLinkedAccount;
  String? get spaceId => account.syncSpaceId;

  final bool _ownsAccount, _ownsSpaceAccount;
  Timer? _timer, _dataSyncTimer;
  int _dataRevision = 0;

  /// Opens the change-hint socket (see sync_events.dart).
  SpaceEventSocketFactory eventSocket = _connectEventSocket;

  /// The change-hint socket is open; the periodic sync then backs off.
  bool eventsConnected = false;
  WebSocket? _eventsSocket;
  String? _eventsOwner;
  Timer? _eventsRetry, _eventsRenew, _hintTimer;
  int _eventsFailures = 0;
  bool _eventsConnecting = false,
      _foreground = true,
      _hintFull = false,
      _changesAfterRun = false;
  Future<void>? _changesRunning;
  DateTime? _lastSync;
  String? _lastSyncOwner;
  DateTime? get lastSyncAt => accountId == _lastSyncOwner ? _lastSync : null;
  static final _random = Random();
  final _clockRequests = <(String, String), Future<void>>{};
  final _discardClockResults = <(String, String)>{};
  Future<void>? _running, _progressRunning, _flushRunning;
  bool _closed = false;
  final String _runtime = SyncStore.newId();
  String? error;

  /// Synced credentials stay sealed until this device unlocks its Space key.
  bool spaceKeyMissing = false;

  /// Syncs the device's own source connections with the space. Set by the
  /// library once it follows a source manager. Returns whether bindings
  /// changed.
  Future<bool> Function(String owner)? sourceSync;
  bool get busy => _running != null;

  void _notifyDataChanged() {
    if (!_closed) notifyListeners();
  }

  /// Catalog upload in progress: entries handled so far and to handle in
  /// this run, or null when no upload is running.
  ({int done, int total})? catalogProgress;
  void _catalogStep({int done = 0, int total = 0}) {
    final current = catalogProgress ?? (done: 0, total: 0);
    catalogProgress = (done: current.done + done, total: current.total + total);
    if (!_closed) notifyListeners();
  }

  String? get accountId {
    account.load();
    return account.syncSpaceId ?? account.userId;
  }

  bool get enabled {
    final id = accountId;
    return id != null && store.get(id, 'meta', 'consent')?['enabled'] == true;
  }

  /// Playback progress waiting in the upload queue (starts and reports).
  int get pendingProgressUploads =>
      accountId == null ? 0 : store.pending(accountId!).length;

  /// Playback progress kept locally until its media is registered as a
  /// shared resource; it then moves to the upload queue.
  int get pendingProgressUnmapped =>
      accountId == null ? 0 : store.all(accountId!, 'unmapped_sample').length;

  /// Locally saved configuration writes still awaiting remote confirmation.
  int get pendingConfigUploads =>
      accountId == null ? 0 : store.all(accountId!, 'proposal').length;

  int get pendingDataUploads => accountId == null
      ? 0
      : [
          'data_operation',
          'subtitle_edit',
          'replacement',
          'import_pending',
        ].fold<int>(0, (n, kind) => n + store.all(accountId!, kind).length);

  int get pendingCount =>
      pendingProgressUploads +
      pendingProgressUnmapped +
      pendingConfigUploads +
      pendingDataUploads;
  List<Map<String, dynamic>> get candidates => accountId == null
      ? []
      : store
            .all(accountId!, 'candidate')
            .where((v) => store.inWatchGroup(accountId!, v))
            .toList();
  List<Map<String, dynamic>> get proposals {
    final owner = accountId;
    if (owner == null) return [];
    return store
        .all(owner, 'proposal')
        .map(
          (p) => {
            'document': p['document'],
            'conflict': p['conflict'] == true,
            ...Map<String, dynamic>.from(p['body'] as Map),
          },
        )
        .toList();
  }

  void discardProposal(String document, Map<String, dynamic> patch) {
    final owner = accountId;
    if (owner == null) return;
    store.transaction(() {
      for (final p in proposals.where(
        (p) =>
            p['document'] == document &&
            _canonical(p['patch']) == _canonical(patch),
      )) {
        store.remove(owner, 'proposal', p['mutation_id'] as String);
      }
      _projectConfig(owner, document);
    });
    notifyListeners();
  }

  void checkAccount(String captured) {
    if (_closed || accountId != captured) throw StateError('account_changed');
  }

  Future<Map<String, dynamic>> request(
    String owner,
    String path, {
    Map<String, dynamic>? body,
    String? method,
  }) async {
    checkAccount(owner);
    final requestedGroup = store.watchGroup(owner);
    if (path.startsWith('/playback/') && body != null) {
      body = {'watch_group_id': requestedGroup, ...body};
    }
    Future<Map<String, dynamic>> send() => account.requestAccount(
      SyncRoutes.data(path),
      expectedAccount: owner,
      method: method ?? (body == null ? 'GET' : 'POST'),
      body: body,
    );
    Map<String, dynamic> result;
    try {
      result = await send();
    } on RelayApiException catch (e) {
      if (e.code != 'sync_device_required' || path == '/devices/register') {
        rethrow;
      }
      await registerDevice(owner);
      result = await send();
    }
    checkAccount(owner);
    if (path.startsWith('/playback/') &&
        body == null &&
        requestedGroup != store.watchGroup(owner)) {
      throw StateError('watch_group_changed');
    }
    return result;
  }

  Future<void> _resolveSpace({bool force = false}) async {
    final owner = accountId;
    if (owner == null) throw StateError('login_required');
    if (!force && account.syncSpaceId != null) return;
    final profile = await account.requestAccount(
      '/v1/spaces/current',
      expectedAccount: owner,
    );
    checkAccount(owner);
    final space = profile['spaceId'];
    // Older persisted clients can still have local account-keyed caches. Only
    // the server's authenticated space mapping authorizes moving these rows.
    final migrated = ConfigurationDatabase.readSetting(
      configuration,
      'sync_space_migrations',
      account.userId ?? owner,
    );
    if (space is String && space != owner && migrated != space) {
      configuration.execute('BEGIN IMMEDIATE');
      try {
        for (final table in ['account_sync', 'account_sync_outbox']) {
          _copySpacePartition(configuration, table, 'account', owner, space);
        }
        configuration.execute('COMMIT');
      } catch (_) {
        configuration.execute('ROLLBACK');
        rethrow;
      }
      await writeLibrary(_copyLibrarySpace, (owner, space));
      ConfigurationDatabase.writeSetting(
        configuration,
        'sync_space_migrations',
        account.userId ?? owner,
        space,
      );
    }
    if (space is String) {
      account.rememberSyncSpace(space, expectedAccount: owner, activate: true);
    }
    store.put(accountId!, 'meta', 'space', profile);
    notifyListeners();
  }

  Future<void> linkEmailAccount() async {
    final owner = accountId;
    if (owner == null || !usesSpaceSession)
      throw StateError('space_session_required');
    // Registering a device does not enable data synchronization.
    await registerDevice(owner);
    final profile = await _platformAccount.linkSpaceAccount(
      _spaceAccount,
      expectedSpace: owner,
    );
    checkAccount(owner);
    if (profile['spaceId'] != owner) throw StateError('space_changed');
    store.put(owner, 'meta', 'space', profile);
    notifyListeners();
  }

  /// Joining is an explicit request to use the shared library. Start syncing
  /// after registration, without importing this device's unrelated history.
  void startJoinedSpace() {
    final owner = accountId!;
    if (localDeviceId == null) throw StateError('sync_device_required');
    store.put(owner, 'meta', 'consent', {'enabled': true});
    start();
    notifyListeners();
  }

  Future<String> resolvePasswordSpace() async {
    await _resolveSpace(force: true);
    return accountId!;
  }

  Future<Map<String, dynamic>> spacePasswordStatus() async {
    final owner = await resolvePasswordSpace();
    await registerDevice(owner);
    checkAccount(owner);
    return spaces.passwordStatus();
  }

  Future<void> enable() async {
    await _resolveSpace(force: true);
    final owner = accountId!;
    await registerDevice(owner);
    store.put(owner, 'meta', 'consent', {'enabled': true});
    start();
    // Progress saved in this Space's partition before sync was enabled,
    // e.g. moved over from the local partition, is uploaded once.
    unawaited(importLocalProgress().catchError((Object _) {}));
  }

  /// Removes the connections of a Space this device leaves; set by the
  /// library, which also removes what their file sources brought in.
  Future<void> Function(String owner)? removeSpaceSources;

  /// Moves the local partition (connections, progress, subtitle choices and
  /// per-user settings) into [space], which this device just created.
  Future<void> adoptLocalPartition(String space) async {
    if (!space.startsWith('space_')) throw StateError('space_required');
    const local = ConfigurationDatabase.localOwner;
    ConfigurationDatabase.initialize(configuration);
    configuration.execute('BEGIN IMMEDIATE');
    try {
      configuration.execute(
        'UPDATE plugin_instance_configs SET owner=? WHERE owner=?',
        [space, local],
      );
      configuration.execute(
        "UPDATE OR REPLACE settings SET owner_id=? WHERE scope='user' AND owner_id=?",
        [space, local],
      );
      configuration.execute('COMMIT');
    } catch (_) {
      configuration.execute('ROLLBACK');
      rethrow;
    }
    await writeLibrary(_moveLibraryPartition, (local, space));
    notifyListeners();
  }

  /// Deletes everything of [space] on this device before leaving it: its
  /// connections with their passwords and scan results, its sync cache and
  /// queue, progress, subtitle choices, settings and Space key.
  Future<void> forgetSpace(String space) async {
    if (!space.startsWith('space_')) throw StateError('space_required');
    await removeSpaceSources?.call(space);
    ConfigurationDatabase.initialize(configuration);
    configuration.execute('BEGIN IMMEDIATE');
    try {
      // Connections the library did not remove (e.g. not loaded yet).
      configuration.execute(
        'DELETE FROM file_sources WHERE source_id IN '
        '(SELECT instance_id FROM plugin_instance_configs WHERE owner=?)',
        [space],
      );
      configuration.execute(
        'DELETE FROM plugin_instance_configs WHERE owner=?',
        [space],
      );
      for (final table in ['account_sync', 'account_sync_outbox']) {
        configuration.execute('DELETE FROM $table WHERE account=?', [space]);
      }
      configuration.execute(
        "DELETE FROM settings WHERE scope='user' AND owner_id=?",
        [space],
      );
      ConfigurationDatabase.writeSetting(
        configuration,
        'sync_space_keys',
        space,
        null,
      );
      configuration.execute('COMMIT');
    } catch (_) {
      configuration.execute('ROLLBACK');
      rethrow;
    }
    await writeLibrary(_deleteLibraryPartition, space);
  }

  void disable() {
    final owner = accountId;
    if (owner != null) store.put(owner, 'meta', 'consent', {'enabled': false});
    _timer?.cancel();
    _timer = null;
    _closeEvents();
    notifyListeners();
  }

  void _cacheDevice(String owner, Map<String, dynamic> result) {
    final previous = store.watchGroup(owner);
    store.put(owner, 'meta', 'device', result);
    if (previous != store.watchGroup(owner)) {
      store.put(owner, 'meta', 'cursor', {'value': 0});
      unawaited(replayProgress(owner).catchError((Object _) {}));
      notifyListeners();
    }
  }

  Future<void> registerDevice(
    String owner, {
    String? replaceDeviceId,
    bool reactivate = false,
  }) async {
    final body = <String, dynamic>{
      ...await account.deviceRegistration(),
      'replace_device_id': ?replaceDeviceId,
      if (reactivate) 'reactivate': true,
    };
    final result = replaceDeviceId != null || reactivate
        ? await mutation(
            owner,
            '/devices/register',
            'device-enroll:${account.installId}:${replaceDeviceId ?? 'self'}',
            body,
          )
        : await request(
            owner,
            '/devices/register',
            body: {'mutation_id': SyncStore.newId(), ...body},
          );
    account.rememberDeviceRegistration(result);
    error = null;
    _cacheDevice(owner, result);
  }

  Future<Map<String, dynamic>> deviceEnrollment() async {
    await _resolveSpace(force: true);
    return request(accountId!, '/devices/enrollment');
  }

  void start() {
    if (_closed || !enabled || _timer != null) return;
    _timer = Timer.periodic(const Duration(seconds: 30), (_) {
      // With live change hints the periodic run is only a safety net.
      final last = _lastSync;
      if (eventsConnected &&
          last != null &&
          DateTime.now().difference(last) < const Duration(minutes: 2)) {
        return;
      }
      unawaited(synchronize());
    });
    unawaited(synchronize());
    _openEvents();
  }

  /// Foreground devices keep the change-hint socket open; in the background
  /// they rely on the periodic, resume and OS-scheduled syncs.
  void setForeground(bool value) {
    if (_foreground == value) return;
    _foreground = value;
    if (value) {
      _eventsFailures = 0;
      _openEvents();
    } else {
      _closeEvents();
    }
  }

  Future<void> synchronize() {
    if (_closed || !enabled) return Future<void>.value();
    final owner = accountId;
    return _running ??=
        (() async {
          final timer = Stopwatch()..start();
          _syncFailure = null;
          await _sync();
          _reportSync(timer.elapsed);
        })().whenComplete(() {
          _running = null;
          _lastSync = DateTime.now();
          _lastSyncOwner = owner;
          if (_closed) return;
          notifyListeners();
          _openEvents();
          if (_changesAfterRun) {
            _changesAfterRun = false;
            unawaited(synchronizeChanges());
          }
        });
  }

  Object? _syncFailure;
  String? _reportedSync;

  /// Syncs run all the time, so only a changed result is reported.
  void _reportSync(Duration elapsed) {
    final failure = _syncFailure;
    // Leaving or switching the account stops a sync; that is no result.
    if (_closed || !enabled || accountId == null || failure is StateError) {
      return;
    }
    final category = failure == null
        ? null
        : onboardingFailureCategory(failure);
    final result = category ?? 'success';
    if (result == _reportedSync) return;
    _reportedSync = result;
    unawaited(
      AnalyticsService.instance.capture('space_sync_completed', {
        'status': failure == null ? 'success' : 'failed',
        'error_category': ?category,
        'duration_ms': elapsed.inMilliseconds,
      }),
    );
  }

  /// Pulls only `/changes` (no device, catalog or upload steps): the
  /// response to a change hint. A running full sync is followed by one pull,
  /// since it may have passed its own pull before the change.
  Future<void> synchronizeChanges() {
    if (_closed || !enabled) return Future<void>.value();
    final running = _running;
    if (running != null) {
      _changesAfterRun = true;
      return running;
    }
    return _changesRunning ??=
        (() async {
          final owner = accountId;
          if (owner == null) return;
          try {
            await pull(owner);
            await projectCatalogBatched(owner);
          } on Object {
            unawaited(synchronize());
          }
        })().whenComplete(() {
          _changesRunning = null;
          if (!_closed) notifyListeners();
        });
  }

  Future<void> synchronizeProgress() {
    if (_closed || !enabled) return Future<void>.value();
    return _progressRunning ??=
        (() async {
          final owner = accountId;
          if (_closed || owner == null || !enabled) return;
          try {
            await flush(owner, playbackOnly: true);
          } catch (e) {
            error = e is RelayApiException ? e.code : 'sync_unavailable';
          }
        })().whenComplete(() {
          _progressRunning = null;
          if (!_closed) notifyListeners();
        });
  }

  Future<void> _sync() async {
    if (_closed) return;
    try {
      await _resolveSpace(force: true);
    } catch (e) {
      _syncFailure = e;
      error = e is RelayApiException ? e.code : 'sync_unavailable';
      return;
    }
    final owner = accountId;
    if (owner == null || !enabled || _closed) return;
    for (final active in store.all(owner, 'active')) {
      if (active['runtime_id'] == _runtime && active['closed'] != true) {
        store.put(owner, 'active', active['local_id'] as String, {
          ...active,
          'active_at': DateTime.now().millisecondsSinceEpoch,
        });
      }
    }
    try {
      await registerDevice(owner);
      store.put(owner, 'meta', 'devices', await request(owner, '/devices'));
      await loadWatchGroups();
      await _checkSpaceKey();
      await _uploadConfigurations(owner);
      _queueLocalCheckpoints(owner);
      await flush(owner);
      await catalog(owner);
      _materializeImports(owner);
      materializeOfflineSessions(owner);
      if (store.pending(owner).isNotEmpty) await flush(owner);
      await pull(owner);
      if (await _syncSources(owner)) {
        await catalog(owner);
        if (store.pending(owner).isNotEmpty) await flush(owner);
      }
      await _uploadDeferredData(owner);
      await _uploadConfigurations(owner);
      if (await _syncAvailability(owner)) await pull(owner);
      await projectCatalogBatched(owner);
      await replayProgress(owner);
      _collectOperationClocks(owner);
      error = store.all(owner, 'unmapped_sample').isEmpty
          ? null
          : 'content_confirmation_required';
    } catch (e) {
      _syncFailure = e;
      error = e is RelayApiException
          ? e.code
          : e is StateError
          ? 'account_changed'
          : 'sync_unavailable';
      if (error == 'space_storage_full') await _receiveOnly(owner);
    }
  }

  /// A full Space refuses uploads, which stay queued here. What the other
  /// devices changed before still arrives.
  Future<void> _receiveOnly(String owner) async {
    try {
      await pull(owner);
      await projectCatalogBatched(owner);
    } on Object {
      // The storage error stays; the next sync tries again.
    }
  }

  /// Check each sync so another device's password reset invalidates stale keys.
  /// A failure here never stops the rest of the sync.
  Future<void> _checkSpaceKey() async {
    // Email accounts must first resolve their server-authorized Space ID.
    if (accountId?.startsWith('space_') != true) return;
    try {
      spaceKeyMissing = !await spaces.ensureSpaceKey();
    } on Object {
      // Retried on the next sync.
    }
  }

  /// Clears the missing-key state after a password unlock or device approval.
  void spaceKeyChanged() {
    spaceKeyMissing = false;
  }

  Future<bool> _syncSources(String owner) async {
    final run = sourceSync;
    if (run == null) return false;
    try {
      return await run(owner);
    } on Object {
      // A source that cannot be reconciled must not block playback sync.
      return false;
    }
  }

  Future<void> flush(String owner, {bool playbackOnly = false}) {
    final previous = _flushRunning;
    late final Future<void> current;
    current =
        (() async {
          // Serialize outbox delivery, without waiting for catalog I/O or projection.
          try {
            await previous;
          } catch (_) {
            // A new attempt may retry an earlier failed mutation.
          }
          await _flush(owner, playbackOnly: playbackOnly);
        })().whenComplete(() {
          if (identical(_flushRunning, current)) _flushRunning = null;
        });
    return _flushRunning = current;
  }

  Future<void> _flush(String owner, {bool playbackOnly = false}) async {
    for (final row in store.pending(owner)) {
      if (playbackOnly && !(row['path'] as String).startsWith('/playback/'))
        continue;
      checkAccount(owner);
      final playbackResource = RegExp(r'^/playback/([^/]+)/')
          .firstMatch(row['path'] as String)
          ?.group(1);
      if (playbackResource != null &&
          _pendingActions(owner, playbackResource).any(
            (operation) =>
                (operation['created'] as int) < (row['created'] as int),
          ))
        continue;
      final body = await _clockedBody(owner, {
        'watch_group_id': 'default',
        ...jsonDecode(row['body'] as String) as Map<String, dynamic>,
      }, created: row['created'] as int);
      configuration.execute(
        'UPDATE account_sync_outbox SET body=? WHERE account=? AND id=?',
        [jsonEncode(body), owner, row['id']],
      );
      final dependency = store.get(
        owner,
        'playback_dependency',
        row['id'] as String,
      );
      final ack = dependency == null
          ? null
          : store.get(owner, 'data_ack', dependency['operation_id'] as String);
      if (dependency != null &&
          dependency['prepared'] != true &&
          ack != null &&
          (row['path'] as String).endsWith('/start')) {
        body['base_version'] = ack['version'];
        store.transaction(() {
          configuration.execute(
            'UPDATE account_sync_outbox SET body=? WHERE account=? AND id=?',
            [jsonEncode(body), owner, row['id']],
          );
          store.put(owner, 'playback_dependency', row['id'] as String, {
            ...dependency,
            'prepared': true,
          });
        });
      }
      try {
        final savedSession = store.get(
          owner,
          'session',
          body['session_id'] as String,
        );
        if ((row['path'] as String).endsWith('/report') &&
            savedSession?['pending_online'] == false &&
            savedSession?['report_epoch'] != null &&
            body['playback_epoch'] == null) {
          body['playback_epoch'] = savedSession!['report_epoch'];
          configuration.execute(
            'UPDATE account_sync_outbox SET body=? WHERE account=? AND id=?',
            [jsonEncode(body), owner, row['id']],
          );
        }
        Map<String, dynamic> result;
        try {
          result = await request(owner, row['path'] as String, body: body);
        } on RelayApiException catch (e) {
          if (e.code != 'version_conflict' ||
              !(row['path'] as String).endsWith('/start')) {
            rethrow;
          }
          body['mutation_id'] = SyncStore.newId();
          body['offline'] = true;
          configuration.execute(
            'UPDATE account_sync_outbox SET body=? WHERE account=? AND id=?',
            [jsonEncode(body), owner, row['id']],
          );
          result = await request(owner, row['path'] as String, body: body);
        }
        store.transaction(() {
          if (result['session'] case final Map<String, dynamic> serverSession) {
            store.remove(
              owner,
              'pending_start',
              serverSession['session_id'] as String,
            );
            final localState = store.get(
              owner,
              'session',
              serverSession['session_id'] as String,
            );
            if (localState != null) {
              final next = {
                ...localState,
                'pending_online': false,
                'report_epoch': serverSession['report_epoch'],
                'playback_epoch': serverSession['report_epoch'],
              };
              store.put(
                owner,
                'session',
                serverSession['session_id'] as String,
                next,
              );
              final active = store.get(
                owner,
                'active',
                localState['local_id'] as String,
              );
              if (active?['session_id'] == serverSession['session_id']) {
                store.put(owner, 'active', localState['local_id'] as String, {
                  ...active!,
                  ...next,
                  'seq': active['seq'],
                  'closed': active['closed'],
                });
              }
            }
          }
          store.ack(owner, row['id'] as String);
          store.remove(owner, 'playback_dependency', row['id'] as String);
          store.remove(
            owner,
            'operation_clock_alias',
            body['mutation_id'] as String,
          );
          if ((result['accepted'] == true || body['write_clock'] != null) &&
              savedSession != null) {
            _ackLocalCheckpoint(owner, savedSession, body);
          }
          if (result['current'] case final Map<String, dynamic> current) {
            if (result['accepted'] == true ||
                result['session'] is Map &&
                    current['session_id'] == body['session_id']) {
              store.put(owner, 'data_ack', row['id'] as String, {
                'id': row['id'],
                'version': current['version'],
              });
            }
            cacheProgress(owner, current);
            if (result['accepted'] == false && body['write_clock'] == null) {
              store.put(owner, 'candidate', body['session_id'] as String, {
                'watch_group_id': current['watch_group_id'] ?? 'default',
                'resource_uid': current['resource_uid'],
                'position_ms': body['position_ms'],
                'duration_ms': body['duration_ms'],
                'completed': body['completed'],
                'session_id': body['session_id'],
                'seq': body['seq'],
              });
            }
          }
        });
      } on RelayApiException catch (e) {
        if (e.code == 'resource_not_found' || e.code == 'sync_device_revoked') {
          store.put(owner, 'rejected', row['id'] as String, {
            'code': e.code,
            'body': body,
          });
          store.ack(owner, row['id'] as String);
        } else {
          rethrow;
        }
      }
    }
  }

  /// Written after the local player checkpoint, independently of upload timing.
  /// Device clocks and playback position magnitude do not decide ownership.
  void recordLocalCheckpoint(String local, String localSession) {
    if (!enabled) return;
    final owner = accountId!;
    final row = library.select(
      'SELECT position,duration,completed FROM account_progress WHERE account_id=? AND resource_id=? AND session=?',
      [
        progressOwner(
          owner,
          store.get(owner, 'active', local)?['watch_group_id'] as String?,
        ),
        local,
        localSession,
      ],
    ).firstOrNull;
    if (row == null)
      return; // Ignore saves fenced out by a newer player session.
    store.put(owner, 'local_checkpoint', local, {
      'watch_group_id':
          store.get(owner, 'active', local)?['watch_group_id'] ??
          store.watchGroup(owner),
      'local_id': local,
      'local_session': localSession,
      'position_ms': row['position'],
      'duration_ms': row['duration'],
      'completed': row['completed'] == 1,
    });
  }

  bool _hasLocalCheckpoint(String owner, String local, String resource) =>
      (store.get(owner, 'local_checkpoint', local) != null &&
          store.inWatchGroup(
            owner,
            store.get(owner, 'local_checkpoint', local)!,
          )) ||
      configuration.select(
        "SELECT 1 FROM account_sync_outbox WHERE account=? AND path=? AND COALESCE(json_extract(body,'\$.watch_group_id'),'default')=? LIMIT 1",
        [owner, '/playback/$resource/report', store.watchGroup(owner)],
      ).isNotEmpty ||
      store
          .all(owner, 'unmapped_sample')
          .any((s) => s['local_id'] == local && store.inWatchGroup(owner, s));

  void _ackLocalCheckpoint(
    String owner,
    Map<Object?, Object?> session,
    Map<Object?, Object?> sample,
  ) {
    final local = session['local_id'] as String?;
    if (local == null) return;
    final checkpoint = store.get(owner, 'local_checkpoint', local);
    if (checkpoint == null ||
        checkpoint['local_session'] != session['local_session'])
      return;
    if ([
      'position_ms',
      'duration_ms',
      'completed',
    ].every((k) => checkpoint[k] == sample[k])) {
      store.remove(owner, 'local_checkpoint', local);
    }
  }

  /// A crash or closing the player can leave a local tail after the last
  /// periodic upload sample. Queue it in its original session before opening
  /// a new one; never convert an old offline write into a fresh online claim.
  void _queueLocalCheckpoints(String owner) {
    for (final checkpoint in store.all(owner, 'local_checkpoint')) {
      final local = checkpoint['local_id'] as String;
      final active = store.get(owner, 'active', local);
      if (active == null ||
          active['local_session'] != checkpoint['local_session'])
        continue;
      final alreadyQueued =
          store.pending(owner).any((row) {
            if (!(row['path'] as String).endsWith('/report')) return false;
            final sample = jsonDecode(row['body'] as String) as Map;
            return sample['session_id'] == active['session_id'] &&
                [
                  'position_ms',
                  'duration_ms',
                  'completed',
                ].every((k) => checkpoint[k] == sample[k]);
          }) ||
          store
              .all(owner, 'unmapped_sample')
              .any(
                (sample) =>
                    sample['session_id'] == active['session_id'] &&
                    [
                      'position_ms',
                      'duration_ms',
                      'completed',
                    ].every((k) => checkpoint[k] == sample[k]),
              );
      if (!alreadyQueued)
        _sample(
          local,
          checkpoint['local_session'] as String,
          checkpoint['position_ms'] as int,
          checkpoint['duration_ms'] as int,
          completed: checkpoint['completed'] as bool,
          allowClosed: true,
          flush: false,
        );
    }
  }

  void cacheProgress(
    String owner,
    Map<String, dynamic> current, {
    bool localAction = false,
  }) {
    current = {'watch_group_id': 'default', ...current};
    if (!store.inWatchGroup(owner, current)) {
      final prior = store.get(
        owner,
        'progress',
        current['resource_uid'] as String,
        watchGroup: current['watch_group_id'] as String,
      );
      if (prior != null &&
          (prior['version'] as int) > (current['version'] as int))
        return;
      store.put(owner, 'progress', current['resource_uid'] as String, current);
      return;
    }
    final resourceId = current['resource_uid'] as String;
    if (!localAction &&
        (store.get(owner, 'progress_local', resourceId) != null ||
            _pendingActions(owner, resourceId).isNotEmpty)) {
      final old = store.get(owner, 'progress_remote', resourceId);
      if (old == null ||
          (old['version'] as int) <= (current['version'] as int)) {
        store.put(owner, 'progress_remote', resourceId, current);
      }
      return;
    }
    final previous = store.get(owner, 'progress', resourceId);
    if (previous != null &&
        (previous['version'] as int) > (current['version'] as int)) {
      return;
    }
    store.put(owner, 'progress', current['resource_uid'] as String, current);
    // Never overwrite an active local player session when a background pull arrives.
    for (final mapping in store.bindingsFor(
      owner,
      current['resource_uid'] as String,
    )) {
      final local = mapping['local_id'] as String;
      if (!localAction && _recordHeld(owner, local)) continue;
      if (!localAction &&
          _hasLocalCheckpoint(owner, local, current['resource_uid'] as String))
        continue;
      final opening = store.get(owner, 'opening_playback', local);
      if (!localAction &&
          opening != null &&
          DateTime.now().millisecondsSinceEpoch -
                  (opening['active_at'] as int) <
              45000)
        continue;
      final active = store.get(owner, 'active', local);
      if (active != null &&
          store.inWatchGroup(owner, active) &&
          active['closed'] != true &&
          DateTime.now().millisecondsSinceEpoch -
                  (active['active_at'] as int? ?? 0) <
              45000) {
        continue;
      }
      _queueLibrary(
        '''INSERT INTO account_progress(account_id,resource_id,session,position,duration,updated_at,completed)
        VALUES (?,?,?,?,?,?,?) ON CONFLICT(account_id,resource_id) DO UPDATE SET
        session=excluded.session,position=excluded.position,duration=excluded.duration,completed=excluded.completed,updated_at=excluded.updated_at
        WHERE session IS NOT excluded.session OR position IS NOT excluded.position OR duration IS NOT excluded.duration OR completed IS NOT excluded.completed OR updated_at IS NOT excluded.updated_at''',
        [
          progressOwner(owner),
          local,
          current['session_id'] ?? '',
          current['position_ms'],
          current['duration_ms'],
          DateTime.tryParse(current['updated_at'] as String? ?? '')
                  ?.millisecondsSinceEpoch ??
              0,
          current['completed'] == true ? 1 : 0,
        ],
      );
    }
  }

  Future<void> replayProgress(String owner, {bool useWorker = true}) async {
    final worker = useWorker ? executor?.call() : null;
    if (worker != null) {
      await worker.request('cacheProgress', {'owner': owner});
      checkAccount(owner);
      return;
    }
    var after = '';
    while (true) {
      checkAccount(owner);
      final rows = configuration.select(
        "SELECT id,data FROM account_sync WHERE account=? AND kind='progress' AND id>? ORDER BY id LIMIT 200",
        [owner, after],
      );
      if (rows.isEmpty) break;
      after = rows.last['id'] as String;
      store.transaction(
        () => LibraryDatabase.transaction(library, () {
          for (final row in rows) {
            cacheProgress(
              owner,
              jsonDecode(row['data'] as String) as Map<String, dynamic>,
            );
          }
        }),
      );
      if (rows.length == 200) await Future<void>.delayed(Duration.zero);
    }
  }

  void accountChanged() {
    if (!_closed) notifyListeners();
  }

  Future<void> pull(String owner) async {
    var cursor = store.get(owner, 'meta', 'cursor')?['value'] as int? ?? 0;
    int? until;
    for (var page = 0; page < 100; page++) {
      final result = await request(
        owner,
        '/changes?cursor=$cursor&limit=100${until == null ? '' : '&until=$until'}',
      );
      until = result['until'] as int;
      store.transaction(() {
        for (final item in result['items'] as List) {
          final change = Map<String, dynamic>.from(item as Map);
          final data = Map<String, dynamic>.from(change['data'] as Map);
          if (change['kind'] == 'progress') {
            cacheProgress(owner, data);
          } else if (change['kind'] == 'config') {
            cacheConfig(owner, change['id'] as String, data);
          } else {
            store.put(
              owner,
              change['kind'] as String,
              change['id'] as String,
              data,
            );
          }
        }
        cursor = result['cursor'] as int;
        store.put(owner, 'meta', 'cursor', {'value': cursor});
      });
      if (result['has_more'] != true) break;
    }
  }

  Map<String, dynamic> config(String document) {
    final owner = accountId;
    return owner == null
        ? {'id': document, 'version': 0, 'values': <String, dynamic>{}}
        : store.get(owner, 'config', document) ??
              {'id': document, 'version': 0, 'values': <String, dynamic>{}};
  }

  Map<String, dynamic> _remoteConfig(String owner, String document) =>
      store.get(owner, 'config_remote', document) ??
      store.get(owner, 'config', document) ??
      {'id': document, 'version': 0, 'values': <String, dynamic>{}};

  List<Map<String, dynamic>> _configProposals(String owner, String document) {
    final rows = store
        .all(owner, 'proposal')
        .where((p) => p['document'] == document)
        .toList();
    rows.sort((a, b) {
      final order = ((a['created'] as int?) ?? 0).compareTo(
        (b['created'] as int?) ?? 0,
      );
      return order != 0
          ? order
          : ((a['body'] as Map)['mutation_id'] as String).compareTo(
              (b['body'] as Map)['mutation_id'] as String,
            );
    });
    return rows;
  }

  /// `config` is the durable local view. Confirmed remote values are kept
  /// separately so pulls cannot overwrite edits whose save has not completed.
  void _projectConfig(String owner, String document) {
    final remote = _remoteConfig(owner, document);
    final values = Map<String, dynamic>.from(remote['values'] as Map);
    for (final row in _configProposals(owner, document)) {
      final patch = (row['body'] as Map)['patch'] as Map;
      for (final key in patch.keys.cast<String>()) {
        if (patch[key] == null) {
          values.remove(key);
        } else {
          values[key] = patch[key];
        }
      }
    }
    store.put(owner, 'config', document, {
      'id': document,
      ...remote,
      'values': values,
    });
  }

  Future<Map<String, dynamic>> _fetchConfig(
    String owner,
    String document,
  ) async {
    final result = await request(
      owner,
      '/configs/${Uri.encodeComponent(document)}',
    );
    cacheConfig(owner, document, result);
    return result;
  }

  Future<Map<String, dynamic>> readConfig(String document) async {
    final owner = accountId!;
    await _fetchConfig(owner, document);
    return config(document);
  }

  void cacheConfig(String owner, String document, Map<String, dynamic> value) {
    final previous = _remoteConfig(owner, document);
    if ((previous['version'] as int) > (value['version'] as int)) return;
    store.put(owner, 'config_remote', document, {'id': document, ...value});
    _projectConfig(owner, document);
  }

  final _configWrites = <(String, String), Future<void>>{};

  /// Commit the local value and retry identity before any network I/O. The
  /// returned Future succeeds only after the remote server confirms the write.
  Future<void> patchConfig(
    String document,
    Map<String, dynamic> patch, {
    bool resolve = false,
    int? occurredAt,
    String? clockId,
  }) {
    if (!enabled) return Future.error(StateError('sync_not_enabled'));
    final (owner, target) = _stageConfig(
      document,
      patch,
      resolve: resolve,
      occurredAt: occurredAt,
      clockId: clockId,
    );
    final key = (owner, document), previous = _configWrites[(owner, document)];
    late final Future<void> current;
    current =
        (() async {
          try {
            await previous;
          } catch (_) {
            // The next save retries the durable local write before proceeding.
          }
          checkAccount(owner);
          if (!enabled) throw StateError('sync_not_enabled');
          // Stop at this caller's write; later saves have their own completion.
          if (!_configProposals(owner, document).any(
            (p) =>
                (p['operation_id'] ?? (p['body'] as Map)['mutation_id']) ==
                target,
          )) {
            return;
          }
          for (final row in _configProposals(owner, document)) {
            await _sendConfigProposal(owner, row);
            if ((row['operation_id'] ?? (row['body'] as Map)['mutation_id']) ==
                target) {
              break;
            }
          }
        })().whenComplete(() {
          if (identical(_configWrites[key], current)) {
            unawaited(_configWrites.remove(key));
          }
        });
    _configWrites[key] = current;
    notifyListeners();
    return current;
  }

  (String owner, String operation) _stageConfig(
    String document,
    Map<String, dynamic> patch, {
    bool resolve = false,
    bool latestOnly = false,
    int? occurredAt,
    String? clockId,
  }) {
    if (_closed || accountId == null) throw StateError('space_required');
    final owner = accountId!;
    final rows = _configProposals(owner, document);
    final matches =
        (latestOnly && !resolve && rows.isNotEmpty ? [rows.last] : rows)
            .where(
              (p) =>
                  _canonical((p['body'] as Map)['patch']) == _canonical(patch),
            )
            .toList();
    late String target;
    var isNew = false;
    final localTime = occurredAt ?? DateTime.now().millisecondsSinceEpoch;
    store.transaction(() {
      if (store.get(owner, 'config_remote', document) == null) {
        store.put(
          owner,
          'config_remote',
          document,
          _remoteConfig(owner, document),
        );
      }
      if (matches.isNotEmpty &&
          !(resolve && matches.last['conflict'] == true)) {
        target =
            (matches.last['operation_id'] ??
                    (matches.last['body'] as Map)['mutation_id'])
                as String;
      } else {
        final saved = matches.isEmpty ? null : matches.last;
        final baseline = resolve
            ? _remoteConfig(owner, document)
            : config(document);
        final lastOrder = rows.fold<int>(
          0,
          (n, p) => ((p['created'] as int?) ?? 0) > n ? p['created'] as int : n,
        );
        final now = DateTime.now().microsecondsSinceEpoch;
        final created = resolve && saved != null
            ? saved['created'] ?? 0
            : (now > lastOrder ? now : lastOrder + 1);
        if (resolve && saved != null) {
          store.remove(
            owner,
            'proposal',
            (saved['body'] as Map)['mutation_id'] as String,
          );
        }
        target = SyncStore.newId();
        isNew = true;
        store.put(owner, 'proposal', target, {
          'document': document,
          'operation_id': target,
          'clock_id': clockId ?? target,
          'created': created,
          'baseline': baseline,
          'body': {
            'mutation_id': target,
            'base_version': baseline['version'],
            'patch': patch,
          },
        });
      }
      _projectConfig(owner, document);
    });
    if (isNew)
      _captureClock(
        owner,
        clockId ?? target,
        localTime,
        online: occurredAt == null,
      );
    return (owner, target);
  }

  /// Retry saved edits in local write order, not mutation UUID order.
  Future<void> retryConfig(String document) async {
    final owner = accountId!;
    while (true) {
      checkAccount(owner);
      final rows = _configProposals(owner, document);
      if (rows.isEmpty) return;
      await patchConfig(
        document,
        Map<String, dynamic>.from((rows.first['body'] as Map)['patch'] as Map),
      );
    }
  }

  Future<void> _sendConfigProposal(
    String owner,
    Map<String, dynamic> proposal,
  ) async {
    proposal = {
      ...proposal,
      'operation_id':
          proposal['operation_id'] ?? (proposal['body'] as Map)['mutation_id'],
    };
    final document = proposal['document'] as String;
    final body = await _clockedBody(
      owner,
      {
        ...Map<String, dynamic>.from(proposal['body'] as Map),
        'patch': _relativeFolders((proposal['body'] as Map)['patch'] as Map),
      },
      created: proposal['created'] as int?,
      clockId: proposal['clock_id'] as String?,
    );
    store.put(owner, 'proposal', body['mutation_id'] as String, {
      ...proposal,
      'body': body,
      'conflict': false,
    });
    final value = await request(
      owner,
      '/configs/${Uri.encodeComponent(document)}',
      method: 'PATCH',
      body: body,
    );
    store.transaction(() {
      cacheConfig(owner, document, value);
      store.remove(owner, 'proposal', body['mutation_id'] as String);
      _projectConfig(owner, document);
    });
    notifyListeners();
  }

  List<Map<String, dynamic>> sourceBindings() {
    final owner = accountId;
    return owner == null ? [] : store.all(owner, 'source_binding');
  }

  Future<List<Map<String, dynamic>>> sources() async {
    final owner = accountId!;
    final result = await request(owner, '/sources');
    return (result['items'] as List)
        .map((x) => Map<String, dynamic>.from(x as Map))
        .toList();
  }

  Future<void> bindSource(
    String localId, {
    required String name,
    required String protocol,
    required String namespace,
    String? sourceUid,
    String root = '',
  }) async {
    await registerSource(
      localId,
      name: name,
      protocol: protocol,
      namespace: namespace,
      sourceUid: sourceUid,
      root: root,
    );
    await synchronize();
  }

  /// Registers and binds a source without starting a sync, for callers that
  /// already run inside one. Returns the space source UID.
  Future<String> registerSource(
    String localId, {
    required String name,
    required String protocol,
    required String namespace,
    String? sourceUid,
    String root = '',
  }) async {
    if (!enabled) throw StateError('sync_not_enabled');
    final owner = accountId!, uid = sourceUid ?? SyncStore.newId();
    final source = await mutation(owner, '/sources/register', 'bind:$localId', {
      'source_uid': uid,
      'name': name,
      'protocol': protocol,
      'namespace': namespace,
    });
    store.transaction(() {
      store.put(owner, 'source', source['source_uid'] as String, source);
      store.put(owner, 'source_binding', localId, {
        'local_id': localId,
        'source_uid': source['source_uid'],
        'root': root,
      });
    });
    return source['source_uid'] as String;
  }

  String canonicalItem(
    Map<String, dynamic> binding,
    String item, {
    bool? pathProtocol,
  }) {
    final owner = pathProtocol == null ? accountId : null,
        source = owner == null
            ? null
            : store.get(owner, 'source', binding['source_uid'] as String);
    final paths =
        pathProtocol ??
        const [
          'smb',
          'webdav',
          'ftp',
          'sftp',
          's3',
          'local',
        ].contains(source?['protocol']);
    final normalized = paths ? item.replaceAll('\\', '/') : item;
    final rawRoot = binding['root'] as String? ?? '',
        root = paths ? rawRoot.replaceAll('\\', '/') : rawRoot;
    String canonical(String value) =>
        paths ? value.replaceFirst(RegExp(r'^/+'), '') : value;
    if (root.isEmpty) return canonical(normalized);
    final prefix = root.endsWith('/') ? root : '$root/';
    if (normalized == root) return '';
    if (!normalized.startsWith(prefix)) {
      throw StateError('root_mapping_mismatch');
    }
    return canonical(normalized.substring(prefix.length));
  }

  String? metadataKeyFor(String localMedia) {
    final row = library.select(
      'SELECT association FROM metadata_state WHERE media_id=?',
      [localMedia],
    ).firstOrNull;
    if (row?['association'] is! String) return null;
    final a = jsonDecode(row!['association'] as String);
    if (a is! Map ||
        !['tmdb', 'imdb', 'tvdb', 'bangumi'].contains(a['provider']) ||
        !['movie', 'episode', 'series'].contains(a['kind'])) {
      return null;
    }
    return '${a['provider']}:${a['kind']}:${a['id']}';
  }

  /// Metadata can finish independently on several devices. A stale resource
  /// version is harmless when another device already applied this identity;
  /// refresh the binding without creating a second resource or timeline.
  Future<Map<String, dynamic>> _identifyResource(
    String owner,
    Map<Object?, Object?> mapping,
    String key,
    String name,
  ) async {
    final path = '/resources/${mapping['resource_uid']}';
    Future<Map<String, dynamic>> update(Map<Object?, Object?> base) => request(
      owner,
      path,
      method: 'PATCH',
      body: {
        'mutation_id': SyncStore.newId(),
        'base_version': base['version'],
        'metadata_key': key,
        'name': name,
      },
    );
    try {
      return await update(mapping);
    } on RelayApiException catch (e) {
      if (e.code != 'version_conflict') rethrow;
      final current = await request(owner, path);
      if (current['deleted'] == true) rethrow;
      if (current['metadata_key'] == key) return current;
      // Rebase an unrelated edit (e.g. scan availability) once. A concurrent
      // different identification remains a conflict instead of being replaced.
      if (current['metadata_key'] != mapping['metadata_key']) rethrow;
      return update(current);
    }
  }

  Future<void> catalog(String owner) async {
    final worker = executor?.call();
    try {
      if (worker != null) {
        await _catalogInWorker(owner, worker);
      } else {
        await _catalogInline(owner);
      }
    } finally {
      catalogProgress = null;
      if (!_closed) notifyListeners();
    }
  }

  Future<void> _catalogInWorker(
    String owner,
    LibraryWorkExecutor worker,
  ) async {
    final revision =
        library
                .select(
                  "SELECT revision FROM library_revision WHERE domain='catalog'",
                )
                .single['revision']
            as int;
    final instance = library
        .select('SELECT value FROM library_instance')
        .single['value'];
    for (final binding in store.all(owner, 'source_binding')) {
      checkAccount(owner);
      final source = binding['local_id'] as String;
      final signature = _canonical([binding, instance]);
      final cursor = store.get(owner, 'catalog_cursor', source);
      final after =
          cursor?['binding'] == signature &&
              (cursor!['revision'] as int) <= revision
          ? cursor['revision'] as int
          : 0;
      if (after == revision) continue;
      final token = SyncStore.newId();
      final definition = store.get(
        owner,
        'source',
        binding['source_uid'] as String,
      );
      final paths = const [
        'smb',
        'webdav',
        'ftp',
        'sftp',
        's3',
        'local',
      ].contains(definition?['protocol']);
      final total = await worker.request('catalogStart', {
        'token': token,
        'source': source,
        'after': after,
        'until': revision,
      });
      if (total is int && total > 0) _catalogStep(total: total);
      try {
        var last = '';
        while (true) {
          checkAccount(owner);
          final rows = (await worker.request('catalogPage', {
            'token': token,
            'owner': owner,
            'last': last,
          }) as List).cast<Map<String, Object?>>();
          if (rows.isEmpty) break;
          last = rows.last['id'] as String;
          String? keyFor(Map<String, Object?> row) {
            final raw = row['association'];
            if (raw is! String) return null;
            final a = jsonDecode(raw);
            if (a is! Map ||
                !['tmdb', 'imdb', 'tvdb', 'bangumi'].contains(a['provider']) ||
                !['movie', 'episode', 'series'].contains(a['kind']))
              return null;
            return '${a['provider']}:${a['kind']}:${a['id']}';
          }

          final fresh = rows.where((r) => r['mapping'] == null).toList();
          if (rows.length > fresh.length) {
            _catalogStep(done: rows.length - fresh.length);
          }
          for (var offset = 0; offset < fresh.length;) {
            final payload = <Map<String, dynamic>>[],
                batch = <Map<String, Object?>>[];
            while (offset < fresh.length && batch.length < 25) {
              final row = fresh[offset];
              final item = <String, dynamic>{
                'source_uid': binding['source_uid'],
                'item_id': canonicalItem(
                  binding,
                  row['item'] as String,
                  pathProtocol: paths,
                ),
                'generation': 'initial',
                'name': row['name'],
                'metadata_key': ?keyFor(row),
              };
              if (payload.isNotEmpty &&
                  utf8.encode(jsonEncode([...payload, item])).length > 60000)
                break;
              payload.add(item);
              batch.add(row);
              offset++;
            }
            final response = await request(
              owner,
              '/resources/batch',
              body: {'mutation_id': SyncStore.newId(), 'items': payload},
            );
            final items = response['items'] as List;
            store.transaction(() {
              for (var i = 0; i < batch.length; i++) {
                final remote = Map<String, dynamic>.from(items[i] as Map),
                    local = batch[i];
                store.put(
                  owner,
                  'resource',
                  remote['resource_uid'] as String,
                  remote,
                );
                final mapping = <String, dynamic>{
                  'local_id': local['id'],
                  'media_id': local['media_id'],
                  ...remote,
                };
                store.put(
                  owner,
                  'resource_binding',
                  local['id'] as String,
                  mapping,
                );
                local['mapping'] = mapping;
              }
            });
            _catalogStep(done: batch.length);
          }
          for (final row in rows) {
            final mapping = row['mapping'] as Map?, key = keyFor(row);
            if (mapping == null ||
                key == null ||
                mapping['metadata_key'] == key)
              continue;
            final remote = await _identifyResource(
              owner,
              mapping,
              key,
              row['name'] as String,
            );
            store.transaction(() {
              store.put(
                owner,
                'resource',
                remote['resource_uid'] as String,
                remote,
              );
              store.put(owner, 'resource_binding', row['id'] as String, {
                'local_id': row['id'],
                'media_id': row['media_id'],
                ...remote,
              });
            });
          }
        }
        store.put(owner, 'catalog_cursor', source, {
          'binding': signature,
          'revision': revision,
        });
      } finally {
        await worker.request('catalogEnd', {'token': token});
      }
    }
  }

  /// Only fully completed local scans may publish missing files. Cloud
  /// projections, failed scans and removing a connection are not deletions.
  /// Use the existing registration batch to avoid one HTTP call per video.
  Future<bool> _syncAvailability(String owner) async {
    final observations = library.select(
      '''
      SELECT e.resource_id, MAX(e.available) AS available,
        json_group_array(json_array(e.file_source_id,e.seen,e.available,c.operation_id)) AS observation
      FROM evidence e LEFT JOIN file_source_state s ON s.file_source_id=e.file_source_id
      LEFT JOIN scan_clocks c ON c.file_source_id=e.file_source_id
      WHERE e.file_source_id NOT LIKE 'sync:%'
      GROUP BY e.resource_id
      HAVING MIN(CASE WHEN s.status=? THEN 1 ELSE 0 END)=1
      ORDER BY e.resource_id''',
      [ScanStatus.done],
    );
    final mappings = {
      for (final m in store.all(owner, 'resource_binding'))
        m['local_id'] as String: m,
    };
    final batch = <Map<String, dynamic>>[], pending = <(String, String)>[];
    var changed = false;
    Future<void> send() async {
      if (batch.isEmpty) return;
      final result = await request(
        owner,
        '/resources/batch',
        body: {
          'mutation_id': SyncStore.newId(),
          'items': [...batch],
        },
      );
      store.transaction(() {
        for (final value in result['items'] as List) {
          final resource = Map<String, dynamic>.from(value as Map);
          store.put(
            owner,
            'resource',
            resource['resource_uid'] as String,
            resource,
          );
        }
        for (final (local, observation) in pending) {
          store.put(owner, 'availability_observation', local, {
            'value': observation,
          });
        }
      });
      changed = true;
      batch.clear();
      pending.clear();
    }

    for (final row in observations) {
      checkAccount(owner);
      final local = row['resource_id'] as String,
          observation = row['observation'] as String;
      if (store.get(owner, 'availability_observation', local)?['value'] ==
          observation)
        continue;
      final mapping = mappings[local];
      if (mapping == null) continue;
      final remote = store.get(
        owner,
        'resource',
        mapping['resource_uid'] as String,
      );
      if (remote == null || remote['deleted'] == true) continue;
      final available = row['available'] == 1;
      final scanClock = library.select(
        'SELECT operation_id,completed FROM scan_clocks WHERE file_source_id IN (SELECT file_source_id FROM evidence WHERE resource_id=?) ORDER BY completed DESC LIMIT 1',
        [local],
      ).firstOrNull;
      final persisted = store.get(owner, 'availability_clock', local);
      final clockId =
          scanClock?['operation_id'] as String? ??
          persisted?['id'] as String? ??
          SyncStore.newId();
      final clockTime = scanClock?['completed'] as int? ?? 0;
      _captureClock(owner, clockId, clockTime, online: false);
      store.put(owner, 'availability_clock', local, {'id': clockId});
      final stamp = (await _clockedBody(owner, {
        'mutation_id': clockId,
      }, created: clockTime * 1000))['write_clock'];
      final item = <String, dynamic>{
        'source_uid': remote['source_uid'],
        'item_id': remote['item_id'],
        'generation': remote['generation'],
        'name': remote['name'],
        'available': available,
        'write_clock': stamp,
      };
      // Registration batches share the API's 64 KiB request limit.
      if (batch.isNotEmpty &&
          (batch.length == 25 ||
              utf8
                      .encode(
                        jsonEncode({
                          'mutation_id': '00000000-0000-4000-8000-000000000000',
                          'items': [...batch, item],
                        }),
                      )
                      .length >
                  60000))
        await send();
      batch.add(item);
      pending.add((local, observation));
    }
    await send();
    return changed;
  }

  Future<void> _catalogInline(String owner) async {
    final mappings = <String, Map<String, dynamic>>{};
    final revision =
        library
                .select(
                  "SELECT revision FROM library_revision WHERE domain='catalog'",
                )
                .single['revision']
            as int;
    final libraryInstance = library
        .select('SELECT value FROM library_instance WHERE id=1')
        .single['value'];
    for (final binding in store.all(owner, 'source_binding')) {
      final cursorKey = binding['local_id'] as String;
      final cursor = store.get(owner, 'catalog_cursor', cursorKey);
      final signature = _canonical([binding, libraryInstance]);
      final after =
          cursor?['binding'] == signature &&
              (cursor!['revision'] as int) <= revision
          ? cursor['revision'] as int
          : 0;
      if (after == revision) continue;
      final rows = library.select(
        'SELECT r.*,s.association FROM sync_resource_changes c INDEXED BY sync_resource_revision JOIN resources r ON r.id=c.resource_id LEFT JOIN metadata_state s ON s.media_id=r.media_id WHERE c.revision>? AND r.source=? ORDER BY r.id',
        [after, binding['local_id']],
      );
      if (rows.isEmpty) {
        store.put(owner, 'catalog_cursor', cursorKey, {
          'binding': signature,
          'revision': revision,
        });
        continue;
      }
      for (final row in configuration.select(
        "SELECT id,data FROM account_sync WHERE account=? AND kind='resource_binding' AND id IN (SELECT value FROM json_each(?))",
        [owner, jsonEncode(rows.map((r) => r['id']).toList())],
      )) {
        mappings[row['id'] as String] =
            jsonDecode(row['data'] as String) as Map<String, dynamic>;
      }
      final definition = store.get(
        owner,
        'source',
        binding['source_uid'] as String,
      );
      final paths = const [
        'smb',
        'webdav',
        'ftp',
        'sftp',
        's3',
        'local',
      ].contains(definition?['protocol']);
      String? keyFor(Row row) {
        final raw = row['association'];
        if (raw is! String) return null;
        final a = jsonDecode(raw);
        if (a is! Map ||
            !['tmdb', 'imdb', 'tvdb', 'bangumi'].contains(a['provider']) ||
            !['movie', 'episode', 'series'].contains(a['kind'])) {
          return null;
        }
        return '${a['provider']}:${a['kind']}:${a['id']}';
      }

      final fresh = rows.where((r) => !mappings.containsKey(r['id'])).toList();
      _catalogStep(total: rows.length, done: rows.length - fresh.length);
      for (var offset = 0; offset < fresh.length;) {
        final batch = <Row>[], payload = <Map<String, dynamic>>[];
        while (offset < fresh.length && batch.length < 25) {
          final row = fresh[offset],
              item = {
                'source_uid': binding['source_uid'],
                'item_id': canonicalItem(
                  binding,
                  row['item'] as String,
                  pathProtocol: paths,
                ),
                'generation': 'initial',
                'name': row['name'],
                'metadata_key': ?keyFor(row),
              };
          if (payload.isNotEmpty &&
              utf8.encode(jsonEncode([...payload, item])).length > 60000) {
            break;
          }
          batch.add(row);
          payload.add(item);
          offset++;
        }
        final response = await request(
          owner,
          '/resources/batch',
          body: {'mutation_id': SyncStore.newId(), 'items': payload},
        );
        final items = response['items'] as List;
        for (var i = 0; i < batch.length; i++) {
          final remote = Map<String, dynamic>.from(items[i] as Map),
              local = batch[i];
          store.put(
            owner,
            'resource',
            remote['resource_uid'] as String,
            remote,
          );
          final mapping = {
            'local_id': local['id'],
            'media_id': local['media_id'],
            ...remote,
          };
          store.put(owner, 'resource_binding', local['id'] as String, mapping);
          mappings[local['id'] as String] = mapping;
        }
        _catalogStep(done: batch.length);
      }
      for (final row in rows) {
        final local = row['id'] as String,
            mapping = mappings[local],
            key = keyFor(row);
        if (mapping == null || key == null || mapping['metadata_key'] == key) {
          continue;
        }
        final remote = await _identifyResource(
          owner,
          mapping,
          key,
          row['name'] as String,
        );
        store.put(owner, 'resource', remote['resource_uid'] as String, remote);
        store.put(owner, 'resource_binding', local, {
          'local_id': local,
          'media_id': row['media_id'],
          ...remote,
        });
      }
      store.put(owner, 'catalog_cursor', cursorKey, {
        'binding': signature,
        'revision': revision,
      });
    }
  }

  void materializeOfflineSessions(String owner) {
    for (final session
        in store
            .all(owner, 'session')
            .where((s) => s['resource_uid'] == null)) {
      final mapping = store.get(
        owner,
        'resource_binding',
        session['local_id'] as String,
      );
      if (mapping == null) continue;
      if (mapping['generation'] != 'initial') {
        error = 'content_confirmation_required';
        continue;
      }
      final samples =
          store
              .all(owner, 'unmapped_sample')
              .where((s) => s['session_id'] == session['session_id'])
              .toList()
            ..sort((a, b) => (a['seq'] as int).compareTo(b['seq'] as int));
      if (samples.isEmpty) continue;
      final sampleTimes =
          samples.map((s) => s['created']).whereType<int>().toList()..sort();
      final started =
          session['created'] as int? ??
          (sampleTimes.isEmpty ? null : sampleTimes.first - 1);
      store.transaction(() {
        final resource = mapping['resource_uid'] as String;
        store.enqueue(owner, '/playback/$resource/start', {
          'mutation_id': SyncStore.newId(),
          'watch_group_id': session['watch_group_id'] ?? 'default',
          'session_id': session['session_id'],
          'base_version': 0,
          'offline': true,
        }, created: started);
        for (final sample in samples) {
          final wire = {...sample}
            ..remove('local_id')
            ..remove('created');
          store.enqueue(
            owner,
            '/playback/$resource/report',
            wire,
            created: sample['created'] as int?,
          );
          store.remove(
            owner,
            'unmapped_sample',
            '${session['session_id']}:${sample['seq']}',
          );
        }
        final next = {
          ...session,
          'resource_uid': resource,
          'report_epoch': null,
          'pending_online': false,
        };
        store.put(owner, 'session', session['session_id'] as String, next);
        final active = store.get(
          owner,
          'active',
          session['local_id'] as String,
        );
        if (active?['session_id'] == session['session_id']) {
          store.put(owner, 'active', session['local_id'] as String, {
            ...active!,
            'resource_uid': resource,
            'pending_online': false,
          });
        }
      });
    }
  }

  /// Rebuild the local catalog from account cache. Endpoints and authorization
  /// are supplied by a connection the user explicitly associated on THIS device.
  String? _projectedStamp, _projectedOwner;
  int _projectedRevision = -1,
      _projectedExternal = -1,
      _projectedInvalidation = -1;
  String _projectionStamp(String owner) => _canonical([
    owner,
    store.catalogRevision,
    configuration.select('PRAGMA data_version').single.values.single,
    configuration
        .select(
          'SELECT instance_id,config_json FROM plugin_instance_configs ORDER BY instance_id',
        )
        .map((r) => r.values.toList())
        .toList(),
    configuration
        .select("SELECT id,source_id,root FROM file_sources ORDER BY id")
        .map((r) => r.values.toList())
        .toList(),
    library
        .select(
          "SELECT revision FROM library_revision WHERE domain='projection'",
        )
        .single['revision'],
  ]);

  /// Connector folders come from the administrator's shared selection. They
  /// hold projected evidence; creating them never schedules a directory scan.
  List<Map<String, String>> _catalogScopes(
    String owner,
    Map<String, dynamic> binding,
  ) {
    final source = binding['local_id'] as String;
    final uid = binding['source_uid'] as String;
    final base = 'sync:$owner:$uid:$source';
    final shared = store.get(owner, 'source', uid);
    final values = config('source:$uid')['values'] as Map;
    if (!(shared?['namespace'] as String? ?? '').startsWith('connector:') ||
        values['scan_roots'] is! List) {
      return [
        {
          'id': base,
          'root': binding['root'] as String? ?? '',
          'name': 'Account sync',
        },
      ];
    }
    final scopes = <Map<String, String>>[];
    final opaque = SourceVisibility.opaqueItems(shared?['protocol']);
    final localFolders = configuration.select(
      "SELECT id,root,name FROM file_sources WHERE source_id=? AND id NOT LIKE 'sync:%' AND id NOT LIKE 'sync-folder:%'",
      [source],
    );
    for (final relative
        in (values['scan_roots'] as List)
            .cast<String>()
            .map(SourceVisibility.folderPath)
            .toSet()) {
      final root = binding['root'] as String? ?? '';
      // Media server folders are IDs; only Plex addresses start with a slash.
      final path = opaque
          ? (relative.isNotEmpty && shared?['protocol'] == 'plex'
                ? '/$relative'
                : relative)
          : root.isEmpty
          ? (relative.isEmpty ? '' : '/$relative')
          : '${root.replaceFirst(RegExp(r'/+$'), '')}/$relative';
      final existing = localFolders
          .where(
            (row) => opaque
                ? SourceVisibility.folderPath(row['root'] as String? ?? '') ==
                      relative
                : (row['root'] ?? '') == path,
          )
          .firstOrNull;
      scopes.add({
        'id':
            existing?['id'] as String? ??
            'sync-folder:$owner:$uid:$source:${Uri.encodeComponent(relative)}',
        'root': path,
        'name':
            existing?['name'] as String? ??
            (relative.isEmpty
                ? (shared?['name'] as String? ?? 'Account sync')
                : relative.split('/').last),
        'relative': relative,
      });
    }
    final active = scopes.map((scope) => scope['id']).toSet();
    for (final old in configuration.select(
      'SELECT id FROM file_sources WHERE source_id=?',
      [source],
    )) {
      final id = old['id'] as String;
      if ((id == base || id.startsWith('sync-folder:$owner:$uid:$source:')) &&
          !active.contains(id)) {
        configuration.execute('DELETE FROM file_sources WHERE id=?', [id]);
        library.execute('DELETE FROM evidence WHERE file_source_id=?', [id]);
        library.execute('DELETE FROM media_evidence WHERE file_source_id=?', [
          id,
        ]);
        library.execute(
          'DELETE FROM sync_catalog_projection WHERE account=? AND scope=?',
          [owner, id],
        );
      }
    }
    return scopes;
  }

  void projectCatalog(
    String owner, {
    List<Map<String, dynamic>>? locatorSubset,
  }) {
    checkAccount(owner);
    final stamp = _projectionStamp(owner);
    if (locatorSubset == null && _projectedStamp == stamp) return;
    final external =
        configuration.select('PRAGMA data_version').single.values.single as int;
    final invalidation =
        library
                .select(
                  "SELECT revision FROM library_revision WHERE domain='projection'",
                )
                .single['revision']
            as int;
    final dirty = locatorSubset != null
        ? locatorSubset.map((l) => l['resource_uid'] as String).toSet()
        : _projectedOwner == owner &&
              external == _projectedExternal &&
              invalidation == _projectedInvalidation
        ? store.catalogResourcesSince(owner, _projectedRevision)
        : null;
    final locators =
        locatorSubset ??
        (dirty == null
            ? store.all(owner, 'locator')
            : store.forResources(owner, 'locator', dirty));
    final remoteResources = {
      for (final r
          in dirty == null
              ? store.all(owner, 'resource')
              : store.forResources(owner, 'resource', dirty))
        r['resource_uid']: r,
    };
    final bound = {
      for (final mapping
          in dirty == null
              ? store.all(owner, 'resource_binding')
              : store.forResources(owner, 'resource_binding', dirty))
        mapping['resource_uid'],
    };
    store.transaction(
      () => LibraryDatabase.transaction(library, () {
        for (final binding in store.all(owner, 'source_binding')) {
          final source = binding['local_id'] as String,
              sourceUid = binding['source_uid'] as String;
          final config = configuration.select(
            'SELECT instance_id,plugin_id FROM plugin_instance_configs WHERE instance_id=?',
            [source],
          ).firstOrNull;
          if (config == null) continue;
          final opaque = SourceVisibility.opaqueItems(
            store.get(owner, 'source', sourceUid)?['protocol'],
          );
          for (final folder in _catalogScopes(owner, binding)) {
            final scope = folder['id']!;
            configuration.execute(
              'INSERT OR IGNORE INTO file_sources(id,source_id,root,name,enabled,created) VALUES (?,?,?,?,1,?)',
              [
                scope,
                source,
                folder['root'],
                folder['name'],
                DateTime.now().millisecondsSinceEpoch,
              ],
            );
            if (opaque && scope.startsWith('sync-folder:')) {
              // Earlier versions added a slash, which no server knows.
              configuration.execute(
                'UPDATE file_sources SET root=? WHERE id=? AND root<>?',
                [folder['root'], scope, folder['root']],
              );
            }
            final projected = {
              for (final p in library.select(
                "SELECT resource_uid,signature FROM sync_catalog_projection WHERE account=? AND scope=? ${dirty == null ? '' : 'AND resource_uid IN (SELECT value FROM json_each(?))'}",
                [owner, scope, if (dirty != null) jsonEncode(dirty.toList())],
              ))
                p['resource_uid']: p['signature'],
            };
            for (final locator in locators.where(
              (l) => l['source_uid'] == sourceUid,
            )) {
              final remote = remoteResources[locator['resource_uid']];
              if (remote == null) continue;
              final relative = folder['relative'];
              final itemPath = remote['item_id'] as String;
              if (!opaque &&
                  relative != null &&
                  relative.isNotEmpty &&
                  itemPath != relative &&
                  !itemPath.startsWith('$relative/')) {
                continue;
              }
              final signature = _canonical([binding, folder, locator, remote]);
              if (projected[remote['resource_uid']] == signature &&
                  bound.contains(remote['resource_uid'])) {
                continue;
              }
              if (remote['deleted'] == true || remote['available'] == false) {
                for (final old in store.bindingsFor(
                  owner,
                  remote['resource_uid'] as String,
                )) {
                  library.execute(
                    'UPDATE evidence SET available=0 WHERE file_source_id=? AND resource_id=?',
                    [scope, old['local_id']],
                  );
                }
                continue;
              }
              final uid = remote['resource_uid'] as String,
                  root = binding['root'] as String? ?? '',
                  item = remote['item_id'] as String;
              final localItem = root.isEmpty
                  ? (const ['smb', 'webdav', 'ftp', 'sftp', 's3'].contains(
                          (config['plugin_id'] as String).replaceFirst(
                            RegExp(r'^source\.'),
                            '',
                          ),
                        )
                        ? '/$item'
                        : item)
                  : root.endsWith('/')
                  ? '$root$item'
                  : '$root/$item';
              final existing = LibraryRepository.reader(
                library,
                configuration,
              ).resourceFor(source, localItem).firstOrNull;
              final boundResource = existing == null
                  ? store
                        .bindingsFor(owner, uid)
                        .map(
                          (mapping) => library.select(
                            'SELECT * FROM resources WHERE id=?',
                            [mapping['local_id']],
                          ).firstOrNull,
                        )
                        .whereType<Row>()
                        .firstOrNull
                  : null;
              // The catalog does not say which library holds a media server's
              // item, so only this device's scan can place it in one.
              if (opaque &&
                  relative != null &&
                  relative.isNotEmpty &&
                  library.select(
                    'SELECT 1 FROM evidence WHERE file_source_id=? AND resource_id=? AND available=1',
                    [scope, (existing ?? boundResource)?['id']],
                  ).isEmpty) {
                continue;
              }
              final oldMapping = existing == null
                  ? null
                  : store.get(
                      owner,
                      'resource_binding',
                      existing['id'] as String,
                    );
              // A confirmed replacement keeps the former resource and progress, but
              // moves only the current locator to a new local resource identity.
              String local, media;
              if (existing != null &&
                  (oldMapping == null || oldMapping['resource_uid'] == uid)) {
                local = existing['id'] as String;
                media = existing['media_id'] as String;
              } else if (existing == null && boundResource != null) {
                local = boundResource['id'] as String;
                media = boundResource['media_id'] as String;
              } else {
                local = 'sync-$uid';
                media = 'sync-${remote['media_uid']}';
                library.execute(
                  'INSERT OR IGNORE INTO media(id,title) VALUES (?,?)',
                  [media, remote['name']],
                );
                if (library.updatedRows > 0 && remote['name'] is String) {
                  LibrarySearchIndex.upsert(
                    library,
                    media,
                    remote['name'] as String,
                  );
                }
                if (existing != null) {
                  library.execute(
                    'UPDATE resources SET source=? WHERE id=? AND source=? AND item=?',
                    [
                      '@retired:${oldMapping?['resource_uid'] ?? existing['id']}',
                      existing['id'],
                      source,
                      existing['item'],
                    ],
                  );
                  library.execute(
                    'DELETE FROM resource_locators WHERE source=? AND item IN (?,?)',
                    [source, existing['item'], localItem],
                  );
                  library.execute(
                    'UPDATE evidence SET available=0 WHERE resource_id=?',
                    [existing['id']],
                  );
                }
                library.execute(
                  'INSERT OR IGNORE INTO resources(id,media_id,source,item,name) VALUES (?,?,?,?,?)',
                  [local, media, source, localItem, remote['name']],
                );
                library.execute(
                  'INSERT OR REPLACE INTO resource_locators VALUES (?,?,?)',
                  [source, localItem, local],
                );
              }
              library.execute(
                'INSERT OR IGNORE INTO resource_locators VALUES (?,?,?)',
                [source, localItem, local],
              );
              library.execute(
                'INSERT OR IGNORE INTO memberships VALUES (?,?)',
                [media, DateTime.now().millisecondsSinceEpoch],
              );
              library.execute(
                'INSERT OR REPLACE INTO evidence(file_source_id,resource_id,seen,available) VALUES (?,?,?,1)',
                [scope, local, 'cloud'],
              );
              library.execute(
                'INSERT OR IGNORE INTO media_evidence VALUES (?,?)',
                [scope, media],
              );
              MetadataQueue.observe(library, media);
              store.put(owner, 'resource_binding', local, {
                'local_id': local,
                'media_id': media,
                ...remote,
                'locator_version': locator['version'],
              });
              library.execute(
                'INSERT INTO sync_catalog_projection VALUES (?,?,?,?) ON CONFLICT(account,scope,resource_uid) DO UPDATE SET signature=excluded.signature',
                [owner, scope, uid, signature],
              );
            }
          }
        }
      }),
    );
    if (locatorSubset != null) return;
    _projectedStamp = _projectionStamp(owner);
    _projectedOwner = owner;
    _projectedRevision = store.catalogRevision;
    _projectedExternal = external;
    _projectedInvalidation =
        library
                .select(
                  "SELECT revision FROM library_revision WHERE domain='projection'",
                )
                .single['revision']
            as int;
  }

  /// Bounded leases let the UI's small progress writes run between batches.
  Future<void> projectCatalogBatched(
    String owner, {
    int batchSize = 200,
    bool useWorker = true,
    Set<String>? resourceUids,
  }) async {
    checkAccount(owner);
    final stamp = _projectionStamp(owner);
    if (_projectedStamp == stamp) return;
    final worker = useWorker ? executor?.call() : null;
    if (worker != null) {
      final external =
          configuration.select('PRAGMA data_version').single.values.single
              as int;
      final invalidation =
          library
                  .select(
                    "SELECT revision FROM library_revision WHERE domain='projection'",
                  )
                  .single['revision']
              as int;
      final ids =
          _projectedOwner == owner &&
              _projectedExternal == external &&
              _projectedInvalidation == invalidation
          ? store.catalogResourcesSince(owner, _projectedRevision)
          : null;
      await worker.request('projectCatalog', {
        'owner': owner,
        'ids': ids?.toList(),
        'batchSize': batchSize,
      });
      _projectedOwner = owner;
      _projectedRevision = store.catalogRevision;
      _projectedExternal =
          configuration.select('PRAGMA data_version').single.values.single
              as int;
      _projectedInvalidation =
          library
                  .select(
                    "SELECT revision FROM library_revision WHERE domain='projection'",
                  )
                  .single['revision']
              as int;
      checkAccount(owner);
    } else {
      var after = '';
      while (true) {
        checkAccount(owner);
        final rows = configuration.select(
          "SELECT id,data FROM account_sync WHERE account=? AND kind='locator' AND id>? ${resourceUids == null ? '' : "AND json_extract(data,'\$.resource_uid') IN (SELECT value FROM json_each(?))"} ORDER BY id LIMIT ?",
          [
            owner,
            after,
            if (resourceUids != null) jsonEncode(resourceUids.toList()),
            batchSize,
          ],
        );
        if (rows.isEmpty) {
          // Shared empty folders still need a local scope even when there is
          // no catalog row to drive the first projection batch.
          if (after.isEmpty) projectCatalog(owner, locatorSubset: const []);
          break;
        }
        after = rows.last['id'] as String;
        projectCatalog(
          owner,
          locatorSubset: [
            for (final row in rows)
              jsonDecode(row['data'] as String) as Map<String, dynamic>,
          ],
        );
        if (rows.length == batchSize) await Future<void>.delayed(Duration.zero);
      }
    }
    _projectedStamp = _projectionStamp(owner);
  }

  Future<Map<String, dynamic>> registerResource(
    String owner,
    Map<String, dynamic> binding,
    Row row, {
    String generation = 'initial',
    bool bindLocal = true,
  }) async {
    final local = row['id'] as String;
    String? metadataKey;
    final metadata = library.select(
      'SELECT association FROM metadata_state WHERE media_id=?',
      [row['media_id']],
    ).firstOrNull;
    if (metadata?['association'] case final String raw) {
      final association = jsonDecode(raw);
      if (association is Map &&
          [
            'tmdb',
            'imdb',
            'tvdb',
            'bangumi',
          ].contains(association['provider']) &&
          ['movie', 'episode', 'series'].contains(association['kind'])) {
        metadataKey =
            '${association['provider']}:${association['kind']}:${association['id']}';
      }
    }
    final result = await request(
      owner,
      '/resources/register',
      body: {
        'mutation_id': SyncStore.newId(),
        'source_uid': binding['source_uid'],
        'item_id': canonicalItem(binding, row['item'] as String),
        'generation': generation,
        if (generation != 'initial') 'confirmed_replacement': true,
        if (generation != 'initial')
          'base_locator_version':
              store.get(owner, 'resource_binding', local)?['locator_version'] ??
              1,
        'name': row['name'],
        'metadata_key': ?metadataKey,
      },
    );
    store.put(owner, 'resource', result['resource_uid'] as String, result);
    if (bindLocal) {
      store.put(owner, 'resource_binding', local, {
        'local_id': local,
        'media_id': row['media_id'],
        ...result,
      });
    }
    return result;
  }

  Future<void> replaceResource(String local) async {
    final owner = accountId!,
        row = library.select('SELECT * FROM resources WHERE id=?', [
          local,
        ]).first;
    final binding = store.get(owner, 'source_binding', row['source'] as String);
    if (binding == null) throw StateError('source_not_bound');
    final key = 'replace:$local';
    final proposed =
        store.get(owner, 'replacement', key) ??
        {'generation': SyncStore.newId()};
    store.put(owner, 'replacement', key, proposed);
    await registerResource(
      owner,
      binding,
      row,
      generation: proposed['generation'] as String,
      bindLocal: false,
    );
    store.remove(owner, 'replacement', key);
    await synchronize();
    notifyListeners();
  }

  Map<String, dynamic>? resourceBinding(String local) {
    final owner = accountId;
    return owner == null ? null : store.get(owner, 'resource_binding', local);
  }

  /// Resolve only the selected resource. Opening history must not drain the
  /// outbox or register unrelated catalog items before it can read checkpoints.
  Future<Map<String, dynamic>?> resourceForHistory(String local) async {
    final cached = resourceBinding(local);
    if (cached != null) return cached;
    if (!enabled) return null;
    final owner = accountId!;
    final row = library.select('SELECT * FROM resources WHERE id=?', [
      local,
    ]).firstOrNull;
    if (row == null) return null;
    final source = row['source'] as String;
    if (store.get(owner, 'source_binding', source) == null) {
      await _syncSources(owner);
      checkAccount(owner);
    }
    final binding = store.get(owner, 'source_binding', source);
    if (binding == null) return null;
    // A concurrent background sync may already have registered this resource.
    if (resourceBinding(local) == null) {
      await registerResource(owner, binding, row);
    }
    checkAccount(owner);
    return resourceBinding(local);
  }

  String? _indexOwner;
  int _indexRevision = -1, _indexDataVersion = -1;
  final _mediaOverlay = <String, Map<String, dynamic>>{};
  final _hidden = <String>{};
  void _refreshMediaIndex() {
    final owner = accountId,
        dataVersion =
            configuration.select('PRAGMA data_version').single.values.single
                as int;
    if (owner == _indexOwner &&
        store.mediaRevision == _indexRevision &&
        dataVersion == _indexDataVersion) {
      return;
    }
    _indexOwner = owner;
    _indexRevision = store.mediaRevision;
    _indexDataVersion = dataVersion;
    _mediaOverlay.clear();
    _hidden.clear();
    if (owner == null) return;
    for (final row in configuration.select(
      """SELECT DISTINCT json_extract(b.data,'\$.media_id') AS media
      FROM account_sync c JOIN account_sync b ON b.account=c.account AND b.kind='resource_binding'
        AND json_extract(b.data,'\$.media_uid')=substr(c.id,7)
      WHERE c.account=? AND c.kind='config' AND substr(c.id,1,6)='media:' AND json_extract(c.data,'\$.values.hidden')=1""",
      [owner],
    )) {
      if (row['media'] is String) _hidden.add(row['media'] as String);
    }
  }

  Map<String, dynamic> mediaOverrides(String localMedia) {
    _refreshMediaIndex();
    final cached = _mediaOverlay[localMedia];
    if (cached != null) return cached;
    final owner = _indexOwner;
    if (owner == null) return {};
    final row = configuration
        .select(
          """SELECT json_extract(c.data,'\$.values') AS fields
      FROM account_sync b LEFT JOIN account_sync c ON c.account=b.account AND c.kind='config'
        AND c.id='media:'||json_extract(b.data,'\$.media_uid')
      WHERE b.account=? AND b.kind='resource_binding' AND json_extract(b.data,'\$.media_id')=?
      ORDER BY b.id DESC LIMIT 1""",
          [owner, localMedia],
        )
        .firstOrNull;
    final fields = row?['fields'] is String
        ? jsonDecode(row!['fields'] as String) as Map<String, dynamic>
        : <String, dynamic>{};
    if (_mediaOverlay.length >= 512)
      _mediaOverlay.remove(_mediaOverlay.keys.first);
    return _mediaOverlay[localMedia] = fields;
  }

  Set<String> hiddenMedia() {
    _refreshMediaIndex();
    return _hidden;
  }

  /// Whether the Space shares [item], found while scanning the folder
  /// [fileSource]. A media server's items carry no path, so the scanned
  /// library decides for them.
  bool scanAllows(
    String localSource,
    String item, {
    bool folder = false,
    String? fileSource,
  }) {
    final owner = accountId;
    if (owner == null) return true;
    final binding = store.get(owner, 'source_binding', localSource);
    if (binding == null) return true;
    final values = config('source:${binding['source_uid']}')['values'] as Map;
    if (values['scan_enabled'] == false) return false;
    final roots = (values['scan_roots'] as List? ?? []).cast<String>();
    if (fileSource != null &&
        SourceVisibility.opaqueItems(
          store.get(
            owner,
            'source',
            binding['source_uid'] as String,
          )?['protocol'],
        )) {
      final folder = SourceVisibility.folderPath(
        configuration.select('SELECT root FROM file_sources WHERE id=?', [
                  fileSource,
                ]).firstOrNull?['root']
                as String? ??
            '',
      );
      final excluded = (values['scan_exclusions'] as List? ?? [])
          .cast<String>()
          .map(SourceVisibility.folderPath)
          .toSet();
      return !excluded.contains('') &&
          !excluded.contains(folder) &&
          !excluded.contains(SourceVisibility.folderPath(item)) &&
          SourceVisibility.sharesFolder(roots, folder);
    }
    final relative = canonicalItem(
      binding,
      item,
    ).replaceAll('\\', '/').replaceFirst(RegExp(r'^/+'), '');
    bool matches(String rule) =>
        rule.isEmpty || relative == rule || relative.startsWith('$rule/');
    if ((values['scan_exclusions'] as List? ?? []).cast<String>().any(
      matches,
    )) {
      return false;
    }
    return roots.isEmpty ||
        roots.any((r) => matches(r) || (folder && r.startsWith('$relative/')));
  }

  Future<Map<String, dynamic>?> begin(String local, String localSession) async {
    if (!enabled) return null;
    final owner = accountId!;
    final deadline = _PlaybackStartDeadline();
    store.put(owner, 'opening_playback', local, {
      'local_session': localSession,
      'active_at': DateTime.now().millisecondsSinceEpoch,
    });
    try {
      return await _beginPlayback(local, localSession, deadline);
    } on RelayApiException catch (e) {
      if (e.code != 'app_update_required') rethrow;
      return null;
    } finally {
      deadline.close();
      if (store.get(owner, 'opening_playback', local)?['local_session'] ==
          localSession) {
        store.remove(owner, 'opening_playback', local);
      }
    }
  }

  Future<Map<String, dynamic>?> _beginPlayback(
    String local,
    String localSession,
    _PlaybackStartDeadline deadline,
  ) async {
    final owner = accountId!;
    var binding = resourceBinding(local);
    if (binding == null) {
      try {
        await deadline.run(() => catalog(owner));
      } catch (e) {
        checkAccount(owner);
        if (e is RelayApiException && e.status < 500 && e.status != 429) {
          rethrow;
        }
        final row = library.select('SELECT source FROM resources WHERE id=?', [
          local,
        ]).firstOrNull;
        if (row != null &&
            store.get(owner, 'source_binding', row['source'] as String) !=
                null) {
          final state = {
            'owner': owner,
            'local_id': local,
            'local_session': localSession,
            'resource_uid': null,
            'session_id': SyncStore.newId(),
            'playback_epoch': null,
            'seq': 0,
            'closed': false,
            'runtime_id': _runtime,
            'active_at': DateTime.now().millisecondsSinceEpoch,
          };
          store.put(owner, 'active', local, state);
          store.put(owner, 'session', state['session_id'] as String, state);
        }
        return null;
      }
      binding = resourceBinding(local);
    }
    if (binding == null) return null;
    final resource = binding['resource_uid'] as String;
    // Also protect outboxes written by older App versions, before durable
    // local_checkpoint markers existed. Opening may already have fenced this
    // row with the new local player session; its saved position is still valid.
    final localBeforeUpload = _hasLocalCheckpoint(owner, local, resource)
        ? library.select(
            'SELECT position,duration,completed FROM account_progress WHERE account_id=? AND resource_id=?',
            [progressOwner(owner), local],
          ).firstOrNull
        : null;
    var baseline =
        store.get(owner, 'progress', resource) ??
        {'version': 0, 'position_ms': 0, 'duration_ms': 0, 'completed': false};
    final session = SyncStore.newId();
    Map<String, dynamic>? response;
    var timedOut = false;
    final startId = SyncStore.newId();
    try {
      if (_hasLocalCheckpoint(owner, local, resource)) {
        _queueLocalCheckpoints(owner);
        await deadline.run(() => flush(owner, playbackOnly: true));
      }
      baseline = await deadline.run(
        () => request(owner, '/playback/$resource'),
      );
      await deadline.run(() => ensureSeries(local));
      for (final doc in [
        'subtitle:resource:$resource',
        if (seriesDocument(local) != null) seriesDocument(local)!,
      ]) {
        await deadline.run(() => readConfig(doc));
      }
      final body = {
        'mutation_id': startId,
        'session_id': session,
        'base_version': baseline['version'],
      };
      store.put(owner, 'pending_start', session, body);
      response = await deadline.run(
        () => request(owner, '/playback/$resource/start', body: body),
      );
    } on RelayApiException catch (e) {
      if (e.code == 'version_conflict') {
        store.remove(owner, 'pending_start', session);
      } else if (e.status < 500 && e.status != 429) {
        rethrow;
      }
    } on TimeoutException {
      timedOut = true;
      /* Keep exact pending start if commit status is unknown. */
    } on http.ClientException {
      /* Connection unavailable; preserve baseline. */
    } on SocketException {
      /* Offline playback uses persisted baseline. */
    }
    if (response == null) {
      final body =
          store.get(owner, 'pending_start', session) ??
          {
            'mutation_id': startId,
            'session_id': session,
            'base_version': baseline['version'],
            'offline': true,
          };
      // An uncertain online start is retried as-is, never converted into a second start.
      store.enqueue(owner, '/playback/$resource/start', body);
    }
    final state = {
      'owner': owner,
      'local_id': local,
      'local_session': localSession,
      'resource_uid': resource,
      'session_id': session,
      'playback_epoch': response == null
          ? null
          : (response['session'] as Map)['report_epoch'],
      'seq': 0,
      'report_epoch': response == null
          ? null
          : (response['session'] as Map)['report_epoch'],
      'closed': false,
      'runtime_id': _runtime,
      'active_at': DateTime.now().millisecondsSinceEpoch,
      'pending_online':
          response == null &&
          store.get(owner, 'pending_start', session) != null,
    };
    store.transaction(() {
      store.put(owner, 'active', local, state);
      store.put(owner, 'session', session, state);
      if (response != null) {
        cacheProgress(
          owner,
          Map<String, dynamic>.from(response['current'] as Map),
        );
        store.remove(owner, 'pending_start', session);
      }
    });
    // Null leaves the player on its local checkpoint after the time budget.
    if (timedOut || _hasLocalCheckpoint(owner, local, resource)) return null;
    final current = response == null
        ? baseline
        : Map<String, dynamic>.from(response['current'] as Map);
    if (localBeforeUpload != null &&
        (localBeforeUpload['position'] != current['position_ms'] ||
            localBeforeUpload['duration'] != current['duration_ms'] ||
            (localBeforeUpload['completed'] == 1) != current['completed'])) {
      return null;
    }
    return current;
  }

  void sample(
    String local,
    String localSession,
    int position,
    int duration, {
    String? event,
    bool completed = false,
  }) => _sample(
    local,
    localSession,
    position,
    duration,
    event: event,
    completed: completed,
  );

  void _sample(
    String local,
    String localSession,
    int position,
    int duration, {
    String? event,
    bool completed = false,
    bool allowClosed = false,
    bool flush = true,
  }) {
    if (!enabled || duration <= 0) return;
    final owner = accountId!;
    final active = store.get(owner, 'active', local);
    if (active == null ||
        active['local_session'] != localSession ||
        (active['closed'] == true && !allowClosed)) {
      return;
    }
    final mutationId = SyncStore.newId();
    final recordedTime = DateTime.now().millisecondsSinceEpoch;
    store.transaction(() {
      final seq = (active['seq'] as int) + 1;
      active['seq'] = seq;
      active['active_at'] = DateTime.now().millisecondsSinceEpoch;
      final body = {
        'mutation_id': mutationId,
        'watch_group_id': active['watch_group_id'] ?? 'default',
        'session_id': active['session_id'],
        'playback_epoch': active['playback_epoch'],
        'seq': seq,
        'position_ms': position.clamp(0, duration),
        'duration_ms': duration,
        'completed': completed,
        'event': ?event,
        if (event != null) 'checkpoint_id': SyncStore.newId(),
      };
      if (active['resource_uid'] == null) {
        store.put(owner, 'unmapped_sample', '${active['session_id']}:$seq', {
          'local_id': local,
          'created': DateTime.now().microsecondsSinceEpoch,
          ...body,
        });
      } else {
        store.enqueue(
          owner,
          '/playback/${active['resource_uid']}/report',
          body,
        );
      }
      store.put(owner, 'active', local, active);
    });
    _captureClock(owner, mutationId, recordedTime);
    if (flush) unawaited(synchronizeProgress());
  }

  void end(String local, String localSession) {
    final owner = accountId;
    if (owner == null) return;
    final active = store.get(owner, 'active', local);
    if (active?['local_session'] != localSession) return;
    store.put(owner, 'active', local, {...active!, 'closed': true});
  }

  Future<List<Map<String, dynamic>>> history(String resource) async {
    final owner = accountId!, items = <Map<String, dynamic>>[];
    String? cursor;
    do {
      final result = await request(
        owner,
        '/playback/$resource/history?limit=100${cursor == null ? '' : '&cursor=${Uri.encodeQueryComponent(cursor)}'}',
      );
      items.addAll(
        (result['items'] as List).map(
          (x) => Map<String, dynamic>.from(x as Map),
        ),
      );
      cursor = result['next_cursor'] as String?;
    } while (cursor != null);
    items.sort((a, b) {
      final epoch = (b['playback_epoch'] as int? ?? -1).compareTo(
        a['playback_epoch'] as int? ?? -1,
      );
      return epoch != 0 ? epoch : (b['seq'] as int).compareTo(a['seq'] as int);
    });
    store.transaction(() {
      // Points deleted on another device are gone here as well.
      _forgetHistory(
        owner,
        resource,
        keep: {for (final p in items) p['checkpoint_id'] as String},
      );
      for (final point in items) {
        store.put(owner, 'checkpoint', point['checkpoint_id'] as String, {
          'resource_uid': resource,
          ...point,
        });
      }
    });
    return items;
  }

  void _applyLocalProgressAction(String owner, Map<String, dynamic> current) {
    if (!store.inWatchGroup(owner, current)) {
      cacheProgress(owner, current);
      return;
    }
    final resource = current['resource_uid'] as String;
    closeActiveFor(owner, resource);
    for (final binding in store.bindingsFor(owner, resource)) {
      store.remove(owner, 'local_checkpoint', binding['local_id'] as String);
    }
    // Explicit clear/restore/resume is a user decision, unlike background pull.
    cacheProgress(owner, current, localAction: true);
  }

  Future<void> restore(
    String resource,
    String checkpoint,
    int baseVersion,
  ) async {
    final owner = accountId!;
    _fencePendingPlaybackClocks(owner, resource);
    final result = await mutation(
      owner,
      '/playback/$resource/restore',
      'restore:$resource:$checkpoint',
      {
        'base_version': baseVersion,
        'session_id': SyncStore.newId(),
        'checkpoint_id': checkpoint,
      },
    );
    _applyLocalProgressAction(
      owner,
      Map<String, dynamic>.from(result['current'] as Map),
    );
    notifyListeners();
  }

  Future<void> setStateFor(String local, String state) async {
    final owner = accountId!, binding = resourceBinding(local);
    if (binding == null) return;
    final resource = binding['resource_uid'] as String;
    _fencePendingPlaybackClocks(owner, resource);
    final p = await request(owner, '/playback/$resource');
    final result = await mutation(
      owner,
      '/playback/$resource/state',
      'state:$local:$state',
      {
        'base_version': p['version'],
        'session_id': SyncStore.newId(),
        'state': state,
      },
    );
    _applyLocalProgressAction(
      owner,
      Map<String, dynamic>.from(result['current'] as Map),
    );
    notifyListeners();
  }

  String? seriesDocument(String local) {
    final owner = accountId;
    if (owner == null) return null;
    final mapping = store.get(owner, 'resource_binding', local);
    final series = store.get(
      owner,
      'series_binding',
      mapping?['media_id'] as String? ?? '',
    );
    return series == null ? null : 'subtitle:series:${series['media_uid']}';
  }

  Map<String, dynamic>? subtitleRule(String local) {
    final binding = resourceBinding(local);
    if (binding == null) return null;
    for (final doc in [
      'subtitle:resource:${binding['resource_uid']}',
      if (seriesDocument(local) != null) seriesDocument(local)!,
    ]) {
      final values = Map<String, dynamic>.from(config(doc)['values'] as Map);
      if (values.isNotEmpty) return values;
    }
    return null;
  }

  Future<void> ensureSeries(String local) async {
    final owner = accountId!, binding = resourceBinding(local);
    if (binding == null) return;
    final media = binding['media_id'] as String;
    if (store.get(owner, 'series_binding', media) != null) return;
    final ancestors = library.select(
      '''WITH RECURSIVE parents(id,depth) AS (
      SELECT ?,0 UNION ALL SELECT r.parent_id,p.depth+1 FROM metadata_relations r JOIN parents p ON r.child_id=p.id WHERE p.depth<3)
      SELECT ms.media_id,ms.association FROM metadata_state ms JOIN parents p ON p.id=ms.media_id''',
      [media],
    );
    for (final row in ancestors) {
      if (row['association'] is! String) continue;
      final a = jsonDecode(row['association'] as String);
      if (a is! Map ||
          a['kind'] != 'series' ||
          !['tmdb', 'imdb', 'tvdb', 'bangumi'].contains(a['provider'])) {
        continue;
      }
      final result = await request(
        owner,
        '/media/register',
        body: {
          'mutation_id': SyncStore.newId(),
          'metadata_key': '${a['provider']}:series:${a['id']}',
          'name': binding['name'],
        },
      );
      store.put(owner, 'series_binding', media, result);
      break;
    }
  }

  Future<void> saveSubtitleRule(
    String local,
    Map<String, dynamic> rule, {
    bool onlyResource = false,
  }) async {
    if (!enabled) return;
    await ensureSeries(local);
    final binding = resourceBinding(local);
    if (binding == null) return;
    final document = onlyResource ? null : seriesDocument(local);
    await patchConfig(
      document ?? 'subtitle:resource:${binding['resource_uid']}',
      rule,
    );
  }

  void closeActiveFor(String owner, String resource) {
    for (final binding
        in store
            .all(owner, 'resource_binding')
            .where((m) => m['resource_uid'] == resource)) {
      final local = binding['local_id'] as String,
          active = store.get(owner, 'active', local);
      if (active != null && store.inWatchGroup(owner, active)) {
        store.put(owner, 'active', local, {...active, 'closed': true});
      }
    }
  }

  String deviceName(String id) {
    final owner = accountId;
    if (owner == null) return id;
    final devices =
        store.get(owner, 'meta', 'devices')?['items'] as List? ?? [];
    return devices
                .whereType<Map<Object?, Object?>>()
                .where((d) => d['device_id'] == id)
                .firstOrNull?['name']
            as String? ??
        id;
  }

  /// The server-assigned id of this install's device in the current space.
  String? get localDeviceId {
    final owner = accountId;
    if (owner == null) return null;
    return store.get(owner, 'meta', 'device')?['device_id'] as String?;
  }

  List<Map<String, dynamic>> get devices {
    final owner = accountId;
    if (owner == null) return [];
    return (store.get(owner, 'meta', 'devices')?['items'] as List? ?? [])
        .map((v) => Map<String, dynamic>.from(v as Map))
        .toList();
  }

  /// The space as the server last described it (`/v1/spaces/current`).
  Map<String, dynamic> get spaceProfile {
    final owner = accountId;
    if (owner == null) return const {};
    return store.get(owner, 'meta', 'space') ?? const {};
  }

  /// Email of the account linked to this space, when the server reports it.
  String? get linkedEmail =>
      spaceProfile['accountEmail'] as String? ??
      (hasLinkedAccount || !usesSpaceSession ? emailAccount.email : null);

  List<Map<String, dynamic>> _metaItems(String key) {
    final owner = accountId;
    if (owner == null) return [];
    return (store.get(owner, 'meta', key)?['items'] as List? ?? [])
        .map((v) => Map<String, dynamic>.from(v as Map))
        .toList();
  }

  /// Connectors bound to the space (Remote Access).
  List<Map<String, dynamic>> get spaceConnectors => _metaItems('connectors');

  bool get hasConnectorStatus {
    final owner = accountId;
    return owner != null &&
        spaceAdmin &&
        store.get(owner, 'meta', 'connectors') != null;
  }

  Future<void> refreshConnectors() async {
    final owner = accountId;
    if (owner == null || !spaceAdmin) return;
    await _loadSpaceResources(owner, 'connectors');
  }

  Future<void> _loadSpaceResources(String owner, String kind) async {
    final items = await account.spaceResources(kind, expectedSpace: owner);
    checkAccount(owner);
    if (spaceAdmin) store.put(owner, 'meta', kind, {'items': items});
  }

  /// Media services published by the space's connectors.
  List<Map<String, dynamic>> get spaceServices => _metaItems('services');

  /// Refreshes everything the space page lists: the space profile, devices,
  /// connectors and services. Each part fails on its own so one unavailable
  /// list never hides the others; the first error is rethrown at the end.
  Future<void> loadSpaceOverview() async {
    if (accountId == null) return;
    Object? failure;
    Future<void> part(Future<void> Function() load) async {
      try {
        await load();
      } catch (e) {
        if (e is StateError && e.message == 'account_changed') rethrow;
        failure ??= e;
      }
    }

    await part(() => _resolveSpace(force: true));
    // The first resolve can move an account-keyed cache to the space id.
    final owner = accountId;
    if (owner == null) return;
    await part(loadWatchGroups);
    await part(() async {
      final list = await request(owner, '/devices');
      store.put(owner, 'meta', 'devices', list);
      // The list names the caller's own device, so its role is known even
      // before a full sync has registered it here.
      final self = (list['items'] as List? ?? [])
          .whereType<Map<String, dynamic>>()
          .where((d) => d['device_id'] == list['device_id'])
          .firstOrNull;
      if (self != null) {
        _cacheDevice(owner, {
          ...?store.get(owner, 'meta', 'device'),
          ...Map<String, dynamic>.from(self),
        });
      }
    });
    for (final kind in ['connectors', 'services']) {
      if (!spaceAdmin) {
        store.put(owner, 'meta', kind, {'items': <Object?>[]});
        continue;
      }
      await part(() => _loadSpaceResources(owner, kind));
    }
    notifyListeners();
    if (failure != null) throw failure!;
  }

  Future<void> revokeDevice(String id) async {
    final owner = accountId!;
    await mutation(owner, '/devices/$id/revoke', 'revoke:$id', {});
    final updated = devices
        .map((d) => d['device_id'] == id ? {...d, 'revoked': true} : d)
        .toList();
    store.put(owner, 'meta', 'devices', {'items': updated});
    if (store.get(owner, 'meta', 'device')?['device_id'] == id) {
      error = 'sync_device_revoked';
    }
    notifyListeners();
  }

  Future<void> reactivateDevice() async {
    final owner = accountId!,
        id = store.get(owner, 'meta', 'device')?['device_id'] as String?;
    if (id == null) throw StateError('sync_device_required');
    await mutation(owner, '/devices/$id/restore', 'device-restore:$id', {});
    await registerDevice(owner);
    unawaited(synchronize());
  }

  Future<Map<String, dynamic>> currentProgress(String resource) async {
    final owner = accountId!, p = await request(owner, '/playback/$resource');
    cacheProgress(owner, p);
    return p;
  }

  Future<Map<String, dynamic>> mutation(
    String owner,
    String path,
    String key,
    Map<String, dynamic> body,
  ) async {
    final pending = store.get(owner, 'operation', key);
    final exact =
        pending ??
        {
          'mutation_id': SyncStore.newId(),
          if (path.startsWith('/playback/'))
            'watch_group_id': store.watchGroup(owner),
          ...body,
        };
    store.put(owner, 'operation', key, exact);
    try {
      final result = await request(owner, path, body: exact);
      store.remove(owner, 'operation', key);
      return result;
    } on RelayApiException catch (e) {
      if (e.status < 500 &&
          e.status != 429 &&
          e.code != 'app_update_required') {
        store.remove(owner, 'operation', key);
      }
      rethrow;
    }
  }

  Future<void> acceptCandidate(Map<String, dynamic> candidate, int base) async {
    final owner = accountId!, resource = candidate['resource_uid'] as String;
    _fencePendingPlaybackClocks(owner, resource);
    final result = await mutation(
      owner,
      '/playback/$resource/resume',
      'candidate:${candidate['session_id']}',
      {
        'base_version': base,
        'session_id': SyncStore.newId(),
        'source_session_id': candidate['session_id'],
        'source_seq': candidate['seq'],
      },
    );
    store.remove(owner, 'candidate', candidate['session_id'] as String);
    _applyLocalProgressAction(
      owner,
      Map<String, dynamic>.from(result['current'] as Map),
    );
    notifyListeners();
  }

  Future<void> importLocalProgress() async {
    if (!enabled) return;
    final owner = accountId!;
    await _syncSources(owner);
    checkAccount(owner);
    await catalog(owner);
    for (final mapping in store.all(owner, 'resource_binding')) {
      final local = mapping['local_id'] as String;
      if (store.get(owner, 'imported', local) != null) continue;
      // Only this Space's partition: progress saved while sync was paused or
      // moved from the local partition when this device created the Space.
      // Another partition is never imported.
      final row = library.select(
        'SELECT * FROM account_progress WHERE account_id=? AND resource_id=?',
        [progressOwner(owner), local],
      ).firstOrNull;
      if (row == null || (row['duration'] as int) <= 0) continue;
      final resource = mapping['resource_uid'] as String,
          session = SyncStore.newId();
      // Baseline zero intentionally protects ANY existing remote state/reset.
      store.transaction(() {
        store.enqueue(owner, '/playback/$resource/start', {
          'mutation_id': SyncStore.newId(),
          'session_id': session,
          'base_version': 0,
          'offline': true,
        });
        store.enqueue(owner, '/playback/$resource/report', {
          'mutation_id': SyncStore.newId(),
          'session_id': session,
          'playback_epoch': null,
          'seq': 1,
          'position_ms': row['position'],
          'duration_ms': row['duration'],
          'completed': row['completed'] == 1,
          'event': 'exit',
          'checkpoint_id': SyncStore.newId(),
        });
        store.put(owner, 'imported', local, {'session_id': session});
      });
    }
    await synchronize();
  }

  @override
  void dispose() {
    final owner = accountId;
    if (owner != null) {
      for (final active in store.all(owner, 'active')) {
        if (active['runtime_id'] == _runtime) {
          store.put(owner, 'active', active['local_id'] as String, {
            ...active,
            'closed': true,
          });
        }
      }
    }
    _closed = true;
    _timer?.cancel();
    _dataSyncTimer?.cancel();
    unawaited(_eventsSocket?.close(1000));
    _closeEvents();
    _eventsRenew?.cancel();
    if (_ownsSpaceAccount) _spaceAccount.close();
    if (_ownsAccount) _platformAccount.close();
    super.dispose();
  }
}
