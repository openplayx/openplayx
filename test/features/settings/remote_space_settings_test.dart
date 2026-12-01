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
import 'package:openplayx/features/settings/account_sync_page.dart';
import 'package:openplayx/features/settings/remote_access_settings_page.dart';

import '../../app_test_host.dart';
import '../../space_test_model.dart';
import 'sync_space_page_test.dart' show settle;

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
        'Remote Access opens Space management without account actions (joined=$joined, width=$width)',
        (tester) async {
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
              home: RemoteAccessSettingsPage(
                sources: manager,
                library: management,
              ),
            ),
          );
          await tester.pumpAndSettle();
          expect(find.byKey(const ValueKey('remote-mode-tabs')), findsNothing);
          expect(find.byKey(const ValueKey('remote-import')), findsNothing);
          expect(find.byKey(const ValueKey('remote-clear')), findsNothing);
          expect(
            find.byKey(const ValueKey('relay-platform-login')),
            findsNothing,
          );
          expect(
            find.byKey(const ValueKey('relay-platform-register')),
            findsNothing,
          );
          expect(find.text('退出登录'), findsNothing);
          expect(
            find.byKey(const ValueKey('relay-platform-refresh')),
            joined ? findsOneWidget : findsNothing,
          );
          final manage = find.byKey(const ValueKey('remote-manage-space'));
          await tester.ensureVisible(manage);
          await tester.tap(manage);
          await settle(tester);
          expect(find.byType(AccountSyncPage), findsOneWidget);
          expect(tester.takeException(), isNull);
        },
      );
    }
  }
}
