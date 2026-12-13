import '../../support/space_key_fixture.dart';

import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:openplayx/data/configuration/configuration_database.dart';
import 'package:openplayx/data/library/library_database.dart';
import 'package:openplayx/data/remote_access/relay_subscription.dart';
import 'package:openplayx/data/sync/sync_service.dart';
import 'package:openplayx/capabilities/space/space_model.dart';
import 'package:openplayx/data/sync/space_crypto.dart';

import 'sync_space_identity_test.dart'
    show spaceFixture, spaceSession, spaceUid;

void main() {
  const owner = 'space_$spaceUid';
  const password = 'a long space password';

  test('initial credential key comes only from the supplied password and public salt', () async {
    final sealed = await SpaceCrypto.passwordBackup(null, password, owner);
    final salt = SpaceCrypto.decode(sealed.backup['salt'] as String);
    final derived = await SpaceCrypto.derivePasswordKey(password, owner, salt);
    expect(sealed.key.bytes, derived.bytes);
    expect(sealed.key.id, derived.id);
    final same = await SpaceCrypto.derivePasswordKey(password, owner, salt);
    expect(same.bytes, derived.bytes);
    final other = await SpaceCrypto.derivePasswordKey(
      'a different user password',
      owner,
      salt,
    );
    expect(other.bytes, isNot(derived.bytes));
    final elsewhere = await SpaceCrypto.derivePasswordKey(
      password,
      'space_other',
      salt,
    );
    expect(elsewhere.bytes, isNot(derived.bytes));
    final reopened = await SpaceCrypto.openPasswordBackup(
      sealed.backup,
      password,
      owner,
    );
    expect(reopened.key.bytes, derived.bytes);
  });

  test(
    'space passwords have bounded input and preserve significant spaces',
    () {
      expect(
        () => SpaceCrypto.validatePassword('short'),
        throwsFormatException,
      );
      expect(
        () => SpaceCrypto.validatePassword('a' * 1025),
        throwsFormatException,
      );
      expect(
        () => SpaceCrypto.validatePassword('  long password  '),
        returnsNormally,
      );
    },
  );

  test('email-only sign-in resolves, registers and configures a password without an anonymous session', () async {
    final config = sqlite3.openInMemory(), library = sqlite3.openInMemory();
    ConfigurationDatabase.initialize(config);
    LibraryDatabase.initialize(library);
    ConfigurationDatabase.writeSetting(config, 'relay_account', 'session', {
      'userId': 'user_email',
      'accessToken': 'email-token',
      'refreshToken': 'email-refresh',
      'expiresAt': DateTime.now()
          .add(const Duration(hours: 1))
          .toIso8601String(),
    });
    Map<String, dynamic>? backup;
    final paths = <String>[];
    final email = RelaySubscription(
      config,
      client: MockClient((req) async {
        paths.add(req.url.path);
        expect(req.headers['Authorization'], 'Bearer email-token');
        if (req.url.path.endsWith('/spaces/current')) {
          return http.Response(
            jsonEncode({'spaceId': owner, 'accountLinked': true}),
            200,
          );
        }
        if (req.url.path.endsWith('/devices/register')) {
          return http.Response('{"deviceId":"phone","role":"admin"}', 200);
        }
        expect(req.url.path, endsWith('/password'));
        if (req.method == 'POST')
          backup = Map<String, dynamic>.from(
            (jsonDecode(req.body) as Map)['backup'] as Map,
          );
        return http.Response(
          jsonEncode({
            'revision': backup == null ? 0 : 1,
            'keyId': backup?['kid'],
            'backup': backup,
            'resetAllowed': true,
          }),
          200,
        );
      }),
    );
    final sync = AccountSyncService(config, library, platformAccount: email);
    addTearDown(() {
      sync.dispose();
      email.close();
      library.close();
      config.close();
    });
    expect(sync.usesSpaceSession, isFalse);
    expect((await sync.spacePasswordStatus())['backup'], isNull);
    expect(sync.accountId, owner);
    await sync.spaces.setPassword(password);
    expect((await sync.spaces.passwordStatus())['unlocked'], isTrue);
    expect(paths, contains('/v1/spaces/devices/register'));
    expect(sync.usesSpaceSession, isFalse);
    // Reauthentication replaces the email session and temporarily loses its
    // resolved Space ID. Reset must resolve it again before sealing the key.
    ConfigurationDatabase.writeSetting(config, 'relay_account', 'session', {
      'userId': 'user_email',
      'accessToken': 'email-token',
      'refreshToken': 'email-refresh',
      'expiresAt': DateTime.now()
          .add(const Duration(hours: 1))
          .toIso8601String(),
    });
    email.load();
    final model = SpaceModel(sync);
    addTearDown(model.dispose);
    await model.setSpacePassword(
      'a reset space password',
      reset: true,
      expectedSpace: owner,
    );
    final reset = await SpaceCrypto.openPasswordBackup(
      backup!,
      'a reset space password',
      owner,
    );
    expect((await sync.spaces.spaceKey(owner))!.bytes, reset.key.bytes);
    final committed = backup;
    await expectLater(
      model.setSpacePassword(
        'do not reset another space',
        reset: true,
        expectedSpace: 'space_other',
      ),
      throwsStateError,
    );
    expect(identical(backup, committed), isTrue);
  });

  test(
    'password backup authenticates password, space and ciphertext',
    () async {
      final key = spaceKeyFixture();
      final sealed = await SpaceCrypto.passwordBackup(key, password, owner);
      final opened = await SpaceCrypto.openPasswordBackup(
        sealed.backup,
        password,
        owner,
      );
      expect(opened.key.bytes, key.bytes);
      expect(opened.proof, sealed.proof);
      expect(jsonEncode(sealed.backup), isNot(contains(password)));
      expect(
        jsonEncode(sealed.backup),
        isNot(contains(SpaceCrypto.encode(key.bytes))),
      );
      await expectLater(
        SpaceCrypto.openPasswordBackup(sealed.backup, 'wrong password', owner),
        throwsA(anything),
      );
      await expectLater(
        SpaceCrypto.openPasswordBackup(sealed.backup, password, 'space_other'),
        throwsA(anything),
      );
      await expectLater(
        SpaceCrypto.openPasswordBackup(
          {...sealed.backup, 'v': 2},
          password,
          owner,
        ),
        throwsFormatException,
      );
    },
  );

  test('setup, reopen, unlock and change preserve the key without sending passwords', () async {
    Map<String, dynamic>? backup;
    String? kid;
    var revision = 0;
    final writes = <Map<String, dynamic>>[];
    final f = spaceFixture((req) async {
      expect(req.url.path, endsWith('/password'));
      if (req.method == 'POST') {
        expect(req.body, isNot(contains(password)));
        final body = jsonDecode(req.body) as Map<String, dynamic>;
        expect(body['revision'], revision);
        writes.add(body);
        backup = Map<String, dynamic>.from(body['backup'] as Map);
        kid = backup!['kid'] as String;
        revision++;
      }
      return http.Response(
        jsonEncode({'revision': revision, 'key_id': kid, 'backup': backup}),
        200,
      );
    });
    f.account.adoptSpaceSession(spaceSession());
    await f.space.setPassword(password);
    final first = (await f.space.spaceKey())!;
    ConfigurationDatabase.writeSetting(f.db, 'sync_space_keys', owner, null);
    expect((await f.space.passwordStatus())['unlocked'], isFalse);
    await expectLater(
      f.space.unlockPassword('wrong password'),
      throwsA(anything),
    );
    expect(await f.space.spaceKey(), isNull);
    await f.space.unlockPassword(password);
    expect((await f.space.spaceKey())!.bytes, first.bytes);
    await f.space.setPassword('a different long password', previous: password);
    expect((await f.space.spaceKey())!.bytes, first.bytes);
    expect(writes.last['previousProof'], writes.first['proof']);
    expect(writes.last['proof'], isNot(writes.first['proof']));
    final reopened = await SpaceCrypto.openPasswordBackup(
      backup!,
      'a different long password',
      owner,
    );
    expect(reopened.key.bytes, first.bytes);
  });

  test(
    'existing key is wrapped during migration, never replaced silently',
    () async {
      final key = spaceKeyFixture();
      Map<String, dynamic>? posted;
      final f = spaceFixture((req) async {
        if (req.method == 'POST')
          posted = jsonDecode(req.body) as Map<String, dynamic>;
        return http.Response(
          jsonEncode({'revision': 0, 'key_id': key.id}),
          200,
        );
      });
      f.account.adoptSpaceSession(spaceSession());
      await expectLater(f.space.setPassword(password), throwsStateError);
      expect(posted, isNull);
      ConfigurationDatabase.writeSetting(
        f.db,
        'sync_space_keys',
        owner,
        key.toJson(),
      );
      await f.space.setPassword(password);
      final opened = await SpaceCrypto.openPasswordBackup(
        Map<String, dynamic>.from(posted!['backup'] as Map),
        password,
        owner,
      );
      expect(opened.key.bytes, key.bytes);
    },
  );

  test(
    'retrying setup after a lost response unlocks the committed backup',
    () async {
      Map<String, dynamic>? backup;
      var posts = 0;
      final f = spaceFixture((req) async {
        if (req.method == 'POST') {
          posts++;
          backup = Map<String, dynamic>.from(
            (jsonDecode(req.body) as Map)['backup'] as Map,
          );
          throw http.ClientException('response lost');
        }
        return http.Response(
          jsonEncode({
            'revision': backup == null ? 0 : 1,
            'keyId': backup?['kid'],
            'backup': backup,
          }),
          200,
        );
      });
      f.account.adoptSpaceSession(spaceSession());
      await expectLater(f.space.setPassword(password), throwsA(anything));
      expect(await f.space.spaceKey(), isNull);
      await f.space.setPassword(password);
      expect(posts, 1);
      expect((await f.space.spaceKey())!.id, backup!['kid']);
    },
  );

  test('unlinked space recovery verifies the password locally before authenticating', () async {
    final key = spaceKeyFixture();
    final sealed = await SpaceCrypto.passwordBackup(key, password, owner);
    var recoveries = 0;
    final f = spaceFixture((req) async {
      expect(req.body, isNot(contains(password)));
      if (req.url.path.endsWith('/lookup')) {
        return http.Response(
          jsonEncode({'revision': 1, 'backup': sealed.backup}),
          200,
        );
      }
      expect(req.url.path, endsWith('/password/recover'));
      recoveries++;
      final body = jsonDecode(req.body) as Map;
      expect(body['proof'], sealed.proof);
      expect(body['spaceId'], owner);
      return http.Response(jsonEncode(spaceSession()), 200);
    });
    await expectLater(
      f.space.recoverWithPassword(owner, 'wrong password'),
      throwsStateError,
    );
    expect(recoveries, 0);
    await f.space.recoverWithPassword(owner, password);
    expect(recoveries, 1);
    expect(f.space.userId, owner);
    expect((await f.space.spaceKey())!.bytes, key.bytes);
  });
  test(
    'password setup preserves a local key whose registration was interrupted',
    () async {
      final key = spaceKeyFixture();
      Map<String, dynamic>? posted;
      final f = spaceFixture((req) async {
        if (req.method == 'POST')
          posted = jsonDecode(req.body) as Map<String, dynamic>;
        return http.Response('{"revision":0,"keyId":null}', 200);
      });
      f.account.adoptSpaceSession(spaceSession());
      ConfigurationDatabase.writeSetting(
        f.db,
        'sync_space_keys',
        owner,
        key.toJson(),
      );
      await f.space.setPassword(password);
      final restored = await SpaceCrypto.openPasswordBackup(
        Map<String, dynamic>.from(posted!['backup'] as Map),
        password,
        owner,
      );
      expect(restored.key.bytes, key.bytes);
    },
  );
}
