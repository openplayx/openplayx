import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:sqlite3/sqlite3.dart';

import '../configuration/configuration_database.dart';
import '../configuration/source_secure_store.dart';
import '../remote_access/relay_subscription.dart';
import 'sync_store.dart';
import 'sync_routes.dart';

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

  Future<void> create() async {
    if (userId != null) throw StateError('sync_space_already_connected');
    final proof = await _proof('create');
    final result = await transport.requestSpacePublic('/create', {
      'request_id': proof['request_id'],
      'recovery_secret': proof['secret'],
    });
    await _adopt(result, proof);
    _write('create', null);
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
    final result = await transport.requestSpacePublic('/recover', {
      'request_id': proof['request_id'],
      'space_id': space,
      'recovery_secret': value,
    });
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
    Map<String, dynamic> result;
    try {
      result = await transport.requestAccount(
        SyncRoutes.space('/recovery/rotate'),
        expectedAccount: owner,
        method: 'POST',
        body: {
          'request_id': proof['request_id'],
          'recovery_secret': proof['secret'],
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
    // Rotation has already committed. A second network read must not turn a
    // successful change into an error while the dialog still shows the old key.
    return 'OPX1.${owner.substring(6)}.${proof['secret']}';
  }

  Map<String, dynamic>? get pendingPairing => _read('pairing');
  Future<Map<String, dynamic>> startPairing() async {
    if (userId != null) throw StateError('sync_space_already_connected');
    final saved = pendingPairing;
    if (saved != null &&
        (saved['expiresAt'] as int) > DateTime.now().millisecondsSinceEpoch) {
      return saved;
    }
    if (saved != null) {
      _write('join', null);
      await secrets.delete(saved['ref'] as String);
    }
    final proof = await _proof('join');
    final result = await transport.requestSpacePublic('/pairings/start', {
      'request_id': proof['request_id'],
      'join_secret': proof['secret'],
      'name': 'OpenPlayX ${Platform.operatingSystem}',
      'platform': Platform.operatingSystem,
    });
    final pair = {...result, 'ref': proof['ref']};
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
    transport.adoptSpaceSession(result);
    _write('pairing', null);
    _write('join', null);
    await secrets.delete(pair['ref'] as String);
    return true;
  }

  Future<void> cancelPairing() async {
    final pair = pendingPairing;
    _write('pairing', null);
    _write('join', null);
    if (pair == null) return;
    try {
      await transport.requestSpacePublic('/pairings/cancel', {
        'pairing_id': pair['pairing_id'],
        'join_secret': await secrets.read(pair['ref'] as String),
      });
    } finally {
      await secrets.delete(pair['ref'] as String);
    }
  }

  static String pairingQr(String code) =>
      'openplayx://sync-pair?code=${pairingCode(code)}';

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
  Future<void> approve(String code) async {
    await transport.requestAccount(
      SyncRoutes.space('/pairings/approve'),
      expectedAccount: userId,
      method: 'POST',
      body: {'code': pairingCode(code)},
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
}
