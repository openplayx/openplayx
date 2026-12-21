import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/data/configuration/source_configuration_service.dart';
import 'package:openplayx/data/remote_access/relay_subscription.dart';
import 'package:openplayx/data/remote_access/remote_access_service.dart';
import 'package:openplayx/presentation/settings/account_sync_page.dart';
import 'package:openplayx/presentation/settings/settings_page.dart';
import 'package:openplayx/presentation/settings/connector_connection_details.dart';

import '../../app_test_host.dart';
import '../../space_test_model.dart';

import 'package:openplayx/data/sync/device_descriptor.dart';

import 'package:openplayx/capabilities/space/space_model.dart';
import 'package:openplayx/data/sync/sync_service.dart';

import '../../data/remote_access/relay_subscription_test.dart'
    show profile, joinSpace;

class _SpaceLibrary implements LibraryService {
  _SpaceLibrary(this.space);
  @override
  final SpaceModel space;
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  for (final joined in [false, true]) {
    for (final width in [390.0, 1440.0]) {
      testWidgets(
        'Settings opens Space with Connector connection information (joined=$joined, width=$width)',
        (tester) async {
          DeviceDescriptor.debugOverride = DeviceDescriptor.fallback();
          tester.view.physicalSize = Size(width, 1000);
          tester.view.devicePixelRatio = 1;
          addTearDown(tester.view.reset);
          final library = LibraryService(
            sqlite3.openInMemory(),
            startSync: false,
          );
          final config = SourceConfigurationService(library.configuration);
          final remote = RemoteAccessService(
            library.configuration,
            spaceSubscription: RelaySubscription(
              library.configuration,
              namespace: 'sync_space',
              client: MockClient((request) async {
                if (request.url.path.endsWith('/devices/register')) {
                  return http.Response(
                    jsonEncode({'deviceId': 'settings-admin', 'role': 'admin'}),
                    200,
                  );
                }
                return http.Response(jsonEncode(profile()), 200);
              }),
            ),
          );
          final manager = SourceManager(
            configuration: config,
            remoteAccess: remote,
          );
          addTearDown(() async {
            await tester.pumpWidget(const SizedBox());
            await manager.dispose();
            library.close();
          });
          if (joined) await tester.runAsync(() => joinSpace(remote));
          // Space management uses the same mocked session as Remote Access;
          // navigation tests must not open a real API connection.
          final sync = AccountSyncService(
            library.configuration,
            library.db,
            spaceAccount: remote.account,
          );
          addTearDown(sync.dispose);
          final management = _SpaceLibrary(spaceTestModel(sync));
          await tester.pumpWidget(
            TestApp(
              home: SettingsPage(sources: manager, library: management),
            ),
          );
          await tester.pumpAndSettle();
          expect(find.text('远程访问'), findsNothing);
          final manage = find.byKey(const ValueKey('settings-space')).first;
          await tester.ensureVisible(manage);
          await tester.tap(manage);
          // Each streamed mock response needs a real event-loop turn.
          for (var i = 0; i < 20; i++) {
            await tester.runAsync(
              () => Future<void>.delayed(const Duration(milliseconds: 20)),
            );
            await tester.pump(const Duration(milliseconds: 200));
          }
          await tester.pumpAndSettle();
          expect(find.byType(AccountSyncPage), findsOneWidget);
          expect(find.byType(ConnectorConnectionDetails), findsNothing);
          if (joined) {
            await tester.tap(
              find.byKey(const ValueKey('space-nav-connections')),
            );
            for (var i = 0; i < 20; i++) {
              await tester.runAsync(
                () => Future<void>.delayed(const Duration(milliseconds: 20)),
              );
              await tester.pump(const Duration(milliseconds: 200));
            }
            expect(find.byType(ConnectorConnectionDetails), findsNothing);
            final checkStep = find.byKey(
              const ValueKey('space-remote-check-step'),
            );
            await tester.ensureVisible(checkStep);
            await tester.tap(checkStep);
            for (var i = 0; i < 5; i++) {
              await tester.runAsync(
                () => Future<void>.delayed(const Duration(milliseconds: 20)),
              );
              await tester.pump(const Duration(milliseconds: 200));
            }
            expect(find.byType(ConnectorConnectionDetails), findsOneWidget);
            await tester.tap(find.byTooltip('返回'));
            await tester.pumpAndSettle();

            await tester.ensureVisible(
              find.byKey(const ValueKey('space-connection-details')),
            );
            await tester.tap(
              find.byKey(const ValueKey('space-connection-details')),
            );
            for (var i = 0; i < 20; i++) {
              await tester.runAsync(
                () => Future<void>.delayed(const Duration(milliseconds: 20)),
              );
              await tester.pump(const Duration(milliseconds: 200));
            }
            expect(find.byType(ConnectorConnectionDetails), findsOneWidget);
            expect(
              find.byKey(const ValueKey('remote-hidden-sources')),
              findsOneWidget,
            );
            expect(
              find.byKey(const ValueKey('relay-platform-refresh')),
              findsOneWidget,
            );
          }

          expect(tester.takeException(), isNull);
        },
      );
    }
  }
}
