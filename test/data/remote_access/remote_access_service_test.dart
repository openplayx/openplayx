import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:openplayx/data/configuration/configuration_database.dart';
import 'package:openplayx/data/remote_access/relay_subscription.dart';
import 'package:openplayx/data/remote_access/remote_access_service.dart';
import 'package:openplayx/data/remote_access/remote_config.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:sqlite3/sqlite3.dart';

import 'relay_subscription_test.dart' show profile, joinSpace;

const source = SourceConfig(
  id: 'nas',
  kind: SourceKind.jellyfin,
  name: 'NAS',
  address: 'http://nas.invalid:8096',
  userId: 'viewer',
  remote: SourceRemote(proxy: 'service_a'),
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Database db;
  late RemoteAccessService service;
  late Map<String, dynamic> response;
  setUp(() {
    db = sqlite3.openInMemory();
    response = profile(readyNode: 'node_a');
    service = RemoteAccessService(
      db,
      spaceSubscription: RelaySubscription(
        db,
        namespace: 'sync_space',
        client: MockClient(
          (_) async => http.Response(jsonEncode(response), 200),
        ),
      ),
    );
  });
  tearDown(() {
    service.dispose();
    db.close();
  });

  test('saved Local mode and imported credentials never override Space configuration', () async {
    const legacy = RemoteNetwork(
      outbound: {
        'type': 'vless',
        'server': 'old.relay.test',
        'server_port': 443,
        'tls': {'enabled': true, 'server_name': 'old.relay.test'},
      },
      credential: {'uuid': '11111111-1111-4111-8111-111111111111'},
      proxies: [RemoteProxy('imported', 18000)],
      stabilitySeconds: 45,
    );
    ConfigurationDatabase.writeSetting(
      db,
      'remote_access',
      'network',
      legacy.toJson(),
    );
    ConfigurationDatabase.writeSetting(db, 'remote_access', 'platform', {
      'enabled': false,
    });
    await service.load();
    expect(service.network.configured, isFalse);
    expect(service.network.proxies, isEmpty);
    expect(service.network.stabilitySeconds, 45);
    await joinSpace(service);
    expect(service.network.outbound!['server'], 'a.relay.test');
    expect(service.network.proxy('imported'), isNull);
    expect(service.network.stabilitySeconds, 45);
    final reopened = RemoteAccessService(db);
    await reopened.load();
    expect(reopened.network.outbound!['server'], 'a.relay.test');
    reopened.dispose();
  });

  test(
    'connection policy persists without a second connection or credential',
    () async {
      await service.savePolicy(
        const RemoteNetwork(stabilitySeconds: 45, reconnectAttempts: 3),
      );
      final saved = ConfigurationDatabase.readSetting(
        db,
        'remote_access',
        'network',
      ) as Map;
      expect(saved.containsKey('outbound'), isFalse);
      expect(saved.containsKey('credential'), isFalse);
      final reopened = RemoteAccessService(db);
      await reopened.load();
      expect(reopened.network.stabilitySeconds, 45);
      expect(reopened.network.reconnectAttempts, 3);
      expect(reopened.network.configured, isFalse);
      reopened.dispose();
    },
  );

  test('policy outside the supported range is rejected', () async {
    await expectLater(
      service.savePolicy(const RemoteNetwork(probeTimeoutMs: 50)),
      throwsFormatException,
    );
  });

  test('unreadable old configuration cannot create a remote route', () async {
    ConfigurationDatabase.writeSetting(db, 'remote_access', 'network', {
      'schemaVersion': 2,
      'outbounds': <String, dynamic>{},
      'bindings': <String, dynamic>{},
      'policy': <String, dynamic>{},
    });
    await service.load();
    expect(service.network.configured, isFalse);
    expect(service.attach(source).remoteAccess, isNull);
    await joinSpace(service);
    expect(service.network.configured, isTrue);
  });

  test(
    'sources use Space services and withdrawn services lose their routes',
    () async {
      expect(service.attach(source).remoteAccess, isNull);
      await joinSpace(service);
      final route = service.attach(source).remoteAccess!;
      expect(route.proxy, 'service_a');
      expect(route.remotePort, 18000);
      expect(route.outbound['server'], 'a.relay.test');
      expect(route.outbound.containsKey('uuid'), isFalse);
      expect(
        service
            .attach(
              source.copyWith(remote: const SourceRemote(proxy: 'unknown')),
            )
            .remoteAccess,
        isNull,
      );
      response = profile(revision: '2')..['services'] = <Object>[];
      await service.refreshPlatform();
      expect(service.attach(source).remoteAccess, isNull);
    },
  );
}
