import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/capabilities/space/space_model.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/data/sync/sync_service.dart';
import 'package:openplayx/presentation/settings/account_sync_page.dart';
import 'package:openplayx/presentation/settings/connector_connection_details.dart';
import 'package:openplayx/presentation/settings/space_password_page.dart';

import 'package:openplayx/presentation/shared/components/settings/settings_section.dart';

import '../../app_test_host.dart';
import '../../space_test_model.dart';
import '../../data/sync/account_sync_test.dart' show setup;
import 'sync_space_page_test.dart' show settle;

class _Library implements LibraryService {
  _Library(AccountSyncService sync) : space = spaceTestModel(sync);
  @override
  final SpaceModel space;
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Sources extends SourceManager {
  @override
  Future<void> load() async {}
  @override
  List<SourceConfig> get configs => const [];
}

Future<void> _open(WidgetTester tester, String key) async {
  final entry = find.byKey(ValueKey(key));
  await tester.ensureVisible(entry);
  await tester.pumpAndSettle();
  await tester.tap(entry);
  await settle(tester);
}

void main() {
  test('Space has four permanent management destinations', () {
    expect(SpaceSettingsSection.values, [
      SpaceSettingsSection.overview,
      SpaceSettingsSection.devices,
      SpaceSettingsSection.media,
      SpaceSettingsSection.connections,
    ]);
  });
  for (final width in [360.0, 1100.0]) {
    testWidgets(
      'Space home opens grouped devices directly and shows details in a dialog at $width',
      (tester) async {
        tester.view.physicalSize = Size(width, 1200);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        final devices = [
          {
            'deviceId': 'phone',
            'name': 'Mom phone',
            'role': 'admin',
            'watchGroupId': 'mom',
          },
          {
            'deviceId': 'tablet',
            'name': 'Mom tablet',
            'role': 'member',
            'watchGroupId': 'mom',
          },
          {
            'deviceId': 'tv',
            'name': 'Family TV',
            'role': 'member',
            'watchGroupId': 'family',
          },
        ];
        final groups = [
          {'watchGroupId': 'default', 'name': ''},
          {'watchGroupId': 'mom', 'name': 'Mom'},
          {'watchGroupId': 'family', 'name': 'Together'},
        ];
        const spaceId = 'space_ee0bcaa2-b92f-44fa-9919-e1cdc2f0aded';
        const linkedEmail = 'owner@example.test';
        final h = setup((req) async {
          Object response = {'items': <Object?>[]};
          if (req.url.path.endsWith('/spaces/current')) {
            response = {
              'spaceId': spaceId,
              'accountId': 'a',
              'accountEmail': linkedEmail,
            };
          }
          if (req.url.path.endsWith('/devices'))
            response = {'deviceId': 'phone', 'items': devices};
          if (req.url.path.endsWith('/watch-groups'))
            response = {'items': groups};
          if (req.url.path.endsWith('/devices/phone/watch-group')) {
            final group = (jsonDecode(req.body) as Map)['watchGroupId'];
            devices.first['watchGroupId'] = group as String;
            response = devices.first;
          }
          return http.Response(jsonEncode(response), 200);
        });
        h.sync.store.put('a', 'meta', 'device', {
          'device_id': 'phone',
          'role': 'admin',
          'watch_group_id': 'mom',
        });
        for (var i = 0; i < 250; i++) {
          h.sync.store.put(
            'a',
            'resource_binding',
            'local-${i.toString().padLeft(3, '0')}',
            {
              'local_id': 'local-${i.toString().padLeft(3, '0')}',
              'resource_uid': 'resource-$i',
              'name': 'Movie ${i.toString().padLeft(3, '0')}',
            },
          );
        }
        final sources = _Sources();
        addTearDown(() async {
          await tester.pumpWidget(const SizedBox());
          await sources.dispose();
        });
        await tester.pumpWidget(
          TestApp(
            home: AccountSyncPage(library: _Library(h.sync), sources: sources),
          ),
        );
        await settle(tester);
        expect(find.text('共享与同步'), findsOneWidget);
        expect(find.text(spaceId), findsOneWidget);
        final identitySection = find.widgetWithText(SettingsSection, '我的空间');
        expect(
          find.descendant(of: identitySection, matching: find.text(linkedEmail)),
          findsOneWidget,
        );
        expect(
          find.descendant(
            of: identitySection,
            matching: find.byKey(const ValueKey('space-email-logout')),
          ),
          findsOneWidget,
        );
        final deviceEntry = find.byKey(const ValueKey('space-nav-devices'));
        expect(
          find.descendant(of: deviceEntry, matching: find.text('设备管理')),
          findsOneWidget,
        );
        expect(find.byKey(const ValueKey('space-nav-billing')), findsNothing);
        final remoteAccessSection = find.byKey(
          const ValueKey('space-remote-access-section'),
        );
        expect(
          tester.widget<SettingsSection>(remoteAccessSection).children,
          hasLength(1),
        );
        expect(
          find.descendant(
            of: remoteAccessSection,
            matching: find.byKey(const ValueKey('space-nav-connections')),
          ),
          findsOneWidget,
        );
        expect(find.byKey(const ValueKey('space-nav-account')), findsNothing);
        final syncSection = find.widgetWithText(SettingsSection, '同步');
        for (final key in ['space-sync-status', 'space-nav-password']) {
          expect(
            find.descendant(of: syncSection, matching: find.byKey(ValueKey(key))),
            findsOneWidget,
          );
        }
        await _open(tester, 'space-nav-password');
        final passwordPage = find.byType(SpacePasswordPage);
        expect(passwordPage, findsOneWidget);
        Navigator.of(tester.element(passwordPage)).pop();
        await settle(tester);
        expect(find.text('Mom phone'), findsNothing);
        expect(find.text('Movie 000'), findsNothing);
        expect(
          find.byKey(const ValueKey('sync-progress-uploads')),
          findsNothing,
        );
        expect(find.byType(ConnectorConnectionDetails), findsNothing);
        await _open(tester, 'space-sync-details');
        expect(
          find.byKey(const ValueKey('sync-progress-uploads')),
          findsOneWidget,
        );
        expect(
          find.byKey(const ValueKey('sync-coverage-entry')),
          findsOneWidget,
        );
        await _open(tester, 'space-sync-details');
        await _open(tester, 'space-nav-devices');
        expect(find.text('设备管理'), findsOneWidget);
        expect(find.byKey(const ValueKey('space-group-mom')), findsOneWidget);
        expect(
          find.byKey(const ValueKey('space-group-family')),
          findsOneWidget,
        );
        expect(find.text('Mom phone'), findsOneWidget);
        expect(find.text('Mom tablet'), findsOneWidget);
        expect(find.text('Family TV'), findsOneWidget);
        expect(
          find.byKey(const ValueKey('watch-group-device-phone')),
          findsNothing,
        );
        expect(find.byType(AccountSyncPage), findsOneWidget);
        await _open(tester, 'sync-device-phone');
        expect(
          find.byKey(const ValueKey('space-device-details')),
          findsOneWidget,
        );
        expect(find.byType(AccountSyncPage), findsOneWidget);
        expect(
          find.byKey(const ValueKey('watch-group-device-phone')),
          findsOneWidget,
        );
        await _open(tester, 'watch-group-device-phone');
        await tester.tap(find.byKey(const ValueKey('watch-group-select')));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Together').last);
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('watch-group-confirm')));
        await settle(tester);
        expect(h.sync.watchGroupId, 'family');
        expect(find.textContaining('Together'), findsWidgets);
        await tester.tap(find.text('关闭'));
        await settle(tester);
        await _open(tester, 'sync-device-tv');
        expect(find.text('Family TV'), findsWidgets);
        h.sync.store.put(h.sync.accountId!, 'meta', 'device', {
          'device_id': 'phone',
          'role': 'member',
          'watch_group_id': 'family',
        });
        h.sync.notifyListeners();
        await settle(tester);
        expect(find.text('Family TV'), findsNothing);
        expect(
          find.byKey(const ValueKey('watch-group-device-tv')),
          findsNothing,
        );
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'resource history is searchable beyond 200 entries and paged at $width',
      (tester) async {
        tester.view.physicalSize = Size(width, 1200);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        final h = setup(
          (req) async => http.Response(
            jsonEncode(
              req.url.path.endsWith('/spaces/current')
                  ? {'spaceId': 'space_family', 'accountId': 'a'}
                  : {'items': <Object?>[]},
            ),
            200,
          ),
        );
        for (var i = 0; i < 250; i++) {
          h.sync.store.put(
            'a',
            'resource_binding',
            'local-${i.toString().padLeft(3, '0')}',
            {
              'local_id': 'local-${i.toString().padLeft(3, '0')}',
              'resource_uid': 'resource-$i',
              'name': 'Movie ${i.toString().padLeft(3, '0')}',
            },
          );
        }
        final sources = _Sources();
        addTearDown(() async {
          await tester.pumpWidget(const SizedBox());
          await sources.dispose();
        });
        await tester.pumpWidget(
          TestApp(
            home: AccountSyncPage(library: _Library(h.sync), sources: sources),
          ),
        );
        await settle(tester);
        expect(find.byKey(const ValueKey('space-nav-media')), findsNothing);
        await _open(tester, 'space-sync-details');
        await _open(tester, 'space-nav-media');
        expect(find.text('Movie 000'), findsOneWidget);
        expect(find.text('Movie 049'), findsOneWidget);
        expect(find.text('Movie 050'), findsNothing);
        await _open(tester, 'space-resources-more');
        expect(find.text('Movie 099'), findsOneWidget);
        final search = find.byKey(const ValueKey('space-resource-search'));
        await tester.ensureVisible(search);
        await tester.enterText(search, 'Movie 249');
        await tester.pumpAndSettle();
        expect(find.widgetWithText(SettingsRow, 'Movie 249'), findsOneWidget);
        expect(find.text('Movie 000'), findsNothing);
        expect(
          find.byKey(const ValueKey('space-resources-more')),
          findsNothing,
        );
        expect(tester.takeException(), isNull);
      },
    );
  }
}
