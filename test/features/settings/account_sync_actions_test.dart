import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/data/sync/sync_service.dart';
import 'package:openplayx/features/settings/account_sync_page.dart';

import '../../app_test_host.dart';
import '../../data/sync/account_sync_test.dart'
    show setup, source, resource, progress;

class _Library implements LibraryService {
  _Library(this.sync);
  @override
  final AccountSyncService sync;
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
    'binding requires verification and saves an explicit root mapping',
    (tester) async {
      tester.view.physicalSize = const Size(1200, 2400);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      Map<String, dynamic>? registration;
      final h = setup((req) async {
        if (req.url.path.endsWith('/sources')) {
          return http.Response(
            jsonEncode({
              'items': [
                {
                  'source_uid': source,
                  'name': 'Shared NAS',
                  'protocol': 'smb',
                  'namespace': 'movies',
                },
                {
                  'source_uid': 'deleted',
                  'name': 'Deleted',
                  'protocol': 'smb',
                  'deleted': true,
                },
              ],
            }),
            200,
          );
        }
        if (req.url.path.endsWith('/sources/register')) {
          registration = jsonDecode(req.body) as Map<String, dynamic>;
          return http.Response(
            jsonEncode({...registration!, 'source_uid': source}),
            200,
          );
        }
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
      await tester.tap(find.text('关联来源'));
      await _settle(tester);
      expect(
        tester
            .widget<FilledButton>(find.widgetWithText(FilledButton, '保存'))
            .onPressed,
        isNull,
      );
      await tester.enterText(find.byType(TextField).at(0), 'movies');
      await tester.enterText(find.byType(TextField).at(1), '/Media');
      await tester.tap(find.byType(CheckboxListTile));
      await tester.pump();
      await tester.tap(find.widgetWithText(FilledButton, '保存'));
      await _settle(tester);
      expect(registration?['namespace'], 'movies');
      expect(registration?['protocol'], 'smb');
      expect(h.sync.sourceBindings().single['root'], '/Media');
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
        if (req.url.path.contains('/settings/')) {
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
          home: AccountSyncPage(library: _Library(h.sync), sources: sources),
        ),
      );
      await _settle(tester);
      await tester.tap(find.text('My NAS'));
      await _settle(tester);
      await tester.enterText(find.byType(TextField).at(0), '  Movies  ');
      await tester.enterText(
        find.byType(TextField).at(1),
        ' /Movies \n\n /TV ',
      );
      await tester.enterText(
        find.byType(TextField).at(2),
        ' .cache \n @eaDir ',
      );
      await tester.tap(find.widgetWithText(FilledButton, '保存'));
      await _settle(tester);
      expect(patches.single, {
        'name': 'Movies',
        'scan_roots': ['/Movies', '/TV'],
        'scan_exclusions': ['.cache', '@eaDir'],
        'scan_enabled': true,
      });
      await tester.tap(find.text('Movie'));
      await _settle(tester);
      await tester.tap(find.text('共享选图与人工元数据'));
      await _settle(tester);
      await tester.enterText(find.byType(TextField).at(0), ' New title ');
      await tester.enterText(find.byType(TextField).at(1), ' Overview ');
      await tester.enterText(find.byType(TextField).at(2), ' /poster.jpg ');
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

  testWidgets('sync errors are visible and pausing preserves local bindings', (
    tester,
  ) async {
    final h = setup(
      (req) async =>
          http.Response('{"error":{"code":"sync_device_revoked"}}', 403),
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
    await tester.tap(find.text('立即同步'));
    await _settle(tester);
    expect(h.sync.error, 'sync_device_revoked');
    expect(find.textContaining('sync_device_revoked'), findsOneWidget);
    await tester.tap(find.text('暂停同步'));
    await _settle(tester);
    expect(h.sync.enabled, isFalse);
    expect(find.text('启用空间同步'), findsOneWidget);
    await tester.tap(find.text('启用空间同步'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('取消'));
    await tester.pumpAndSettle();
    expect(h.sync.enabled, isFalse);
  });
}
