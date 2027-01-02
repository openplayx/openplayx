import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../data/analytics/analytics_service.dart';
import '../../data/sync/space_crypto.dart';
import '../../data/sync/sync_service.dart';
import '../../data/sync/sync_space_identity.dart';
import '../../data/sync/sync_store.dart';
import '../../data/remote_access/relay_subscription.dart';
import '../../data/remote_access/social_sign_in.dart';
import 'cloud_sign_in_handoff.dart';

/// The application's Space boundary. Screens observe this model and submit
/// business operations; transport, sync tables and key handling stay in this layer.
/// The caller owns [AccountSyncService]; dispose the model before the service.
class SpaceModel extends ChangeNotifier {
  SpaceModel(AccountSyncService service) : _service = service {
    _service.addListener(_changed);
    debugDisplayOverride.addListener(_changed);
  }

  final AccountSyncService _service;
  void _changed() => notifyListeners();

  /// Cloud drive sign-ins a phone of this Space makes for a television.
  late final cloudSignIn = CloudSignInHandoff(() => _service.account);

  /// Display values a snapshot tour substitutes to capture states a single
  /// device cannot reach (member role, missing key, revoked device, errors).
  /// Keys are getter names; `catalogProgress` takes `[done, total]`. Only
  /// what screens read changes, business operations keep the real values.
  /// Ignored in release builds.
  static final debugDisplayOverride = ValueNotifier<Map<String, Object?>>(
    const {},
  );
  T _shown<T>(String key, T actual) {
    if (kReleaseMode) return actual;
    final values = debugDisplayOverride.value;
    return values.containsKey(key) ? values[key] as T : actual;
  }

  String? get accountId => _service.accountId;
  String? get spaceId => _service.spaceId;
  bool get enabled => _shown('enabled', _service.enabled);
  bool get busy => _service.busy;
  DateTime? get lastSyncAt => _service.lastSyncAt;
  String? get error => _shown('error', _service.error);
  bool get anonymous => _shown('anonymous', _service.anonymous);
  bool get usesSpaceSession =>
      _shown('usesSpaceSession', _service.usesSpaceSession);
  bool get hasLinkedAccount =>
      _shown('hasLinkedAccount', _service.hasLinkedAccount);
  bool get spaceAdmin => _shown('spaceAdmin', _service.spaceAdmin);
  bool get spaceKeyMissing =>
      _shown('spaceKeyMissing', _service.spaceKeyMissing);
  String? get linkedEmail => _shown('linkedEmail', _service.linkedEmail);
  String? get email => _service.emailAccount.email;
  String? get accountDisplayName => _service.emailAccount.displayName;
  bool get hasAccountSession => _service.emailAccount.signedIn;
  String? get localDeviceId => _service.localDeviceId;
  String get watchGroupId => _service.watchGroupId;
  static String newWatchGroupId() => SyncStore.newId();
  List<Map<String, dynamic>> get watchGroups =>
      _snapshots(_service.watchGroups);
  Future<void> loadWatchGroups() => _service.loadWatchGroups();
  Future<void> setDeviceWatchGroup(
    String device,
    String group, {
    String? name,
  }) => _service.setDeviceWatchGroup(device, group, name: name);
  String? get deviceRole => accountId == null
      ? null
      : _shown(
          'deviceRole',
          _service.store.get(accountId!, 'meta', 'device')?['role'] as String?,
        );
  int get mediaRevision => _service.store.mediaRevision;
  int get pendingCount => _shown('pendingCount', _service.pendingCount);
  int get configurationConflicts => _service.proposals.where((p) => p['conflict'] == true).length;
  int get pendingConfigUploads => _service.pendingConfigUploads;
  int get pendingProgressUploads =>
      _shown('pendingProgressUploads', _service.pendingProgressUploads);
  int get pendingProgressUnmapped =>
      _shown('pendingProgressUnmapped', _service.pendingProgressUnmapped);
  ({int done, int total})? get catalogProgress {
    final shown = _shown<Object?>('catalogProgress', _service.catalogProgress);
    return shown is List
        ? (done: (shown[0] as num).toInt(), total: (shown[1] as num).toInt())
        : shown as ({int done, int total})?;
  }

  // Return detached, read-only snapshots, never mutable sync cache objects.
  static Map<String, dynamic> _snapshot(Map<String, dynamic> value) =>
      Map<String, dynamic>.unmodifiable(
        value.map((key, value) => MapEntry(key, _freeze(value))),
      );
  static Object? _freeze(Object? value) => switch (value) {
    Map() => _snapshot(Map<String, dynamic>.from(value)),
    List() => List<Object?>.unmodifiable(value.map(_freeze)),
    _ => value,
  };
  static List<Map<String, dynamic>> _snapshots(
    List<Map<String, dynamic>> values,
  ) => List.unmodifiable(values.map(_snapshot));
  Map<String, dynamic> get spaceProfile => _snapshot(_service.spaceProfile);
  List<Map<String, dynamic>> get devices => _snapshots(_service.devices);
  List<Map<String, dynamic>> get spaceConnectors =>
      _snapshots(_service.spaceConnectors);
  List<Map<String, dynamic>> get spaceServices =>
      _snapshots(_service.spaceServices);
  List<Map<String, dynamic>> get candidates => _snapshots(_service.candidates);
  List<Map<String, dynamic>> get resources => accountId == null
      ? const []
      : _snapshots(_service.store.all(accountId!, 'resource_binding'));
  List<Map<String, dynamic>> sourceBindings() =>
      _snapshots(_service.sourceBindings());
  Map<String, dynamic> config(String document) =>
      _snapshot(_service.config(document));
  Map<String, dynamic>? resourceBinding(String local) {
    final value = _service.resourceBinding(local);
    return value == null ? null : _snapshot(value);
  }

  Future<Map<String, dynamic>?> resourceForHistory(String local) async {
    final value = await _service.resourceForHistory(local);
    return value == null ? null : _snapshot(value);
  }

  Map<String, dynamic>? subtitleRule(String local) {
    final value = _service.localSubtitleRule(local);
    return value == null ? null : _snapshot(value);
  }

  String deviceName(String id) => _service.deviceName(id);

  /// Stable business error codes keep screens independent of transport errors.
  static String failureCode(Object error) => switch (error) {
    RelayApiException(:final code) => code,
    StateError(:final message) => message.toString(),
    _ => 'sync_unavailable',
  };

  Future<void> refresh() => _service.synchronize();
  Future<void> enable() => _service.enable();
  void disable() => _service.disable();
  bool get hasConnectorStatus => _service.hasConnectorStatus;
  Future<void> refreshConnectors() => _service.refreshConnectors();
  Future<void> loadSpaceOverview() => _service.loadSpaceOverview();
  Future<void> linkEmailAccount() => _service.linkEmailAccount();
  Future<void> revokeDevice(String id) => _service.revokeDevice(id);
  Future<void> reactivateDevice() => _service.reactivateDevice();
  Future<void> importLocalProgress() async => _service.queueProgressImport();
  Future<void> acceptCandidate(
    Map<String, dynamic> candidate,
    int base,
  ) async => _service.acceptLocalCandidate(candidate, base);
  Future<Map<String, dynamic>> readConfig(String document) async =>
      _snapshot(_service.config(document));
  Future<void> patchConfig(
    String document,
    Map<String, dynamic> patch, {
    bool resolve = false,
  }) async {
    _service.saveConfiguration(document, patch, resolve: resolve);
  }

  Map<String, dynamic> cachedProgress(String resource) =>
      _snapshot(_service.localProgress(resource));
  List<Map<String, dynamic>> cachedHistory(String resource) =>
      _snapshots(_service.localHistory(resource));
  Future<Map<String, dynamic>> currentProgress(String resource) async {
    await _service.currentProgress(resource);
    return cachedProgress(resource);
  }

  Future<List<Map<String, dynamic>>> history(String resource) async =>
      _snapshots(await _service.history(resource));
  Future<void> restore(String resource, String checkpoint, int base) async =>
      _service.restoreLocal(resource, checkpoint, base);
  Future<void> setStateFor(String local, String state) async =>
      _service.saveLocalState(local, state);
  Future<void> replaceResource(String local) async =>
      _service.queueReplacement(local);
  Future<Map<String, dynamic>?> begin(String local, String localSession) async {
    final value = _service.beginLocalPlayback(local, localSession);
    return value == null ? null : _snapshot(value);
  }

  void sample(
    String local,
    String localSession,
    int position,
    int duration, {
    String? event,
    bool completed = false,
  }) => _service.sampleLocalPlayback(
    local,
    localSession,
    position,
    duration,
    event: event,
    completed: completed,
  );
  void end(String local, String localSession) =>
      _service.end(local, localSession);
  Future<void> saveSubtitleRule(
    String local,
    Map<String, dynamic> rule, {
    bool onlyResource = false,
  }) async =>
      _service.saveLocalSubtitleRule(local, rule, onlyResource: onlyResource);

  static void validateSpacePassword(String password) =>
      SpaceCrypto.validatePassword(password);

  Future<Map<String, dynamic>> spacePasswordStatus() =>
      _service.spacePasswordStatus();

  Future<void> unlockSpacePassword(String password) async {
    await _service.spaces.unlockPassword(password);
    _service.spaceKeyChanged();
    notifyListeners();
  }

  Future<void> setSpacePassword(
    String password, {
    String? previous,
    bool reset = false,
    String? expectedSpace,
  }) async {
    if (reset) {
      final owner = await _service.resolvePasswordSpace();
      if (expectedSpace == null || owner != expectedSpace) {
        throw StateError('account_changed');
      }
    }
    await _service.spaces.setPassword(
      password,
      previous: previous,
      reset: reset,
      resetAccount: reset ? _service.emailAccount : null,
    );
    _service.spaceKeyChanged();
    notifyListeners();
  }

  Future<void> recoverSpaceWithPassword(String space, String password) async {
    if (accountId != null) throw StateError('sync_space_already_connected');
    await _service.spaces.recoverWithPassword(space, password);
    _service.accountChanged();
    await prepareDevice(space);
  }

  Future<String?> recoveryKey() => _service.spaces.recoveryKey();
  Future<String> createSpace() => _service.spaces.create();

  /// Moves the local partition into the created Space, then registers this
  /// device. Both are idempotent, so a failed attempt can be retried.
  Future<void> prepareCreatedSpace(String key) async {
    final space = recoverySpaceId(key);
    _service.checkAccount(space);
    await _service.adoptLocalPartition(space);
    await prepareDevice(space);
  }

  Future<void> prepareDevice([String? expectedOwner]) async {
    final owner = expectedOwner ?? accountId!;
    _service.checkAccount(owner);
    await _service.registerDevice(owner);
    _service.checkAccount(owner);
    _service.accountChanged();
  }

  Future<Map<String, dynamic>> deviceEnrollment() async =>
      _snapshot(await _service.deviceEnrollment());

  Future<void> enrollDevice(
    String expectedOwner, {
    String? replaceDeviceId,
  }) async {
    _service.checkAccount(expectedOwner);
    await _service.registerDevice(
      expectedOwner,
      replaceDeviceId: replaceDeviceId,
      reactivate: true,
    );
    _service.checkAccount(expectedOwner);
    _service.accountChanged();
  }

  Future<String> rotateRecovery() async {
    final owner = accountId!;
    try {
      return await _service.spaces.rotateRecovery();
    } on RelayApiException catch (error) {
      if (error.code != 'sync_device_required') rethrow;
      await prepareDevice(owner);
      return _service.spaces.rotateRecovery();
    }
  }

  Future<void> login(String email, String password) =>
      _service.emailAccount.login(email, password);
  Future<void> loginWithProvider(SocialCredential credential) =>
      _service.emailAccount.loginWithProvider(
        credential.provider.name,
        credential.idToken,
        nonce: credential.nonce,
        displayName: credential.displayName,
      );
  Future<void> requestRegistration(String email) =>
      _service.emailAccount.requestRegistration(email);
  Future<void> completeRegistration(
    String email,
    String code,
    String password,
  ) => _service.emailAccount.completeRegistration(email, code, password);
  Future<void> logoutEmail() async {
    disable();
    await _service.emailAccount.logout();
    _service.accountChanged();
  }

  /// The signed-in email or social account, whatever Space the device uses.
  String? get accountUserId => _service.emailAccount.userId;

  Future<void> deleteAccount() async {
    await _service.emailAccount.deleteAccount();
    if (!usesSpaceSession) disable();
    _service.accountChanged();
  }

  /// Leaves the Space and deletes its data here; the device goes back to
  /// the local partition.
  Future<void> leaveSpace() async {
    disable();
    final space = _service.spaces.userId;
    if (space != null) await _service.forgetSpace(space);
    await _service.spaces.transport.logout();
    _service.accountChanged();
  }

  Future<void> recover(
    String key, {
    bool reactivate = false,
    String? expectedSpace,
  }) async {
    if (reactivate &&
        (recoverySpaceId(key) != accountId ||
            expectedSpace != null && expectedSpace != accountId)) {
      throw StateError('account_changed');
    }
    await _service.spaces.recover(key);
    _service.accountChanged();
    if (reactivate) {
      await _service.reactivateDevice();
    } else {
      await prepareDevice(accountId!);
    }
  }

  static String recoverySpaceId(String key) =>
      SyncSpaceIdentity.parseRecovery(key).$1;
  static String pairingQr(String code, [String? publicKey]) =>
      SyncSpaceIdentity.pairingQr(code, publicKey);
  static String pairingCode(String input) =>
      SyncSpaceIdentity.pairingCode(input);
  static String? pairingKey(String input) =>
      SyncSpaceIdentity.pairingKey(input);
  Future<Map<String, dynamic>> startPairing({bool keyOnly = false}) async {
    _claimedPairingOwner = null;
    return _pair(await _service.spaces.startPairing(keyOnly: keyOnly));
  }

  Future<Map<String, dynamic>> lookupPairing(
    String code, {
    String? scannedKey,
  }) async {
    final pair = await _service.spaces.lookup(code);
    if (scannedKey != null && pair['public_key'] != scannedKey) {
      throw StateError('pairing_key_mismatch');
    }
    return _pair(pair);
  }

  Future<Map<String, dynamic>> _pair(Map<String, dynamic> pair) async {
    final key = pair['public_key'] as String?;
    return _snapshot({
      ...pair,
      'safety_code': key == null ? null : await SpaceCrypto.safetyCode(key),
    });
  }

  String? _claimedPairingOwner;
  Future<bool> claimPairing({
    bool keyOnly = false,
    void Function()? onApproved,
  }) async {
    if (_claimedPairingOwner == null) {
      if (!await _service.spaces.claimPairing()) return false;
      _claimedPairingOwner = accountId!;
    }
    onApproved?.call();
    await prepareDevice(_claimedPairingOwner!);
    _claimedPairingOwner = null;
    _service.spaceKeyChanged();
    _service.accountChanged();
    if (keyOnly) {
      unawaited(refresh());
    } else {
      _service.startJoinedSpace();
      unawaited(AnalyticsService.instance.capture('space_pairing_completed'));
    }
    return true;
  }

  Future<void> cancelPairing() {
    _claimedPairingOwner = null;
    return _service.spaces.cancelPairing();
  }

  Future<void> approvePairing(
    String code, {
    String? publicKey,
    String? watchGroupId,
    String? watchGroupName,
  }) => _service.spaces.approve(
    code,
    publicKey: publicKey,
    watchGroupId: watchGroupId,
    watchGroupName: watchGroupName,
  );
  Future<void> rejectPairing(String code) => _service.spaces.reject(code);

  Future<ConnectorApproval> lookupConnectorBinding(
    String code, {
    String? publicKey,
  }) async {
    final owner = accountId!;
    final details = await _service.account.connectorBinding(
      code,
      expectedSpace: owner,
    );
    _service.checkAccount(owner);
    final key = publicKey == null
        ? null
        : await _service.spaces.spaceKey(owner);
    _service.checkAccount(owner);
    return ConnectorApproval._(
      this,
      owner,
      code,
      details['name'] as String,
      details['purpose'] == 'space_key',
      publicKey == null,
      key == null,
      key == null || publicKey == null
          ? null
          : await SpaceCrypto.envelope(key, publicKey, owner),
    );
  }

  Future<void> approveConnectorBinding(ConnectorApproval approval) async {
    if (!identical(approval._model, this) || !_service.spaceAdmin) {
      throw StateError('invalid_approval');
    }
    _service.checkAccount(approval._owner);
    if (approval.keyRequest &&
        (approval.missingPublicKey || approval.missingSpaceKey)) {
      throw StateError('space_key_missing');
    }
    await _service.account.connectorBinding(
      approval._code,
      expectedSpace: approval._owner,
      approve: true,
      keyEnvelope: approval._envelope,
    );
    if (!approval.keyRequest) {
      unawaited(AnalyticsService.instance.capture('connector_binding_approved'));
    }
  }

  @override
  void dispose() {
    _service.removeListener(_changed);
    debugDisplayOverride.removeListener(_changed);
    super.dispose();
  }
}

/// Confirmation details only; the approval's account and sealed key stay private.
class ConnectorApproval {
  ConnectorApproval._(
    this._model,
    this._owner,
    this._code,
    this.name,
    this.keyRequest,
    this.missingPublicKey,
    this.missingSpaceKey,
    this._envelope,
  );
  final SpaceModel _model;
  final String _owner, _code;
  final Map<String, dynamic>? _envelope;
  final String name;
  final bool keyRequest, missingPublicKey, missingSpaceKey;
}
