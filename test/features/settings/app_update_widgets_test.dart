import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:openplayx/data/updates/app_update_service.dart';
import 'package:openplayx/presentation/settings/app_update_widgets.dart';

import '../../app_test_host.dart';

void main() {
  late Directory directory;
  late AppUpdateService service;
  late int status;
  late String tag;
  late int requests;
  late DateTime now;

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('openplayx-update-ui-');
    status = 200;
    tag = 'v0.0.9';
    requests = 0;
    now = DateTime.utc(2026, 11, 30);
    service = AppUpdateService(
      platform: 'macos',
      now: () => now,
      currentVersion: () async => '0.0.8',
      stateFile: () async => File('${directory.path}/state.json'),
      fetch: (_) async {
        requests++;
        return http.Response(
          jsonEncode({
            'tag': tag,
            'url': 'https://github.com/openplayx/openplayx/releases/tag/$tag',
            'assets': [
              {'platform': 'macos'},
            ],
          }),
          status,
        );
      },
    );
  });
  tearDown(() async {
    service.dispose();
    await directory.delete(recursive: true);
  });

  Future<void> check(WidgetTester tester) async {
    await tester.pumpAndSettle();
    await tester.runAsync(() async {
      await tester.tap(find.byKey(const ValueKey('check-app-update')));
      for (var attempt = 0; service.checking && attempt < 500; attempt++) {
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }
      expect(service.checking, isFalse);
    });
    await tester.pumpAndSettle();
  }

  testWidgets('manual checks show newer, current and failed results', (
    tester,
  ) async {
    await tester.pumpWidget(
      TestApp(
        home: Scaffold(body: AppUpdateSettings(service: service)),
      ),
    );
    await check(tester);
    expect(find.text('查看更新'), findsOneWidget);
    expect(find.text('发现新版本 v0.0.9'), findsWidgets);
    tag = 'v0.0.8';
    await check(tester);
    expect(find.text('当前已是最新可用版本。'), findsOneWidget);
    expect(find.text('查看更新'), findsNothing);
    status = 503;
    await check(tester);
    expect(find.text('检查更新失败，请重试。'), findsOneWidget);
    expect(requests, 3);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'ignored reminders disappear while manual update remains available',
    (tester) async {
      await tester.runAsync(() => service.check());
      now = now.add(const Duration(days: 3));
      await tester.pumpWidget(
        TestApp(
          home: Scaffold(
            body: Column(
              children: [
                AppUpdateReminder(service: service),
                AppUpdateSettings(service: service),
              ],
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('忽略此版本'), findsOneWidget);
      await tester.runAsync(() async {
        await tester.tap(find.text('忽略此版本'));
        await Future<void>.delayed(const Duration(milliseconds: 30));
      });
      await tester.pumpAndSettle();
      expect(find.text('忽略此版本'), findsNothing);
      await check(tester);
      expect(find.text('查看更新'), findsOneWidget);
      expect(service.reminder, isNull);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('later hides the homepage reminder', (tester) async {
    await tester.runAsync(() => service.check());
    now = now.add(const Duration(days: 3));
    await tester.pumpWidget(
      TestApp(
        home: Scaffold(body: AppUpdateReminder(service: service)),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('稍后'));
    await tester.pumpAndSettle();
    expect(find.text('查看更新'), findsNothing);
  });
}
