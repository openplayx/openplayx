import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/presentation/shell/app_shell.dart';
import 'package:openplayx/presentation/shell/navigation/app_navigation.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx/presentation/shared/adaptations/tv/tv_action.dart';
import 'package:openplayx/presentation/sources/source_instance_form.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/presentation/shared/components/settings/settings_section.dart';

import '../app_test_host.dart';
import '../features/player/player_page_test.dart' show FakeBackend;
import '../features/sources/source_flow_test.dart' show MemorySources;

void main() {
  for (final platform in [TargetPlatform.iOS, TargetPlatform.android]) {
    testWidgets(
      'TV SMB fields navigate and Select reopens the keyboard ($platform)',
      (tester) async {
        debugDefaultTargetPlatformOverride = platform;
        addTearDown(() => debugDefaultTargetPlatformOverride = null);
        tester.view.physicalSize = const Size(1280, 720);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        addTearDown(() => tester.pumpWidget(const SizedBox()));
        await tester.pumpWidget(
          AppExperience(
            television: true,
            child: TestApp(
              home: SourceInstanceForm(
                manager: MemorySources(),
                initialKind: SourceKind.local,
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.byType(SettingsChoiceRow<SourceKind>));
        await tester.pumpAndSettle();
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await tester.pumpAndSettle();
        await tester.sendKeyEvent(LogicalKeyboardKey.select);
        await tester.pumpAndSettle();
        final fields = tester
            .widgetList<EditableText>(find.byType(EditableText))
            .toList();
        final name = fields[0].focusNode;
        final address = fields[1].focusNode;
        name.requestFocus();
        await tester.pumpAndSettle();
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await tester.pumpAndSettle();
        expect(
          address.hasFocus,
          isTrue,
          reason: 'Down leaves the name field instead of moving its caret',
        );
        tester.testTextInput.hide();
        await tester.sendKeyEvent(LogicalKeyboardKey.select);
        await tester.pumpAndSettle();
        expect(tester.testTextInput.isVisible, isTrue);
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await tester.pumpAndSettle();
        expect(fields[2].focusNode.hasFocus, isTrue);
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await tester.pumpAndSettle();
        expect(fields[3].focusNode.hasFocus, isTrue);
        tester.testTextInput.hide();
        await tester.sendKeyEvent(LogicalKeyboardKey.enter);
        await tester.pumpAndSettle();
        expect(
          tester.testTextInput.isVisible,
          isTrue,
          reason: 'Enter edits the password instead of submitting it',
        );
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
        await tester.pumpAndSettle();
        expect(fields[2].focusNode.hasFocus, isTrue);
      },
    );

    testWidgets('TV content can return to the navigation tabs ($platform)', (
      tester,
    ) async {
      final semantics = tester.ensureSemantics();
      debugDefaultTargetPlatformOverride = platform;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      tester.view.physicalSize = const Size(1280, 720);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final library = LibraryService(sqlite3.openInMemory(), startSync: false);
      addTearDown(library.close);
      addTearDown(() => tester.pumpWidget(const SizedBox()));
      await tester.pumpWidget(
        AppExperience(
          television: true,
          child: TestApp(
            home: AppShell(
              library: library,
              sources: MemorySources(),
              backend: FakeBackend(),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.bySemanticsLabel('首页'), findsOneWidget);
      final homeSemantics = tester.getSemantics(find.bySemanticsLabel('首页'));
      expect(
        homeSemantics.getSemanticsData().hasFlag(SemanticsFlag.isButton),
        isTrue,
      );
      expect(
        homeSemantics.getSemanticsData().hasFlag(SemanticsFlag.isFocusable),
        isTrue,
      );
      // The sidebar sits at the leading edge: ← from the page reaches it.
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
      await tester.pumpAndSettle();
      final action = FocusManager.instance.primaryFocus?.context
          ?.findAncestorWidgetOfExactType<TvAction>();
      expect(action?.key, isA<ValueKey<String>>());
      expect((action!.key! as ValueKey<String>).value, startsWith('tv-nav-'));
      for (var index = 1; index < 4; index++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await tester.pumpAndSettle();
        await tester.sendKeyEvent(LogicalKeyboardKey.select);
        await tester.pumpAndSettle();
        expect(
          tester.widget<TvNavigation>(find.byType(TvNavigation)).selected,
          index,
        );
      }
      for (var index = 2; index >= 0; index--) {
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
        await tester.pumpAndSettle();
        await tester.sendKeyEvent(LogicalKeyboardKey.enter);
        await tester.pumpAndSettle();
        expect(
          tester.widget<TvNavigation>(find.byType(TvNavigation)).selected,
          index,
        );
      }
      semantics.dispose();
      await tester.pumpWidget(const SizedBox());
    });
  }
}
