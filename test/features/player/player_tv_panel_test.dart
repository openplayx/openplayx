import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/media_processing/media_processing_service.dart';
import 'package:openplayx/capabilities/media_processing/season_skip_service.dart';
import 'package:openplayx/capabilities/playback/models/playback_intent.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/presentation/player/state/tv_input_mode.dart';
import 'package:openplayx/presentation/player/widgets/player_skip_prompt.dart';
import 'package:openplayx/presentation/player/widgets/player_widgets.dart';
import 'package:openplayx/presentation/shared/adaptations/tv/remote_select.dart';
import 'package:openplayx/presentation/shared/adaptations/tv/tv_action.dart';
import 'package:openplayx/presentation/shared/adaptations/tv/tv_focus_guard.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openplayx_playback/playback.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../support/player_harness.dart';

const _left = LogicalKeyboardKey.arrowLeft;
const _right = LogicalKeyboardKey.arrowRight;
const _up = LogicalKeyboardKey.arrowUp;
const _down = LogicalKeyboardKey.arrowDown;
const _ok = LogicalKeyboardKey.select;
const _back = LogicalKeyboardKey.goBack;

const _close = 'tv-panel-close';
const _switch = 'tv-subtitle-switch';

final _skip = find.descendant(
  of: find.byType(PlayerSkipPrompt),
  matching: find.byType(TextButton),
);
final _panels = find.byWidgetPredicate(
  (w) =>
      w.key is ValueKey<String> &&
      (w.key! as ValueKey<String>).value.startsWith('tv-panel-scope-'),
);

List<PlayerAudioTrack> _audio(int count) => [
  for (var i = 0; i < count; i++) PlayerAudioTrack(id: i, name: 'Audio $i'),
];
List<PlayerSubtitleTrack> _subtitles(int count) => [
  for (var i = 0; i < count; i++)
    PlayerSubtitleTrack(id: i, name: 'Subtitle $i'),
];

FocusNode get _focus => FocusManager.instance.primaryFocus!;

/// Key of the focused option, row or control.
String? _focused() {
  Key? key = _focus.context?.findAncestorWidgetOfExactType<TvAction>()?.key;
  key ??= _focus.context?.findAncestorWidgetOfExactType<PlayerMenuRow>()?.key;
  return key is ValueKey<String> ? key.value : null;
}

/// The focused option is wholly on screen and in the list's window.
void _expectVisible(WidgetTester tester) {
  final option = find.byWidget(
    _focus.context!.findAncestorWidgetOfExactType<TvAction>()!,
  );
  final rect = tester.getRect(option);
  final list = Scrollable.maybeOf(_focus.context!, axis: Axis.vertical);
  final screen = Offset.zero & tester.view.physicalSize;
  final box = list?.context.findRenderObject() as RenderBox?;
  final window = box == null
      ? screen
      : (box.localToGlobal(Offset.zero) & box.size).intersect(screen);
  expect(window.inflate(.01).contains(rect.topLeft), isTrue, reason: '$rect');
  expect(
    window.inflate(.01).contains(rect.bottomRight),
    isTrue,
    reason: '$rect in $window',
  );
  expect(option.hitTestable(), findsOneWidget);
}

Future<void> _press(PlayerHarness h, LogicalKeyboardKey key) async {
  await h.press(key);
  await h.tester.pump();
  await h.tester.pump();
  await h.tester.pump(const Duration(milliseconds: 400));
}

Future<void> _open(PlayerHarness h, String control) async {
  await h.focusTv(control);
  await _press(h, _ok);
  expect(h.page.tvInputMode, TvInputMode.panel);
}

/// The panel took every key so far.
void _expectNothingPlayed(PlayerHarness h) {
  expect(h.backend.seeks, isEmpty);
  expect(h.log.intents(PlaybackIntentKind.playToggle), isEmpty);
  expect(h.backend.value.status, PlaybackStatus.playing);
}

Future<PlayerHarness> _player(
  WidgetTester tester, {
  int audio = 20,
  int subtitles = 20,
  Size? size,
  Widget Function(Widget)? wrap,
}) async {
  final h = await PlayerHarness.open(
    tester,
    AppInteraction.tv,
    position: const Duration(seconds: 120),
    size: size,
    wrap: wrap,
  );
  h.backend
    ..audioTracks = _audio(audio)
    ..subtitleTracks = _subtitles(subtitles);
  await h.page.controller.audio.refresh();
  await h.page.controller.subtitles.refresh();
  await tester.pump();
  return h;
}

Future<void> _end(PlayerHarness h) =>
    h.tester.pump(const Duration(seconds: 20));

void main() {
  group('opens on the current choice', () {
    for (final size in const [Size(1280, 720), Size(960, 540)]) {
      testWidgets('20 audio tracks, number 18, $size', (tester) async {
        final h = await _player(tester, size: size);
        await h.page.controller.audio.select(18);
        await _open(h, 'audio');
        expect(_focused(), 'tv-option-audio-18');
        _expectVisible(tester);
        // The whole list stays in reach, both ways.
        await _press(h, _down);
        expect(_focused(), 'tv-option-audio-19');
        _expectVisible(tester);
        for (var i = 18; i >= 0; i--) {
          await _press(h, _up);
          expect(_focused(), 'tv-option-audio-$i');
          _expectVisible(tester);
        }
        await _press(h, _up);
        expect(_focused(), _close);
        _expectVisible(tester);
        await _press(h, _down);
        expect(_focused(), 'tv-option-audio-0');
        _expectNothingPlayed(h);
        await _press(h, _back);
        expect(_focused(), 'tv-player-audio');
        await _end(h);
      });

      testWidgets('20 subtitles, number 18, $size', (tester) async {
        final h = await _player(tester, size: size);
        await h.page.controller.subtitles.choose('embedded:18');
        await _open(h, 'subtitles');
        expect(_focused(), 'tv-option-subtitle-embedded:18');
        _expectVisible(tester);
        _expectNothingPlayed(h);
        await _press(h, _back);
        expect(_focused(), 'tv-player-subtitles');
        await _end(h);
      });
    }

    testWidgets('large text still shows the current track', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final h = await _player(tester, size: const Size(960, 540));
      await h.page.controller.subtitles.choose('embedded:18');
      await _open(h, 'subtitles');
      expect(_focused(), 'tv-option-subtitle-embedded:18');
      _expectVisible(tester);
      await _end(h);
    });

    testWidgets('subtitles off, or nothing chosen: the switch', (tester) async {
      final h = await _player(tester);
      await _open(h, 'subtitles');
      expect(_focused(), _switch);
      await _press(h, _back);
      await h.page.controller.subtitles.turnOff();
      await _open(h, 'subtitles');
      expect(_focused(), _switch);
      _expectVisible(tester);
      await _end(h);
    });

    testWidgets('no tracks: a way out has the focus', (tester) async {
      final h = await _player(tester, audio: 0, subtitles: 0);
      await _open(h, 'audio');
      expect(_focused(), _close);
      await _press(h, _down);
      await _press(h, _up);
      expect(_focused(), _close);
      await _press(h, _ok);
      expect(_focused(), 'tv-player-audio');
      await _open(h, 'subtitles');
      expect(_focused(), _switch);
      // Nothing to turn on again, and the focus does not get lost over it.
      await _press(h, _ok);
      await _press(h, _ok);
      expect(h.page.controller.subtitles.state.isOff, isTrue);
      expect(_focused(), _switch);
      await _end(h);
    });

    for (final (speed, option) in [(1.5, 1.5), (1.1, 1.0), (.25, .5)]) {
      testWidgets('speed $speed: $option', (tester) async {
        final h = await _player(tester);
        await h.tools.setSpeed(speed);
        await _open(h, 'speed');
        expect(_focused(), 'tv-option-speed-$option');
        _expectVisible(tester);
        final row = tester.widget<TvAction>(
          find.byKey(ValueKey('tv-option-speed-$option')),
        );
        expect(row.selected, speed == option);
        await _press(h, _down);
        await _press(h, _ok);
        expect(h.tools.state.speed, greaterThan(option));
        expect(h.tools.state.boosting, isFalse);
        await _end(h);
      });
    }

    testWidgets('sleep and picture: their choice; more: its first row', (
      tester,
    ) async {
      final h = await _player(tester);
      await _open(h, 'more');
      expect(_focused(), 'playback-menu-speed');
      _expectVisible(tester);
      await _press(h, _down);
      expect(_focused(), 'playback-menu-sleep');
      await _press(h, _ok);
      expect(_focused(), 'sleep-off');
      await _end(h);
    });
  });

  group('tracks change while the panel is open', () {
    testWidgets('late tracks: the focus goes to the current one', (
      tester,
    ) async {
      final h = await PlayerHarness.open(tester, AppInteraction.tv);
      final listed = Completer<void>();
      h.backend
        ..audioTracks = _audio(20)
        ..tracksGate = listed.future;
      await h.page.controller.audio.select(18);
      await _open(h, 'audio');
      listed.complete();
      await tester.pumpAndSettle();
      expect(_focused(), 'tv-option-audio-18');
      _expectVisible(tester);
      await _end(h);
    });

    testWidgets('but not when the viewer moved meanwhile', (tester) async {
      final h = await _player(tester);
      await h.page.controller.audio.select(18);
      final listed = Completer<void>();
      h.backend.tracksGate = listed.future;
      await _open(h, 'audio');
      await _press(h, _up);
      await _press(h, _up);
      h.backend.audioTracks = _audio(25);
      listed.complete();
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('tv-option-audio-24')), findsOneWidget);
      expect(_focused(), 'tv-option-audio-16');
      // A choice made elsewhere marks another row, no more than that.
      await h.page.controller.audio.select(3);
      await tester.pumpAndSettle();
      expect(_focused(), 'tv-option-audio-16');
      await _end(h);
    });

    testWidgets('the focused choice goes away', (tester) async {
      final h = await _player(tester);
      await h.page.controller.audio.select(18);
      await h.page.controller.subtitles.choose('embedded:18');
      await _open(h, 'audio');
      h.backend
        ..audioTracks = _audio(10)
        ..subtitleTracks = _subtitles(10);
      await h.page.controller.audio.refresh();
      await tester.pumpAndSettle();
      expect(_focused(), 'tv-option-audio-0');
      _expectVisible(tester);
      await _press(h, _down);
      expect(_focused(), 'tv-option-audio-1');
      await _press(h, _back);
      expect(_focused(), 'tv-player-audio');

      h.backend.subtitleTracks = _subtitles(20);
      await h.page.controller.subtitles.refresh();
      await _open(h, 'subtitles');
      expect(_focused(), 'tv-option-subtitle-embedded:18');
      h.backend.subtitleTracks = _subtitles(10);
      await h.page.controller.subtitles.refresh();
      await tester.pumpAndSettle();
      expect(_focused(), _switch);
      _expectVisible(tester);
      _expectNothingPlayed(h);
      await _end(h);
    });

    testWidgets('a row the viewer moved to goes away: back to the current', (
      tester,
    ) async {
      final h = await _player(tester);
      await h.page.controller.audio.select(5);
      await _open(h, 'audio');
      for (var i = 0; i < 6; i++) {
        await _press(h, _down);
      }
      expect(_focused(), 'tv-option-audio-11');
      h.backend.audioTracks = _audio(10);
      await h.page.controller.audio.refresh();
      await tester.pumpAndSettle();
      expect(_focused(), 'tv-option-audio-5');
      _expectVisible(tester);
      await _end(h);
    });
  });

  testWidgets('the subtitle switch: one OK off, one OK the same track', (
    tester,
  ) async {
    final h = await _player(tester);
    await h.page.controller.subtitles.choose('embedded:7');
    h.backend.subtitleSelections.clear();
    await _open(h, 'subtitles');
    for (var i = 7; i >= 0; i--) {
      await _press(h, _up);
    }
    expect(_focused(), _switch);
    _expectVisible(tester);
    await _press(h, _ok);
    expect(h.page.controller.subtitles.state.isOff, isTrue);
    expect(h.backend.subtitleSelections, [null]);
    expect(_focused(), _switch);
    expect(h.page.tvInputMode, TvInputMode.panel);
    await _press(h, _ok);
    expect(h.backend.subtitleSelections, [null, 7]);
    expect(_focused(), _switch, reason: 'turning on does not move the focus');
    _expectNothingPlayed(h);
    await _end(h);
  });

  testWidgets('a held key does nothing more in the panel or behind it', (
    tester,
  ) async {
    final h = await _player(tester);
    await h.page.controller.audio.select(18);
    h.backend.audioSelections.clear();
    h.backend.speedRequests.clear();
    await h.focusTv('audio');
    Future<void> hold(LogicalKeyboardKey key) async {
      await h.keyDown(key);
      for (var i = 0; i < 20; i++) {
        await tester.pump(const Duration(milliseconds: 50));
        await h.keyRepeat(key);
      }
      await h.keyUp(key);
      await tester.pump(const Duration(milliseconds: 50));
    }

    await hold(_ok);
    expect(_panels, findsOneWidget);
    expect(h.backend.audioSelections, isEmpty);
    expect(_focused(), 'tv-option-audio-18');
    await hold(_ok);
    expect(h.backend.audioSelections, [18]);
    expect(h.tools.state.boosting, isFalse);
    expect(h.backend.speedRequests, isEmpty);
    await hold(_right);
    await hold(_left);
    await hold(_back);
    expect(_panels, findsNothing);
    expect(_focused(), 'tv-player-audio');
    expect(h.page.tvInputMode, TvInputMode.navigation);
    expect(h.exits, 0);
    // Held OK on Close closes, and does not open the panel again.
    await _press(h, _ok);
    for (var i = 0; i < 19; i++) {
      await _press(h, _up);
    }
    expect(_focused(), _close);
    await hold(_ok);
    expect(_panels, findsNothing);
    expect(_focused(), 'tv-player-audio');
    _expectNothingPlayed(h);
    await _end(h);
  });

  group('closing', () {
    testWidgets('a panel opened from more returns to its row', (tester) async {
      final h = await _player(tester);
      await _open(h, 'more');
      for (final name in ['speed', 'sleep', 'subtitles', 'audio', 'frame']) {
        final row = find.byKey(Key('playback-menu-$name'));
        for (var i = 0; i < 12 && _focused() != 'playback-menu-$name'; i++) {
          await _press(h, _down);
        }
        _expectVisible(tester);
        await _press(h, _ok);
        expect(row, findsNothing);
        await _press(h, _back);
        expect(_focused(), 'playback-menu-$name');
        _expectVisible(tester);
      }
      await _press(h, _back);
      expect(_panels, findsNothing);
      expect(_focused(), 'tv-player-more');
      // Opened by its own button, the same panel closes at once.
      await _open(h, 'speed');
      await _press(h, _back);
      expect(_panels, findsNothing);
      expect(_focused(), 'tv-player-speed');
      _expectNothingPlayed(h);
      await _end(h);
    });

    testWidgets('a choice that closes the panel closes more, too', (
      tester,
    ) async {
      final h = await _player(tester);
      await _open(h, 'more');
      await _press(h, _down);
      await _press(h, _ok);
      await _press(h, _ok);
      expect(_panels, findsNothing);
      expect(_focused(), 'tv-player-more');
      await _open(h, 'more');
      expect(_focused(), 'playback-menu-speed', reason: 'opened anew');
      await _end(h);
    });

    testWidgets('a dialog opened from more keeps the focus', (tester) async {
      final h = await _player(tester);
      await _open(h, 'more');
      for (var i = 0; i < 3; i++) {
        await _press(h, _down);
      }
      await _press(h, _ok);
      await tester.pumpAndSettle();
      expect(_panels, findsNothing);
      final route = ModalRoute.of(_focus.context!);
      expect(route, isA<PopupRoute<void>>());
      Navigator.of(_focus.context!).pop();
      await tester.pumpAndSettle();
      expect(_focused(), 'tv-player-more');
      await _end(h);
    });

    testWidgets('other media: the button works again', (tester) async {
      final h = await _player(tester);
      await _open(h, 'audio');
      await h.openNext();
      await tester.pump();
      expect(_panels, findsNothing);
      // TvFocusGuard gives the focus back to what was disabled meanwhile.
      expect(_focused(), 'tv-player-audio');
      await _press(h, _ok);
      expect(_focused(), startsWith('tv-option-audio-'));
      await _end(h);
    });

    testWidgets('the button is disabled: the player, then play', (
      tester,
    ) async {
      final h = await _player(tester);
      await _open(h, 'audio');
      h.page.controller.setBusy(true);
      await tester.pump();
      await _press(h, _back);
      expect(_panels, findsNothing);
      expect(_focus.debugLabel, 'player-keyboard');
      h.page.controller.setBusy(false);
      h.backend.report(status: PlaybackStatus.paused);
      await tester.pump();
      await tester.pump();
      expect(_focused(), 'tv-player-play');
      await _end(h);
    });

    testWidgets('an error takes over, also from an open panel', (tester) async {
      final h = await _player(tester);
      await _open(h, 'audio');
      h.backend.audioSelections.clear();
      h.backend.report(status: PlaybackStatus.error);
      await tester.pump();
      await tester.pump();
      await tester.pump();
      expect(h.page.tvInputMode, TvInputMode.modal);
      expect(_panels, findsNothing);
      final back = find.byKey(const ValueKey('player-error-back'));
      bool focused() => Focus.of(
        tester.element(find.descendant(of: back, matching: find.byType(Text))),
      ).hasFocus;
      expect(focused(), isTrue);
      await _press(h, _down);
      expect(focused(), isTrue);
      await _press(h, LogicalKeyboardKey.enter);
      expect(h.exits, 1);
      expect(h.backend.audioSelections, isEmpty);
      await _end(h);
    });

    testWidgets('an error also takes the focus from the controls', (
      tester,
    ) async {
      final h = await _player(tester);
      await h.focusTv('audio');
      h.backend.report(status: PlaybackStatus.error);
      await tester.pump();
      await tester.pump();
      final back = find.byKey(const ValueKey('player-error-back'));
      expect(
        Focus.of(
          tester.element(
            find.descendant(of: back, matching: find.byType(Text)),
          ),
        ).hasFocus,
        isTrue,
      );
      await _end(h);
    });

    testWidgets('leaving the player with a panel open is quiet', (
      tester,
    ) async {
      final h = await _player(tester);
      await h.focusTv('audio');
      await h.press(_ok);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 1));
      expect(tester.takeException(), isNull);
    });
  });

  testWidgets('inside the app’s remote handling', (tester) async {
    final h = await _player(
      tester,
      wrap: (page) => RemoteSelectAsEnter(child: TvFocusGuard(child: page)),
    );
    await h.page.controller.subtitles.choose('embedded:18');
    await _open(h, 'subtitles');
    expect(_focused(), 'tv-option-subtitle-embedded:18');
    _expectVisible(tester);
    for (var i = 17; i >= 0; i--) {
      await _press(h, _up);
      expect(_focused(), 'tv-option-subtitle-embedded:$i');
      _expectVisible(tester);
    }
    await _press(h, _up);
    await _press(h, _ok);
    expect(h.page.controller.subtitles.state.isOff, isTrue);
    await _press(h, _back);
    expect(_focused(), 'tv-player-subtitles');
    _expectNothingPlayed(h);
    await _end(h);
  });

  group('skip prompt', () {
    /// Playing at 120 s, with an intro from 100 s to 200 s.
    Future<PlayerHarness> prompted(WidgetTester tester) async {
      final db = sqlite3.openInMemory();
      final sources = SourceManager();
      final root = Directory.systemTemp.createTempSync('tv-skip-');
      addTearDown(() async {
        MediaProcessingService.current = null;
        db.close();
        await sources.dispose();
        root.deleteSync(recursive: true);
      });
      const ref = ResourceRef('test', '/episode.mkv');
      // Wholly outside the virtual time, which would stall its futures.
      await tester.runAsync(() {
        final service = MediaProcessingService(
          db: db,
          sources: sources,
          root: Future.value(root),
        );
        MediaProcessingService.current = service;
        return SeasonSkipService.of(service)
            .save(ref, const [SkipSegment('intro', 100000, 200000, 1)]);
      });
      final h = await _player(tester);
      await h.page.playSelection(
        SourceSelection(
          'episode',
          PlayableStream(Uri.https('media.example.test', '/episode')),
          ref: ref,
        ),
      );
      // Reading the interval is real file access.
      for (var i = 0; i < 20 && _skip.evaluate().isEmpty; i++) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 20)),
        );
        await tester.pump();
      }
      expect(_skip, findsOneWidget);
      return h;
    }

    FocusNode skipNode(WidgetTester tester) => Focus.of(
      tester.element(find.descendant(of: _skip, matching: find.byType(Text))),
    );

    testWidgets('never takes the focus by itself', (tester) async {
      final h = await prompted(tester);
      expect(_focused(), 'tv-player-play');
      h.backend.report(position: Duration.zero);
      await _open(h, 'audio');
      expect(_skip, findsNothing);
      h.backend.report(position: const Duration(seconds: 120));
      await tester.pump();
      await tester.pump();
      expect(_skip, findsOneWidget);
      expect(_focused(), 'tv-option-audio-0');
      for (final key in [_left, _right, _up, _down, _down]) {
        await _press(h, key);
        expect(skipNode(tester).hasFocus, isFalse);
        expect(h.page.tvInputMode, TvInputMode.panel);
      }
      expect(h.backend.seeks, isEmpty);
      await _press(h, _back);
      expect(_focused(), 'tv-player-audio');
      await _end(h);
    });

    testWidgets('OK on it skips once, whatever else is shown', (tester) async {
      final h = await prompted(tester);
      skipNode(tester).requestFocus();
      await tester.pump();
      await h.keyDown(LogicalKeyboardKey.enter);
      await h.keyRepeat(LogicalKeyboardKey.enter);
      await h.keyUp(LogicalKeyboardKey.enter);
      await tester.pump();
      expect(h.backend.seeks, [const Duration(seconds: 200)]);
      expect(h.log.intents(PlaybackIntentKind.playToggle), isEmpty);
      await tester.pump(const Duration(seconds: 1));
      expect(_skip, findsNothing);
      await _press(h, _right);
      expect(_focused(), startsWith('tv-player-'));
      await _end(h);
    });

    testWidgets('up from the controls reaches it, down leaves it', (
      tester,
    ) async {
      final h = await prompted(tester);
      expect(_focused(), 'tv-player-play');
      for (final control in ['play', 'rewind', 'more']) {
        await h.focusTv(control);
        await _press(h, _up);
        expect(skipNode(tester).hasFocus, isTrue, reason: control);
        await _press(h, _down);
        expect(_focused(), 'tv-player-play', reason: control);
      }
      // The timeline is below the controls.
      await h.focusTv('seek');
      await _press(h, _up);
      expect(skipNode(tester).hasFocus, isFalse);
      expect(_focused(), startsWith('tv-player-'));
      expect(h.backend.seeks, isEmpty);
      // Above the controls, not among them.
      expect(
        tester.getRect(_skip).bottom,
        lessThanOrEqualTo(
          tester.getRect(find.byKey(const ValueKey('tv-player-play'))).top,
        ),
      );
      await _end(h);
    });

    testWidgets('it is reached from the bare video too', (tester) async {
      final h = await prompted(tester);
      await _press(h, _back);
      expect(h.page.tvInputMode, TvInputMode.viewing);
      expect(_skip, findsOneWidget);
      await _press(h, _up);
      expect(_focused(), 'tv-player-play');
      await _press(h, _up);
      expect(skipNode(tester).hasFocus, isTrue);
      await _press(h, _ok);
      expect(h.backend.seeks, [const Duration(seconds: 200)]);
      await _end(h);
    });

    testWidgets('after skipping the controls or the player have the focus', (
      tester,
    ) async {
      final h = await prompted(tester);
      await _press(h, _up);
      await _press(h, _ok);
      expect(_skip, findsNothing);
      expect(_focused(), 'tv-player-play');
      await _press(h, _ok);
      expect(h.log.intents(PlaybackIntentKind.playToggle), hasLength(1));
      await _press(h, _ok);

      // The same once the controls are gone.
      h.backend.report(position: const Duration(seconds: 120));
      await tester.pump();
      await _press(h, _up);
      expect(skipNode(tester).hasFocus, isTrue);
      await tester.pump(const Duration(seconds: 30));
      await tester.pump();
      expect(h.page.controlsVisibility.value, isFalse);
      expect(skipNode(tester).hasFocus, isTrue);
      await _press(h, _ok);
      expect(_skip, findsNothing);
      expect(h.page.tvInputMode, TvInputMode.viewing);
      expect(_focus.debugLabel, 'player-keyboard');
      await _end(h);
    });
  });
}
