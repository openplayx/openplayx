import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/presentation/settings/account_sync_page.dart';
import 'package:openplayx/presentation/shared/foundations/icons/app_icons.dart';
import 'package:openplayx/presentation/settings/settings_page.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx/presentation/shared/adaptations/tv/tv_action.dart';
import 'package:openplayx/presentation/shared/components/settings/settings_section.dart';
import 'package:sqlite3/sqlite3.dart' show sqlite3;

import '../../app_test_host.dart';
import '../../support/fake_sources.dart';

void main() {
  Future<void> television(WidgetTester tester, Widget page) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    tester.view.physicalSize = const Size(1920, 1080);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      AppExperience(television: true, child: TestApp(home: page)),
    );
    await tester.pumpAndSettle();
  }

  Future<void> key(WidgetTester tester, LogicalKeyboardKey value) async {
    await tester.sendKeyEvent(value);
    await tester.pumpAndSettle();
  }

  Key? focusedAction() => FocusManager.instance.primaryFocus?.context
      ?.findAncestorWidgetOfExactType<TvAction>()
      ?.key;

  testWidgets(
    'TV overview opens editors on separate routes and restores remote focus',
    (tester) async {
      await television(tester, const SettingsPage());
      final player = find.byKey(const ValueKey('settings-player'));
      expect(find.byKey(const ValueKey('settings-split-view')), findsNothing);
      expect(
        find.byKey(const ValueKey('follow-system-orientation')),
        findsNothing,
      );
      expect(
        tester.getRect(find.byKey(const ValueKey('tv-settings-symbol'))).right,
        lessThan(tester.getRect(player).left),
      );
      await key(tester, LogicalKeyboardKey.arrowDown);
      await key(tester, LogicalKeyboardKey.select);
      final control = find.byKey(const ValueKey('player-pref-tv-direct'));
      expect(control, findsOneWidget);
      expect(
        find.byKey(const ValueKey('follow-system-orientation')),
        findsNothing,
      );
      expect(player, findsNothing);
      final navigator = Navigator.of(tester.element(control));
      expect(navigator.canPop(), isTrue);
      navigator.pop();
      await tester.pumpAndSettle();
      expect(control, findsNothing);
      expect(focusedAction(), const ValueKey('settings-player'));
      await key(tester, LogicalKeyboardKey.arrowDown);
      await key(tester, LogicalKeyboardKey.select);
      expect(
        find.byKey(const ValueKey('settings-user-feedback')),
        findsOneWidget,
      );
      expect(
        find.byKey(const ValueKey('settings-group-application')),
        findsNothing,
      );
      expect(focusedAction(), const ValueKey('settings-diagnostics'));
      await key(tester, LogicalKeyboardKey.arrowDown);
      expect(focusedAction(), const ValueKey('settings-user-feedback'));
      await key(tester, LogicalKeyboardKey.arrowDown);
      await key(tester, LogicalKeyboardKey.select);
      expect(find.byKey(const ValueKey('about-version')), findsOneWidget);
      expect(find.text('你的片库，\n多屏接着看。'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
    },
  );

  testWidgets(
    'TV overview defers account loading and retains library settings in the next level',
    (tester) async {
      final library = LibraryService(sqlite3.openInMemory(), startSync: false);
      final sources = Sources();
      addTearDown(library.close);
      addTearDown(sources.dispose);
      await television(
        tester,
        SettingsPage(library: library, sources: sources),
      );
      final arrows = find.byIcon(AppIcons.next);
      for (var i = 0; i < arrows.evaluate().length; i++) {
        final arrow = arrows.at(i);
        final icon = tester.renderObject<RenderBox>(arrow);
        final row = tester.renderObject<RenderBox>(
          find.ancestor(of: arrow, matching: find.byType(Row)).first,
        );
        // Compare within the row so the selected row's focus scale is
        // included without mistaking it for a different trailing inset.
        final right = icon
            .localToGlobal(Offset(icon.size.width, 0), ancestor: row)
            .dx;
        expect(
          right,
          closeTo(row.size.width, .01),
          reason:
              'Every arrow reaches the row edge, including rows with summaries',
        );
      }
      expect(find.byType(AccountSyncPage), findsNothing);
      expect(find.byType(SettingsRow), findsNothing);
      await tester.tap(find.byKey(const ValueKey('settings-group-library')));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('settings-scrape')), findsOneWidget);
      expect(find.byKey(const ValueKey('settings-tmdb')), findsNothing);
      Navigator.of(
        tester.element(find.byKey(const ValueKey('settings-scrape'))),
      ).pop();
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('settings-plugins')));
      await tester.pumpAndSettle();
      await tester.tap(
        find.byKey(const ValueKey('plugin-group-subtitleRecognition')),
      );
      await tester.pumpAndSettle();
      for (final id in ['platform', 'http', 'embedded']) {
        expect(find.byKey(ValueKey('asr-mode-$id')), findsOneWidget);
      }
      expect(find.byKey(const ValueKey('tv-settings-symbol')), findsNothing);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
    },
  );
}
