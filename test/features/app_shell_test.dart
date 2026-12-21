import '../app_test_host.dart';

import 'package:openplayx/app/app.dart';
import 'package:openplayx/assistant/conversation/assistant_store.dart';
import 'package:openplayx/data/configuration/source_configuration_service.dart';
import 'package:openplayx/data/configuration/configuration_database.dart';
import 'package:openplayx/capabilities/space/space_model.dart';
import 'package:openplayx/presentation/settings/app_theme_controller.dart';
import 'package:openplayx/presentation/settings/scan_extensions_page.dart';
import 'package:openplayx/presentation/shared/adaptive/app_page.dart';
import 'package:openplayx/presentation/shared/foundations/theme/app_palette.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:openplayx/presentation/library/home_page.dart';
import 'package:openplayx/presentation/library/library_search_page.dart';
import 'package:openplayx/presentation/sources/source_page.dart';
import 'package:openplayx/presentation/sources/add_video_page.dart';
import 'package:openplayx/presentation/shell/navigation/app_navigation.dart';

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:openplayx/data/files/local_media_picker.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/presentation/shell/app_shell.dart';
import 'package:openplayx/presentation/player/player_page.dart';
import 'package:openplayx/presentation/assistant/ai_chat_view.dart';
import 'package:openplayx/presentation/assistant/ai_tools_page.dart';
import 'package:openplayx/presentation/shared/foundations/icons/app_icons.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:openplayx_playback/playback.dart';

import '../support/fake_sources.dart';
import 'player/player_page_test.dart' show FakeBackend;
import '../support/library_test_helpers.dart';

class ShellSources extends Sources {
  int releases = 0;
  @override
  Future<PlayableStream> resolve(ResourceRef ref) async => PlayableStream(
    Uri.parse('https://example.test/video.mp4'),
    release: () async {
      releases++;
    },
  );
}

void main() {
  testWidgets('guests can return from login, skip once and play a local file', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 720);
    addTearDown(tester.view.reset);
    final library = LibraryService(sqlite3.openInMemory(), startSync: false);
    final sources = ShellSources();
    final film = Uri.file('/tmp/first-film.mp4');

    Future<void> launch(FakeBackend backend) async {
      await tester.pumpWidget(
        TestApp(
          home: AppShell(
            onboardNewInstalls: true,
            library: library,
            sources: sources,
            backend: backend,
            pickMedia: () async => LocalMedia(film, 'First film'),
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    addTearDown(() async {
      await tester.pumpWidget(const SizedBox());
      await sources.dispose();
      library.close();
    });

    await launch(FakeBackend());
    final email = find.byKey(const ValueKey('welcome-email'));
    final skip = find.byKey(const ValueKey('welcome-skip'));
    expect(find.byKey(const ValueKey('welcome-join')), findsOneWidget);
    expect(find.byType(HomePage), findsNothing);
    await tester.tap(email);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('relay-account-email')), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(
      ConfigurationDatabase.hasSeenWelcome(library.configuration),
      isFalse,
    );
    await tester.ensureVisible(skip);
    await tester.tap(skip);
    await tester.pumpAndSettle();
    expect(find.byType(HomePage), findsOneWidget);
    expect(ConfigurationDatabase.hasSeenWelcome(library.configuration), isTrue);
    expect(library.space.accountId, isNull);

    await tester.pumpWidget(const SizedBox());
    final backend = FakeBackend();
    await launch(backend);
    expect(skip, findsNothing);
    await tester.tap(find.byKey(const ValueKey('home-open-local-file')));
    await tester.pumpAndSettle();
    expect(backend.opened, [film]);
  });

  testWidgets('Windows welcome opens a local video without an account', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1024, 600);
    final library = LibraryService(sqlite3.openInMemory(), startSync: false);
    final sources = ShellSources();
    final backend = FakeBackend();
    final film = Uri.file('C:/Media/电影 #1.mp4', windows: true);
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox());
      tester.view.reset();
      debugDefaultTargetPlatformOverride = null;
      await sources.dispose();
      library.close();
    });
    await tester.pumpWidget(
      TestApp(
        home: AppShell(
          onboardNewInstalls: true,
          library: library,
          sources: sources,
          backend: backend,
          pickMedia: () async => LocalMedia(film, 'First film'),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('welcome-email')), findsOneWidget);
    expect(find.byKey(const ValueKey('welcome-join')), findsOneWidget);
    expect(find.byKey(const ValueKey('welcome-add-source')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('welcome-open-local-file')));
    await tester.pumpAndSettle();
    expect(library.space.accountId, isNull);
    expect(backend.opened, [film]);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Windows home keeps opening files during a sync error', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    final library = LibraryService(sqlite3.openInMemory(), startSync: false);
    final sources = ShellSources();
    final backend = FakeBackend();
    var picks = 0;
    final film = Uri.file('/demo.mp4');
    SpaceModel.debugDisplayOverride.value = const {
      'usesSpaceSession': true,
      'error': 'sync_unavailable',
    };
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox());
      debugDefaultTargetPlatformOverride = null;
      SpaceModel.debugDisplayOverride.value = const {};
      await sources.dispose();
      library.close();
    });
    await tester.pumpWidget(
      TestApp(
        home: AppShell(
          library: library,
          sources: sources,
          backend: backend,
          pickMedia: () async => ++picks == 1 ? null : LocalMedia(film, 'Demo'),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('home-sync-warning')), findsOneWidget);
    final open = find.byKey(const ValueKey('home-open-local-file'));
    await tester.tap(open);
    await tester.pumpAndSettle();
    expect(backend.opened, isEmpty);
    await tester.tap(find.byKey(const ValueKey('home-retry-sync')));
    await tester.pumpAndSettle();
    expect(open.hitTestable(), findsOneWidget);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyO);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await tester.pumpAndSettle();
    expect(picks, 2);
    expect(backend.opened, [film]);
    expect(library.space.usesSpaceSession, isTrue);
  });

  testWidgets(
    'Windows drops skip unsupported files and play media without a picker',
    (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.windows;
      final library = LibraryService(sqlite3.openInMemory(), startSync: false);
      final sources = ShellSources();
      final backend = FakeBackend();
      addTearDown(() async {
        await tester.pumpWidget(const SizedBox());
        debugDefaultTargetPlatformOverride = null;
        await sources.dispose();
        library.close();
      });
      await tester.pumpWidget(
        TestApp(
          home: AppShell(
            library: library,
            sources: sources,
            backend: backend,
            pickMedia: () => throw StateError('drop must not open the picker'),
          ),
        ),
      );
      await tester.pumpAndSettle();
      Future<void> drop(List<String> paths) async {
        await tester.binding.defaultBinaryMessenger.handlePlatformMessage(
          'openplayx/file_drop',
          const StandardMethodCodec().encodeMethodCall(
            MethodCall('open', paths),
          ),
          (_) {},
        );
        await tester.pumpAndSettle();
      }

      await drop([r'C:\Media\readme.txt']);
      expect(backend.opened, isEmpty);
      const path = r'C:\Media\影片 #1.MKV';
      await drop([r'C:\Media\readme.txt', path]);
      expect(backend.opened, [Uri.file(path, windows: true)]);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('Windows source picker and search return to the Home context', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1024, 600);
    final library = LibraryService(sqlite3.openInMemory(), startSync: false);
    final sources = ShellSources();
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox());
      tester.view.reset();
      debugDefaultTargetPlatformOverride = null;
      await sources.dispose();
      library.close();
    });
    await tester.pumpWidget(
      TestApp(
        home: AppShell(library: library, sources: sources),
      ),
    );
    await tester.pumpAndSettle();

    const add = ValueKey('home-add-video');
    bool addHasFocus() {
      var insideAdd = false;
      FocusManager.instance.primaryFocus?.context?.visitAncestorElements((
        element,
      ) {
        insideAdd = element.widget.key == add;
        return !insideAdd;
      });
      return insideAdd;
    }

    for (var tab = 0; tab < 30 && !addHasFocus(); tab++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
    }
    expect(addHasFocus(), isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    final dialog = find.byKey(const ValueKey('desktop-source-picker'));
    expect(dialog, findsOneWidget);
    expect(tester.getSize(find.byType(AddVideoPage)).width, lessThan(1024));
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(dialog, findsNothing);
    expect(addHasFocus(), isTrue);
    expect(find.byType(HomePage), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('nav-search')));
    await tester.pumpAndSettle();
    expect(find.byType(LibrarySearchPage), findsOneWidget);
    expect(
      tester.widget<AppSidebar>(find.byType(AppSidebar)).searchSelected,
      isTrue,
    );
    await tester.tap(find.byTooltip('返回'));
    await tester.pumpAndSettle();
    expect(
      tester.widget<AppSidebar>(find.byType(AppSidebar)).searchSelected,
      isFalse,
    );
    expect(find.byType(HomePage), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('nav-settings')));
    await tester.pumpAndSettle();
    final settingsSearch = find.byKey(const ValueKey('settings-search'));
    await tester.enterText(settingsSearch, '扫描');
    await tester.pumpAndSettle();
    final scanSettings = find.byKey(const ValueKey('settings-scan-extensions'));
    expect(scanSettings.hitTestable(), findsOneWidget);
    await tester.tap(scanSettings);
    await tester.pumpAndSettle();
    expect(find.byType(ScanExtensionsPage), findsOneWidget);
    expect(find.byType(AppSidebar), findsNothing);
    await tester.tap(find.byKey(const ValueKey('settings-back-to-library')));
    await tester.pumpAndSettle();
    expect(find.byType(HomePage), findsOneWidget);
    expect(find.byType(AppSidebar), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Windows model setup preserves an unsent Ask draft', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1024, 720);
    final library = LibraryService(sqlite3.openInMemory(), startSync: false);
    AssistantStore.writeConfig(
      library.configuration,
      const AssistantConfig(),
      '',
    );
    var modelCalls = 0;
    final sources = ShellSources();
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox());
      tester.view.reset();
      debugDefaultTargetPlatformOverride = null;
      await sources.dispose();
      library.close();
    });
    await tester.pumpWidget(
      TestApp(
        home: AppShell(
          library: library,
          sources: sources,
          assistantModel: () async {
            modelCalls++;
            throw StateError('unconfigured model requested');
          },
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('nav-plugins')));
    await tester.pumpAndSettle();
    final input = find.byKey(const ValueKey('ai-composer-input'));
    const draft = 'Find my next episode';
    await tester.enterText(input, draft);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(find.text(draft), findsOneWidget);
    expect(modelCalls, 0);
    await tester.tap(find.text('模型设置'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('plugin-platform-model')), findsOneWidget);
    await tester.tap(find.byTooltip('返回'));
    await tester.pumpAndSettle();
    expect(input, findsOneWidget);
    expect(find.text(draft), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('an empty shared library offers adding media only to admins', (
    tester,
  ) async {
    final library = LibraryService(sqlite3.openInMemory(), startSync: false);
    final sources = ShellSources();
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox());
      SpaceModel.debugDisplayOverride.value = const {};
      await sources.dispose();
      library.close();
    });
    SpaceModel.debugDisplayOverride.value = const {
      'usesSpaceSession': true,
      'spaceAdmin': false,
    };
    await tester.pumpWidget(
      TestApp(
        home: AppShell(
          library: library,
          sources: sources,
          backend: FakeBackend(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final add = find.byKey(const ValueKey('home-add-video-empty'));
    expect(add, findsNothing);
    expect(find.text('空间里还没有媒体。请管理员添加。'), findsOneWidget);
    SpaceModel.debugDisplayOverride.value = const {
      'usesSpaceSession': true,
      'spaceAdmin': true,
    };
    await tester.pumpAndSettle();
    expect(add, findsOneWidget);
  });

  testWidgets('shared sync failure opens welcome without disconnecting', (
    tester,
  ) async {
    final library = LibraryService(sqlite3.openInMemory(), startSync: false);
    final sources = ShellSources();
    final backend = FakeBackend();
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox());
      SpaceModel.debugDisplayOverride.value = const {};
      await sources.dispose();
      library.close();
    });
    SpaceModel.debugDisplayOverride.value = const {
      'usesSpaceSession': true,
      'error': 'sync_unavailable',
    };
    await tester.pumpWidget(
      TestApp(
        home: AppShell(library: library, sources: sources, backend: backend),
      ),
    );
    await tester.pumpAndSettle();

    final continueLocal = find.byKey(const ValueKey('sync-continue-local'));
    final back = find.byKey(const ValueKey('sync-back-to-welcome'));
    final retry = find.byKey(const ValueKey('welcome-retry-sync'));
    expect(continueLocal, findsOneWidget);
    await tester.tap(continueLocal);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('home-open-local-file')), findsOneWidget);
    expect(back, findsOneWidget);
    await tester.tap(back);
    await tester.pumpAndSettle();
    expect(retry, findsOneWidget);
    expect(
      find.byKey(const ValueKey('welcome-disconnect-space')),
      findsOneWidget,
    );
    expect(backend.released, isFalse);

    await tester.tap(retry);
    await tester.pumpAndSettle();
    expect(retry, findsNothing);
    expect(continueLocal, findsOneWidget);
    expect(library.space.usesSpaceSession, isTrue);
    expect(backend.released, isFalse);
  });

  for (final width in [390.0, 1200.0]) {
    testWidgets('all tabs share the selected theme at width $width', (
      tester,
    ) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = Size(width, 844);
      addTearDown(tester.view.reset);
      final library = LibraryService(sqlite3.openInMemory(), startSync: false);
      final config = SourceConfigurationService(sqlite3.openInMemory());
      final appearance = AppThemeController(
        configuration: config,
        initialLanguage: 'zh-Hans',
      );
      final sources = ShellSources();
      await tester.pumpWidget(
        OpenPlayXApp(
          appearance: appearance,
          home: AppShell(
            library: library,
            sources: sources,
            backend: FakeBackend(),
          ),
        ),
      );
      await tester.pumpAndSettle();
      for (final palette in [
        AppPalette.dark,
        AppPalette.light,
        AppPalette.blueradiance,
      ]) {
        await appearance.setPalette(palette);
        await tester.pumpAndSettle();
        for (final tab in ['home', 'sources', 'plugins', 'settings', 'home']) {
          await tester.tap(find.byKey(ValueKey('nav-$tab')));
          await tester.pumpAndSettle();
          final contexts = [
            tester.element(find.byKey(ValueKey('nav-$tab'))),
            ...tester.elementList(find.byType(AppPage)),
            if (tab == 'home') tester.element(find.byType(HomePage)),
          ];
          for (final context in contexts) {
            final theme = ShadTheme.of(context);
            expect(
              theme.brightness,
              palette.brightness,
              reason: '${palette.name}: $tab',
            );
            expect(
              theme.colorScheme.background,
              palette.background,
              reason: '${palette.name}: $tab',
            );
            expect(Theme.of(context).brightness, palette.brightness);
          }
          expect(tester.takeException(), isNull);
        }
      }
      await tester.pumpWidget(const SizedBox());
      await tester.pumpAndSettle();
      appearance.dispose();
      await sources.dispose();
      config.close();
      library.close();
    });
  }

  for (final layout in [
    (TargetPlatform.android, const Size(390, 844)),
    (TargetPlatform.iOS, const Size(844, 390)),
    (TargetPlatform.macOS, const Size(800, 600)),
    (TargetPlatform.macOS, const Size(1200, 800)),
  ]) {
    testWidgets('${layout.$1.name} ${layout.$2}: AI follows player controls', (
      tester,
    ) async {
      debugDefaultTargetPlatformOverride = layout.$1;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = layout.$2;
      addTearDown(tester.view.reset);
      final library = LibraryService(sqlite3.openInMemory());
      await tester.pumpWidget(
        TestApp(
          home: AppShell(
            library: library,
            sources: ShellSources(),
            backend: FakeBackend(),
            pickMedia: () async => LocalMedia(
              Uri.parse('https://example.test/video.mp4'),
              'Video',
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final player = tester.state<PlayerPageState>(
        find.byType(PlayerPage, skipOffstage: false),
      );
      await player.openFile();
      await tester.pumpAndSettle();

      final ai = find.byIcon(AppIcons.assistant);
      Finder fadeOf(Finder control) => find
          .ancestor(of: control, matching: find.byType(AnimatedOpacity))
          .first;
      void expectVisibility(bool visible) {
        final aiFade = tester.widget<AnimatedOpacity>(fadeOf(ai));
        final playerFade = tester.widget<AnimatedOpacity>(
          fadeOf(find.byTooltip('返回')),
        );
        expect(aiFade.opacity, visible ? 1 : 0);
        expect(aiFade.opacity, playerFade.opacity);
        expect(aiFade.duration, playerFade.duration);
        expect(aiFade.curve, playerFade.curve);
        expect(ai.hitTestable(), visible ? findsOneWidget : findsNothing);
        expect(
          tester
              .widget<ExcludeSemantics>(
                find
                    .ancestor(
                      of: fadeOf(ai),
                      matching: find.byType(ExcludeSemantics),
                    )
                    .first,
              )
              .excluding,
          !visible,
        );
      }

      Future<void> toggleControls() async {
        if (layout.$1 == TargetPlatform.macOS) {
          // The shell initially mounts the player offstage. Give keyboard
          // input to its focus scope before exercising the shortcut.
          tester
              .widget<Focus>(
                find
                    .ancestor(
                      of: find.byKey(const Key('video-gestures')),
                      matching: find.byWidgetPredicate(
                        (widget) =>
                            widget is Focus &&
                            widget.focusNode?.debugLabel == 'player-keyboard',
                      ),
                    )
                    .first,
              )
              .focusNode!
              .requestFocus();
          await tester.pump();
          // Desktop defaults to click-to-pause; I toggles its controls.
          await tester.sendKeyEvent(LogicalKeyboardKey.keyI);
        } else {
          await tester.tapAt(const Offset(80, 200));
          // A single tap waits for the double-tap recognizer to expire.
          await tester.pump(kDoubleTapTimeout);
        }
        await tester.pumpAndSettle();
      }

      expectVisibility(true);
      await toggleControls();
      expectVisibility(false);
      await toggleControls();
      expectVisibility(true);
      final delay = layout.$1 == TargetPlatform.macOS
          ? const Duration(seconds: 2)
          : const Duration(seconds: 4);
      await tester.pump(delay);
      await tester.pumpAndSettle();
      expectVisibility(false);
      await toggleControls();
      expectVisibility(true);

      await tester.tap(find.byTooltip('问问'));
      await tester.pumpAndSettle();
      expect(find.byType(AiChatView), findsOneWidget);
      await tester.pump(delay);
      await tester.pumpAndSettle();
      expect(player.controlsVisibility.value, isFalse);
      expect(find.byType(AiChatView), findsOneWidget);
      Navigator.of(tester.element(find.byType(AiChatView))).pop();
      await tester.pumpAndSettle();
      expectVisibility(false);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
      library.close();
    });
  }

  for (final cancel in [true, false]) {
    testWidgets(
      'file selection reveals the player only after choosing a file (cancel: $cancel)',
      (tester) async {
        final library = LibraryService(sqlite3.openInMemory());
        final backend = FakeBackend();
        final selection = Completer<LocalMedia?>();
        var pickerCalls = 0;
        await tester.pumpWidget(
          TestApp(
            home: AppShell(
              library: library,
              sources: ShellSources(),
              backend: backend,
              pickMedia: () {
                pickerCalls++;
                return selection.future;
              },
            ),
          ),
        );
        await tester.pumpAndSettle();
        final player = tester.state<PlayerPageState>(
          find.byType(PlayerPage, skipOffstage: false),
        );
        final opening = player.openFile();
        await tester.pump();
        expect(find.byType(HomePage), findsOneWidget);
        expect(find.byTooltip('返回'), findsNothing);
        await player.openFile();
        await tester.pump();
        expect(pickerCalls, 1);
        selection.complete(
          cancel
              ? null
              : LocalMedia(
                  Uri.parse('https://example.test/local.mp4'),
                  'Local video',
                ),
        );
        await opening;
        await tester.pumpAndSettle();
        if (cancel) {
          expect(find.byType(HomePage), findsOneWidget);
          expect(find.byTooltip('返回'), findsNothing);
          expect(backend.opened, isEmpty);
          expect(backend.value.status, PlaybackStatus.idle);
          // The library tab is gone; browsing lives on the home shelves.
          expect(find.byKey(const ValueKey('nav-library')), findsNothing);
        } else {
          expect(find.byType(HomePage), findsNothing);
          expect(find.byTooltip('返回'), findsOneWidget);
          expect(backend.opened, [Uri.parse('https://example.test/local.mp4')]);
        }
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(const SizedBox());
        await tester.pumpAndSettle();
        library.close();
      },
    );
  }

  testWidgets(
    'responsive navigation retains library selection and unified sources',
    (tester) async {
      final service = LibraryService(sqlite3.openInMemory());
      final backend = FakeBackend();
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(1200, 800);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPhysicalSize);
      await tester.pumpWidget(
        TestApp(
          home: AppShell(
            library: service,
            sources: ShellSources(),
            backend: backend,
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byType(AppSidebar), findsOneWidget);
      expect(find.byType(HomePage), findsOneWidget);
      expect(find.byType(HomePage), findsOneWidget);
      expect(find.byKey(const ValueKey('nav-library')), findsNothing);
      await tester.tap(find.byKey(const ValueKey('nav-movies')));
      await tester.pumpAndSettle();
      expect(
        tester
            .widget<LibrarySearchPage>(find.byType(LibrarySearchPage))
            .contentType,
        'movie',
      );
      expect(find.byTooltip('返回'), findsNothing);
      for (final category in ['series', 'movies', 'movies', 'series']) {
        await tester.tap(find.byKey(ValueKey('nav-$category')));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 1));
        final page = find.byType(LibrarySearchPage);
        final position = tester.getTopLeft(page);
        expect(find.byTooltip('返回'), findsNothing);
        expect(
          tester.widget<LibrarySearchPage>(page).contentType,
          category == 'movies' ? 'movie' : 'series',
        );
        await tester.pumpAndSettle();
        expect(tester.getTopLeft(page), position);
        expect(
          tester
              .widget<AppSidebar>(find.byType(AppSidebar))
              .libraryLinks
              .singleWhere((link) => link.id == category)
              .selected,
          isTrue,
        );
      }
      expect(
        find.byKey(const ValueKey('nav-settings')).hitTestable(),
        findsOneWidget,
      );
      await tester.tap(find.byKey(const ValueKey('nav-home')));
      await tester.pumpAndSettle();
      expect(find.byType(LibrarySearchPage), findsNothing);

      await tester.tap(find.byKey(const ValueKey('nav-sources')));
      await tester.pumpAndSettle();
      expect(
        find.descendant(
          of: find.byType(AppSidebar),
          matching: find.text('NAS'),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: find.byType(SourcePage),
          matching: find.text('NAS'),
        ),
        findsOneWidget,
      );
      expect(find.byType(SegmentedButton<bool>), findsNothing);
      tester.view.physicalSize = const Size(390, 760);
      await tester.pumpAndSettle();
      expect(find.byType(AppBottomBar), findsOneWidget);
      expect(find.text('NAS'), findsOneWidget);
      expect(find.byType(SegmentedButton<bool>), findsNothing);
      // Fixed order: 首页 → 来源 → AI → 设置, with AI one tap away.
      final order = [
        for (final name in ['home', 'sources', 'plugins', 'settings'])
          tester.getCenter(find.byKey(ValueKey('nav-$name'))).dx,
      ];
      expect(order, List.of(order)..sort());
      await tester.tap(find.byKey(const ValueKey('nav-plugins')));
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.byType(AiChatView), findsOneWidget);
      expect(find.byKey(const ValueKey('ai-composer-input')), findsOneWidget);
      expect(find.byKey(const ValueKey('plugin-group-model')), findsNothing);
      expect(find.byIcon(AppIcons.assistant), findsNothing);
      expect(find.byType(AppBottomBar), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('nav-settings')));
      await tester.pumpAndSettle();
      final plugins = find.byKey(const ValueKey('settings-plugins'));
      await tester.ensureVisible(plugins);
      await tester.tap(plugins);
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('plugin-group-mcp')), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('plugin-group-assistant')));
      await tester.pumpAndSettle();
      expect(
        find.byKey(const ValueKey('plugin-group-whisper')),
        findsOneWidget,
      );
      await tester.tap(find.byKey(const ValueKey('plugin-group-model')));
      await tester.pumpAndSettle();
      expect(
        find.byKey(const ValueKey('plugin-group-page-customModel')),
        findsOneWidget,
      );
      for (var i = 0; i < 3; i++) {
        await tester.tap(find.byTooltip('返回'));
        await tester.pumpAndSettle();
      }
      expect(plugins, findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('nav-plugins')));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('更多'));
      await tester.pumpAndSettle();
      expect(find.text('模型设置'), findsOneWidget);
      expect(find.text('外部能力'), findsNothing);
      expect(find.text('内置能力'), findsNothing);
      await tester.tap(find.text('模型设置'));
      await tester.pumpAndSettle();
      expect(find.text('AI 对话与语音输入'), findsOneWidget);
      expect(
        find.byKey(const ValueKey('plugin-platform-model')),
        findsOneWidget,
      );
      expect(
        find.byKey(const ValueKey('plugin-platform-whisper')),
        findsOneWidget,
      );
      expect(find.byKey(const ValueKey('ai-mode-tabs')), findsNothing);
      await tester.tap(find.byKey(const ValueKey('plugin-group-model')));
      await tester.pumpAndSettle();
      expect(
        find.byKey(const ValueKey('plugin-group-page-customModel')),
        findsOneWidget,
      );
      for (var i = 0; i < 2; i++) {
        await tester.tap(find.byTooltip('返回'));
        await tester.pumpAndSettle();
      }
      await tester.tap(find.byKey(const ValueKey('nav-plugins')));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('更多'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('AI 工具'));
      await tester.pumpAndSettle();
      final toolPage = find.byType(AiToolsPage);
      expect(toolPage, findsOneWidget);

      await tester.tap(find.text('查剧集和播出时间'));
      await tester.pumpAndSettle();
      expect(find.text('AI 调用方法'), findsOneWidget);
      await tester.tap(find.text('去设置'));
      await tester.pumpAndSettle();
      expect(
        find.byKey(const ValueKey('plugin-group-page-metadataLookup')),
        findsOneWidget,
      );
      await tester.tap(find.byTooltip('返回'));
      await tester.pumpAndSettle();
      expect(toolPage, findsOneWidget);

      await tester.ensureVisible(find.text('搜索媒体'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('搜索媒体'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('打开工具'));
      await tester.pumpAndSettle();
      expect(find.byType(LibrarySearchPage), findsOneWidget);
      await tester.tap(find.byTooltip('返回'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('在问问中使用'));
      await tester.pumpAndSettle();
      expect(find.byType(AiToolsPage), findsNothing);
      expect(find.textContaining('请用「搜索媒体」帮我'), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('nav-settings')));
      await tester.pumpAndSettle();
      expect(plugins, findsOneWidget);
      // Phone settings is a category menu; categories open sub-pages.
      expect(find.text('扫描的文件后缀'), findsNothing);
      await tester.ensureVisible(find.byKey(const ValueKey('settings-来源')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('settings-来源')));
      await tester.pumpAndSettle();
      expect(find.text('扫描的文件后缀'), findsOneWidget);
      // Secondary pages hide the bottom bar; returning brings it back.
      expect(find.byType(AppBottomBar), findsNothing);
      Navigator.of(tester.element(find.text('扫描的文件后缀'))).pop();
      await tester.pumpAndSettle();
      expect(find.byType(AppBottomBar), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      await tester.pumpAndSettle();
      service.close();
    },
  );

  for (final systemBack in [false, true]) {
    testWidgets('returning stops playback (system back: $systemBack)', (
      tester,
    ) async {
      final service = LibraryService(sqlite3.openInMemory());
      const ref = ResourceRef('s', '/film.mp4');
      addToLibrary(
        service,
        service.register(const SourceEntry(ref, 'Film', isFolder: false)),
      );
      final resource = service.resourceFor(ref)!['id'] as String;
      service.saveProgress(
        resource,
        service.beginSession(resource),
        const Duration(seconds: 20),
        const Duration(minutes: 1),
      );
      final sources = ShellSources();
      final backend = FakeBackend();
      await tester.pumpWidget(
        TestApp(
          home: AppShell(library: service, sources: sources, backend: backend),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Film').first);
      await tester.pumpAndSettle();
      expect(
        backend.opened.single,
        Uri.parse('https://example.test/video.mp4'),
      );
      expect(backend.seeks, [const Duration(seconds: 20)]);
      expect(find.byTooltip('打开文件'), findsNothing);
      expect(find.byTooltip('媒体库'), findsNothing);
      expect(find.byTooltip('媒体源'), findsNothing);
      backend.value = const PlayerSnapshot(
        status: PlaybackStatus.playing,
        position: Duration(seconds: 35),
        duration: Duration(minutes: 1),
        canSeek: true,
      );
      await tester.pump();
      if (systemBack) {
        await tester.binding.handlePopRoute();
      } else {
        await tester.tap(find.byTooltip('返回'));
      }
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('nav-sources')));
      await tester.pumpAndSettle();
      expect(backend.opened, hasLength(1));
      expect(backend.released, isFalse);
      expect(backend.stops, 1);
      expect(sources.releases, 1);
      expect(service.checkpoint(resource)!['position'], 35000);
      expect(backend.value.status, PlaybackStatus.idle);
      expect(find.byTooltip('暂停'), findsNothing);
      expect(tester.takeException(), isNull);
      await tester.tap(find.byKey(const ValueKey('nav-home')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Film').first);
      await tester.pumpAndSettle();
      expect(backend.opened, hasLength(2));
      expect(backend.seeks.last, const Duration(seconds: 35));
      await tester.pumpWidget(const SizedBox());
      await tester.pumpAndSettle();
      service.close();
    });
  }

  testWidgets('phones hide the system bars only while the player is shown', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    final modes = <String>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'SystemChrome.setEnabledSystemUIMode') {
          modes.add(call.arguments as String);
        }
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );
    final service = LibraryService(sqlite3.openInMemory());
    const ref = ResourceRef('s', '/film.mp4');
    addToLibrary(
      service,
      service.register(const SourceEntry(ref, 'Film', isFolder: false)),
    );
    final resource = service.resourceFor(ref)!['id'] as String;
    service.saveProgress(
      resource,
      service.beginSession(resource),
      const Duration(seconds: 20),
      const Duration(minutes: 1),
    );
    await tester.pumpWidget(
      TestApp(
        home: AppShell(
          library: service,
          sources: ShellSources(),
          backend: FakeBackend(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    // The player is mounted offstage, but browsing keeps the bars visible.
    expect(modes, isEmpty);
    await tester.tap(find.text('Film').first);
    await tester.pumpAndSettle();
    expect(modes, ['SystemUiMode.immersiveSticky']);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(modes, ['SystemUiMode.immersiveSticky', 'SystemUiMode.edgeToEdge']);
    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
    expect(modes, hasLength(2));
    service.close();
    debugDefaultTargetPlatformOverride = null;
  });
}
