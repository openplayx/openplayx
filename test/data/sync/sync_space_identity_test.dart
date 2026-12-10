import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:openplayx/data/configuration/configuration_database.dart';
import 'package:openplayx/data/library/library_repository.dart';
import 'package:openplayx/data/remote_access/relay_subscription.dart';
import 'package:openplayx/data/sync/space_crypto.dart';
import 'package:openplayx/data/sync/sync_space_identity.dart';

const spaceUid = '11111111-1111-4111-8111-111111111111';
Map<String, dynamic> spaceSession([String id = spaceUid]) => {
  'userId': 'space_$id',
  'identityType': 'sync-space',
  'accessToken': 'opxs_a_${'a' * 43}',
  'refreshToken': 'opxs_r_${'r' * 43}',
  'expiresIn': 900,
};
({Database db, RelaySubscription account, SyncSpaceIdentity space})
spaceFixture(Future<http.Response> Function(http.Request) handler) {
  final db = sqlite3.openInMemory();
  ConfigurationDatabase.initialize(db);
  final account = RelaySubscription(
    db,
    namespace: 'sync_space',
    client: MockClient(handler),
  );
  final identity = SyncSpaceIdentity(db, account);
  addTearDown(() {
    account.close();
    db.close();
  });
  // A second coordinator can reopen the same opaque key references.
  expect(identity.userId, isNull);
  return (db: db, account: account, space: identity);
}

List<Map<String, Object?>> _pairingRows(Database db) => db.select(
  "SELECT * FROM settings WHERE namespace='sync_space_pairing_secrets'",
);

String? owner;
void main() {
  Map<String, dynamic> pendingResponse() => {
    'pairingId': spaceUid,
    'code': 'ABCDEFGH23',
    'expiresAt': DateTime.now().millisecondsSinceEpoch + 300000,
  };

  test('a late pairing result cannot replace a different identity activated while waiting', () async {
    final started = Completer<void>(), reply = Completer<http.Response>();
    final f = spaceFixture((req) async {
      if (req.url.path.endsWith('/start'))
        return http.Response(jsonEncode(pendingResponse()), 200);
      started.complete();
      return reply.future;
    });
    await f.space.startPairing();
    final claiming = f.space.claimPairing();
    await started.future;
    const other = '22222222-2222-4222-8222-222222222222';
    f.account.adoptSpaceSession(spaceSession(other));
    reply.complete(http.Response(jsonEncode(spaceSession()), 200));
    expect(await claiming, isFalse);
    expect(f.space.userId, 'space_$other');
    expect(_pairingRows(f.db), isEmpty);
  });

  test(
    'lost start response reuses SQLite proof and private key after restart',
    () async {
      final bodies = <String>[];
      final f = spaceFixture((req) async {
        if (req.url.path.endsWith('/start')) {
          bodies.add(req.body);
          if (bodies.length == 1)
            throw http.ClientException('lost start response');
          return http.Response(jsonEncode(pendingResponse()), 200);
        }
        return http.Response('{"status":"cancelled"}', 200);
      });
      await expectLater(
        f.space.startPairing(),
        throwsA(isA<http.ClientException>()),
      );
      expect(_pairingRows(f.db), hasLength(2));
      final reopened = SyncSpaceIdentity(f.db, f.account);
      await reopened.startPairing();
      expect(bodies, hasLength(2));
      expect(bodies.first, bodies.last);
      await reopened.cancelPairing();
      expect(_pairingRows(f.db), isEmpty);
    },
  );

  test(
    'expired pairings are cleaned on restart and cannot be claimed',
    () async {
      var claims = 0;
      final f = spaceFixture((req) async {
        if (req.url.path.endsWith('/claim')) claims++;
        return http.Response(jsonEncode(pendingResponse()), 200);
      });
      final pair = await f.space.startPairing();
      expect(_pairingRows(f.db), hasLength(2));
      ConfigurationDatabase.writeSetting(f.db, 'sync_space_ops', 'pairing', {
        ...pair,
        'expiresAt': 0,
      });
      final reopened = SyncSpaceIdentity(f.db, f.account);
      expect(reopened.pendingPairing, isNull);
      expect(_pairingRows(f.db), isEmpty);
      expect(await reopened.claimPairing(), isFalse);
      expect(claims, 0);
    },
  );

  test(
    'server expiry cleans temporary material despite a future local expiry',
    () async {
      final f = spaceFixture(
        (req) async => req.url.path.endsWith('/start')
            ? http.Response(jsonEncode(pendingResponse()), 200)
            : http.Response('{"error":{"code":"pairing_expired"}}', 410),
      );
      await f.space.startPairing();
      await expectLater(
        f.space.claimPairing(),
        throwsA(isA<RelayApiException>()),
      );
      expect(f.space.pendingPairing, isNull);
      expect(_pairingRows(f.db), isEmpty);
    },
  );

  test(
    'cancel clears SQLite material even if the server cannot be reached',
    () async {
      final f = spaceFixture(
        (req) async => req.url.path.endsWith('/start')
            ? http.Response(jsonEncode(pendingResponse()), 200)
            : http.Response('{"error":{"code":"offline"}}', 503),
      );
      await f.space.startPairing();
      await expectLater(
        f.space.cancelPairing(),
        throwsA(isA<RelayApiException>()),
      );
      expect(f.space.pendingPairing, isNull);
      expect(_pairingRows(f.db), isEmpty);
      await f.space.cancelPairing();
    },
  );

  test('cancel during start prevents a delayed response from restoring pairing data', () async {
    final started = Completer<void>(), reply = Completer<http.Response>();
    final f = spaceFixture((_) async {
      started.complete();
      return reply.future;
    });
    final starting = f.space.startPairing();
    await started.future;
    final assertion = expectLater(starting, throwsStateError);
    await f.space.cancelPairing();
    reply.complete(http.Response(jsonEncode(pendingResponse()), 200));
    await assertion;
    expect(f.space.pendingPairing, isNull);
    expect(_pairingRows(f.db), isEmpty);
  });

  test('old Keychain-only pairing metadata is discarded without compatibility reads', () async {
    final f = spaceFixture(
      (_) async => http.Response(jsonEncode(pendingResponse()), 200),
    );
    ConfigurationDatabase.writeSetting(f.db, 'sync_space_ops', 'pairing', {
      ...pendingResponse(),
      'ref': 'old-keychain-proof',
      'key_ref': 'old-keychain-private-key',
    });
    final reopened = SyncSpaceIdentity(f.db, f.account);
    expect(reopened.pendingPairing, isNull);
    await reopened.startPairing();
    expect(_pairingRows(f.db), hasLength(2));
  });

  test('local adoption failure rolls back the session and retains retryable pairing material', () async {
    final f = spaceFixture(
      (req) async => http.Response(
        jsonEncode(
          req.url.path.endsWith('/start') ? pendingResponse() : spaceSession(),
        ),
        200,
      ),
    );
    await f.space.startPairing();
    f.db.execute(
      "CREATE TRIGGER pairing_adoption_failure BEFORE INSERT ON settings "
      "WHEN NEW.namespace='remote_access' AND NEW.key='identity' "
      "BEGIN SELECT RAISE(ABORT, 'forced failure'); END",
    );
    await expectLater(f.space.claimPairing(), throwsA(isA<SqliteException>()));
    expect(f.space.userId, isNull);
    expect(f.space.pendingPairing, isNotNull);
    expect(_pairingRows(f.db), hasLength(2));
    f.db.execute('DROP TRIGGER pairing_adoption_failure');
    expect(await f.space.claimPairing(), isTrue);
    expect(_pairingRows(f.db), isEmpty);
  });
  test(
    'create, reopen, recover and rotate use SQLite without system storage',
    () async {
      var version = 1;
      final f = spaceFixture((req) async {
        if (req.url.path.endsWith('/recovery/rotate')) version = 2;
        return http.Response(
          jsonEncode({...spaceSession(), 'recoveryVersion': version}),
          200,
        );
      });
      await f.space.create();
      final key = await f.space.recoveryKey();
      expect(key, startsWith('OPX1.$spaceUid.'));
      final reopened = SyncSpaceIdentity(f.db, f.account);
      expect(await reopened.recoveryKey(), key);
      await reopened.recover(key!);
      expect(await reopened.recoveryKey(), key);
      final replacement = await reopened.rotateRecovery();
      expect(replacement, isNot(key));
      expect(await reopened.recoveryKey(), replacement);
      expect(_pairingRows(f.db), isEmpty);
      expect(
        ConfigurationDatabase.readSetting(f.db, 'sync_space_ops', 'create'),
        isNull,
      );
    },
  );

  for (final localCopy in [false, true]) {
    test(
      'recovery uses only SQLite and does not inspect legacy Keychain entries (local=$localCopy)',
      () async {
        final f = spaceFixture(
          (_) async => http.Response(jsonEncode(spaceSession()), 200),
        );
        f.account.adoptSpaceSession(spaceSession());
        const ref = 'opx.sync-space.create.legacy';
        final secret = 'k' * 43;
        ConfigurationDatabase.writeSetting(
          f.db,
          'sync_space_ops',
          'recovery:space_$spaceUid',
          {'ref': ref, 'version': 1},
        );
        if (localCopy) {
          ConfigurationDatabase.writeSetting(
            f.db,
            'sync_space_recovery_keys',
            ref,
            secret,
          );
        }
        expect(
          await f.space.recoveryKey(),
          localCopy ? 'OPX1.$spaceUid.$secret' : null,
        );
        expect(
          ConfigurationDatabase.readSetting(
            f.db,
            'sync_space_key_cleanup',
            ref,
          ),
          isNull,
        );
      },
    );
  }

  test('a pending SQLite create reuses its request and proof without system storage', () async {
    final proof = await SpaceCrypto.recoveryProof('k' * 43);
    final f = spaceFixture((req) async {
      final body = jsonDecode(req.body) as Map;
      expect(body['requestId'], spaceUid);
      expect(body['recoverySecret'], proof);
      return http.Response(jsonEncode(spaceSession()), 200);
    });
    const ref = 'opx.sync-space.create.pending';
    ConfigurationDatabase.writeSetting(
      f.db,
      'sync_space_recovery_keys',
      ref,
      'k' * 43,
    );
    ConfigurationDatabase.writeSetting(f.db, 'sync_space_ops', 'create', {
      'request_id': spaceUid,
      'ref': ref,
      'space': null,
    });
    await f.space.create();
    expect(_pairingRows(f.db), isEmpty);
    expect(
      ConfigurationDatabase.readSetting(f.db, 'sync_space_recovery_keys', ref),
      'k' * 43,
    );
  });

  test('rotation retries the same proof and returns the committed key without another read', () async {
    final bodies = <String>[];
    final f = spaceFixture((req) async {
      if (req.url.path.endsWith('/spaces/create')) {
        return http.Response(jsonEncode(spaceSession()), 200);
      }
      expect(req.url.path, '/v1/spaces/recovery/rotate');
      bodies.add(req.body);
      if (bodies.length == 1) {
        throw http.ClientException('lost rotation response');
      }
      return http.Response(jsonEncode({'recoveryVersion': 2}), 200);
    });
    await f.space.create();
    await expectLater(
      f.space.rotateRecovery(),
      throwsA(isA<http.ClientException>()),
    );
    final key = await f.space.rotateRecovery();
    expect(bodies, hasLength(2));
    expect(bodies.first, bodies.last);
    final secret = key.split('.').last;
    expect(
      jsonDecode(bodies.last)['recoverySecret'],
      await SpaceCrypto.recoveryProof(secret),
    );
    expect(
      ConfigurationDatabase.readSetting(f.db, 'sync_space_ops', 'rotate'),
      isNull,
    );
    final saved = ConfigurationDatabase.readSetting(
      f.db,
      'sync_space_ops',
      'recovery:space_$spaceUid',
    ) as Map;
    expect(saved['version'], 2);
    expect(
      ConfigurationDatabase.readSetting(
        f.db,
        'sync_space_recovery_keys',
        saved['ref'] as String,
      ),
      secret,
    );
    expect(_pairingRows(f.db), isEmpty);
  });
  test('lost create response retries the exact request and persists the recovery proof in SQLite', () async {
    final bodies = <String>[];
    final f = spaceFixture((req) async {
      bodies.add(req.body);
      if (bodies.length == 1) throw http.ClientException('lost response');
      return http.Response(jsonEncode(spaceSession()), 200);
    });
    await expectLater(f.space.create(), throwsA(isA<http.ClientException>()));
    await f.space.create();
    expect(bodies[0], bodies[1]);
    final key = (await f.space.recoveryKey())!, secret = key.split('.').last;
    expect(key, startsWith('OPX1.$spaceUid.'));
    final sent = jsonDecode(bodies[0]) as Map;
    // The API gets a proof derived from the recovery key, never the key.
    expect(sent['recoverySecret'], await SpaceCrypto.recoveryProof(secret));
    expect(bodies[0], isNot(contains(secret)));
    expect(
      f.db
          .select('SELECT value_json FROM settings')
          .any((r) => (r['value_json'] as String).contains(secret)),
      isTrue,
    );
    // The backup the API stores opens with the recovery key alone.
    final restored = await SpaceCrypto.openBackup(
      Map<String, dynamic>.from(sent['keyBackup'] as Map),
      secret,
      'space_${sent['requestId']}',
    );
    expect(
      restored.bytes,
      (await f.space.spaceKey('space_${sent['requestId']}'))!.bytes,
    );
    expect(f.space.userId, 'space_$spaceUid');
    expect(
      ConfigurationDatabase.readSetting(f.db, 'relay_account', 'session'),
      isNull,
    );
  });
  test('recover keeps a stable proof on retries and refresh uses sync-only endpoints', () async {
    final paths = <String>[];
    final f = spaceFixture((req) async {
      paths.add(req.url.path);
      return http.Response(
        jsonEncode(
          req.url.path.endsWith('/current')
              ? {'userId': 'space_$spaceUid'}
              : spaceSession(),
        ),
        200,
      );
    });
    await f.space.recover('OPX1.$spaceUid.${'k' * 43}');
    final saved =
        ConfigurationDatabase.readSetting(f.db, 'sync_space', 'session') as Map;
    ConfigurationDatabase.writeSetting(f.db, 'sync_space', 'session', {
      ...saved,
      'expiresAt': DateTime(2000).toIso8601String(),
    });
    await f.account.requestAccount('/v1/spaces/current');
    expect(paths, [
      '/v1/spaces/recover',
      '/v1/spaces/sessions/refresh',
      '/v1/spaces/current',
    ]);
    expect(await f.space.recoveryKey(), 'OPX1.$spaceUid.${'k' * 43}');
  });
  test('cancelled pairing cannot adopt an in-flight late approval', () async {
    final waiting = Completer<http.Response>(), started = Completer<void>();
    final f = spaceFixture((req) async {
      if (req.url.path.endsWith('/start')) {
        return http.Response(
          jsonEncode({
            'pairing_id': spaceUid,
            'code': 'ABCDEFGH23',
            'expiresAt': DateTime.now().millisecondsSinceEpoch + 300000,
          }),
          200,
        );
      }
      if (req.url.path.endsWith('/claim')) {
        started.complete();
        return waiting.future;
      }
      return http.Response('{"status":"cancelled"}', 200);
    });
    final pair = await f.space.startPairing();
    expect(pair.toString(), isNot(contains('join_secret')));
    final pending = f.space.claimPairing();
    await started.future;
    final cancelled = f.space.cancelPairing();
    waiting.complete(http.Response(jsonEncode(spaceSession()), 200));
    expect(await pending, isFalse);
    await cancelled;
    expect(f.space.userId, isNull);
    expect(f.space.pendingPairing, isNull);
  });
  test('pairing proofs survive restart, same code is reused, and approval activates only anonymous identity', () async {
    var requests = 0;
    final f = spaceFixture((req) async {
      requests++;
      return http.Response(
        jsonEncode(
          req.url.path.endsWith('/start')
              ? {
                  'pairing_id': spaceUid,
                  'code': 'ABCDEFGH23',
                  'expiresAt': DateTime.now().millisecondsSinceEpoch + 300000,
                }
              : spaceSession(),
        ),
        200,
      );
    });
    final pair = await f.space.startPairing();
    final reopened = SyncSpaceIdentity(f.db, f.account);
    expect(await reopened.startPairing(), pair);
    expect(requests, 1);
    expect(await reopened.claimPairing(), isTrue);
    expect(reopened.userId, 'space_$spaceUid');
    expect(await reopened.recoveryKey(), isNull);
    expect(_pairingRows(f.db), isEmpty);
  });
  test('space and email account watch records remain separate', () {
    final db = sqlite3.openInMemory(), config = sqlite3.openInMemory();
    final repo = LibraryRepository(db, configuration: config);
    addTearDown(repo.close);
    repo.insertMedia('m', 'Movie');
    repo.insertResource('r', 'm', 's', 'item', 'Movie');
    ConfigurationDatabase.writeSetting(config, 'relay_account', 'session', {
      'userId': 'email-user',
      'accessToken': 'email-access',
      'refreshToken': 'email-refresh',
    });
    repo.beginSession('r', 'email-session', 1);
    repo.saveProgress(700, 1000, 2, 0, 'r', 'email-session');
    ConfigurationDatabase.writeSetting(
      config,
      'sync_space',
      'session',
      spaceSession(),
    );
    expect(repo.activeAccount, 'space_$spaceUid');
    expect(repo.checkpoint('r'), isEmpty);
    repo.beginSession('r', 'anonymous-session', 3);
    repo.saveProgress(300, 1000, 4, 0, 'r', 'anonymous-session');
    ConfigurationDatabase.writeSetting(config, 'sync_space', 'session', null);
    expect(repo.checkpoint('r').single['position'], 700);
  });
  test(
    'a recovery key replaced by another device is not presented as current',
    () async {
      var version = 1;
      final f = spaceFixture(
        (req) async => http.Response(
          jsonEncode({...spaceSession(), 'recoveryVersion': version}),
          200,
        ),
      );
      await f.space.create();
      expect(await f.space.recoveryKey(), isNotNull);
      version = 2;
      expect(await f.space.recoveryKey(), isNull);
    },
  );
  test('only valid pairing URIs and recovery keys are accepted', () {
    expect(SyncSpaceIdentity.pairingCode('abcde fgh23'), 'ABCDEFGH23');
    expect(
      SyncSpaceIdentity.pairingQr('ABCDE FGH23'),
      'openplayx://sync-pair?code=ABCDEFGH23',
    );
    expect(
      SyncSpaceIdentity.pairingCode('openplayx://sync-pair?code=ABCDEFGH23'),
      'ABCDEFGH23',
    );
    expect(
      () => SyncSpaceIdentity.pairingCode(
        'https://example.test/?code=ABCDEFGH23',
      ),
      throwsFormatException,
    );
    expect(
      () => SyncSpaceIdentity.parseRecovery('short'),
      throwsFormatException,
    );
  });
  test(
    'pairing hands over the space key sealed to the scanned public key',
    () async {
      String? published;
      Map<String, dynamic>? envelope;
      final bodies = <String>[];
      Future<http.Response> server(http.Request req) async {
        bodies.add(req.body);
        final path = req.url.path,
            body = req.body.isEmpty
                ? <String, dynamic>{}
                : jsonDecode(req.body) as Map<String, dynamic>;
        if (path.endsWith('/create')) {
          return http.Response(
            jsonEncode(spaceSession(body['requestId'] as String)),
            200,
          );
        }
        if (path.endsWith('/start')) {
          published = body['publicKey'] as String;
          return http.Response(
            jsonEncode({
              'pairingId': spaceUid,
              'code': 'ABCDEFGH23',
              'expiresAt': DateTime.now().millisecondsSinceEpoch + 300000,
            }),
            200,
          );
        }
        if (path.endsWith('/lookup')) {
          return http.Response(
            jsonEncode({'code': 'ABCDEFGH23', 'publicKey': published}),
            200,
          );
        }
        if (path.endsWith('/approve')) {
          envelope = Map<String, dynamic>.from(body['keyEnvelope'] as Map);
          return http.Response('{"status":"approved"}', 200);
        }
        if (path.endsWith('/claim')) {
          return http.Response(
            jsonEncode({
              ...spaceSession(owner!.substring(6)),
              'keyEnvelope': envelope,
            }),
            200,
          );
        }
        return http.Response('{}', 404);
      }

      final a = spaceFixture(server), b = spaceFixture(server);
      await a.space.create();
      owner = a.space.userId;
      final pair = await b.space.startPairing();
      final qr = SyncSpaceIdentity.pairingQr(
        pair['code'] as String,
        pair['public_key'] as String,
      );
      final scanned = SyncSpaceIdentity.pairingKey(qr);
      expect(scanned, published);
      final looked = await a.space.lookup(qr);
      expect(looked['public_key'], scanned);
      await a.space.approve(qr, publicKey: scanned);
      expect(await b.space.claimPairing(), isTrue);
      final key = (await a.space.spaceKey())!;
      expect((await b.space.spaceKey())!.bytes, key.bytes);
      expect(bodies.join(), isNot(contains(SpaceCrypto.encode(key.bytes))));
      // The pairing private key is gone once the key has been received.
      expect(_pairingRows(b.db), isEmpty);
    },
  );

  test('a space from before end-to-end keys recovers with the old proof and upgrades without changing the saved key', () async {
    final raw = 'k' * 43, recovery = 'OPX1.$spaceUid.$raw';
    var version = 1;
    String? keyId;
    Map<String, dynamic>? rotated;
    final f = spaceFixture((req) async {
      final path = req.url.path,
          body = req.body.isEmpty
              ? <String, dynamic>{}
              : jsonDecode(req.body) as Map<String, dynamic>;
      if (path.endsWith('/recover')) {
        if (body['recoverySecret'] != raw) {
          return http.Response(
            '{"error":{"code":"invalid_recovery_key"}}',
            401,
          );
        }
        return http.Response(
          jsonEncode({...spaceSession(), 'recoveryVersion': version}),
          200,
        );
      }
      if (path.endsWith('/current')) {
        return http.Response(
          jsonEncode({
            'spaceId': 'space_$spaceUid',
            'recoveryVersion': version,
            'keyId': keyId,
            'hasKeyBackup': rotated?['keyBackup'] != null,
          }),
          200,
        );
      }
      if (path.endsWith('/keys/establish')) {
        keyId = body['keyId'] as String;
        return http.Response(jsonEncode({'keyId': keyId}), 200);
      }
      if (path.endsWith('/recovery/rotate')) {
        rotated = body;
        version++;
        return http.Response(jsonEncode({'recoveryVersion': version}), 200);
      }
      return http.Response('{}', 404);
    });
    await f.space.recover(recovery);
    expect(await f.space.spaceKey(), isNull);
    expect(await f.space.ensureSpaceKey(), isTrue);
    final key = (await f.space.spaceKey())!;
    expect(key.id, keyId);
    expect(rotated!['recoverySecret'], await SpaceCrypto.recoveryProof(raw));
    final restored = await SpaceCrypto.openBackup(
      Map<String, dynamic>.from(rotated!['keyBackup'] as Map),
      raw,
      'space_$spaceUid',
    );
    expect(restored.bytes, key.bytes);
    // The user's saved recovery key keeps working.
    expect(await f.space.recoveryKey(), recovery);
    final calls = rotated;
    expect(await f.space.ensureSpaceKey(), isTrue);
    expect(identical(rotated, calls), isTrue);
  });

  test(
    'a device that loses the race for the space key waits to receive it',
    () async {
      final f = spaceFixture((req) async {
        if (req.url.path.endsWith('/current')) {
          return http.Response(
            jsonEncode({'spaceId': 'space_$spaceUid', 'keyId': null}),
            200,
          );
        }
        if (req.url.path.endsWith('/keys/establish')) {
          return http.Response('{"error":{"code":"space_key_exists"}}', 409);
        }
        return http.Response('{}', 404);
      });
      f.account.adoptSpaceSession(spaceSession());
      expect(await f.space.ensureSpaceKey(), isFalse);
      expect(await f.space.spaceKey(), isNull);
    },
  );
}
