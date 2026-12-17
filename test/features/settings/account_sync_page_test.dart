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
import 'package:openplayx/data/sync/sync_service.dart';
import 'package:openplayx/presentation/settings/account_sync_page.dart';
import 'package:openplayx/presentation/shared/components/settings/settings_section.dart';

import '../../space_test_model.dart';
import '../../app_test_host.dart';
import '../../data/sync/account_sync_test.dart'
    show session, progress, resource;

void main() {
  for (final width in [360.0, 1100.0]) {
    testWidgets('sync onboarding stays opt-in and fits at $width', (
      tester,
    ) async {
      tester.view.physicalSize = Size(width, 1400);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final library = LibraryService(sqlite3.openInMemory());
      final config = SourceConfigurationService(sqlite3.openInMemory());
      final sources = SourceManager(configuration: config);
      addTearDown(() async {
        await tester.pumpWidget(const SizedBox());
        library.close();
        await sources.dispose();
        config.close();
      });
      await tester.pumpWidget(
        TestApp(
          home: AccountSyncPage(library: library, sources: sources),
        ),
      );
      await tester.pumpAndSettle();
      for (final key in [
        'sync-space-create',
        'sync-space-join',
        'sync-space-recover',
        'sync-space-email-login',
        'sync-space-email-register',
      ]) {
        expect(find.byKey(ValueKey(key)), findsOneWidget);
      }
      final createButton = find.byKey(const ValueKey('sync-space-create'));
      expect(tester.widget(createButton), isA<OutlinedButton>());
      final createRow = find.ancestor(
        of: createButton,
        matching: find.byType(SettingsRow),
      );
      expect(tester.widget<SettingsRow>(createRow).accent, isFalse);
      expect(find.text('不使用邮箱'), findsOneWidget);
      final coverageEntry = find.byKey(const ValueKey('sync-coverage-entry'));
      expect(coverageEntry, findsNothing);
      final learnMore = find.text('了解更多');
      await tester.ensureVisible(learnMore);
      await tester.tap(learnMore);
      await tester.pumpAndSettle();
      expect(coverageEntry, findsOneWidget);
      await tester.ensureVisible(coverageEntry);
      await tester.tap(coverageEntry);
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('sync-coverage-summary')), findsOneWidget);
      expect(find.byKey(const ValueKey('sync-coverage-table')), findsNothing);
      await tester.ensureVisible(
        find.byKey(const ValueKey('sync-coverage-details')),
      );
      await tester.tap(find.byKey(const ValueKey('sync-coverage-details')));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('sync-coverage-table')), findsOneWidget);
      expect(find.text('Jellyfin、Emby、Plex'), findsOneWidget);
      expect(find.textContaining('不会自动导入'), findsOneWidget);
      expect(find.byKey(const ValueKey('sync-coverage-accept')), findsNothing);
      final navigator = tester.state<NavigatorState>(find.byType(Navigator).first);
      navigator.pop();
      await tester.pumpAndSettle();
      final register = find.byKey(const ValueKey('sync-space-email-register'));
      await tester.ensureVisible(register);
      await tester.tap(register);
      await tester.pumpAndSettle();
      expect(
        find.byKey(const ValueKey('relay-registration-submit')),
        findsOneWidget,
      );
      expect(find.byKey(const ValueKey('sync-coverage-summary')), findsNothing);
      navigator.pop();
      await tester.pumpAndSettle();
      await tester.ensureVisible(
        find.byKey(const ValueKey('sync-space-create')),
      );
      await tester.tap(find.byKey(const ValueKey('sync-space-create')));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('space-password-submit')), findsOneWidget);
      expect(find.byKey(const ValueKey('sync-coverage-summary')), findsNothing);
      navigator.pop();
      await tester.pumpAndSettle();
      expect(library.space.accountId, isNull);
      expect(library.space.enabled, isFalse);
      expect(library.space.pendingCount, 0);
      expect(tester.takeException(), isNull);
    });
  }
  testWidgets(
    'history groups by session and restore invokes the existing playback entry',
    (tester) async {
      tester.view.physicalSize = const Size(1100, 1500);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final library = LibraryService(sqlite3.openInMemory());
      session(library.configuration, 'a');
      var current = progress(version: 3, position: 60000, epoch: 2),
          resumed = false;
      Map<String, dynamic>? restoreBody;
      final account = RelaySubscription(
        library.configuration,
        client: MockClient((req) async {
          if (req.url.path.endsWith('/changes')) {
            return http.Response(
              '{"items":[],"cursor":0,"until":0,"has_more":false}',
              200,
            );
          }
          if (req.url.path.endsWith('/history')) {
            return http.Response(
              jsonEncode({
                'items': [
                  {
                    'checkpoint_id': 'checkpoint_111111111',
                    'session_id': 's1',
                    'device_id': 'phone',
                    'position_ms': 30000,
                    'duration_ms': 100000,
                    'playback_epoch': 1,
                    'seq': 2,
                    'event': 'pause',
                    'received_at': '2026-11-28T00:00:00Z',
                  },
                  {
                    'checkpoint_id': 'checkpoint_222222222',
                    'session_id': 's1',
                    'device_id': 'phone',
                    'position_ms': 20000,
                    'duration_ms': 100000,
                    'playback_epoch': 1,
                    'seq': 1,
                    'event': 'start',
                    'received_at': '2026-11-28T00:00:00Z',
                  },
                ],
                'next_cursor': null,
              }),
              200,
            );
          }
          if (req.url.path.endsWith('/restore')) {
            restoreBody = jsonDecode(req.body) as Map<String, dynamic>;
            current = progress(version: 4, position: 30000, epoch: 3);
            return http.Response(jsonEncode({'current': current}), 200);
          }
          return http.Response(jsonEncode(current), 200);
        }),
      );
      final sync = AccountSyncService(
        library.configuration,
        library.db,
        account: account,
      );
      addTearDown(() async {
        await tester.pumpWidget(const SizedBox());
        sync.dispose();
        account.close();
        library.close();
      });
      Future<void> settle() async {
        for (var i = 0; i < 3; i++) {
          await tester.runAsync(
            () => Future<void>.delayed(const Duration(milliseconds: 20)),
          );
          await tester.pump(const Duration(milliseconds: 100));
        }
        await tester.pumpAndSettle();
      }

      await tester.pumpWidget(
        TestApp(
          home: SyncHistoryPage(
            space: spaceTestModel(sync),
            resource: {'resource_uid': resource, 'name': 'Movie'},
            onResume: (_) async {
              resumed = true;
            },
          ),
        ),
      );
      await settle();
      expect(find.text('phone'), findsOneWidget);
      expect(find.text('恢复到这里'), findsNWidgets(2));
      await tester.tap(find.text('恢复到这里').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('恢复到这里').last);
      await settle();
      expect(restoreBody, isNull);
      final pending = sync.store.all('a', 'data_operation').single;
      expect(pending['body']['base_version'], 3);
      expect(pending['body']['checkpoint_id'], 'checkpoint_111111111');
      expect(sync.localProgress(resource)['position_ms'], 30000);
      expect(resumed, isTrue);
      expect(current['position_ms'], 60000);
      expect(tester.takeException(), isNull);
    },
  );
}
