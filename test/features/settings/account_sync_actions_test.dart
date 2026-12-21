import '../../support/space_key_fixture.dart';

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:openplayx/capabilities/space/space_model.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/data/sync/sync_service.dart';
import 'package:openplayx/data/sync/space_crypto.dart';
import 'package:openplayx/data/configuration/configuration_database.dart';
import 'package:openplayx/presentation/settings/account_sync_page.dart';

import '../../space_test_model.dart';
import '../../app_test_host.dart';
import '../../data/sync/account_sync_test.dart'
    show setup, source, resource, progress;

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
  List<SourceConfig> get configs => const [
    SourceConfig(
      id: 'nas',
      name: 'My NAS',
      kind: SourceKind.smb,
      address: 'smb://nas',
    ),
    SourceConfig(
      id: 'other',
      name: 'Other NAS',
      kind: SourceKind.webdav,
      address: 'https://nas',
    ),
  ];
}

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 20)),
    );
    await tester.pump(const Duration(milliseconds: 100));
  }
  await tester.pump(const Duration(milliseconds: 300));
}

void main() {
  testWidgets(
    'sources join automatically and a catalog upload shows numeric progress',
    (tester) async {
      tester.view.physicalSize = const Size(1200, 2400);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final h = setup((req) async {
        if (req.url.path.endsWith('/devices/register')) {
          return http.Response('{"device_id":"phone"}', 200);
        }
        if (req.url.path.endsWith('/devices')) {
          return http.Response('{"items":[]}', 200);
        }
        if (req.url.path.endsWith('/changes')) {
          return http.Response('{"items":[],"cursor":0,"until":0}', 200);
        }
        return http.Response('{}', 200);
      });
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
      await _settle(tester);
      expect(find.text('关联来源'), findsNothing);
      expect(
        find.byKey(const ValueKey('sync-current-device-role')),
        findsOneWidget,
      );
      expect(find.byKey(const ValueKey('sync-catalog-progress')), findsNothing);
      h.sync.catalogProgress = (done: 50, total: 2322);
      // ignore: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member
      h.sync.notifyListeners();
      await tester.pump();
      expect(find.text('正在上传媒体目录：50 / 2322'), findsOneWidget);
      final bar = tester.widget<LinearProgressIndicator>(
        find.descendant(
          of: find.byKey(const ValueKey('sync-catalog-progress')),
          matching: find.byType(LinearProgressIndicator),
        ),
      );
      expect(bar.value, closeTo(50 / 2322, 1e-9));
      h.sync.catalogProgress = null;
      // ignore: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member
      h.sync.notifyListeners();
      await tester.pump();
      expect(find.byKey(const ValueKey('sync-catalog-progress')), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets(
    'source rules trim lines and media overrides save then discard cancellation',
    (tester) async {
      tester.view.physicalSize = const Size(1200, 3000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final patches = <Map<String, dynamic>>[];
      final h = setup((req) async {
        if (req.url.path.endsWith('/devices/register')) {
          return http.Response('{"device_id":"phone","role":"admin"}', 200);
        }
        if (req.url.path.contains('/configs/')) {
          final patch = req.method == 'PATCH'
              ? (jsonDecode(req.body) as Map<String, dynamic>)['patch']
                    as Map<String, dynamic>
              : <String, dynamic>{};
          if (req.method == 'PATCH') patches.add(patch);
          return http.Response(
            jsonEncode({'version': 1, 'values': patch}),
            200,
          );
        }
        if (req.url.path.endsWith('/history')) {
          return http.Response('{"items":[]}', 200);
        }
        return http.Response(jsonEncode(progress()), 200);
      });
      h.sync.store.put('a', 'meta', 'device', {
        'device_id': 'phone',
        'role': 'admin',
      });
      h.sync.store.put('a', 'source_binding', 'nas', {
        'local_id': 'nas',
        'source_uid': source,
      });
      h.sync.store.put('a', 'resource_binding', 'local', {
        'local_id': 'local',
        'resource_uid': resource,
        'media_uid': 'movie',
        'name': 'Movie',
      });
      final sources = _Sources();
      addTearDown(() async {
        await tester.pumpWidget(const SizedBox());
        await sources.dispose();
      });
      await tester.pumpWidget(
        TestApp(
          home: AccountSyncPage(
            library: _Library(h.sync),
            sources: sources,
            section: SpaceSettingsSection.media,
          ),
        ),
      );
      await _settle(tester);
      await tester.tap(find.text('My NAS'));
      await _settle(tester);
      await tester.enterText(
        find
            .descendant(
              of: find.byType(AlertDialog),
              matching: find.byType(TextField),
            )
            .at(0),
        '  Movies  ',
      );
      await tester.enterText(
        find
            .descendant(
              of: find.byType(AlertDialog),
              matching: find.byType(TextField),
            )
            .at(1),
        ' /Movies \n\n /TV ',
      );
      await tester.enterText(
        find
            .descendant(
              of: find.byType(AlertDialog),
              matching: find.byType(TextField),
            )
            .at(2),
        ' .cache \n @eaDir ',
      );
      await tester.tap(find.widgetWithText(FilledButton, '保存'));
      await _settle(tester);
      expect(patches.single, {
        'name': 'Movies',
        'scanRoots': ['/Movies', '/TV'],
        'scanExclusions': ['.cache', '@eaDir'],
        'scanEnabled': true,
      });
      await tester.tap(find.text('Movie'));
      await _settle(tester);
      await tester.tap(find.text('共享选图与人工元数据'));
      await _settle(tester);
      await tester.enterText(
        find
            .descendant(
              of: find.byType(AlertDialog),
              matching: find.byType(TextField),
            )
            .at(0),
        ' New title ',
      );
      await tester.enterText(
        find
            .descendant(
              of: find.byType(AlertDialog),
              matching: find.byType(TextField),
            )
            .at(1),
        ' Overview ',
      );
      await tester.enterText(
        find
            .descendant(
              of: find.byType(AlertDialog),
              matching: find.byType(TextField),
            )
            .at(2),
        ' /poster.jpg ',
      );
      await tester.tap(find.byType(CheckboxListTile));
      await tester.tap(find.widgetWithText(FilledButton, '保存'));
      await _settle(tester);
      expect(patches.last, {
        'title': 'New title',
        'overview': 'Overview',
        'hidden': true,
        'poster': {'provider': 'tmdb', 'key': '/poster.jpg'},
      });
      await tester.tap(find.text('共享选图与人工元数据'));
      await _settle(tester);
      await tester.tap(find.text('取消'));
      await _settle(tester);
      expect(patches, hasLength(2));
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('automatic sync errors appear on home without manual controls', (
    tester,
  ) async {
    var failSync = false;
    final vaultKey = spaceKeyFixture();
    final vault = await tester.runAsync(
      () => SpaceCrypto.passwordBackup(
        vaultKey,
        'test space password',
        'space_a',
      ),
    );
    final h = setup(
      (req) async => req.url.path.endsWith('/password')
          ? http.Response(
              jsonEncode({
                'revision': 1,
                'keyId': vaultKey.id,
                'backup': vault!.backup,
              }),
              200,
            )
          : failSync
          ? http.Response('{"error":{"code":"sync_device_revoked"}}', 403)
          : http.Response(
              jsonEncode(
                req.url.path.endsWith('/spaces/current')
                    ? {'spaceId': 'space_a', 'accountId': 'a'}
                    : {'items': <Object?>[]},
              ),
              200,
            ),
    );
    ConfigurationDatabase.writeSetting(
      h.configuration,
      'sync_space_keys',
      'space_a',
      vaultKey.toJson(),
    );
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
    await _settle(tester);
    failSync = true;
    await tester.runAsync(h.sync.synchronize);
    await _settle(tester);
    expect(h.sync.error, 'sync_device_revoked');
    expect(find.textContaining('同步登录状态已失效'), findsOneWidget);
    expect(find.text('立即同步'), findsNothing);
    expect(find.text('暂停同步'), findsNothing);
    expect(find.byKey(const ValueKey('space-sync-status')), findsOneWidget);
  });

  testWidgets('device list puts this device first and labels it', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1200, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final h = setup((req) async {
      if (req.url.path.endsWith('/devices/register')) {
        return http.Response('{"device_id":"phone","role":"admin"}', 200);
      }
      if (req.url.path.endsWith('/devices')) {
        return http.Response(
          jsonEncode({
            'items': [
              {
                'device_id': 'tv',
                'name': 'Living room',
                'sync_live_at': DateTime.now().toUtc().toIso8601String(),
                'last_sync_at': '2026-07-11T08:43:00Z',
                'platform': 'android',
              },
              {
                'device_id': 'phone',
                'name': 'My phone',
                'platform': 'ios',
                'model': 'iPhone 15 Pro',
                'os_version': '18.2',
                'app_version': '0.4.1',
              },
            ],
          }),
          200,
        );
      }
      if (req.url.path.endsWith('/changes')) {
        return http.Response('{"items":[],"cursor":0,"until":0}', 200);
      }
      return http.Response('{}', 200);
    });
    h.sync.store.put('a', 'meta', 'device', {
      'device_id': 'phone',
      'role': 'admin',
    });
    h.sync.store.put('a', 'meta', 'devices', {
      'items': [
        {'device_id': 'tv', 'name': 'Living room', 'platform': 'android'},
        {
          'device_id': 'phone',
          'name': 'My phone',
          'platform': 'ios',
          'model': 'iPhone 15 Pro',
          'os_version': '18.2',
          'app_version': '0.4.1',
        },
      ],
    });
    final sources = _Sources();
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox());
      await sources.dispose();
    });
    await tester.pumpWidget(
      TestApp(
        home: AccountSyncPage(
          library: _Library(h.sync),
          sources: sources,
          section: SpaceSettingsSection.devices,
        ),
      ),
    );
    await _settle(tester);
    expect(h.sync.localDeviceId, 'phone');
    expect(find.text('本机'), findsOneWidget);
    expect(find.text('默认观看组'), findsOneWidget);
    expect(
      tester.getTopLeft(find.text('My phone')).dy,
      lessThan(tester.getTopLeft(find.text('Living room')).dy),
    );
    final other = find.byKey(const ValueKey('sync-device-tv'));
    expect(
      find.descendant(of: other, matching: find.textContaining('当前可用')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: other, matching: find.textContaining('最近尝试同步')),
      findsOneWidget,
    );
    await tester.tap(find.text('My phone'));
    await _settle(tester);
    expect(
      find.text('本机 · 默认观看组 · iPhone 15 Pro · iOS 18.2 · v0.4.1'),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });
  testWidgets('a device without the space key is offered password unlock', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(828, 1792);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    final h = setup((req) async {
      if (req.url.path.endsWith('/devices/register')) {
        return http.Response('{"device_id":"phone"}', 200);
      }
      if (req.url.path.endsWith('/devices')) {
        return http.Response('{"items":[]}', 200);
      }
      if (req.url.path.endsWith('/changes')) {
        return http.Response('{"items":[],"cursor":0,"until":0}', 200);
      }
      return http.Response('{}', 200);
    });
    final sources = _Sources();
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox());
      await sources.dispose();
    });
    await tester.pumpWidget(
      TestApp(
        home: AccountSyncPage(
          library: _Library(h.sync),
          sources: sources,
          section: SpaceSettingsSection.overview,
        ),
      ),
    );
    await _settle(tester);
    expect(find.byKey(const ValueKey('sync-space-key-missing')), findsNothing);
    h.sync.spaceKeyMissing = true;
    h.sync.accountChanged();
    await _settle(tester);
    expect(find.text('本设备还未同步密码'), findsOneWidget);
    expect(find.text('解锁空间'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'space details list the linked email, roles, connectors and services',
    (tester) async {
      tester.view.physicalSize = const Size(1200, 3600);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final vaultKey = spaceKeyFixture();
      final vault = await tester.runAsync(
        () => SpaceCrypto.passwordBackup(
          vaultKey,
          'test space password',
          'space_1',
        ),
      );
      final h = setup((req) async {
        final path = req.url.path;
        if (path.endsWith('/password')) {
          return http.Response(
            jsonEncode({
              'revision': 1,
              'keyId': vaultKey.id,
              'backup': vault!.backup,
              'resetAllowed': true,
            }),
            200,
          );
        }
        if (path.endsWith('/spaces/current')) {
          return http.Response(
            jsonEncode({
              'spaceId': 'space_1',
              'accountLinked': true,
              'accountId': 'a',
              'accountEmail': 'owner@example.test',
              'recoveryVersion': 2,
              'keyId': vaultKey.id,
              'hasKeyBackup': true,
            }),
            200,
          );
        }
        if (path.endsWith('/devices/register')) {
          return http.Response('{"device_id":"phone","role":"admin"}', 200);
        }
        if (path.endsWith('/devices')) {
          return http.Response(
            jsonEncode({
              'items': [
                {
                  'device_id': 'phone',
                  'name': 'My phone',
                  'platform': 'ios',
                  'role': 'admin',
                },
                {
                  'device_id': 'tv',
                  'name': 'Living room',
                  'platform': 'android',
                  'role': 'member',
                },
              ],
              'device_id': 'phone',
            }),
            200,
          );
        }
        if (path.endsWith('/account/connectors')) {
          return http.Response(
            jsonEncode({
              'items': [
                {
                  'connectorId': 'connector_1',
                  'name': 'Home NAS',
                  'status': 'enabled',
                },
              ],
              'nextCursor': null,
            }),
            200,
          );
        }
        if (path.endsWith('/account/services')) {
          return http.Response(
            jsonEncode({
              'items': [
                {
                  'serviceId': 'service_1',
                  'connectorId': 'connector_1',
                  'name': 'Movies',
                  'type': 'smb',
                  'status': 'enabled',
                },
                {
                  'serviceId': 'service_2',
                  'connectorId': 'connector_1',
                  'name': 'Download tools',
                  'type': 'mcp',
                  'status': 'disabled',
                },
              ],
              'nextCursor': null,
            }),
            200,
          );
        }
        return http.Response('{}', 200);
      });
      ConfigurationDatabase.writeSetting(
        h.configuration,
        'sync_space_keys',
        'space_1',
        vaultKey.toJson(),
      );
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
      await _settle(tester);
      final homeAdvanced = find.byKey(const ValueKey('space-home-advanced'));
      final logout = find.byKey(const ValueKey('space-email-logout'));
      final deleteAccount = find.byKey(
        const ValueKey('space-email-delete-account'),
      );
      expect(logout, findsOneWidget);
      expect(find.text('owner@example.test'), findsOneWidget);
      expect(deleteAccount, findsNothing);
      expect(find.byKey(const ValueKey('sync-space-overview')), findsNothing);
      await tester.tap(homeAdvanced);
      await _settle(tester);
      expect(
        find.descendant(of: homeAdvanced, matching: deleteAccount),
        findsOneWidget,
      );
      await tester.tap(deleteAccount);
      await _settle(tester);
      expect(
        find.byKey(const ValueKey('space-email-delete-account-confirm')),
        findsOneWidget,
      );
      await tester.tap(find.text('取消'));
      await _settle(tester);
      expect(find.byKey(const ValueKey('sync-space-overview')), findsOneWidget);
      expect(find.text('owner@example.test'), findsWidgets);
      expect(find.text('space_1'), findsWidgets);
      expect(find.text('管理员 1 · 成员 1'), findsOneWidget);
      expect(h.sync.spaceAdmin, isTrue);
      expect(find.text('已建立 · 可用恢复密钥找回'), findsOneWidget);
      expect(find.text('Home NAS'), findsNothing);
      expect(find.byKey(const ValueKey('sync-progress-uploads')), findsNothing);
      await tester.tap(find.byKey(const ValueKey('space-nav-connections')));
      await _settle(tester);
      expect(find.text('Home NAS'), findsOneWidget);
      expect(find.text('2 个服务'), findsOneWidget);
      expect(find.text('家中服务已发布'), findsOneWidget);
      expect(find.text('Movies'), findsNothing);
      await tester.tap(
        find.byKey(const ValueKey('sync-connector-connector_1')),
      );
      await _settle(tester);
      expect(find.text('Movies'), findsOneWidget);
      expect(find.text('媒体访问'), findsOneWidget);
      expect(find.text('API / MCP 服务'), findsOneWidget);
      expect(find.text('Download tools'), findsOneWidget);
      expect(find.text('已停用'), findsOneWidget);
      expect(find.text('smb'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}
