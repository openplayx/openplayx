import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/app/app.dart';
import 'package:openplayx/presentation/settings/app_theme_controller.dart';
import 'package:openplayx/presentation/settings/settings_page.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx/presentation/shared/components/settings/settings_section.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:qr_flutter/qr_flutter.dart';

enum _Device { phone, desktop, tv }

void main() {
  const launcher = MethodChannel('plugins.flutter.io/url_launcher');
  final version = find.byKey(const ValueKey('about-version'));
  final code = find.byKey(const ValueKey('about-website-code'));

  Future<AppThemeController> open(
    WidgetTester tester,
    _Device device,
    String category,
  ) async {
    PackageInfo.setMockInitialValues(
      appName: 'OpenPlayX',
      packageName: 'com.openplayx.client',
      version: '0.0.5',
      buildNumber: '5',
      buildSignature: '',
    );
    debugDefaultTargetPlatformOverride = device == _Device.desktop
        ? TargetPlatform.macOS
        : TargetPlatform.android;
    tester.view.physicalSize = switch (device) {
      _Device.phone => const Size(800, 2000),
      _Device.desktop => const Size(1440, 1200),
      _Device.tv => const Size(1920, 1080),
    };
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final appearance = AppThemeController(
      initialLanguage: 'en',
      appVersion: () async => '0.0.5',
    );
    await tester.pumpWidget(
      AppExperience(
        television: device == _Device.tv,
        child: OpenPlayXApp(appearance: appearance, home: const SettingsPage()),
      ),
    );
    await tester.pumpAndSettle();
    if (device == _Device.tv && category == 'About OpenPlayX') {
      await tester.tap(
        find.byKey(const ValueKey('settings-group-application')),
      );
      await tester.pumpAndSettle();
    }
    await tester.tap(find.text(category).first);
    await tester.pumpAndSettle();
    return appearance;
  }

  Future<void> close(WidgetTester tester) async {
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
    debugDefaultTargetPlatformOverride = null;
  }

  Future<void> press(WidgetTester tester, LogicalKeyboardKey key) async {
    await tester.sendKeyEvent(key);
    await tester.pump(const Duration(milliseconds: 100));
  }

  bool versionFocused() {
    final context = FocusManager.instance.primaryFocus?.context;
    var found = false;
    context?.visitAncestorElements((element) {
      found = element.widget.key == const ValueKey('about-version');
      return !found;
    });
    return found;
  }

  for (final device in _Device.values) {
    testWidgets('only phones offer to follow the system orientation: $device', (
      tester,
    ) async {
      await open(tester, device, 'Player');
      expect(
        find.byKey(const ValueKey('follow-system-orientation')),
        device == _Device.phone ? findsOneWidget : findsNothing,
      );
      // No empty group is left behind.
      expect(
        find.byType(SettingsSection),
        findsNWidgets(device == _Device.phone ? 2 : 1),
      );
      await close(tester);
    });

    testWidgets('the website opens where there is a browser: $device', (
      tester,
    ) async {
      final launched = <String>[];
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(launcher, (
        call,
      ) async {
        launched.add(call.method);
        return true;
      });
      addTearDown(
        () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          launcher,
          null,
        ),
      );
      await open(tester, device, 'About OpenPlayX');
      await tester.tap(find.text('Official website'));
      await tester.pumpAndSettle();
      if (device == _Device.tv) {
        expect(launched, isEmpty);
        expect(
          find.descendant(of: code, matching: find.byType(QrImageView)),
          findsOneWidget,
        );
        expect(
          find.descendant(
            of: code,
            matching: find.text('https://openplayx.com'),
          ),
          findsOneWidget,
        );
        await tester.binding.handlePopRoute();
        await tester.pumpAndSettle();
        expect(code, findsNothing);
        expect(version, findsOneWidget);
        await tester.tap(find.text('Official website'));
        await tester.pumpAndSettle();
        await press(tester, LogicalKeyboardKey.select);
        await tester.pumpAndSettle();
        expect(code, findsNothing);
      } else {
        expect(launched, isNotEmpty);
        expect(code, findsNothing);
      }
      await close(tester);
    });
  }

  testWidgets('the remote unlocks the developer entry', (tester) async {
    final appearance = await open(tester, _Device.tv, 'About OpenPlayX');
    for (var i = 0; i < 6 && !versionFocused(); i++) {
      await press(tester, LogicalKeyboardKey.arrowDown);
    }
    expect(versionFocused(), isTrue, reason: 'the remote reaches the version');

    // Holding OK counts once.
    await tester.sendKeyDownEvent(LogicalKeyboardKey.select);
    for (var i = 0; i < 20; i++) {
      await tester.sendKeyRepeatEvent(LogicalKeyboardKey.select);
    }
    await tester.sendKeyUpEvent(LogicalKeyboardKey.select);
    await tester.pump();
    expect(appearance.developerEntryUnlocked, isFalse);
    for (var i = 0; i < AppThemeController.developerUnlockTaps - 2; i++) {
      await press(tester, LogicalKeyboardKey.select);
    }
    expect(appearance.developerEntryUnlocked, isFalse);
    await press(tester, LogicalKeyboardKey.select);
    expect(appearance.developerEntryUnlocked, isTrue);
    await tester.pumpAndSettle(const Duration(seconds: 1));
    await close(tester);
  });

  for (final device in [_Device.phone, _Device.desktop]) {
    testWidgets('elsewhere the version is no button: $device', (tester) async {
      await open(tester, device, 'About OpenPlayX');
      expect(tester.widget(version), isA<GestureDetector>());
      await close(tester);
    });
  }
}
