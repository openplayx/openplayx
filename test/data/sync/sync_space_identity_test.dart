import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:openplayx/data/configuration/configuration_database.dart';
import 'package:openplayx/data/configuration/source_secure_store.dart';
import 'package:openplayx/data/library/library_repository.dart';
import 'package:openplayx/data/remote_access/relay_subscription.dart';
import 'package:openplayx/data/sync/sync_space_identity.dart';

class SpaceSecrets implements SourceSecureStore {
  final values = <String, String>{};
  @override
  Future<String?> read(String key) async => values[key];
  @override
  Future<void> write(String key, String value) async {
    values[key] = value;
  }

  @override
  Future<void> delete(String key) async {
    values.remove(key);
  }
}

const spaceUid = '11111111-1111-4111-8111-111111111111';
Map<String, dynamic> spaceSession([String id = spaceUid]) => {
  'userId': 'space_$id',
  'identityType': 'sync-space',
  'accessToken': 'opxs_a_${'a' * 43}',
  'refreshToken': 'opxs_r_${'r' * 43}',
  'expiresIn': 900,
};
({
  Database db,
  RelaySubscription account,
  SyncSpaceIdentity space,
  SpaceSecrets secrets,
})
spaceFixture(Future<http.Response> Function(http.Request) handler) {
  final db = sqlite3.openInMemory();
  ConfigurationDatabase.initialize(db);
  final account = RelaySubscription(
    db,
    namespace: 'sync_space',
    client: MockClient(handler),
  );
  final secrets = SpaceSecrets(),
      space = SyncSpaceIdentity(db, account, secrets: SpaceSecrets());
  final identity = SyncSpaceIdentity(db, account, secrets: secrets);
  addTearDown(() {
    account.close();
    db.close();
  });
  // A second coordinator can reopen the same opaque key references.
  expect(space.userId, isNull);
  return (db: db, account: account, space: identity, secrets: secrets);
}

void main() {
  test('lost create response retries the exact request and keeps the recovery proof outside SQLite', () async {
    final bodies = <String>[];
    final f = spaceFixture((req) async {
      bodies.add(req.body);
      if (bodies.length == 1) throw http.ClientException('lost response');
      return http.Response(jsonEncode(spaceSession()), 200);
    });
    await expectLater(f.space.create(), throwsA(isA<http.ClientException>()));
    await f.space.create();
    expect(bodies[0], bodies[1]);
    final proof = jsonDecode(bodies[0])['recovery_secret'] as String;
    expect(proof.length, 43);
    expect(
      f.db
          .select('SELECT value_json FROM settings')
          .any((r) => (r['value_json'] as String).contains(proof)),
      isFalse,
    );
    expect(await f.space.recoveryKey(), 'OPX1.$spaceUid.$proof');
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
    await f.account.requestAccount('/v1/auth/accounts/current');
    expect(paths, [
      '/v1/sync/identity/spaces/recover',
      '/v1/sync/identity/sessions/refresh',
      '/v1/sync/identity/sessions/current',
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
    final reopened = SyncSpaceIdentity(f.db, f.account, secrets: f.secrets);
    expect(await reopened.startPairing(), pair);
    expect(requests, 1);
    expect(await reopened.claimPairing(), isTrue);
    expect(reopened.userId, 'space_$spaceUid');
    expect(await reopened.recoveryKey(), isNull);
    expect(f.secrets.values, isEmpty);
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
}
