import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/presentation/settings/settings_page.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';

import '../../app_test_host.dart';

void main() {
  for (final television in [false, true]) {
    testWidgets(
      'wide settings switch editors without losing categories (TV=$television)',
      (tester) async {
        debugDefaultTargetPlatformOverride = television
            ? TargetPlatform.iOS
            : TargetPlatform.macOS;
        addTearDown(() => debugDefaultTargetPlatformOverride = null);
        tester.view.physicalSize = const Size(1440, 900);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(
          AppExperience(
            television: television,
            child: TestApp(home: const SettingsPage()),
          ),
        );
        await tester.pumpAndSettle();
        expect(
          find.byKey(const ValueKey('settings-split-view')),
          findsOneWidget,
        );
        final player = find.byKey(const ValueKey('settings-player'));
        if (television) {
          await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
          await tester.pumpAndSettle();
          await tester.sendKeyEvent(LogicalKeyboardKey.select);
        } else {
          await tester.tap(player);
        }
        await tester.pumpAndSettle();
        expect(
          find.byKey(const ValueKey('follow-system-orientation')),
          findsOneWidget,
        );
        expect(player, findsOneWidget);
        expect(Navigator.of(tester.element(player)).canPop(), isFalse);
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(const SizedBox());
      },
    );
  }
}
