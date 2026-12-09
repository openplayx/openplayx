import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/app/app.dart';
import 'package:openplayx/presentation/settings/app_theme_controller.dart';
import 'package:openplayx/presentation/settings/settings_page.dart';
import 'package:package_info_plus/package_info_plus.dart';

void main() {
  testWidgets('About version taps unlock the hidden developer entry', (
    tester,
  ) async {
    PackageInfo.setMockInitialValues(
      appName: 'OpenPlayX',
      packageName: 'com.openplayx.client',
      version: '0.0.5',
      buildNumber: '5',
      buildSignature: '',
    );
    tester.view.physicalSize = const Size(420, 3000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final appearance = AppThemeController(
      initialLanguage: 'zh-Hans',
      appVersion: () async => '0.0.5',
    );
    await tester.pumpWidget(
      OpenPlayXApp(appearance: appearance, home: const SettingsPage()),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('settings-developer')), findsNothing);

    await tester.tap(find.text('关于 OpenPlayX'));
    await tester.pumpAndSettle();
    final version = find.byKey(const ValueKey('about-version'));
    expect(find.text('0.0.5'), findsOneWidget);
    for (var i = 0; i < AppThemeController.developerUnlockTaps - 1; i++) {
      await tester.tap(version);
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(appearance.developerEntryUnlocked, isFalse);
    await tester.tap(version);
    await tester.pump();
    expect(appearance.developerEntryUnlocked, isTrue);

    Navigator.of(tester.element(version)).pop();
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('settings-developer')), findsOneWidget);
  });
}
