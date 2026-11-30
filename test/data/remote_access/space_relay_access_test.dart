import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:openplayx/data/configuration/configuration_database.dart';
import 'package:openplayx/data/remote_access/relay_subscription.dart';
import 'package:openplayx/data/remote_access/remote_config.dart';
import 'package:openplayx/data/remote_access/remote_access_service.dart';

import 'relay_subscription_test.dart' show profile;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('joining a Space automatically registers and fetches Relay without email or a second device identity', () async {
    final db = sqlite3.openInMemory();
    ConfigurationDatabase.initialize(db);
    ConfigurationDatabase.writeSetting(
      db,
      'source_discovery',
      'hidden:user_old',
      ['user_old/connector_a/service_a'],
    );
    final paths = <String>[];
    var registered = false;
    final ready = Completer<void>();
    final space = RelaySubscription(
      db,
      namespace: 'sync_space',
      client: MockClient((r) async {
        paths.add(r.url.path);
        expect(r.headers['Authorization'], 'Bearer opxs_a_test');
        if (r.url.path == '/v1/spaces/devices/register') {
          final body = jsonDecode(r.body) as Map;
          expect(body['installId'], isNotEmpty);
          expect(body['mutationId'], isNotEmpty);
          registered = true;
          return http.Response(
            jsonEncode({
              'deviceId': 'sync-device',
              'spaceId': 'space_a',
              'role': 'member',
            }),
            200,
          );
        }
        if (!registered)
          return http.Response(
            jsonEncode({
              'error': {'code': 'sync_device_required'},
            }),
            403,
          );
        final p = profile()..remove('userId');
        p['spaceId'] = 'space_a';
        p['sourceCatalog'] = {
          'schemaVersion': 1,
          'spaceId': 'space_a',
          'revision': p['revision'],
          'items': [
            {
              'serviceId': 'service_a',
              'connectorId': 'connector_a',
              'name': 'Media',
              'type': 'smb',
              'status': 'enabled',
              'migratedFromAccountId': 'user_old',
            },
          ],
        };
        return http.Response(jsonEncode(p), 200);
      }),
    );
    final remote = RemoteAccessService(db, spaceSubscription: space);
    await remote.load();
    remote.onChanged = () async {
      if (remote.platformProfile != null && !ready.isCompleted)
        ready.complete();
    };
    space.adoptSpaceSession({
      'identityType': 'sync-space',
      'userId': 'space_a',
      'spaceId': 'space_a',
      'accessToken': 'opxs_a_test',
      'refreshToken': 'opxs_r_test',
      'expiresIn': 900,
    });
    await ready.future.timeout(const Duration(seconds: 3));
    expect(remote.account.syncSpaceId, 'space_a');
    expect(remote.platformProfile!.userId, 'space_a');
    expect(paths, contains('/v1/spaces/devices/register'));
    expect(
      paths.any(
        (p) => p.contains('/auth/') || p == '/v1/remote-access/app/devices',
      ),
      isFalse,
    );
    expect(remote.platformNetwork.configured, isTrue);
    final source = remote.discoveredSources.single;
    expect(remote.isSourceHidden(source), isTrue);
    expect(
      remote.canMigrateSource(
        const SourceRemote(
          proxy: 'service_a',
          accountId: 'user_old',
          connectorId: 'connector_a',
        ),
      ),
      isTrue,
    );
    await remote.setSourceHidden(source, false);
    expect(remote.isSourceHidden(source), isFalse);
    remote.dispose();
    db.dispose();
  });

  test(
    'a retained email login without Space membership cannot enable Relay',
    () async {
      final db = sqlite3.openInMemory();
      ConfigurationDatabase.initialize(db);
      ConfigurationDatabase.writeSetting(db, 'relay_account', 'session', {
        'userId': 'old_user',
        'accessToken': 'old_access',
        'refreshToken': 'old_refresh',
      });
      ConfigurationDatabase.writeSetting(
        db,
        'remote_access',
        'profile',
        profile(),
      );
      var requests = 0;
      final remote = RemoteAccessService(
        db,
        subscription: RelaySubscription(
          db,
          client: MockClient((_) async {
            requests++;
            return http.Response(jsonEncode(profile()), 200);
          }),
        ),
      );
      await remote.load();
      remote.startSubscription();
      await remote.refreshPlatform();
      expect(requests, 0);
      expect(remote.account.signedIn, isFalse);
      expect(remote.platformProfile, isNull);
      expect(remote.platformNetwork.configured, isFalse);
      expect(ConfigurationDatabase.remoteSpaceId(db), isNull);
      remote.dispose();
      db.dispose();
    },
  );

  test('Space-associated email uses Space device enrollment without a separate Relay login', () async {
    final db = sqlite3.openInMemory();
    ConfigurationDatabase.initialize(db);
    ConfigurationDatabase.writeSetting(db, 'relay_account', 'session', {
      'userId': 'email_user',
      'syncSpaceId': 'space_a',
      'accessToken': 'email_access',
      'refreshToken': 'email_refresh',
      'expiresAt': DateTime.now()
          .add(const Duration(minutes: 15))
          .toIso8601String(),
    });
    final paths = <String>[];
    var registered = false;
    final remote = RemoteAccessService(
      db,
      subscription: RelaySubscription(
        db,
        client: MockClient((request) async {
          paths.add(request.url.path);
          expect(request.headers['Authorization'], 'Bearer email_access');
          if (request.url.path == '/v1/spaces/devices/register') {
            final body = jsonDecode(request.body) as Map;
            expect(body['installId'], isNotEmpty);
            expect(body['mutationId'], isNotEmpty);
            registered = true;
            return http.Response('{"deviceId":"space_device"}', 200);
          }
          if (!registered)
            return http.Response(
              '{"error":{"code":"sync_device_required"}}',
              403,
            );
          return http.Response(jsonEncode(profile()), 200);
        }),
      ),
    );
    await remote.load();
    await remote.refreshPlatform();
    expect(remote.platformNetwork.configured, isTrue);
    expect(remote.platformProfile!.userId, 'space_a');
    expect(paths, [
      '/v1/remote-access/app/config',
      '/v1/spaces/devices/register',
      '/v1/remote-access/app/config',
    ]);
    expect(ConfigurationDatabase.remoteSpaceId(db), 'space_a');
    remote.dispose();
    db.dispose();
  });

  test(
    'late config from a Space cannot restore routes after leaving it',
    () async {
      final db = sqlite3.openInMemory();
      ConfigurationDatabase.initialize(db);
      ConfigurationDatabase.writeSetting(db, 'relay_account', 'session', {
        'userId': 'old_email_user',
        'syncSpaceId': 'space_old',
        'accessToken': 'old_access',
        'refreshToken': 'old_refresh',
      });
      final pending = Completer<http.Response>(), sent = Completer<void>();
      final space = RelaySubscription(
        db,
        namespace: 'sync_space',
        client: MockClient((r) async {
          if (!sent.isCompleted) sent.complete();
          return pending.future;
        }),
      );
      space.adoptSpaceSession({
        'identityType': 'sync-space',
        'userId': 'space_a',
        'spaceId': 'space_a',
        'accessToken': 'opxs_a_test',
        'refreshToken': 'opxs_r_test',
        'expiresIn': 900,
      });
      final remote = RemoteAccessService(db, spaceSubscription: space);
      await remote.load();
      final fetching = remote.refreshPlatform();
      await sent.future;
      ConfigurationDatabase.writeSetting(db, 'sync_space', 'session', null);
      final p = profile()..remove('userId');
      p['spaceId'] = 'space_a';
      pending.complete(http.Response(jsonEncode(p), 200));
      await fetching.catchError((Object _) {});
      expect(remote.platformProfile, isNull);
      expect(remote.platformNetwork.configured, isFalse);
      expect(
        remote.account.namespace,
        'sync_space',
      ); // A retained email login must not silently take over.
      remote.dispose();
      db.dispose();
    },
  );
}
