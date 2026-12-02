import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:sqlite3/sqlite3.dart';

import '../configuration/configuration_database.dart';
import '../configuration/source_secure_store.dart';
import '../remote_access/relay_subscription.dart';
import 'space_crypto.dart';
import 'sync_store.dart';
import 'sync_routes.dart';
import 'device_descriptor.dart';

/// Anonymous identity is separate from the optional platform/Relay account.
/// Recovery secrets live in local SQLite; pairing proofs use OS secure storage.
/// Neither is included in QR codes, analytics or the sync outbox.
class SyncSpaceIdentity {
  SyncSpaceIdentity(this.db, this.transport, {SourceSecureStore? secrets})
    : secrets = secrets ?? const SystemSourceSecureStore();
  final Database db;
  final RelaySubscription transport;
  final SourceSecureStore secrets;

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

  Future<String?> _recoverySecret(String ref) async {
    var value =
        ConfigurationDatabase.readSetting(db, _keyNamespace, ref) as String?;
    if (value == null) {
      // Read old installations once. Commit the SQLite copy before removing
      // the legacy system-store entry so interruption never loses the key.
      value = await secrets.read(ref);
      if (value == null) return null;
      db.execute('BEGIN IMMEDIATE');
      try {
        ConfigurationDatabase.writeSetting(db, _keyNamespace, ref, value);
        ConfigurationDatabase.writeSetting(
          db,
          'sync_space_key_cleanup',
          ref,
          true,
        );
        db.execute('COMMIT');
      } catch (_) {
        db.execute('ROLLBACK');
        rethrow;
      }
    }
    if (ConfigurationDatabase.readSetting(db, 'sync_space_key_cleanup', ref) ==
        true) {
      try {
        await secrets.delete(ref);
        ConfigurationDatabase.writeSetting(
          db,
          'sync_space_key_cleanup',
          ref,
          null,
        );
      } catch (_) {
        // SQLite is already authoritative. Retry legacy cleanup on the next
        // read without making the migrated key unavailable.
      }
    }
    return value;
  }

  Future<Map<String, dynamic>> _proof(
    String operation, {
    String? supplied,
    String? space,
  }) async {
    final previous = _read(operation);
    if (previous != null && previous['space'] == space) {
      final ref = previous['ref'] as String;
      final value = operation == 'join'
          ? await secrets.read(ref)
          : await _recoverySecret(ref);
      if (value != null && (supplied == null || supplied == value)) {
        return {...previous, 'secret': value};
      }
    }
    final request = SyncStore.newId(), value = supplied ?? _secret();
    final ref = 'opx.sync-space.$operation.$request';
    if (operation == 'join') {
      await secrets.write(ref, value);
    } else {
      ConfigurationDatabase.writeSetting(db, _keyNamespace, ref, value);
    }
    final record = {'request_id': request, 'ref': ref, 'space': space};
    _write(operation, record);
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
    final space = 'space_${proof['request_id']}', secret = proof['secret'];
    // Saved before the request so a retry seals the same key.
    var key = await spaceKey(space);
    if (key == null) {
      key = SpaceKey.generate();
      await _saveSpaceKey(space, key);
    }
    final result = await transport.requestSpacePublic('/create', {
      'request_id': proof['request_id'],
      'recovery_secret': await SpaceCrypto.recoveryProof(secret as String),
      'key_id': key.id,
      'key_backup': await SpaceCrypto.backup(key, secret, space),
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

  /// Makes sure the space has an end-to-end key and this device holds it.
  /// Returns false when another device holds the key and this one must be
  /// approved by it. Spaces from before end-to-end keys are upgraded here,
  /// keeping the recovery key the user saved.
  Future<bool> ensureSpaceKey() async {
    final owner = userId;
    if (owner == null) return false;
    final me = await transport.requestAccount(
      SyncRoutes.space('/me'),
      expectedAccount: owner,
    );
    var key = await spaceKey(owner);
    final established = me['key_id'] as String?;
    if (key != null && established != null && key.id != established) {
      await _forgetSpaceKey(owner);
      key = null;
    }
    if (established == null) {
      if (key == null) {
        key = SpaceKey.generate();
        await _saveSpaceKey(owner, key);
      }
      try {
        await transport.requestAccount(
          SyncRoutes.space('/keys/establish'),
          expectedAccount: owner,
          method: 'POST',
          body: {'key_id': key.id},
        );
      } on RelayApiException catch (e) {
        if (e.code != 'space_key_exists') rethrow;
        await _forgetSpaceKey(owner);
        return false;
      }
    }
    if (key == null) return false;
    if (me['has_key_backup'] != true) {
      final saved = _read('recovery:$owner'), ref = saved?['ref'] as String?;
      final recovery = ref == null ? null : await _recoverySecret(ref);
      if (recovery != null &&
          (saved?['version'] ?? 1) == (me['recoveryVersion'] ?? 1)) {
        await _rotate(
          owner,
          await _proof('rotate', supplied: recovery, space: owner),
        );
      }
    }
    return true;
  }

  Map<String, dynamic>? get pendingPairing => _read('pairing');
  static String _pairingKeyRef(String request) =>
      'opx.sync-space.pairing-key.$request';

  /// Shows this device's pairing code. With [keyOnly], a device already in
  /// the space asks another device for the space key.
  Future<Map<String, dynamic>> startPairing({bool keyOnly = false}) async {
    if (userId != null && !keyOnly) {
      throw StateError('sync_space_already_connected');
    }
    final saved = pendingPairing;
    if (saved != null &&
        (saved['expiresAt'] as int) > DateTime.now().millisecondsSinceEpoch) {
      return saved;
    }
    if (saved != null) {
      _write('join', null);
      await secrets.delete(saved['ref'] as String);
      if (saved['key_ref'] is String) {
        await secrets.delete(saved['key_ref'] as String);
      }
    }
    final proof = await _proof('join');
    final keyRef = _pairingKeyRef(proof['request_id'] as String);
    final stored = await secrets.read(keyRef);
    final keys = stored == null
        ? await SpaceCrypto.newPairingKeyPair()
        : await SpaceCrypto.pairingKeyPairFromSeed(SpaceCrypto.decode(stored));
    if (stored == null)
      await secrets.write(keyRef, SpaceCrypto.encode(keys.seed));
    final result = await transport.requestSpacePublic('/pairings/start', {
      'request_id': proof['request_id'],
      'join_secret': proof['secret'],
      // Pairing only carries name/platform (name ≤ 80 chars).
      'name': _pairingName(await DeviceDescriptor.current()),
      'platform': Platform.operatingSystem,
      'public_key': keys.publicKey,
    });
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
    final result = await transport.requestSpacePublic('/pairings/claim', {
      'pairing_id': pair['pairing_id'],
      'join_secret': await secrets.read(pair['ref'] as String),
    });
    // A cancelled or replaced screen must not adopt a late approval.
    if (pendingPairing?['pairing_id'] != pair['pairing_id']) return false;
    if (result['status'] == 'pending') return false;
    final space = (result['spaceId'] ?? result['userId']) as String;
    final keyOnly = pair['key_only'] == true;
    if (keyOnly && space != userId) {
      // Approved by a device of another space: keep this one.
      await cancelPairing();
      throw StateError('pairing_space_mismatch');
    }
    final envelope = result['key_envelope'],
        keyRef = pair['key_ref'] as String?;
    if (envelope is Map && keyRef != null) {
      final seed = await secrets.read(keyRef);
      if (seed != null) {
        await _saveSpaceKey(
          space,
          await SpaceCrypto.openEnvelope(
            Map<String, dynamic>.from(envelope),
            SpaceCrypto.decode(seed),
            space,
          ),
        );
      }
    }
    transport.adoptSpaceSession(result);
    _write('pairing', null);
    _write('join', null);
    await secrets.delete(pair['ref'] as String);
    if (keyRef != null) await secrets.delete(keyRef);
    return true;
  }

  Future<void> cancelPairing() async {
    final pair = pendingPairing;
    _write('pairing', null);
    _write('join', null);
    if (pair == null) return;
    if (pair['key_ref'] is String) {
      await secrets.delete(pair['key_ref'] as String);
    }
    try {
      await transport.requestSpacePublic('/pairings/cancel', {
        'pairing_id': pair['pairing_id'],
        'join_secret': await secrets.read(pair['ref'] as String),
      });
    } finally {
      await secrets.delete(pair['ref'] as String);
    }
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

  Future<Map<String, dynamic>> lookup(String code) => transport.requestAccount(
    SyncRoutes.space('/pairings/lookup'),
    expectedAccount: userId,
    method: 'POST',
    body: {'code': pairingCode(code)},
  );

  /// Approves [code]. With the joining device's verified [publicKey], the
  /// space key travels sealed to that device.
  Future<void> approve(
    String code, {
    String? publicKey,
    String? watchGroupId,
    String? watchGroupName,
  }) async {
    final owner = userId, key = await spaceKey(owner);
    await transport.requestAccount(
      SyncRoutes.space('/pairings/approve'),
      expectedAccount: owner,
      method: 'POST',
      body: {
        'code': pairingCode(code),
        if (watchGroupId != null) 'watch_group_id': watchGroupId,
        if (watchGroupName != null) 'watch_group_name': watchGroupName,
        if (key != null && owner != null && publicKey != null)
          'key_envelope': await SpaceCrypto.envelope(key, publicKey, owner),
      },
    );
  }

  Future<void> reject(String code) async {
    await transport.requestAccount(
      SyncRoutes.space('/pairings/reject'),
      expectedAccount: userId,
      method: 'POST',
      body: {'code': pairingCode(code)},
    );
  }

  static String _pairingName(DeviceDescriptor d) =>
      d.name.length > 80 ? d.name.substring(0, 80) : d.name;
}
