import 'dart:convert';
import 'dart:math';

import 'package:sqlite3/sqlite3.dart';
import 'package:cryptography/cryptography.dart';

import '../../core/app_platform.dart';
import '../configuration/configuration_database.dart';
import '../remote_access/relay_subscription.dart';
import 'space_crypto.dart';
import 'sync_store.dart';
import 'sync_routes.dart';
import 'device_descriptor.dart';

/// Anonymous identity is separate from the optional platform/Relay account.
/// Recovery secrets and temporary pairing material live in local SQLite.
/// Neither is included in QR codes, analytics or the sync outbox.
class SyncSpaceIdentity {
  SyncSpaceIdentity(
    this.db,
    this.transport, {
    RelaySubscription Function()? approvingAccount,
  }) : _approvingAccount = approvingAccount {
    ConfigurationDatabase.initialize(db);
    _prunePairing();
  }
  final Database db;
  final RelaySubscription transport;
  final RelaySubscription Function()? _approvingAccount;

  // Creating/joining uses the anonymous transport; approvals use the current
  // authenticated Space administrator, including email and social sign-in.
  (RelaySubscription, String) _approvalIdentity() {
    final account = _approvingAccount?.call() ?? transport;
    account.load();
    final owner = account.syncSpaceId ?? account.userId;
    if (owner == null) throw StateError('space_required');
    return (account, owner);
  }

  void _checkApprover(RelaySubscription account, String owner) {
    final current = _approvalIdentity();
    if (!identical(current.$1, account) || current.$2 != owner) {
      throw StateError('account_changed');
    }
  }

  static String _secret() => base64UrlEncode(
    List<int>.generate(32, (_) => Random.secure().nextInt(256)),
  ).replaceAll('=', '');
  Map<String, dynamic>? _read(String key) {
    final value = ConfigurationDatabase.readSetting(db, 'sync_space_ops', key);
    return value is Map ? Map<String, dynamic>.from(value) : null;
  }

  void _write(String key, Object? value) =>
      ConfigurationDatabase.writeSetting(db, 'sync_space_ops', key, value);
  String? get userId {
    transport.load();
    return transport.userId;
  }

  static const _keyNamespace = 'sync_space_recovery_keys';

  static const _spaceKeyNamespace = 'sync_space_keys';

  /// This device's copy of the space key. Like the recovery key, which can
  /// open the same key from its backup, it lives in local SQLite so spaces
  /// work where OS secure storage is unavailable.
  Future<SpaceKey?> spaceKey([String? space]) async {
    space ??= userId;
    return space == null ? null : storedSpaceKey(db, space);
  }

  /// The saved space key in any connection to the configuration database,
  /// e.g. to open a password a Connector sealed for this space.
  static SpaceKey? storedSpaceKey(Database db, String space) {
    final raw = ConfigurationDatabase.readSetting(
      db,
      _spaceKeyNamespace,
      space,
    );
    if (raw is! Map) return null;
    try {
      return SpaceKey.fromJson(Map<String, dynamic>.from(raw));
    } on Object {
      return null;
    }
  }

  Future<void> _saveSpaceKey(String space, SpaceKey key) async =>
      ConfigurationDatabase.writeSetting(
        db,
        _spaceKeyNamespace,
        space,
        key.toJson(),
      );
  Future<void> _forgetSpaceKey(String space) async =>
      ConfigurationDatabase.writeSetting(db, _spaceKeyNamespace, space, null);

  Future<String?> _recoverySecret(String ref) async =>
      ConfigurationDatabase.readSetting(db, _keyNamespace, ref) as String?;

  Future<Map<String, dynamic>> _proof(
    String operation, {
    String? supplied,
    String? space,
  }) async {
    final previous = _read(operation);
    if (previous != null && previous['space'] == space) {
      final ref = previous['ref'] as String;
      final value = operation == 'join'
          ? _pairingSecret(ref)
          : await _recoverySecret(ref);
      if (value != null && (supplied == null || supplied == value)) {
        return {...previous, 'secret': value};
      }
    }
    final request = SyncStore.newId(), value = supplied ?? _secret();
    final ref = 'opx.sync-space.$operation.$request';
    final record = {
      'request_id': request,
      'ref': ref,
      'space': space,
      if (operation == 'join')
        'expiresAt': DateTime.now().millisecondsSinceEpoch + 300000,
    };
    _transaction(() {
      ConfigurationDatabase.writeSetting(
        db,
        operation == 'join' ? _pairingNamespace : _keyNamespace,
        ref,
        value,
      );
      _write(operation, record);
    });
    return {...record, 'secret': value};
  }

  Future<void> _adopt(
    Map<String, dynamic> result,
    Map<String, dynamic> proof,
  ) async {
    // Store the recovery reference before activating this identity. A crash
    // or lost response can retry the original request without another space.
    _write('recovery:${result['userId']}', {
      'ref': proof['ref'],
      'version': result['recoveryVersion'] ?? 1,
    });
    transport.adoptSpaceSession(result);
  }

  Future<String> create() async {
    if (userId != null) throw StateError('sync_space_already_connected');
    final proof = await _proof('create');
    final result = await transport.requestSpacePublic('/create', {
      'request_id': proof['request_id'],
      'recovery_secret': await SpaceCrypto.recoveryProof(
        proof['secret'] as String,
      ),
    });
    await _adopt(result, proof);
    _write('create', null);
    return 'OPX1.${(result['userId'] as String).substring(6)}.${proof['secret']}';
  }

  static (String, String) parseRecovery(String text) {
    final match = RegExp(r'^OPX1\.([a-f0-9-]{36})\.([A-Za-z0-9_-]{43})$')
        .firstMatch(text.trim());
    if (match == null) throw const FormatException('invalid_recovery_key');
    return ('space_${match[1]}', match[2]!);
  }

  Future<void> recover(String key) async {
    final (space, value) = parseRecovery(key);
    final proof = await _proof('recover', supplied: value, space: space);
    Future<Map<String, dynamic>> attempt(String secret) =>
        transport.requestSpacePublic('/recover', {
          'request_id': proof['request_id'],
          'space_id': space,
          'recovery_secret': secret,
        });
    Map<String, dynamic> result;
    try {
      result = await attempt(await SpaceCrypto.recoveryProof(value));
    } on RelayApiException catch (e) {
      // Spaces created before end-to-end keys still check the key itself.
      if (e.code != 'invalid_recovery_key') rethrow;
      result = await attempt(value);
    }
    final backup = result['key_backup'];
    if (backup is Map) {
      await _saveSpaceKey(
        space,
        await SpaceCrypto.openBackup(
          Map<String, dynamic>.from(backup),
          value,
          space,
        ),
      );
    }
    await _adopt(result, proof);
    _write('recover', null);
  }

  Future<String?> recoveryKey() async {
    final owner = userId;
    if (owner == null) return null;
    final saved = _read('recovery:$owner');
    final ref = saved?['ref'] as String?;
    if (ref == null) return null;
    final current = await transport.requestAccount(
      SyncRoutes.space('/me'),
      expectedAccount: owner,
    );
    if ((current['recoveryVersion'] ?? 1) != (saved?['version'] ?? 1)) {
      return null;
    }
    final value = await _recoverySecret(ref);
    return value == null ? null : 'OPX1.${owner.substring(6)}.$value';
  }

  Future<String> rotateRecovery() async {
    final owner = userId;
    if (owner == null) throw StateError('login_required');
    final proof = await _proof('rotate', space: owner);
    await _rotate(owner, proof);
    // Rotation has already committed. A second network read must not turn a
    // successful change into an error while the dialog still shows the old key.
    return 'OPX1.${owner.substring(6)}.${proof['secret']}';
  }

  Future<Map<String, dynamic>> _rotate(
    String owner,
    Map<String, dynamic> proof,
  ) async {
    final secret = proof['secret'] as String, key = await spaceKey(owner);
    Map<String, dynamic> result;
    try {
      result = await transport.requestAccount(
        SyncRoutes.space('/recovery/rotate'),
        expectedAccount: owner,
        method: 'POST',
        body: {
          'request_id': proof['request_id'],
          'recovery_secret': await SpaceCrypto.recoveryProof(secret),
          if (key != null)
            'key_backup': await SpaceCrypto.backup(key, secret, owner),
        },
      );
    } on RelayApiException catch (e) {
      if (e.code == 'recovery_key_superseded') _write('rotate', null);
      rethrow;
    }
    _write('recovery:$owner', {
      'ref': proof['ref'],
      'version': result['recoveryVersion'] ?? 1,
    });
    _write('rotate', null);
    return result;
  }

  /// Checks only: creation and background sync never invent a credential key.
  /// A key arrives after a user enters a password or explicitly pairs a device.
  Future<bool> ensureSpaceKey() async {
    final (account, owner) = _approvalIdentity();
    final me = await account.requestAccount(
      SyncRoutes.space('/me'),
      expectedAccount: owner,
    );
    _checkApprover(account, owner);
    final key = await spaceKey(owner);
    final established = me['key_id'] as String?;
    if (key != null && established != null && key.id != established) {
      await _forgetSpaceKey(owner);
      return false;
    }
    return key != null && established == key.id;
  }

  Future<void> recoverWithPassword(String space, String password) async {
    if (userId != null) throw StateError('sync_space_already_connected');
    if (!RegExp(r'^space_[a-f0-9-]{36}$').hasMatch(space)) {
      throw const FormatException('invalid_space_id');
    }
    final status = await transport.requestSpacePublic('/password/lookup', {
      'space_id': space,
    });
    final opened = await _openPasswordBackup(
      Map<String, dynamic>.from(status['backup'] as Map),
      password,
      space,
    );
    if (userId != null) throw StateError('account_changed');
    final result = await transport.requestSpacePublic('/password/recover', {
      'space_id': space,
      'request_id': SyncStore.newId(),
      'proof': opened.proof,
    });
    if (userId != null) throw StateError('account_changed');
    await _saveSpaceKey(space, opened.key);
    transport.adoptSpaceSession(result);
  }

  Future<Map<String, dynamic>> passwordStatus() async {
    final (account, owner) = _approvalIdentity();
    final status = await account.requestAccount(
      SyncRoutes.space('/password'),
      expectedAccount: owner,
    );
    _checkApprover(account, owner);
    final key = await spaceKey(owner);
    if (key != null && status['key_id'] != null && status['key_id'] != key.id) {
      await _forgetSpaceKey(owner);
    }
    return {
      ...status,
      'unlocked':
          key != null &&
          (status['key_id'] == null || status['key_id'] == key.id),
    };
  }

  Future<({SpaceKey key, String proof})> _openPasswordBackup(
    Map<String, dynamic> backup,
    String password,
    String owner,
  ) async {
    try {
      return await SpaceCrypto.openPasswordBackup(backup, password, owner);
    } on SecretBoxAuthenticationError {
      throw StateError('invalid_space_password');
    }
  }

  Future<void> unlockPassword(String password) async {
    final (account, owner) = _approvalIdentity();
    final status = await passwordStatus();
    final backup = status['backup'];
    if (backup is! Map) throw StateError('space_password_not_set');
    final opened = await _openPasswordBackup(
      Map<String, dynamic>.from(backup),
      password,
      owner,
    );
    _checkApprover(account, owner);
    // A reset during the expensive KDF must not cache a superseded key.
    final current = await passwordStatus();
    if (current['revision'] != status['revision']) {
      throw StateError('space_password_changed');
    }
    _checkApprover(account, owner);
    await _saveSpaceKey(owner, opened.key);
  }

  Future<void> setPassword(
    String password, {
    String? previous,
    bool reset = false,
    RelaySubscription? resetAccount,
  }) async {
    SpaceCrypto.validatePassword(password);
    final (account, owner) = _approvalIdentity();
    final status = await passwordStatus();
    String? previousProof;
    SpaceKey? key;
    if (!reset && status['backup'] is Map) {
      if (previous == null) {
        // Recover a successful setup whose response was lost, without replacing it.
        await unlockPassword(password);
        return;
      }
      final opened = await _openPasswordBackup(
        Map<String, dynamic>.from(status['backup'] as Map),
        previous,
        owner,
      );
      key = opened.key;
      previousProof = opened.proof;
    } else if (!reset) {
      key = await spaceKey(owner);
      if (key == null && status['key_id'] != null) {
        throw StateError('space_key_missing');
      }
    }
    final sealed = await SpaceCrypto.passwordBackup(key, password, owner);
    _checkApprover(account, owner);
    final writer = reset ? resetAccount! : account;
    if (reset) {
      writer.load();
      final profile = await writer.requestAccount(
        '/v1/spaces/current',
        expectedAccount: writer.syncSpaceId ?? writer.userId!,
      );
      if (profile['spaceId'] != owner) throw StateError('account_changed');
      writer.rememberSyncSpace(
        owner,
        expectedAccount: writer.syncSpaceId ?? writer.userId!,
        activate: true,
      );
      _checkApprover(account, owner);
    }
    await writer.requestAccount(
      SyncRoutes.space('/password'),
      expectedAccount: owner,
      method: 'POST',
      body: {
        'revision': status['revision'],
        'backup': sealed.backup,
        'proof': sealed.proof,
        'reset': reset,
        if (previousProof != null) 'previous_proof': previousProof,
      },
    );
    _checkApprover(account, owner);
    await _saveSpaceKey(owner, sealed.key);
  }

  static const _pairingNamespace = 'sync_space_pairing_secrets';
  static String _pairingKeyRef(String request) =>
      'opx.sync-space.pairing-key.$request';

  T _transaction<T>(T Function() action) {
    db.execute('SAVEPOINT space_pairing_local');
    try {
      final result = action();
      db.execute('RELEASE space_pairing_local');
      return result;
    } catch (_) {
      db.execute('ROLLBACK TO space_pairing_local');
      db.execute('RELEASE space_pairing_local');
      rethrow;
    }
  }

  String? _pairingSecret(String ref) =>
      ConfigurationDatabase.readSetting(db, _pairingNamespace, ref) as String?;
  void _savePairingSecret(String ref, String value) =>
      ConfigurationDatabase.writeSetting(db, _pairingNamespace, ref, value);

  void _clearPairing() {
    _write('pairing', null);
    _write('join', null);
    db.execute('DELETE FROM settings WHERE namespace=?', [_pairingNamespace]);
  }

  void _prunePairing() {
    final pair = _read('pairing'), join = _read('join');
    if (pair == null &&
        join == null &&
        db.select('SELECT 1 FROM settings WHERE namespace=? LIMIT 1', [
          _pairingNamespace,
        ]).isEmpty) {
      return;
    }
    final now = DateTime.now().millisecondsSinceEpoch;
    final expiry = (pair?['expiresAt'] ?? join?['expiresAt']) as num?;
    final ref = (pair?['ref'] ?? join?['ref']) as String?;
    final keyRef = pair?['key_ref'] as String?;
    final invalid =
        expiry == null ||
        expiry <= now ||
        ref == null ||
        _pairingSecret(ref) == null ||
        (pair != null && (keyRef == null || _pairingSecret(keyRef) == null));
    // Old Keychain-only pairings have no SQLite material. They must restart;
    // no compatibility reads or migration access the old OS entries.
    if (invalid) _transaction(_clearPairing);
  }

  Map<String, dynamic>? get pendingPairing {
    _prunePairing();
    return _read('pairing');
  }

  bool _isCurrentJoin(String request) =>
      _read('join')?['request_id'] == request;
  void _clearCurrentJoin(String request) {
    if (_isCurrentJoin(request)) _transaction(_clearPairing);
  }

  /// Shows this device's pairing code. With [keyOnly], a device already in
  /// the space asks another device for the space key.
  Future<Map<String, dynamic>> startPairing({bool keyOnly = false}) async {
    if (userId != null && !keyOnly) {
      throw StateError('sync_space_already_connected');
    }
    final saved = pendingPairing;
    if (saved != null) return saved;
    final proof = await _proof('join');
    final request = proof['request_id'] as String;
    final keyRef = _pairingKeyRef(request);
    var stored = _pairingSecret(keyRef);
    if (stored == null) {
      final generated = await SpaceCrypto.newPairingKeyPair();
      if (!_isCurrentJoin(request)) throw StateError('pairing_cancelled');
      stored = _pairingSecret(keyRef) ?? SpaceCrypto.encode(generated.seed);
      _savePairingSecret(keyRef, stored);
    }
    final keys = await SpaceCrypto.pairingKeyPairFromSeed(
      SpaceCrypto.decode(stored),
    );
    if (!_isCurrentJoin(request)) throw StateError('pairing_cancelled');
    Map<String, dynamic> result;
    try {
      result = await transport.requestSpacePublic('/pairings/start', {
        'request_id': request,
        'join_secret': proof['secret'],
        'name': _pairingName(await DeviceDescriptor.current()),
        'platform': AppPlatform.operatingSystem,
        'public_key': keys.publicKey,
      });
    } on RelayApiException catch (e) {
      if (e.code == 'pairing_expired') _clearCurrentJoin(request);
      rethrow;
    }
    if (!_isCurrentJoin(request)) throw StateError('pairing_cancelled');
    if ((result['expiresAt'] as num) <= DateTime.now().millisecondsSinceEpoch) {
      _clearCurrentJoin(request);
      throw StateError('pairing_expired');
    }
    final pair = {
      ...result,
      'ref': proof['ref'],
      'key_ref': keyRef,
      'public_key': keys.publicKey,
      'key_only': keyOnly,
    };
    _write('pairing', pair);
    return pair;
  }

  Future<bool> claimPairing() async {
    final pair = pendingPairing;
    if (pair == null) return false;
    final initialOwner = userId;
    Map<String, dynamic> result;
    try {
      result = await transport.requestSpacePublic('/pairings/claim', {
        'pairing_id': pair['pairing_id'],
        'join_secret': _pairingSecret(pair['ref'] as String),
      });
    } on RelayApiException catch (e) {
      if ({
            'pairing_expired',
            'pairing_cancelled',
            'invalid_pairing',
          }.contains(e.code) &&
          _read('pairing')?['pairing_id'] == pair['pairing_id']) {
        _transaction(_clearPairing);
      }
      rethrow;
    }
    if (pendingPairing?['pairing_id'] != pair['pairing_id']) return false;
    if (result['status'] == 'pending') return false;
    final space = (result['spaceId'] ?? result['userId']) as String;
    if (pair['key_only'] == true && space != userId) {
      await cancelPairing();
      throw StateError('pairing_space_mismatch');
    }
    SpaceKey? key;
    final envelope = result['key_envelope'];
    if (envelope is Map) {
      final seed = _pairingSecret(pair['key_ref'] as String);
      if (seed == null) return false;
      key = await SpaceCrypto.openEnvelope(
        Map<String, dynamic>.from(envelope),
        SpaceCrypto.decode(seed),
        space,
      );
    }
    // Cancellation/expiry can happen while the envelope is being decrypted.
    if (pendingPairing?['pairing_id'] != pair['pairing_id']) return false;
    if (userId != initialOwner) {
      _transaction(_clearPairing);
      return false;
    }
    _transaction(() {
      if (key != null) {
        ConfigurationDatabase.writeSetting(
          db,
          _spaceKeyNamespace,
          space,
          key.toJson(),
        );
      }
      transport.adoptSpaceSession(result);
      _clearPairing();
    });
    return true;
  }

  Future<void> cancelPairing() async {
    final pair = pendingPairing;
    final proof = pair == null ? null : _pairingSecret(pair['ref'] as String);
    // Clear even an in-flight start whose response has not arrived. Network
    // failure must never retain local private keys or resurrect that pairing.
    _transaction(_clearPairing);
    if (pair == null || proof == null) return;
    await transport.requestSpacePublic('/pairings/cancel', {
      'pairing_id': pair['pairing_id'],
      'join_secret': proof,
    });
  }

  /// The QR carries the joining device's public key, so the approving
  /// device seals the space key to the key it saw, not one the API sent.
  static String pairingQr(String code, [String? publicKey]) =>
      'openplayx://sync-pair?code=${pairingCode(code)}'
      '${publicKey == null ? '' : '&k=$publicKey'}';

  /// The public key a scanned QR carries, if any.
  static String? pairingKey(String input) {
    final uri = Uri.tryParse(input.trim());
    if (uri?.scheme != 'openplayx' || uri?.host != 'sync-pair') return null;
    final key = uri!.queryParameters['k'];
    return key != null && RegExp(r'^[A-Za-z0-9_-]{43}$').hasMatch(key)
        ? key
        : null;
  }

  static String pairingCode(String input) {
    final value = input.trim();
    final uri = Uri.tryParse(value);
    final raw = uri?.scheme == 'openplayx' && uri?.host == 'sync-pair'
        ? uri!.queryParameters['code'] ?? ''
        : value;
    final normalized = raw.replaceAll(RegExp(r'[\s-]'), '').toUpperCase();
    if (!RegExp(r'^[A-HJ-NP-Z2-9]{10}$').hasMatch(normalized)) {
      throw const FormatException('invalid_pairing');
    }
    return normalized;
  }

  Future<Map<String, dynamic>> lookup(String code) async {
    final (account, owner) = _approvalIdentity();
    final pair = await account.requestAccount(
      SyncRoutes.space('/pairings/lookup'),
      expectedAccount: owner,
      method: 'POST',
      body: {'code': pairingCode(code)},
    );
    _checkApprover(account, owner);
    return pair;
  }

  /// Approves [code]. With the joining device's verified [publicKey], the
  /// space key travels sealed to that device.
  Future<void> approve(
    String code, {
    String? publicKey,
    String? watchGroupId,
    String? watchGroupName,
  }) async {
    final (account, owner) = _approvalIdentity();
    final key = await spaceKey(owner);
    final envelope = key == null || publicKey == null
        ? null
        : await SpaceCrypto.envelope(key, publicKey, owner);
    _checkApprover(account, owner);
    await account.requestAccount(
      SyncRoutes.space('/pairings/approve'),
      expectedAccount: owner,
      method: 'POST',
      body: {
        'code': pairingCode(code),
        if (watchGroupId != null) 'watch_group_id': watchGroupId,
        if (watchGroupName != null) 'watch_group_name': watchGroupName,
        'key_envelope': ?envelope,
      },
    );
  }

  Future<void> reject(String code) async {
    final (account, owner) = _approvalIdentity();
    await account.requestAccount(
      SyncRoutes.space('/pairings/reject'),
      expectedAccount: owner,
      method: 'POST',
      body: {'code': pairingCode(code)},
    );
  }

  static String _pairingName(DeviceDescriptor d) =>
      d.name.length > 80 ? d.name.substring(0, 80) : d.name;
}
