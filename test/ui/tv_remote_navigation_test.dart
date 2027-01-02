import 'dart:io';
import 'dart:ui' show PlatformDispatcher, SemanticsActionEventCallback;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/app/bootstrap/app_experience_bootstrap.dart';
import 'package:openplayx/capabilities/speech/asr_backend_config.dart';
import 'package:openplayx/capabilities/speech/asr_model_store.dart';
import 'package:openplayx/presentation/settings/asr_http_service_settings_page.dart';
import 'package:openplayx/presentation/shell/app_shell.dart';
import 'package:openplayx/presentation/shell/navigation/app_navigation.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx/presentation/shared/adaptations/tv/tv_action.dart';
import 'package:openplayx/presentation/shared/adaptations/tv/tv_focus_guard.dart';
import 'package:openplayx/presentation/sources/source_instance_form.dart';
import 'package:openplayx/presentation/sources/widgets/source_list_widgets.dart';
import 'package:openplayx/data/sources/lan_service_discovery.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/presentation/shared/components/settings/settings_section.dart';

import '../app_test_host.dart';
import '../features/player/player_page_test.dart' show FakeBackend;
import '../features/sources/source_flow_test.dart' show MemorySources;
import '../support/preview_library.dart';
import '../support/tv_remote_audit.dart';

class _Dispatcher extends Fake implements PlatformDispatcher {
  @override
  SemanticsActionEventCallback? onSemanticsActionEvent;
}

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
        final step1Fields = tester
            .widgetList<EditableText>(find.byType(EditableText))
            .toList();
        final address = step1Fields[0].focusNode;
        address.requestFocus();
        await tester.pumpAndSettle();
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await tester.pumpAndSettle();
        expect(
          address.hasFocus,
          isFalse,
          reason: 'Down leaves the address field instead of moving its caret',
        );
        await tester.enterText(find.byType(EditableText).first, '192.168.1.10');
        await tester.pumpAndSettle();
        final next = find.byKey(const ValueKey('source-continue'));
        await tester.ensureVisible(next);
        await tester.tap(next);
        await tester.pumpAndSettle();
        final step2Fields = tester
            .widgetList<EditableText>(find.byType(EditableText))
            .toList();
        final username = step2Fields[0].focusNode;
        final password = step2Fields[1].focusNode;
        username.requestFocus();
        await tester.pumpAndSettle();
        tester.testTextInput.hide();
        await tester.sendKeyEvent(LogicalKeyboardKey.select);
        await tester.pumpAndSettle();
        expect(tester.testTextInput.isVisible, isTrue);
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await tester.pumpAndSettle();
        expect(password.hasFocus, isTrue);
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
        expect(username.hasFocus, isTrue);
      },
    );

    testWidgets('the remote gets past a filled address to Next ($platform)', (
      tester,
    ) async {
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
            home: TvFocusGuard(
              child: SourceInstanceForm(
                manager: MemorySources(),
                initialKind: SourceKind.smb,
                discoverLan: (_) async => const [
                  DiscoveredLanService(
                    kind: SourceKind.smb,
                    name: 'Living room NAS',
                    address: 'smb://192.168.1.20',
                    host: '192.168.1.20',
                  ),
                ],
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final remote = TvRemoteAudit(tester);
      bool on(Finder finder) {
        final context = FocusManager.instance.primaryFocus?.context;
        final element = finder.evaluate().firstOrNull;
        if (context == null || element == null) return false;
        var found = identical(context, element);
        context.visitAncestorElements((at) {
          found = found || identical(at, element);
          return !found;
        });
        return found;
      }

      Future<void> moveTo(Finder finder) async {
        for (var i = 0; i < 10 && !on(finder); i++) {
          await remote.press(LogicalKeyboardKey.arrowDown);
          expect(
            tester.testTextInput.isVisible,
            isFalse,
            reason: 'passing a field does not open the keyboard over the page',
          );
        }
        expect(on(finder), isTrue);
      }

      // The server the scan found fills in the address.
      await tester.tap(find.text('Living room NAS'));
      await tester.pumpAndSettle();
      final address = find.byType(EditableText).first;
      expect(
        tester.widget<EditableText>(address).controller.text,
        contains('192.168.1.20'),
      );
      await moveTo(address);

      // Select edits it, and Done on the keyboard is the end of that.
      await remote.press(LogicalKeyboardKey.select);
      expect(tester.testTextInput.isVisible, isTrue);
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();
      expect(
        tester.testTextInput.isVisible,
        isFalse,
        reason: 'the keyboard stays closed after Done',
      );
      await moveTo(find.byKey(const ValueKey('source-continue')));
    });

    testWidgets('the TV sidebar opens only on request ($platform)', (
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
      Future<void> press(LogicalKeyboardKey key) async {
        await tester.sendKeyEvent(key);
        await tester.pumpAndSettle();
      }

      String? focused() {
        final key = FocusManager.instance.primaryFocus?.context
            ?.findAncestorWidgetOfExactType<TvAction>()
            ?.key;
        return key is ValueKey<String> ? key.value : null;
      }

      // The collapsed entry is only on screen while the sidebar is closed.
      final entry = find.byKey(const ValueKey('tv-nav-toggle'));
      int selected() =>
          tester.widget<TvNavigation>(find.byType(TvNavigation)).selected;

      expect(entry, findsOneWidget, reason: 'closed at startup');
      expect(focused(), 'tv-home-add-video');
      expect(
        tester
            .getSemantics(find.bySemanticsLabel('首页'))
            .getSemanticsData()
            .hasFlag(SemanticsFlag.isButton),
        isTrue,
      );

      // Focus passing over the entry does not open the sidebar.
      await press(LogicalKeyboardKey.arrowUp);
      expect(focused(), 'tv-nav-toggle');
      await press(LogicalKeyboardKey.arrowDown);
      expect(focused(), 'tv-home-add-video');
      expect(entry, findsOneWidget);

      // Select on the entry opens it; Menu closes it and stays on the page.
      await press(LogicalKeyboardKey.arrowUp);
      await press(LogicalKeyboardKey.select);
      expect(focused(), 'tv-nav-home');
      expect(entry, findsNothing);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(entry, findsOneWidget);
      expect(focused(), 'tv-home-add-video');

      // Left at the page's edge opens it; a choice hands over to the page.
      for (var index = 1; index < 4; index++) {
        await press(LogicalKeyboardKey.arrowLeft);
        for (var i = 0; i < 6 && entry.evaluate().isNotEmpty; i++) {
          await press(LogicalKeyboardKey.arrowLeft);
        }
        expect(focused(), startsWith('tv-nav-'));
        await press(LogicalKeyboardKey.arrowDown);
        await press(LogicalKeyboardKey.select);
        expect(selected(), index);
        expect(entry, findsOneWidget, reason: 'closed after choosing');
      }
      expect(focused(), startsWith('settings-'));

      // Closing the sidebar returns to a header button, too.
      await press(LogicalKeyboardKey.arrowLeft);
      await press(LogicalKeyboardKey.arrowUp);
      await press(LogicalKeyboardKey.select);
      await press(LogicalKeyboardKey.arrowUp);
      final header = FocusManager.instance.primaryFocus!;
      expect(
        header.context!.findAncestorWidgetOfExactType<TvPageChrome>(),
        isNotNull,
      );
      tester.state<TvNavigationState>(find.byType(TvNavigation)).open();
      await tester.pumpAndSettle();
      await press(LogicalKeyboardKey.arrowRight);
      expect(header.hasPrimaryFocus, isTrue);
      await press(LogicalKeyboardKey.arrowLeft);
      for (var i = 0; i < 6 && entry.evaluate().isNotEmpty; i++) {
        await press(LogicalKeyboardKey.arrowLeft);
      }
      await press(LogicalKeyboardKey.arrowDown);
      await press(LogicalKeyboardKey.select);

      // Choosing the current page, and going back to home, leave it closed.
      await press(LogicalKeyboardKey.arrowLeft);
      await press(LogicalKeyboardKey.select);
      expect(selected(), 3);
      expect(entry, findsOneWidget);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(selected(), 0);
      expect(entry, findsOneWidget);
      expect(focused(), 'tv-home-add-video');
      semantics.dispose();
      await tester.pumpWidget(const SizedBox());
    });
  }

  testWidgets('a TV page that disables its rows gets its focus back', (
    tester,
  ) async {
    addTearDown(() => tester.pumpWidget(const SizedBox()));
    var busy = false;
    late StateSetter update;
    late BuildContext page;
    await tester.pumpWidget(
      AppExperience(
        television: true,
        child: TestApp(
          home: StatefulBuilder(
            builder: (context, setState) {
              update = setState;
              page = context;
              return Column(
                children: [
                  TvPageChrome(
                    child: TvAction(
                      key: const ValueKey('back'),
                      onPressed: () {},
                      child: const Text('Back'),
                    ),
                  ),
                  for (final row in ['one', 'two'])
                    TvAction(
                      key: ValueKey(row),
                      onPressed: busy ? null : () {},
                      child: Text(row),
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    Key? focused() => FocusManager.instance.primaryFocus?.context
        ?.findAncestorWidgetOfExactType<TvAction>()
        ?.key;
    expect(focused(), const ValueKey('one'), reason: 'content before header');
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(focused(), const ValueKey('two'));

    update(() => busy = true);
    final navigator = Navigator.of(page);
    navigator.push<void>(
      MaterialPageRoute(
        builder: (_) => TvAction(
          key: const ValueKey('child'),
          onPressed: () {},
          child: const Text('Child'),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(focused(), const ValueKey('child'));
    for (final key in [
      LogicalKeyboardKey.arrowUp,
      LogicalKeyboardKey.arrowDown,
      LogicalKeyboardKey.arrowLeft,
    ]) {
      await tester.sendKeyEvent(key);
      await tester.pumpAndSettle();
      expect(focused(), const ValueKey('child'), reason: 'stays on the page');
    }
    navigator.pop();
    await tester.pumpAndSettle();
    update(() => busy = false);
    await tester.pumpAndSettle();
    expect(focused(), const ValueKey('two'));
  });

  testWidgets('Up from the TV shelves shows the whole hero again', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    tester.view.physicalSize = const Size(1280, 720);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final seeded = await seedPreviewLibrary(tester, '');
    addTearDown(seeded.library.close);
    await tester.pumpWidget(
      AppExperience(
        television: true,
        child: TestApp(
          home: AppShell(
            library: seeded.library,
            sources: PreviewSources(seeded.images),
            backend: FakeBackend(),
          ),
        ),
      ),
    );
    final audit = TvRemoteAudit(tester);
    await audit.settle();
    final scroll = tester
        .widget<ListView>(find.byKey(const PageStorageKey('home')))
        .controller!;
    await audit.press(LogicalKeyboardKey.arrowDown);
    await audit.press(LogicalKeyboardKey.arrowDown);
    expect(scroll.offset, greaterThan(0));
    await audit.press(LogicalKeyboardKey.arrowUp);
    await audit.press(LogicalKeyboardKey.arrowUp);
    expect(scroll.offset, 0);
    await tester.pumpWidget(const SizedBox());
  });

  test('native scroll positions are ignored, other actions are not', () {
    final dispatcher = _Dispatcher();
    final handled = <SemanticsAction>[];
    dispatcher.onSemanticsActionEvent = (event) => handled.add(event.type);
    ignoreNativeScrollPositions(dispatcher);
    for (final type in [SemanticsAction.scrollToOffset, SemanticsAction.tap]) {
      dispatcher.onSemanticsActionEvent!(
        SemanticsActionEvent(type: type, viewId: 0, nodeId: 0),
      );
    }
    expect(handled, [SemanticsAction.tap]);
  });

  testWidgets('the remote walks a TV series from its title to its cast', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    tester.view.physicalSize = const Size(1280, 720);
    tester.view.devicePixelRatio = 1;
    // The margin tvOS keeps free on every television.
    tester.view.padding = const FakeViewPadding(left: 80, right: 80);
    addTearDown(tester.view.reset);
    final seeded = await seedPreviewLibrary(tester, '');
    addTearDown(seeded.library.close);
    await tester.pumpWidget(
      AppExperience(
        television: true,
        child: TestApp(
          home: AppShell(
            library: seeded.library,
            sources: PreviewSources(seeded.images),
            backend: FakeBackend(),
          ),
        ),
      ),
    );
    final audit = TvRemoteAudit(tester);
    await audit.settle();
    audit
        .targets()
        .firstWhere((node) => TvRemoteAudit.describe(node).contains('北岸灯塔'))
        .requestFocus();
    await audit.settle();
    await audit.press(LogicalKeyboardKey.select);
    final play = find.byKey(const ValueKey('tv-detail-play'));
    final scroll = Scrollable.of(
      tester.element(play),
      axis: Axis.vertical,
    ).position;
    expect(
      tester.getCenter(find.byKey(const ValueKey('tv-detail-assistant'))).dy,
      closeTo(tester.getCenter(play).dy, 1),
      reason: 'All buttons share one row',
    );
    for (final control in ['tv-season', 'tv-episode']) {
      await audit.press(LogicalKeyboardKey.arrowDown);
      expect(TvRemoteAudit.describe(audit.focused), contains(control));
      expect(audit.focused!.rect.left, closeTo(48 + 80, 12), reason: control);
    }
    expect(scroll.pixels, greaterThan(0));

    // Further down, a person opens in a dialog and gets the focus back.
    await audit.press(LogicalKeyboardKey.arrowDown);
    final person = TvRemoteAudit.describe(audit.focused);
    expect(person, contains('林初'));
    final detail = audit.route;
    await audit.press(LogicalKeyboardKey.select);
    expect(audit.route, isNot(detail));
    expect(await audit.page(), isEmpty);
    await audit.menu();
    expect(audit.route, detail);
    expect(TvRemoteAudit.describe(audit.focused), person);
    await audit.press(LogicalKeyboardKey.arrowUp);

    // Back at the top, all of the header is on screen.
    for (var i = 0; i < 2; i++) {
      await audit.press(LogicalKeyboardKey.arrowUp);
    }
    expect(scroll.pixels, 0);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Menu closes an open menu before it leaves the TV page', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    tester.view.physicalSize = const Size(1280, 720);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final seeded = await seedPreviewLibrary(tester, '');
    addTearDown(seeded.library.close);
    await tester.pumpWidget(
      AppExperience(
        television: true,
        child: TestApp(
          home: AppShell(
            library: seeded.library,
            sources: PreviewSources(seeded.images),
            backend: FakeBackend(),
          ),
        ),
      ),
    );
    final audit = TvRemoteAudit(tester);
    await audit.settle();
    await audit.press(LogicalKeyboardKey.arrowLeft);
    await audit.press(LogicalKeyboardKey.arrowDown);
    await audit.press(LogicalKeyboardKey.select);
    int selected() =>
        tester.widget<TvNavigation>(find.byType(TvNavigation)).selected;
    expect(selected(), 1);
    audit.targets().firstWhere((node) {
      return node.context!.findAncestorWidgetOfExactType<SourceActionsMenu>() !=
          null;
    }).requestFocus();
    await audit.settle();
    await audit.press(LogicalKeyboardKey.select);
    expect(find.byType(MenuItemButton), findsWidgets);
    await audit.menu();
    expect(find.byType(MenuItemButton), findsNothing);
    expect(selected(), 1);
    await audit.menu();
    expect(selected(), 0);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Menu closes an open choice on a TV form', (tester) async {
    addTearDown(() => tester.pumpWidget(const SizedBox()));
    final db = sqlite3.openInMemory();
    addTearDown(db.close);
    await tester.pumpWidget(
      AppExperience(
        television: true,
        child: TestApp(
          home: Builder(
            builder: (context) => TvAction(
              onPressed: () => Navigator.of(context).push<void>(
                MaterialPageRoute(
                  builder: (_) => AsrHttpServiceSettingsPage(
                    registry: AsrBackendRegistry(
                      db: db,
                      models: AsrModelStore(Future.value(Directory.systemTemp)),
                    ),
                  ),
                ),
              ),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );
    final audit = TvRemoteAudit(tester);
    await audit.settle();
    await audit.press(LogicalKeyboardKey.select);
    audit.targets().firstWhere((node) {
      return node.context!
              .findAncestorWidgetOfExactType<ShadSelect<String>>() !=
          null;
    }).requestFocus();
    await audit.settle();
    await audit.press(LogicalKeyboardKey.select);
    expect(find.byType(ShadOption<String>), findsWidgets);
    await audit.menu();
    expect(find.byType(ShadOption<String>), findsNothing);
    expect(find.byType(AsrHttpServiceSettingsPage), findsOneWidget);
    await audit.menu();
    expect(find.byType(AsrHttpServiceSettingsPage), findsNothing);
  });

  for (final brightness in Brightness.values) {
    testWidgets(
      'TV navigation and settings are readable (${brightness.name})',
      (tester) async {
        debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
        addTearDown(() => debugDefaultTargetPlatformOverride = null);
        tester.platformDispatcher.platformBrightnessTestValue = brightness;
        addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
        tester.view.physicalSize = const Size(1280, 720);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        final library = LibraryService(
          sqlite3.openInMemory(),
          startSync: false,
        );
        addTearDown(library.close);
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
        final audit = TvRemoteAudit(tester);
        await audit.settle();
        double textLuminance(Finder control) {
          final text = find.descendant(
            of: control,
            matching: find.byType(Text),
          );
          return DefaultTextStyle.of(tester.element(text.first)).style.color!
              .computeLuminance();
        }

        // Light text on the entry and the panel, which are always dark.
        final entry = find.byKey(const ValueKey('tv-nav-toggle'));
        expect(textLuminance(entry), greaterThan(.6));
        await audit.press(LogicalKeyboardKey.arrowLeft);
        final settings = find.byKey(const ValueKey('tv-nav-settings'));
        expect(textLuminance(settings), greaterThan(.6));
        for (var i = 0; i < 3; i++) {
          await audit.press(LogicalKeyboardKey.arrowDown);
        }
        await audit.press(LogicalKeyboardKey.select);

        // The settings overview follows the theme, background and text alike.
        final menu = find.byKey(const ValueKey('tv-settings-menu'));
        final box = tester.widget<DecoratedBox>(
          find.ancestor(of: menu, matching: find.byType(DecoratedBox)).first,
        );
        final gradient = (box.decoration as BoxDecoration).gradient!;
        final row = textLuminance(
          find.byKey(const ValueKey('settings-group-application')),
        );
        for (final color in gradient.colors) {
          final background = color.computeLuminance();
          final (high, low) = row > background
              ? (row, background)
              : (background, row);
          expect((high + .05) / (low + .05), greaterThan(7));
        }
        await tester.pumpWidget(const SizedBox());
      },
    );
  }
}
