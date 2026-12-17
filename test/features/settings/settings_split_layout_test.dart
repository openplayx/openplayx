import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/presentation/settings/settings_page.dart';
import 'package:openplayx/presentation/shell/adaptations/desktop/app_sidebar.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';

import '../../app_test_host.dart';

void main() {
  testWidgets(
    'settings and account remain reachable with many sidebar sources',
    (tester) async {
      tester.view.physicalSize = const Size(1200, 500);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      var selected = -1;
      await tester.pumpWidget(
        TestApp(
          home: Scaffold(
            body: AppSidebar(
              selected: 0,
              compact: false,
              onSelected: (index) => selected = index,
              onAccount: () {},
              sourceLinks: List.generate(
                40,
                (i) => SidebarLink(
                  id: 'source-$i',
                  label: 'Source $i',
                  icon: Icons.folder,
                  onPressed: () {},
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final settings = find.byKey(const ValueKey('nav-settings'));
      expect(settings.hitTestable(), findsOneWidget);
      expect(
        find.byKey(const ValueKey('nav-account')).hitTestable(),
        findsOneWidget,
      );
      await tester.tap(settings);
      expect(selected, 3);
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets('desktop categories stay visible inside nested settings routes', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      TestApp(
        home: SettingsPage(
          aiGroupBuilder: (_) => Builder(
            builder: (context) => Scaffold(
              body: TextButton(
                key: const ValueKey('open-plugin-editor'),
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const Scaffold(body: Text('Nested editor')),
                  ),
                ),
                child: const Text('Plugin settings'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final player = find.byKey(const ValueKey('settings-player'));
    final plugins = find.byKey(const ValueKey('settings-plugins'));
    final mcp = find.byKey(const ValueKey('plugin-group-mcp'));
    await tester.tap(plugins);
    await tester.pumpAndSettle();
    await tester.tap(mcp);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('open-plugin-editor')));
    await tester.pumpAndSettle();
    expect(find.text('Nested editor'), findsOneWidget);
    expect(player.hitTestable(), findsOneWidget);
    expect(plugins.hitTestable(), findsOneWidget);
    await tester.tap(player);
    await tester.pumpAndSettle();
    expect(find.text('Nested editor'), findsNothing);
    expect(
      find.byKey(const ValueKey('follow-system-orientation')),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });
  for (final television in [false]) {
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
