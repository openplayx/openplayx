import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:openplayx/presentation/settings/watch_group_dialog.dart';

import '../../app_test_host.dart';
import '../../space_test_model.dart';
import '../../data/sync/sync_space_identity_test.dart' show spaceSession;
import 'sync_space_page_test.dart' show fixture, settle;

void main() {
  for (final width in [360.0, 1100.0]) {
    testWidgets('approval defaults to a named independent group at $width', (
      tester,
    ) async {
      tester.view.physicalSize = Size(width, 1000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final sync = fixture(
        tester,
        (_) async => http.Response(
          '{"items": [{"watchGroupId":"mom","name":"Mom"}]}',
          200,
        ),
      );
      sync.spaces.transport.adoptSpaceSession(spaceSession());
      ({String id, String? name})? result;
      await tester.pumpWidget(
        TestApp(
          home: Builder(
            builder: (context) => Scaffold(
              body: TextButton(
                onPressed: () async {
                  result = await showWatchGroupDialog(
                    context,
                    space: spaceTestModel(sync),
                    deviceName: '新手机',
                    title: '批准加入',
                    confirmLabel: '批准',
                  );
                },
                child: const Text('打开'),
              ),
            ),
          ),
        ),
      );
      await settle(tester);
      await tester.tap(find.text('打开'));
      await settle(tester);
      expect(find.byKey(const ValueKey('watch-group-name')), findsOneWidget);
      await tester.enterText(
        find.byKey(const ValueKey('watch-group-name')),
        '',
      );
      await tester.pump();
      expect(
        tester
            .widget<FilledButton>(
              find.byKey(const ValueKey('watch-group-confirm')),
            )
            .onPressed,
        isNull,
      );
      await tester.enterText(
        find.byKey(const ValueKey('watch-group-name')),
        '我的',
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('watch-group-confirm')));
      await settle(tester);
      expect(result?.name, '我的');
      expect(result?.id, matches(RegExp(r'^[a-f0-9-]{36}$')));
      expect(tester.takeException(), isNull);
    });
  }
}
