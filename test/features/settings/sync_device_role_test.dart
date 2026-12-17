import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:openplayx/capabilities/space/space_model.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/data/sync/sync_service.dart';
import 'package:openplayx/presentation/settings/account_sync_page.dart';

import '../../space_test_model.dart';
import '../../data/sync/account_sync_test.dart' show setup;

import 'package:openplayx/presentation/settings/sync_space_page.dart';
import 'package:openplayx/presentation/settings/connector_binding_page.dart';

import '../../app_test_host.dart';
import '../../data/sync/sync_space_identity_test.dart' show spaceSession;
import 'sync_space_page_test.dart' show fixture, settle;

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

void main() {
  for (final width in [360.0, 1100.0]) {
    for (final role in ['admin', 'member', null]) {
      testWidgets(
        'Space shows the confirmed current device role ($role, $width)',
        (tester) async {
          tester.view.physicalSize = Size(width, 1600);
          tester.view.devicePixelRatio = 1;
          addTearDown(tester.view.reset);
          final sync = fixture(tester, (request) async {
            expect(request.url.path, '/v1/spaces/devices/register');
            return http.Response(
              jsonEncode({
                'deviceId': 'current-device',
                if (role != null) 'role': role,
              }),
              200,
            );
          });
          sync.spaces.transport.adoptSpaceSession(spaceSession());
          final sources = _Sources();
          addTearDown(sources.dispose);
          await tester.pumpWidget(
            TestApp(
              home: AccountSyncPage(library: _Library(sync), sources: sources),
            ),
          );
          await settle(tester);
          final row = find.byKey(const ValueKey('sync-current-device-role'));
          expect(row, findsOneWidget);
          expect(
            find.descendant(of: row, matching: find.text('当前账号角色')),
            findsOneWidget,
          );
          expect(
            find.descendant(of: row, matching: find.text('我的空间')),
            findsNothing,
          );
          final label = switch (role) {
            'admin' => '管理员',
            'member' => '家庭成员',
            _ => '尚未确认，请同步后查看',
          };
          expect(
            find.descendant(of: row, matching: find.text(label)),
            findsOneWidget,
          );
          expect(
            find.byKey(const ValueKey('space-bind-connector')),
            findsNothing,
          );
          expect(
            find.byKey(const ValueKey('space-nav-devices')),
            findsOneWidget,
          );
          expect(
            find.byKey(const ValueKey('space-nav-connections')),
            role == 'admin' ? findsOneWidget : findsNothing,
          );
          expect(tester.takeException(), isNull);
        },
      );
    }
  }
  for (final width in [360.0, 1100.0]) {
    for (final section in [
      SpaceSettingsSection.devices,
      SpaceSettingsSection.connections,
    ]) {
      testWidgets(
        'email/social administrator retains QR entry in $section at $width',
        (tester) async {
          tester.view.physicalSize = Size(width, 1600);
          tester.view.devicePixelRatio = 1;
          addTearDown(tester.view.reset);
          final h = setup(
            (request) async => http.Response('{"items":[]}', 200),
          );
          h.sync.store.put('a', 'meta', 'device', {
            'device_id': 'phone',
            'role': 'admin',
          });
          final sources = _Sources();
          addTearDown(sources.dispose);
          await tester.pumpWidget(
            TestApp(
              home: AccountSyncPage(
                library: _Library(h.sync),
                sources: sources,
                section: section,
              ),
            ),
          );
          await settle(tester);
          expect(h.sync.usesSpaceSession, isFalse);
          expect(h.sync.spaceAdmin, isTrue);
          final entry = find.byKey(
            ValueKey(
              section == SpaceSettingsSection.devices
                  ? 'space-approve-device'
                  : 'space-bind-connector',
            ),
          );
          expect(entry, findsOneWidget);
          await tester.ensureVisible(entry);
          await tester.tap(entry);
          await settle(tester);
          if (section == SpaceSettingsSection.devices) {
            expect(find.byType(SyncSpaceApprovePage), findsOneWidget);
          } else {
            expect(find.byType(ConnectorBindingPage), findsOneWidget);
          }
          expect(tester.takeException(), isNull);
        },
      );
    }
  }
  for (final section in [
    SpaceSettingsSection.connections,
    SpaceSettingsSection.devices,
    SpaceSettingsSection.media,
  ]) {
    testWidgets('member cannot inspect cached management data in $section', (
      tester,
    ) async {
      final requests = <String>[];
      final sync = fixture(tester, (request) async {
        requests.add(request.url.path);
        if (request.url.path.endsWith('/devices/register')) {
          return http.Response(
            jsonEncode({'deviceId': 'current-device', 'role': 'member'}),
            200,
          );
        }
        if (request.url.path.endsWith('/devices')) {
          return http.Response(
            jsonEncode({
              'deviceId': 'current-device',
              'items': [
                {
                  'deviceId': 'current-device',
                  'name': 'My TV',
                  'role': 'member',
                },
                {
                  'deviceId': 'other-device',
                  'name': 'Private admin laptop',
                  'role': 'admin',
                },
              ],
            }),
            200,
          );
        }
        return http.Response('{"items":[]}', 200);
      });
      sync.spaces.transport.adoptSpaceSession(spaceSession());
      final owner = sync.accountId!;
      sync.store.put(owner, 'meta', 'connectors', {
        'items': [
          {
            'connectorId': 'private-connector',
            'name': 'Private connector configuration',
          },
        ],
      });
      final sources = _Sources();
      addTearDown(sources.dispose);
      await tester.pumpWidget(
        TestApp(
          home: AccountSyncPage(
            library: _Library(sync),
            sources: sources,
            section: section,
          ),
        ),
      );
      await settle(tester);
      expect(find.textContaining('Private admin laptop'), findsNothing);
      expect(
        find.textContaining('Private connector configuration'),
        findsNothing,
      );
      expect(find.byKey(const ValueKey('space-bind-connector')), findsNothing);
      expect(
        requests.where((p) => p.contains('/remote-access/account/')),
        isEmpty,
      );
      expect(sync.spaceConnectors, isEmpty);
      if (section == SpaceSettingsSection.devices) {
        expect(find.text('My TV'), findsOneWidget);
      }
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('an open management page closes its content after demotion', (
    tester,
  ) async {
    final sync = fixture(tester, (request) async {
      if (request.url.path.endsWith('/devices/register')) {
        return http.Response(
          '{"deviceId":"current-device","role":"admin"}',
          200,
        );
      }
      return http.Response('{"items":[]}', 200);
    });
    sync.spaces.transport.adoptSpaceSession(spaceSession());
    final sources = _Sources();
    addTearDown(sources.dispose);
    await tester.pumpWidget(
      TestApp(
        home: AccountSyncPage(
          library: _Library(sync),
          sources: sources,
          section: SpaceSettingsSection.connections,
        ),
      ),
    );
    for (var i = 0; i < 20; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump(const Duration(milliseconds: 200));
    }
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('space-bind-connector')), findsOneWidget);
    sync.store.put(sync.accountId!, 'meta', 'device', {
      'device_id': 'current-device',
      'role': 'member',
    });
    sync.notifyListeners();
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('space-bind-connector')), findsNothing);
    expect(find.byKey(const ValueKey('sync-space-connectors')), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
