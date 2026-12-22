import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/playback/models/playback_intent.dart';
import 'package:openplayx/data/files/local_media_picker.dart';
import 'package:openplayx/platform/input/tvos_remote_input.dart';
import 'package:openplayx/presentation/player/state/player_prefs.dart';
import 'package:openplayx/presentation/player/state/tv_input_mode.dart';
import 'package:openplayx/presentation/shared/adaptations/tv/remote_select.dart';
import 'package:openplayx/presentation/shared/adaptations/tv/tv_focus_guard.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx_playback/playback.dart';

import '../../support/player_harness.dart';

const _s110 = Duration(seconds: 110);
const _s120 = Duration(seconds: 120);
const _s130 = Duration(seconds: 130);
const _left = LogicalKeyboardKey.arrowLeft;
const _right = LogicalKeyboardKey.arrowRight;
const _up = LogicalKeyboardKey.arrowUp;
const _down = LogicalKeyboardKey.arrowDown;
const _ok = LogicalKeyboardKey.select;
const _back = LogicalKeyboardKey.goBack;

final _osd = find.byKey(const Key('player-osd'));

String? _focused() => FocusManager.instance.primaryFocus?.debugLabel;
bool _visible(PlayerHarness h) => h.page.controlsVisibility.value;
int _toggles(PlayerHarness h) =>
    h.log.intents(PlaybackIntentKind.playToggle).length;
PlaybackStatus _status(PlayerHarness h) => h.backend.value.status;

/// Playing at 120 s with the controls hidden by their timer.
Future<PlayerHarness> _viewing(
  WidgetTester tester, {
  PlayerPrefs prefs = const PlayerPrefs(),
  SeekBehavior seekBehavior = const SeekBehavior.after(Duration.zero),
}) async {
  final h = await PlayerHarness.open(
    tester,
    AppInteraction.tv,
    position: _s120,
    prefs: prefs,
    seekBehavior: seekBehavior,
  );
  await _hide(h);
  return h;
}

/// Longer than controls stay that the remote navigated.
Future<void> _hide(PlayerHarness h) async {
  await h.tester.pump(const Duration(seconds: 17));
  await h.tester.pump();
  expect(_visible(h), isFalse);
}

Future<void> _press(PlayerHarness h, LogicalKeyboardKey key) async {
  await h.press(key);
  await h.tester.pump();
  await h.tester.pump();
}

/// One finger step to the right on the tvOS touch surface, through the
/// app's own touch input.
Future<TvosRemoteInput> _touchInput(WidgetTester tester) async {
  const configuration = MethodChannel('flutter/tv_remote', JSONMethodCodec());
  final messenger = tester.binding.defaultBinaryMessenger;
  messenger.setMockMethodCallHandler(configuration, (_) async => null);
  addTearDown(() => messenger.setMockMethodCallHandler(configuration, null));
  final remote = TvosRemoteInput();
  addTearDown(remote.dispose);
  await remote.start();
  return remote;
}

Future<void> _swipe(WidgetTester tester, double dx, double dy) async {
  Future<void> send(String type, double x, double y) =>
      tester.binding.defaultBinaryMessenger.handlePlatformMessage(
        'flutter/tv_remote_touches',
        const JSONMessageCodec().encodeMessage({'type': type, 'x': x, 'y': y}),
        (_) {},
      );
  await send('started', 0, 0);
  await send('move', dx, dy);
  await send('ended', dx, dy);
  await tester.pump();
  await tester.pump();
}

void main() {
  test('one mode at a time, the upper layer first', () {
    TvInputMode mode({
      bool locked = false,
      bool modal = false,
      bool panel = false,
      bool scrubbing = false,
      bool controls = false,
      bool controlFocused = false,
    }) => resolveTvInputMode(
      locked: locked,
      modal: modal,
      panel: panel,
      scrubbing: scrubbing,
      controls: controls,
      controlFocused: controlFocused,
    );
    expect(mode(), TvInputMode.viewing);
    expect(mode(controls: true), TvInputMode.navigation);
    expect(mode(controlFocused: true), TvInputMode.navigation);
    expect(mode(controls: true, scrubbing: true), TvInputMode.scrubbing);
    expect(
      mode(controls: true, scrubbing: true, panel: true),
      TvInputMode.panel,
    );
    expect(mode(controls: true, panel: true, modal: true), TvInputMode.modal);
    expect(
      mode(
        locked: true,
        modal: true,
        panel: true,
        scrubbing: true,
        controls: true,
        controlFocused: true,
      ),
      TvInputMode.locked,
    );
  });

  group('viewing', () {
    for (final (key, target) in [(_right, _s130), (_left, _s110)]) {
      testWidgets('${key.debugName} jumps once, controls stay hidden', (
        tester,
      ) async {
        final h = await _viewing(tester);
        expect(h.page.tvInputMode, TvInputMode.viewing);
        await _press(h, key);
        expect(h.backend.seeks, [target]);
        expect(h.tools.position, target);
        expect(_osd, findsOneWidget);
        expect(_visible(h), isFalse);
        expect(h.page.tvInputMode, TvInputMode.viewing);
        await tester.pump(const Duration(seconds: 1));
        expect(_visible(h), isFalse);
        expect(_status(h), PlaybackStatus.playing);
      });
    }

    testWidgets('quick presses add up', (tester) async {
      final h = await _viewing(
        tester,
        seekBehavior: const SeekBehavior.after(Duration(milliseconds: 500)),
      );
      for (final key in [_right, _right, _right, _left]) {
        await h.press(key);
        await tester.pump(const Duration(milliseconds: 80));
      }
      expect(h.tools.position, const Duration(seconds: 140));
      await tester.pump(const Duration(seconds: 1));
      expect(h.backend.value.position, const Duration(seconds: 140));
      expect(_visible(h), isFalse);
      await tester.pump(const Duration(seconds: 1));
    });

    testWidgets(
      'an arrow held briefly jumps once, its repeats and release add nothing',
      (tester) async {
        final h = await _viewing(tester);
        await h.keyDown(_right);
        for (var i = 0; i < 9; i++) {
          await h.keyRepeat(_right);
          await tester.pump(const Duration(milliseconds: 50));
        }
        await h.keyUp(_right);
        await tester.pump();
        expect(h.backend.seeks, [_s130]);
        expect(_visible(h), isFalse);
        // The next press counts again.
        await _press(h, _right);
        expect(h.backend.seeks, hasLength(2));
        await tester.pump(const Duration(seconds: 1));
      },
    );

    for (final key in [_ok, LogicalKeyboardKey.enter]) {
      testWidgets('${key.debugName} pauses once, then resumes', (tester) async {
        final h = await _viewing(tester);
        await h.keyDown(key);
        await tester.pump();
        await tester.pump();
        // Still held while the controls and their play button appear.
        await h.keyRepeat(key);
        await h.keyRepeat(key);
        await h.keyUp(key);
        await tester.pump();
        expect(_status(h), PlaybackStatus.paused);
        expect(_toggles(h), 1);
        expect(h.log.of(InteractionEvent.pause), hasLength(1));
        expect(_visible(h), isTrue);
        expect(
          find.byKey(const ValueKey('tv-player-play')).hitTestable(),
          findsOneWidget,
        );
        expect(_focused(), 'tv-player-play');
        await tester.pump(const Duration(seconds: 10));
        expect(_visible(h), isTrue, reason: 'paused media keeps its entry');

        await _press(h, key);
        expect(_status(h), PlaybackStatus.playing);
        expect(_toggles(h), 2);
        expect(h.log.of(InteractionEvent.play), hasLength(1));
        expect(h.backend.seeks, isEmpty);
        await tester.pump(const Duration(seconds: 3));
        expect(_visible(h), isFalse);
        await _press(h, key);
        expect(_status(h), PlaybackStatus.paused);
        expect(_toggles(h), 3);
      });
    }

    testWidgets('a pause from elsewhere also offers play', (tester) async {
      final h = await _viewing(tester);
      await h.backend.pause();
      await tester.pump();
      await tester.pump();
      expect(_visible(h), isTrue);
      expect(_focused(), 'tv-player-play');
      await _press(h, _ok);
      expect(_status(h), PlaybackStatus.playing);
      await tester.pump(const Duration(seconds: 3));
    });

    testWidgets('paused with the controls closed: OK still resumes', (
      tester,
    ) async {
      final h = await _viewing(tester);
      await _press(h, _ok);
      await _press(h, _back);
      expect(_visible(h), isFalse);
      expect(h.exits, 0);
      await _press(h, _right);
      expect(h.backend.seeks, [_s130]);
      expect(_status(h), PlaybackStatus.paused);
      await _press(h, _ok);
      expect(_status(h), PlaybackStatus.playing);
      expect(_toggles(h), 2);
      await tester.pump(const Duration(seconds: 3));
    });

    for (final key in [_up, _down]) {
      testWidgets('${key.debugName} shows the controls and focuses play', (
        tester,
      ) async {
        final h = await _viewing(tester);
        await h.keyDown(key);
        await tester.pump();
        await tester.pump();
        expect(_visible(h), isTrue);
        expect(_focused(), 'tv-player-play');
        expect(h.page.tvInputMode, TvInputMode.navigation);
        // The key that opened the controls does not walk through them.
        await h.keyRepeat(key);
        await h.keyRepeat(key);
        await h.keyUp(key);
        await tester.pump();
        expect(_focused(), 'tv-player-play');
        expect(h.backend.seeks, isEmpty);
        expect(_toggles(h), 0);
        await tester.pump(const Duration(seconds: 3));
      });
    }

    testWidgets('media that cannot seek shows the controls instead', (
      tester,
    ) async {
      final h = await _viewing(tester);
      h.backend.report(canSeek: false);
      await tester.pump();
      await _press(h, _right);
      expect(h.backend.seeks, isEmpty);
      expect(_osd, findsNothing);
      expect(_visible(h), isTrue);
      expect(_focused(), 'tv-player-play');
      await _hide(h);
      await _press(h, _ok);
      expect(_status(h), PlaybackStatus.paused);
    });

    testWidgets('buffering neither blocks jumps nor pausing', (tester) async {
      final h = await _viewing(tester);
      h.backend.report(isBuffering: true);
      await tester.pump();
      await _press(h, _right);
      expect(h.backend.seeks, [_s130]);
      expect(_visible(h), isFalse);
      await _press(h, _ok);
      expect(_status(h), PlaybackStatus.paused);
      expect(_toggles(h), 1);
      await tester.pump(const Duration(seconds: 1));
    });

    testWidgets('ended media asks before it starts over', (tester) async {
      final h = await _viewing(tester);
      h.backend.report(
        status: PlaybackStatus.ended,
        position: const Duration(minutes: 10),
      );
      await tester.pump();
      await tester.pump();
      expect(_visible(h), isTrue);
      expect(_focused(), 'tv-player-play');
      await _press(h, _back);
      for (final key in [_ok, _right]) {
        await _press(h, key);
        expect(_visible(h), isTrue);
        expect(_status(h), PlaybackStatus.ended);
        expect(h.backend.seeks, isEmpty);
        await _press(h, _back);
      }
      await _press(h, _ok);
      await _press(h, _ok);
      expect(_status(h), PlaybackStatus.playing);
      await tester.pump(const Duration(seconds: 3));
    });
  });

  group('navigation', () {
    testWidgets('left and right only move the focus', (tester) async {
      final h = await _viewing(tester);
      await _press(h, _down);
      await _press(h, _right);
      expect(_focused(), 'tv-player-forward');
      await _press(h, _left);
      await _press(h, _left);
      expect(_focused(), 'tv-player-rewind');
      expect(h.backend.seeks, isEmpty);
      expect(_toggles(h), 0);
      await _press(h, _ok);
      expect(h.backend.seeks, [_s110], reason: 'OK presses what is focused');
      await tester.pump(const Duration(seconds: 3));
    });

    testWidgets('timeline: preview 0 seeks, OK 1, Back 0', (tester) async {
      final h = await _viewing(tester);
      await _press(h, _down);
      await _press(h, _down);
      expect(_focused(), 'tv-player-seek');
      await _press(h, _right);
      await _press(h, _right);
      expect(h.page.tvInputMode, TvInputMode.scrubbing);
      expect(h.backend.seeks, isEmpty);
      await _press(h, _back);
      expect(h.backend.seeks, isEmpty);
      expect(h.page.tvInputMode, TvInputMode.navigation);
      expect(_focused(), 'tv-player-seek');

      await _press(h, _right);
      await _press(h, _ok);
      expect(h.backend.seeks, [_s130]);
      await _press(h, _ok);
      expect(h.backend.seeks, [_s130]);
      expect(_toggles(h), 0);
      await tester.pump(const Duration(seconds: 3));
    });

    testWidgets('a panel keeps every key from the player', (tester) async {
      final h = await _viewing(tester);
      await _press(h, _down);
      await h.focusTv('speed');
      await _press(h, _ok);
      expect(h.page.tvInputMode, TvInputMode.panel);
      for (final key in [_right, _left, _down, _down, _up, _right]) {
        await _press(h, key);
        expect(
          find.ancestor(
            of: find.byWidget(
              FocusManager.instance.primaryFocus!.context!.widget,
            ),
            matching: find.byKey(const ValueKey('tv-panel-speed')),
          ),
          findsOneWidget,
        );
      }
      expect(h.backend.seeks, isEmpty);
      expect(_toggles(h), 0);
      expect(_status(h), PlaybackStatus.playing);
      await _press(h, _back);
      expect(_focused(), 'tv-player-speed');
      await tester.pump(const Duration(seconds: 3));
    });

    testWidgets('Back closes one layer per press', (tester) async {
      final h = await _viewing(tester);
      await _press(h, _down);
      await _press(h, _down);
      await _press(h, _right);
      await h.keyDown(_back);
      await h.keyRepeat(_back);
      await h.keyUp(_back);
      await tester.pump();
      expect(h.page.tvInputMode, TvInputMode.navigation);
      await h.focusTv('speed');
      await _press(h, _ok);
      await _press(h, _back);
      expect(h.page.tvInputMode, TvInputMode.navigation);
      expect(_visible(h), isTrue);
      await _press(h, _back);
      expect(h.page.tvInputMode, TvInputMode.viewing);
      expect(h.exits, 0);
      // Closing the controls by hand is the same state as their timer.
      await _press(h, _right);
      expect(h.backend.seeks, [_s130]);
      expect(_visible(h), isFalse);
      await _press(h, _back);
      expect(h.exits, 1);
      await tester.pump(const Duration(seconds: 1));
    });
  });

  testWidgets('the retry button of a failed jump stays in reach', (
    tester,
  ) async {
    final h = await _viewing(
      tester,
      seekBehavior: SeekBehavior.fails(StateError('x')),
    );
    await _press(h, _right);
    expect(find.byKey(const Key('player-osd-retry')), findsOneWidget);
    expect(_visible(h), isFalse);
    await _press(h, _up);
    expect(_focused(), 'tv-player-play');
    await _press(h, _up);
    expect(_focused(), 'tv-player-retry');
    // The controls leave, the focused button stays and owns the keys.
    await _hide(h);
    expect(_focused(), 'tv-player-retry');
    expect(h.page.tvInputMode, TvInputMode.navigation);
    h.backend.seekBehavior = const SeekBehavior.after(Duration.zero);
    await _press(h, _ok);
    expect(h.backend.seeks, [_s130, _s130]);
    expect(_toggles(h), 0);
    expect(_status(h), PlaybackStatus.playing);
    await tester.pump(const Duration(seconds: 1));
    // And the player takes them back.
    await _press(h, _right);
    expect(h.backend.seeks, hasLength(3));
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('from the focused retry button an arrow opens the controls', (
    tester,
  ) async {
    final h = await _viewing(
      tester,
      seekBehavior: SeekBehavior.fails(StateError('x')),
    );
    await _press(h, _right);
    await _press(h, _up);
    await _press(h, _up);
    await _hide(h);
    await _press(h, _right);
    expect(h.backend.seeks, [_s130]);
    expect(_visible(h), isTrue);
    expect(_focused(), 'tv-player-play');
    await tester.pump(const Duration(seconds: 10));
  });

  testWidgets('an error owns the remote', (tester) async {
    final h = await _viewing(tester);
    h.backend.report(status: PlaybackStatus.error);
    await tester.pump();
    await tester.pump();
    expect(h.page.tvInputMode, TvInputMode.modal);
    final back = find.byKey(const ValueKey('player-error-back'));
    bool focused() => Focus.of(
      tester.element(find.descendant(of: back, matching: find.byType(Text))),
    ).hasFocus;
    expect(focused(), isTrue, reason: 'the error takes the focus');
    for (final key in [_right, _left, _up, _down]) {
      await _press(h, key);
      expect(focused(), isTrue);
    }
    expect(h.backend.seeks, isEmpty);
    expect(_toggles(h), 0);
    expect(h.exits, 0);
    await _press(h, LogicalKeyboardKey.enter);
    expect(h.exits, 1, reason: 'the focused button gets the key');
    expect(_toggles(h), 0);
  });

  testWidgets('a failed title can be retried and then controlled', (
    tester,
  ) async {
    final h = await PlayerHarness.open(tester, AppInteraction.tv);
    h.backend.fail = true;
    await h.page.openDroppedFile(LocalMedia(Uri.file('/demo.mp4'), 'Demo'));
    await tester.pumpAndSettle();
    expect(h.page.tvInputMode, TvInputMode.modal);
    final retry = find.byKey(const ValueKey('player-retry'));
    expect(
      find.descendant(
        of: retry,
        matching: find.byWidget(
          FocusManager.instance.primaryFocus!.context!.widget,
        ),
      ),
      findsOneWidget,
      reason: 'the error takes the focus as it appears',
    );
    h.backend.fail = false;
    await _press(h, _ok);
    await tester.pumpAndSettle();
    expect(retry, findsNothing);
    expect(_status(h), PlaybackStatus.playing);
    expect(_toggles(h), 0);
    await _hide(h);
    await _press(h, _right);
    expect(h.backend.seeks, hasLength(1));
    expect(_visible(h), isFalse);
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('inside the app’s remote handling a key still acts once', (
    tester,
  ) async {
    final h = await PlayerHarness.open(
      tester,
      AppInteraction.tv,
      position: _s120,
      wrap: (page) => RemoteSelectAsEnter(child: TvFocusGuard(child: page)),
    );
    await _hide(h);
    await _press(h, _right);
    expect(h.backend.seeks, [_s130]);
    expect(_visible(h), isFalse);
    await _press(h, _ok);
    expect(_toggles(h), 1);
    expect(_status(h), PlaybackStatus.paused);
    expect(_focused(), 'tv-player-play');
    await _press(h, _ok);
    expect(_toggles(h), 2);
    await _hide(h);
    await _press(h, _down);
    expect(_focused(), 'tv-player-play');
    await _press(h, _right);
    expect(_focused(), 'tv-player-forward');
    h.backend.report(status: PlaybackStatus.error);
    await tester.pump();
    await tester.pump();
    await _press(h, _down);
    await _press(h, _ok);
    expect(h.exits, 1, reason: 'the button of the error card gets OK');
    expect(_toggles(h), 2);
    expect(h.backend.seeks, [_s130]);
  });

  group('touch surface', () {
    for (final (name, dx, dy) in [
      ('right', .3, .0),
      ('left', -.3, .0),
      ('up', .0, -.4),
    ]) {
      testWidgets('a swipe $name shows the controls, it never seeks', (
        tester,
      ) async {
        final h = await _viewing(tester);
        await _touchInput(tester);
        await _swipe(tester, dx, dy);
        expect(h.backend.seeks, isEmpty);
        expect(_osd, findsNothing);
        expect(_visible(h), isTrue);
        expect(_focused(), 'tv-player-play');
        await _hide(h);
        // A press of the same remote is still a jump.
        await _press(h, _right);
        expect(h.backend.seeks, [_s130]);
        expect(_visible(h), isFalse);
        await tester.pump(const Duration(seconds: 1));
      });
    }

    testWidgets('a held touch or unknown arrow never becomes a hold', (
      tester,
    ) async {
      final h = await _viewing(tester);
      final remote = await _touchInput(tester);
      await _swipe(tester, .3, 0);
      await tester.pump(const Duration(seconds: 3));
      expect(h.backend.seeks, isEmpty);
      await _hide(h);
      remote.dispose();
      debugTvosRemote = true;
      addTearDown(() => debugTvosRemote = null);
      await h.keyDown(_right);
      for (var i = 0; i < 60; i++) {
        await tester.pump(const Duration(milliseconds: 50));
        await h.keyRepeat(_right);
      }
      await h.keyUp(_right);
      expect(h.backend.seeks, isEmpty);
      expect(_focused(), 'tv-player-play');
    });

    testWidgets('circling the surface never seeks, also after it stops', (
      tester,
    ) async {
      final h = await _viewing(tester);
      await _touchInput(tester);
      Future<void> send(String type, double x, double y) =>
          tester.binding.defaultBinaryMessenger.handlePlatformMessage(
            'flutter/tv_remote_touches',
            const JSONMessageCodec().encodeMessage({
              'type': type,
              'x': x,
              'y': y,
            }),
            (_) {},
          );
      await send('started', .8, 0);
      for (var i = 1; i <= 72; i++) {
        final angle = i * math.pi / 18;
        final x = .8 * math.cos(angle), y = .8 * math.sin(angle);
        await send('loc', x, -y);
        await send('move', x, y);
        await tester.pump(const Duration(milliseconds: 16));
      }
      final focused = _focused();
      await tester.pump(const Duration(seconds: 2));
      expect(_focused(), focused);
      await send('cancelled', .8, 0);
      await tester.pump(const Duration(seconds: 2));
      expect(_focused(), focused);
      expect(h.backend.seeks, isEmpty);
      expect(_toggles(h), 0);
    });

    testWidgets('touch turned off leaves every button at work', (tester) async {
      debugTvosRemote = true;
      addTearDown(() => debugTvosRemote = null);
      final h = await _viewing(tester);
      await _touchInput(tester);
      await _press(h, _right);
      expect(h.backend.seeks, [_s130]);
      expect(_visible(h), isFalse);
      await _press(h, _ok);
      expect(_status(h), PlaybackStatus.paused);
      await _press(h, _ok);
      await _hide(h);
      await _press(h, _down);
      expect(_focused(), 'tv-player-play');
      await _press(h, _right);
      expect(_focused(), 'tv-player-forward');
      await _press(h, _back);
      expect(_visible(h), isFalse);
      expect(h.backend.seeks, [_s130]);
      await tester.pump(const Duration(seconds: 3));
    });

    testWidgets('swipes navigate visible controls', (tester) async {
      final h = await _viewing(tester);
      await _touchInput(tester);
      await _swipe(tester, .3, 0);
      await _swipe(tester, .3, 0);
      expect(_focused(), 'tv-player-forward');
      expect(h.backend.seeks, isEmpty);
      await tester.pump(const Duration(seconds: 3));
    });

    testWidgets('arrows of unknown origin only show the controls', (
      tester,
    ) async {
      final h = await _viewing(tester);
      // tvOS before the engine stopped making keys from touches itself.
      debugTvosRemote = true;
      addTearDown(() => debugTvosRemote = null);
      await _press(h, _right);
      expect(h.backend.seeks, isEmpty);
      expect(_visible(h), isTrue);
      expect(_focused(), 'tv-player-play');
      await _hide(h);
      await _press(h, _ok);
      expect(_status(h), PlaybackStatus.paused, reason: 'OK is always a press');
      await _press(h, _ok);
      await _hide(h);
      final remote = await _touchInput(tester);
      await _press(h, _right);
      expect(h.backend.seeks, [_s130]);
      expect(_visible(h), isFalse);
      remote.dispose();
      await _press(h, _right);
      expect(h.backend.seeks, [_s130]);
      expect(_visible(h), isTrue);
      await tester.pump(const Duration(seconds: 3));
    });
  });

  testWidgets('turned off, every key first shows the controls', (tester) async {
    final h = await _viewing(
      tester,
      prefs: const PlayerPrefs(tvDirectControl: false),
    );
    for (final key in [_left, _right, _ok, _up, _down]) {
      await _press(h, key);
      expect(_visible(h), isTrue);
      expect(_focused(), 'tv-player-play');
      expect(h.backend.seeks, isEmpty);
      expect(_toggles(h), 0);
      await _hide(h);
    }
    // As before, a held arrow goes on through the controls.
    await h.keyDown(_right);
    await tester.pump();
    await tester.pump();
    await h.keyRepeat(_right);
    await h.keyUp(_right);
    await tester.pump();
    expect(_focused(), 'tv-player-forward');
    expect(h.backend.seeks, isEmpty);
    await tester.pump(const Duration(seconds: 3));
  });

  testWidgets('other media: the first press counts for it', (tester) async {
    final h = await _viewing(tester);
    await _press(h, _right);
    await h.openNext();
    await _hide(h);
    h.backend.seeks.clear();
    await _press(h, _right);
    expect(h.backend.seeks, [_s130]);
    expect(h.backend.session, 2);
    await tester.pump(const Duration(seconds: 1));
  });
}
