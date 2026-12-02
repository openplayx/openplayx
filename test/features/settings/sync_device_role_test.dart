import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:openplayx/capabilities/space/space_model.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/data/sync/sync_service.dart';
import 'package:openplayx/features/settings/account_sync_page.dart';

import '../../space_test_model.dart';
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
            find.byKey(const ValueKey('space-nav-groups')),
            findsOneWidget,
          );
          expect(tester.takeException(), isNull);
        },
      );
    }
  }
}
