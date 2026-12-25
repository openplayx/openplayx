import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/files/local_media_picker.dart';
import 'package:openplayx/presentation/assistant/assistant_page.dart';
import 'package:openplayx/presentation/player/player_page.dart';
import 'package:openplayx/presentation/player/widgets/player_widgets.dart';
import 'package:openplayx/presentation/shared/adaptations/tv/remote_select.dart';
import 'package:openplayx/presentation/shared/adaptations/tv/tv_action.dart';
import 'package:openplayx/presentation/shared/adaptations/tv/tv_focus_guard.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx/presentation/shell/app_shell.dart';
import 'package:openplayx_playback/playback.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../app_test_host.dart';
import '../../support/fake_sources.dart';
import '../../support/player_harness.dart';
import '../../support/series_library.dart';
import 'player_page_test.dart' show FakeBackend;

const _left = LogicalKeyboardKey.arrowLeft;
const _right = LogicalKeyboardKey.arrowRight;
const _up = LogicalKeyboardKey.arrowUp;
const _down = LogicalKeyboardKey.arrowDown;
const _ok = LogicalKeyboardKey.select;
const _back = LogicalKeyboardKey.goBack;

final _assistant = find.byKey(const ValueKey('tv-player-assistant'));
final _status = find.byKey(const ValueKey('tv-player-status'));
final _chips = find.descendant(of: _status, matching: find.byType(PlayerChip));

Widget _remote(Widget child) =>
    RemoteSelectAsEnter(child: TvFocusGuard(child: child));

/// Key of the button or row that has the focus.
Key? _focused() {
  final context = FocusManager.instance.primaryFocus?.context;
  if (context == null) return null;
  Key? found;
  context.visitAncestorElements((element) {
    final widget = element.widget;
    if ((widget is TvAction ||
            widget is PlayerMenuRow ||
            widget is PlayerIconButton) &&
        widget.key is ValueKey<String>) {
      found = widget.key;
      return false;
    }
    return true;
  });
  return found;
}

Future<void> _press(PlayerHarness h, LogicalKeyboardKey key) async {
  await h.press(key);
  await h.tester.pumpAndSettle();
}

Future<void> _open(PlayerHarness h, String control) async {
  await h.focusTv(control);
  await _press(h, _ok);
}

/// Moves down with the remote until [key] has the focus, then presses OK.
Future<void> _choose(PlayerHarness h, String key) async {
  for (var i = 0; i < 30 && _focused() != Key(key); i++) {
    await _press(h, _down);
  }
  expect(_focused(), Key(key));
  await _press(h, _ok);
}

/// To the step buttons above the fixed speeds.
Future<void> _toFaster(PlayerHarness h) async {
  bool onStep() => '${_focused()}'.contains('tv-speed-');
  for (var i = 0; i < 20 && !onStep(); i++) {
    await _press(h, _up);
  }
  if (_focused() == const Key('tv-speed-slower')) await _press(h, _right);
  expect(_focused(), const Key('tv-speed-faster'));
}

Future<void> _end(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pumpAndSettle();
}

List<String> _labels(WidgetTester tester) => [
  for (final chip in tester.widgetList<PlayerChip>(_chips)) chip.label,
];

void main() {
  group('speed', () {
    testWidgets('is changed in small steps with the remote', (tester) async {
      final h = await PlayerHarness.open(
        tester,
        AppInteraction.tv,
        wrap: _remote,
      );
      String value() => tester
          .widget<Text>(find.byKey(const ValueKey('tv-speed-value')))
          .data!;
      await _open(h, 'speed');
      expect(_focused(), const ValueKey('tv-option-speed-1.0'));
      expect(value(), '1×');
      h.backend.speeds.clear();

      await _toFaster(h);
      await _press(h, _left);
      expect(_focused(), const Key('tv-speed-slower'));
      await _press(h, _right);
      expect(_focused(), const Key('tv-speed-faster'));
      await _press(h, _ok);
      await _press(h, _ok);
      expect(h.backend.speeds, [1.05, 1.1]);
      expect(value(), '1.1×');
      expect(
        _focused(),
        const Key('tv-speed-faster'),
        reason: 'the step keeps the focus',
      );
      await _press(h, _left);
      await _press(h, _ok);
      expect(h.backend.speeds.last, 1.05);

      // Opens again on the fixed speed next to it.
      await _press(h, _back);
      await _open(h, 'speed');
      expect(_focused(), const ValueKey('tv-option-speed-1.0'));
      await _end(tester);
    });

    testWidgets('steps stop at the ends without losing the focus', (
      tester,
    ) async {
      final h = await PlayerHarness.open(
        tester,
        AppInteraction.tv,
        wrap: _remote,
      );
      await h.tools.setSpeed(4);
      await tester.pumpAndSettle();
      await _open(h, 'speed');
      await _toFaster(h);
      await _press(h, _ok);
      expect(h.tools.state.speed, 4);
      expect(_focused(), const Key('tv-speed-faster'));
      await _end(tester);
    });

    testWidgets('has no steps where the engine cannot change it', (
      tester,
    ) async {
      final h = await PlayerHarness.open(
        tester,
        AppInteraction.tv,
        wrap: _remote,
      );
      h.backend.speedError = (_) => UnsupportedError('speed');
      await h.tools.setSpeed(1.5);
      await tester.pumpAndSettle();
      expect(h.tools.speedWorks, isFalse);
      await _open(h, 'speed');
      expect(find.byKey(const ValueKey('tv-speed-fine')), findsNothing);
      expect(_focused(), const ValueKey('tv-option-speed-1.0'));
      expect(tester.takeException(), isNull);
      await _end(tester);
    });
  });

  group('assistant', () {
    testWidgets('has a button only where there is an assistant', (
      tester,
    ) async {
      await PlayerHarness.open(tester, AppInteraction.tv);
      expect(_assistant, findsNothing);
      await _end(tester);
    });

    testWidgets('every control stays in one line of the 1280 wide design', (
      tester,
    ) async {
      final library = SeriesLibrary.season(3);
      addTearDown(library.service.close);
      final h = await PlayerHarness.open(
        tester,
        AppInteraction.tv,
        library: library.service,
        selectMedia: (
          ref,
          name, {
          entry,
          startFromBeginning = false,
          wanted,
        }) async => null,
        onAssistantPressed: () {},
      );
      await h.page.playSelection(
        SourceSelection(
          'A very long episode title that needs all the room it can get.mkv',
          PlayableStream(Uri.https('media.example.test', '/e2')),
          ref: SeriesLibrary.ref(2),
        ),
      );
      for (var i = 0; i < 5; i++) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 10)),
        );
        await tester.pump(const Duration(milliseconds: 50));
      }
      final rects = [
        for (final id in [
          'previous',
          'rewind',
          'play',
          'forward',
          'next',
          'audio',
          'subtitles',
          'speed',
          'assistant',
          'more',
        ])
          tester.getRect(find.byKey(ValueKey('tv-player-$id'))),
      ];
      for (var i = 0; i < rects.length; i++) {
        expect(rects[i].center.dy, closeTo(rects.first.center.dy, .01));
        expect(rects[i].left, greaterThanOrEqualTo(64));
        expect(rects[i].right, lessThanOrEqualTo(1280 - 64 + .01));
        if (i > 0) expect(rects[i].left, greaterThan(rects[i - 1].right));
      }
      expect(rects.last.right, closeTo(1280 - 64, .01));
      expect(tester.takeException(), isNull);
      await _end(tester);
    });

    testWidgets('opens over playback and gives its button the focus back', (
      tester,
    ) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(1280, 720);
      final library = LibraryService(sqlite3.openInMemory(), startSync: false);
      final sources = Sources();
      final backend = FakeBackend();
      addTearDown(() async {
        await tester.pumpWidget(const SizedBox());
        debugDefaultTargetPlatformOverride = null;
        tester.view.reset();
        await sources.dispose();
        library.close();
      });
      await tester.pumpWidget(
        AppExperience(
          television: true,
          child: TestApp(
            home: AppShell(
              library: library,
              sources: sources,
              backend: backend,
              pickMedia: () async => LocalMedia(Uri.file('/demo.mp4'), 'Demo'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester
          .state<PlayerPageState>(find.byType(PlayerPage, skipOffstage: false))
          .openFile();
      await tester.pumpAndSettle();
      expect(_assistant, findsOneWidget);
      tester.widget<TvAction>(_assistant).focusNode!.requestFocus();
      await tester.pump();
      await tester.sendKeyEvent(_ok);
      await tester.pumpAndSettle();
      expect(find.byType(AssistantView), findsOneWidget);

      // Far longer than the controls stay on their own.
      await tester.pump(const Duration(seconds: 30));
      await tester.pumpAndSettle();

      bool inAssistant() =>
          FocusManager.instance.primaryFocus?.context
              ?.findAncestorWidgetOfExactType<PlayerPage>() ==
          null;
      // The remote moves among the buttons of the assistant.
      final reached = <FocusNode?>{};
      for (final key in [_down, _up, _up, _right, _left, _down]) {
        await tester.sendKeyEvent(key);
        await tester.pumpAndSettle();
        expect(inAssistant(), isTrue);
        reached.add(FocusManager.instance.primaryFocus);
      }
      expect(reached.length, greaterThan(1));

      // Neither media keys nor the state of playback reach past it.
      for (final key in [
        LogicalKeyboardKey.mediaPlayPause,
        LogicalKeyboardKey.mediaFastForward,
        LogicalKeyboardKey.mediaStop,
      ]) {
        await tester.sendKeyEvent(key);
        await tester.pump();
      }
      expect(backend.value.status, PlaybackStatus.playing);
      expect(backend.seeks, isEmpty);
      expect(backend.stops, 0);
      backend.value = const PlayerSnapshot(
        status: PlaybackStatus.paused,
        duration: Duration(seconds: 60),
        canSeek: true,
      );
      await tester.pumpAndSettle();
      expect(inAssistant(), isTrue);

      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.byType(AssistantView), findsNothing);
      expect(find.byType(PlayerPage), findsOneWidget);
      expect(backend.stops, 0);
      expect(_focused(), const ValueKey('tv-player-assistant'));

      // The player has its keys again.
      await tester.sendKeyEvent(_right);
      await tester.pumpAndSettle();
      expect(_focused(), const ValueKey('tv-player-more'));
      expect(tester.takeException(), isNull);
    });

    testWidgets('leaves a focus behind also when its button went away', (
      tester,
    ) async {
      late BuildContext context;
      final h = await PlayerHarness.open(
        tester,
        AppInteraction.tv,
        wrap: (page) => _remote(
          Builder(
            builder: (inner) {
              context = inner;
              return page;
            },
          ),
        ),
        onAssistantPressed: () => Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => const Focus(autofocus: true, child: Text('page')),
          ),
        ),
      );
      final player = h.page;
      await _open(h, 'assistant');
      expect(find.text('page'), findsOneWidget);
      // The episode ran out and another media failed meanwhile.
      h.backend.fail = true;
      await player.playSelection(h.nextSelection());
      await tester.pumpAndSettle();
      Navigator.of(context).pop();
      await tester.pumpAndSettle();
      await _press(h, _down);
      expect(
        FocusManager.instance.primaryFocus?.context
            ?.findAncestorWidgetOfExactType<PlayerPage>(),
        isNotNull,
      );
      await _end(tester);
    });
  });

  group('status', () {
    testWidgets('tells what differs, without being a stop for the remote', (
      tester,
    ) async {
      final h = await PlayerHarness.open(
        tester,
        AppInteraction.tv,
        wrap: _remote,
      );
      expect(_chips, findsNothing);
      await h.tools.setSpeed(1.25);
      h.tools.setSleep(30);
      h.tools.advanceAb();
      h.tools.setRepeat(true);
      await tester.pump();
      await h.focusTv('play');
      await tester.pump();
      final labels = _labels(tester);
      expect(labels, containsAll(['1.25×', 'A-']));
      expect(labels, hasLength(4));
      final area = tester.getRect(_status);
      expect(area.right, closeTo(1280 - 64, .01));
      expect(area.top, greaterThanOrEqualTo(36));
      expect(
        find.descendant(of: _status, matching: find.byType(InkWell)),
        findsNothing,
      );
      expect(
        find.descendant(of: _status, matching: find.byType(TvAction)),
        findsNothing,
      );

      // They go and come with the controls.
      await tester.pump(const Duration(seconds: 30));
      await tester.pump(const Duration(seconds: 1));
      expect(_status, findsNothing);
      await h.press(_down);
      await tester.pump();
      expect(_labels(tester), contains('1.25×'));
      await _end(tester);
    });

    testWidgets('every one of them can be undone from the panels', (
      tester,
    ) async {
      final h = await PlayerHarness.open(
        tester,
        AppInteraction.tv,
        position: const Duration(minutes: 1),
        wrap: _remote,
      );
      await h.backend.pause();
      await h.tools.setSpeed(1.25);
      h.tools.setSleep(-1);
      h.tools.setRepeat(true);
      h.tools.advanceAb();
      await tester.pumpAndSettle();
      expect(_labels(tester), hasLength(4));

      await _open(h, 'speed');
      for (
        var i = 0;
        i < 12 && _focused() != const Key('tv-option-speed-1.0');
        i++
      ) {
        await _press(h, _up);
      }
      await _press(h, _ok);
      await _press(h, _back);
      expect(_labels(tester), hasLength(3));

      // A loop with only a start, at the very position of that start.
      await _open(h, 'more');
      await _choose(h, 'playback-menu-ab-clear');
      expect(h.tools.state.ab.phase.name, 'off');
      expect(find.byKey(const Key('playback-menu-ab-clear')), findsNothing);
      expect(_focused(), const Key('playback-menu-ab-loop'));
      await _choose(h, 'playback-menu-repeat');
      await _press(h, _back);
      expect(_labels(tester), hasLength(1));

      await _open(h, 'more');
      await _choose(h, 'playback-menu-sleep');
      for (
        var i = 0;
        i < 12 &&
            FocusManager.instance.primaryFocus?.context
                    ?.findAncestorWidgetOfExactType<PlayerMenuRow>()
                    ?.key !=
                const Key('sleep-off');
        i++
      ) {
        await _press(h, _up);
      }
      await _press(h, _ok);
      expect(h.tools.state.sleepAtEnd, isFalse);
      await _end(tester);
    });
  });
}
