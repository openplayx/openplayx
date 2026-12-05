import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:openplayx/data/configuration/source_configuration_service.dart';
import 'package:openplayx/data/remote_access/relay_subscription.dart';
import 'package:openplayx/data/remote_access/remote_access_service.dart';
import 'package:openplayx/data/remote_access/remote_config.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/presentation/settings/connector_connection_details.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../app_test_host.dart';
import '../../data/remote_access/relay_subscription_test.dart'
    show profile, joinSpace;

void main() {
  testWidgets(
    'Space services and connection details appear directly without mode selection',
    (tester) async {
      final db = sqlite3.openInMemory();
      final config = SourceConfigurationService(db);
      final remote = RemoteAccessService(
        db,
        spaceSubscription: RelaySubscription(
          db,
          namespace: 'sync_space',
          client: MockClient(
            (_) async => http.Response(jsonEncode(profile()), 200),
          ),
        ),
      );
      final manager = SourceManager(
        configuration: config,
        remoteAccess: remote,
      );
      addTearDown(() async {
        await tester.pumpWidget(const SizedBox());
        await manager.dispose();
        config.close();
      });
      await tester.runAsync(() => joinSpace(remote));
      await manager.save(
        const SourceConfig(
          id: 'nas',
          kind: SourceKind.jellyfin,
          name: 'Home NAS',
          address: 'http://nas.invalid:8096',
          userId: 'user',
          remote: SourceRemote(proxy: 'service_a'),
        ),
        'fixture-token',
      );
      await tester.pumpWidget(
        TestApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: ConnectorConnectionDetails(sources: manager),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('remote-mode-tabs')), findsNothing);
      expect(find.byKey(const ValueKey('remote-import')), findsNothing);
      expect(find.byKey(const ValueKey('remote-clear')), findsNothing);
      expect(find.text('a.relay.test:443'), findsNothing);
      final details = find.byKey(const ValueKey('remote-connection-details'));
      await tester.ensureVisible(details);
      await tester.tap(details);
      await tester.pumpAndSettle();
      expect(find.text('a.relay.test:443'), findsOneWidget);
      expect(
        find.byKey(const ValueKey('remote-proxy-service_a')),
        findsOneWidget,
      );
      expect(find.text('来源：Home NAS'), findsOneWidget);
      expect(find.byKey(const ValueKey('relay-platform-test')), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}
