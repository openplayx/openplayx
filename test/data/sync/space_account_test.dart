import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:openplayx/data/configuration/configuration_database.dart';
import 'package:openplayx/data/library/library_database.dart';
import 'package:openplayx/data/remote_access/relay_subscription.dart';
import 'package:openplayx/data/sync/sync_service.dart';

import 'account_sync_test.dart' show session;
import 'sync_space_identity_test.dart' show spaceSession, spaceUid;

void main() {
  test('email sign-in from Space management can explicitly rejoin after leaving a paired Space', () async {
    final config = sqlite3.openInMemory(), library = sqlite3.openInMemory();
    ConfigurationDatabase.initialize(config);
    LibraryDatabase.initialize(library);
    session(config, 'email-user');
    ConfigurationDatabase.writeSetting(
      config,
      'remote_access',
      'identity',
      'space',
    );
    final email = RelaySubscription(
      config,
      client: MockClient((request) async {
        if (request.url.path == '/v1/spaces/current')
          return http.Response(
            '{"spaceId":"space_email","accountLinked":true}',
            200,
          );
        if (request.url.path.endsWith('/devices/register'))
          return http.Response('{"deviceId":"device_email"}', 200);
        return http.Response('{"error":{"code":"offline"}}', 503);
      }),
    );
    final sync = AccountSyncService(config, library, platformAccount: email);
    addTearDown(() {
      sync.dispose();
      email.close();
      config.close();
      library.close();
    });
    expect(ConfigurationDatabase.remoteSpaceId(config), isNull);
    await sync.enable();
    expect(ConfigurationDatabase.remoteSpaceId(config), 'space_email');
    expect(
      ConfigurationDatabase.readSetting(config, 'remote_access', 'identity'),
      'email_space',
    );
  });

  for (final interrupted in [false, true]) {
    test(
      'email cache migrates to space ownership without losing pending writes (interrupted=$interrupted)',
      () async {
        final config = sqlite3.openInMemory(), library = sqlite3.openInMemory();
        ConfigurationDatabase.initialize(config);
        LibraryDatabase.initialize(library);
        session(config, 'email-user');
        const space = 'space_$spaceUid';
        final account = RelaySubscription(
          config,
          client: MockClient((req) async {
            if (req.url.path == '/v1/spaces/current')
              return http.Response(
                jsonEncode({'spaceId': space, 'accountLinked': true}),
                200,
              );
            if (req.url.path.endsWith('/devices/register'))
              return http.Response('{}', 200);
            return http.Response('{"error":{"code":"offline"}}', 503);
          }),
        );
        final sync = AccountSyncService(config, library, account: account);
        addTearDown(() {
          sync.dispose();
          account.close();
          config.close();
          library.close();
        });
        sync.store.put('email-user', 'meta', 'consent', {'enabled': true});
        sync.store.put('email-user', 'source_binding', 'local-source', {
          'source_uid': 'unchanged-source',
        });
        sync.store.enqueue('email-user', '/configs/appearance', {
          'mutation_id': 'unchanged-mutation',
          'base_version': 0,
          'patch': {'themeMode': 'dark'},
        });
        library.execute('INSERT INTO account_progress VALUES (?,?,?,?,?,?,?)', [
          'email-user',
          'resource',
          'play-session',
          25000,
          100000,
          123,
          false,
        ]);
        if (interrupted) {
          library.execute(
            'INSERT INTO account_progress VALUES (?,?,?,?,?,?,?)',
            [space, 'resource', 'other-session', 1, 100000, 123, false],
          );
          await expectLater(sync.enable(), throwsStateError);
          expect(sync.accountId, 'email-user');
          expect(sync.store.pending('email-user'), hasLength(1));
          expect(sync.enabled, isTrue);
          library.execute('DELETE FROM account_progress WHERE account_id=?', [
            space,
          ]);
        }
        await sync.enable();
        expect(sync.accountId, space);
        expect(sync.spaceId, space);
        expect(sync.hasLinkedAccount, isTrue);
        expect(
          sync.store.get(
            space,
            'source_binding',
            'local-source',
          )?['source_uid'],
          'unchanged-source',
        );
        expect(sync.store.pending(space).single['id'], 'unchanged-mutation');
        expect(
          library.select(
            'SELECT position FROM account_progress WHERE account_id=?',
            [space],
          ).single['position'],
          25000,
        );
        account.load();
        expect(account.userId, 'email-user');
        expect(account.syncSpaceId, space);
        // The legacy rows remain a crash-recovery copy; only the space is active.
        expect(sync.store.pending('email-user'), hasLength(1));
        sync.store.put(space, 'meta', 'consent', {'enabled': false});
        session(config, 'email-user');
        account.load();
        expect(sync.accountId, space);
        expect(sync.enabled, isFalse);
      },
    );
  }

  test(
    'email refresh preserves the canonical space and original account identity',
    () async {
      final config = sqlite3.openInMemory();
      ConfigurationDatabase.initialize(config);
      session(config, 'email-user');
      const space = 'space_$spaceUid';
      ConfigurationDatabase.writeSetting(
        config,
        'sync_space_migrations',
        'email-user',
        space,
      );
      final saved = ConfigurationDatabase.readSetting(
        config,
        'relay_account',
        'session',
      ) as Map;
      ConfigurationDatabase.writeSetting(config, 'relay_account', 'session', {
        ...saved,
        'expiresAt': '2000-01-01T00:00:00Z',
      });
      final paths = <String>[];
      final account = RelaySubscription(
        config,
        client: MockClient((req) async {
          paths.add(req.url.path);
          if (req.url.path.endsWith('/sessions/refresh'))
            return http.Response(
              jsonEncode({
                'accessToken': 'renewed',
                'refreshToken': 'renewed-refresh',
                'expiresIn': 3600,
              }),
              200,
            );
          expect(req.headers['Authorization'], 'Bearer renewed');
          return http.Response(
            jsonEncode({'spaceId': space, 'accountLinked': true}),
            200,
          );
        }),
      );
      addTearDown(() {
        account.close();
        config.close();
      });
      await account.requestAccount(
        '/v1/spaces/current',
        expectedAccount: space,
      );
      expect(paths, ['/v1/auth/sessions/refresh', '/v1/spaces/current']);
      account.load();
      expect(account.userId, 'email-user');
      expect(account.syncSpaceId, space);
    },
  );

  test('linking email keeps the device space and sends the proof only to the space service', () async {
    final config = sqlite3.openInMemory(), library = sqlite3.openInMemory();
    ConfigurationDatabase.initialize(config);
    LibraryDatabase.initialize(library);
    session(config, 'email-user');
    var proofSent = false;
    final platform = RelaySubscription(
      config,
      client: MockClient(
        (_) async => throw StateError('unexpected email request'),
      ),
    );
    final space = RelaySubscription(
      config,
      namespace: 'sync_space',
      client: MockClient((req) async {
        expect(req.url.host, 'api.openplayx.com');
        expect(req.headers['Authorization'], startsWith('Bearer opxs_a_'));
        if (req.url.path == '/v1/spaces/accounts/link') {
          proofSent = true;
          expect(
            jsonDecode(req.body)['accountAccessToken'],
            'access-email-user',
          );
          return http.Response(
            jsonEncode({'spaceId': 'space_$spaceUid', 'accountLinked': true}),
            200,
          );
        }
        expect(req.url.path, '/v1/spaces/devices/register');
        return http.Response('{}', 200);
      }),
    );
    space.adoptSpaceSession({...spaceSession(), 'spaceId': 'space_$spaceUid'});
    final sync = AccountSyncService(
      config,
      library,
      platformAccount: platform,
      spaceAccount: space,
    );
    addTearDown(() {
      sync.dispose();
      platform.close();
      space.close();
      config.close();
      library.close();
    });
    final before = sync.accountId;
    await sync.linkEmailAccount();
    expect(proofSent, isTrue);
    expect(sync.accountId, before);
    expect(sync.spaceId, before);
    expect(sync.hasLinkedAccount, isTrue);
    expect(sync.anonymous, isFalse);
    expect(sync.usesSpaceSession, isTrue);
    expect(sync.enabled, isFalse);
    expect(
      config
          .select("SELECT data FROM account_sync WHERE kind='meta'")
          .any((r) => (r['data'] as String).contains('access-email-user')),
      isFalse,
    );
  });
}
