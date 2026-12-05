import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/data/configuration/server_environment.dart';
import 'package:openplayx/presentation/settings/server_environment_settings.dart';
import 'package:openplayx/presentation/shared/components/settings/settings_section.dart';

import '../../app_test_host.dart';

void main() {
  setUp(ServerEnvironment.resetForTesting);
  tearDown(ServerEnvironment.resetForTesting);

  testWidgets(
    'server selection requires confirmation and cancellation preserves state',
    (tester) async {
      await tester.pumpWidget(
        TestApp(home: const Scaffold(body: ServerEnvironmentSettings())),
      );
      await tester.pumpAndSettle();
      final row = tester.widget<SettingsChoiceRow<ServerTarget>>(
        find.byKey(const ValueKey('server-environment')),
      );
      expect(row.options.keys, [ServerTarget.production, ServerTarget.test]);
      row.onChanged(ServerTarget.test);
      await tester.pumpAndSettle();
      expect(find.text('下次启动时切换服务器？'), findsOneWidget);
      expect(find.textContaining('不会删除视频文件'), findsOneWidget);
      await tester.tap(find.text('取消'));
      await tester.pumpAndSettle();
      expect(ServerEnvironment.selected, ServerTarget.production);
      expect(ServerEnvironment.restartRequired, false);
    },
  );

  testWidgets(
    'pending selection shows restart guidance and keeps the active origin',
    (tester) async {
      await tester.runAsync(() async {
        final directory = await Directory.systemTemp.createTemp(
          'opx-server-ui-',
        );
        try {
          await ServerEnvironment.select(ServerTarget.test, directory);
        } finally {
          await directory.delete(recursive: true);
        }
      });
      await tester.pumpWidget(
        TestApp(home: const Scaffold(body: ServerEnvironmentSettings())),
      );
      await tester.pumpAndSettle();
      expect(find.text('需要重启 App'), findsOneWidget);
      expect(find.textContaining('https://api.openplayx.com'), findsOneWidget);
      final row = tester.widget<SettingsChoiceRow<ServerTarget>>(
        find.byKey(const ValueKey('server-environment')),
      );
      expect(row.value, ServerTarget.test);
      expect(ServerEnvironment.active, ServerTarget.production);
    },
  );
}
