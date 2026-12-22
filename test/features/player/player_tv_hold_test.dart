import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/playback/models/playback_intent.dart';
import 'package:openplayx/presentation/player/state/player_prefs.dart';
import 'package:openplayx/presentation/player/state/tv_input_mode.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx_playback/playback.dart';

import '../../support/player_harness.dart';

const _start = Duration(minutes: 60);
const _left = LogicalKeyboardKey.arrowLeft;
const _right = LogicalKeyboardKey.arrowRight;
const _up = LogicalKeyboardKey.arrowUp;
const _down = LogicalKeyboardKey.arrowDown;
const _ok = LogicalKeyboardKey.select;
const _back = LogicalKeyboardKey.goBack;
const _play = LogicalKeyboardKey.mediaPlay;
const _pause = LogicalKeyboardKey.mediaPause;
const _playPause = LogicalKeyboardKey.mediaPlayPause;
const _forward = LogicalKeyboardKey.mediaFastForward;
const _rewind = LogicalKeyboardKey.mediaRewind;

String? _focused() => FocusManager.instance.primaryFocus?.debugLabel;
bool _visible(PlayerHarness h) => h.page.controlsVisibility.value;
PlaybackStatus _status(PlayerHarness h) => h.backend.value.status;
int _count(PlayerHarness h, PlaybackIntentKind kind) =>
    h.log.intents(kind).length;
int _jumps(PlayerHarness h) => _count(h, PlaybackIntentKind.seek);
int _toggles(PlayerHarness h) => _count(h, PlaybackIntentKind.playToggle);

/// Seconds between the start and the position the player goes to.
int _moved(PlayerHarness h) => (h.tools.position - _start).inSeconds;

/// Two hours of media, playing at one hour, with hidden controls.
Future<PlayerHarness> _viewing(
  WidgetTester tester, {
  PlayerPrefs prefs = const PlayerPrefs(),
  SeekBehavior seekBehavior = const SeekBehavior.after(Duration.zero),
  Duration position = _start,
}) async {
  final h = await PlayerHarness.open(
    tester,
    AppInteraction.tv,
    position: position,
    duration: const Duration(hours: 2),
    prefs: prefs,
    seekBehavior: seekBehavior,
  );
  await tester.pump(const Duration(seconds: 3));
  await tester.pump();
  expect(h.page.tvInputMode, TvInputMode.viewing);
  return h;
}

Future<void> _press(PlayerHarness h, LogicalKeyboardKey key) async {
  await h.press(key);
  await h.tester.pump();
  await h.tester.pump();
}

/// Time passes with [key] held, sending a repeat [every] so often.
Future<void> _hold(
  PlayerHarness h,
  LogicalKeyboardKey key,
  int milliseconds, {
  int? every,
}) async {
  for (var at = 10; at <= milliseconds; at += 10) {
    await h.tester.pump(const Duration(milliseconds: 10));
    if (every != null && at % every == 0) await h.keyRepeat(key);
  }
}

/// Longer than anything that could still be going on.
Future<void> _expectStopped(PlayerHarness h) async {
  final jumps = _jumps(h), position = h.tools.position;
  await h.tester.pump(const Duration(seconds: 1));
  await h.tester.pump(const Duration(seconds: 20));
  expect(_jumps(h), jumps);
  expect(h.tools.position, position);
}

void main() {
  group('controls the viewer navigates', () {
    for (final key in [_up, _down]) {
      testWidgets('after ten idle seconds an arrow still moves the focus '
          '(${key.debugName})', (tester) async {
        final h = await _viewing(tester);
        await _press(h, key);
        expect(_focused(), 'tv-player-play');
        await tester.pump(const Duration(seconds: 10));
        await tester.pump();
        expect(_visible(h), isTrue);
        await _press(h, _right);
        expect(_focused(), 'tv-player-forward');
        await tester.pump(const Duration(seconds: 10));
        await _press(h, _left);
        expect(_focused(), 'tv-player-play');
        expect(h.backend.seeks, isEmpty);
      });
    }

    testWidgets('they leave a playing picture in the end', (tester) async {
      final h = await _viewing(tester);
      await _press(h, _down);
      await _press(h, _right);
      await tester.pump(const Duration(seconds: 14));
      expect(_visible(h), isTrue);
      await tester.pump(const Duration(seconds: 2));
      expect(_visible(h), isFalse);
      expect(h.page.tvInputMode, TvInputMode.viewing);
      await tester.pump(const Duration(seconds: 1));
      await _press(h, _right);
      expect(_moved(h), 10);
    });

    testWidgets('an arrow meant for controls that just left brings them back', (
      tester,
    ) async {
      final h = await _viewing(tester);
      await _press(h, _down);
      await tester.pump(const Duration(seconds: 14));
      expect(_visible(h), isTrue);
      await tester.pump(const Duration(milliseconds: 1100));
      expect(_visible(h), isFalse);
      await h.keyDown(_right);
      await _hold(h, _right, 1000, every: 50);
      await h.keyUp(_right);
      expect(h.backend.seeks, isEmpty);
      expect(_visible(h), isTrue);
      expect(_focused(), 'tv-player-play');
      // Closing them by hand is no accident.
      await _press(h, _back);
      await _press(h, _right);
      expect(_moved(h), 10);
      expect(_visible(h), isFalse);
    });

    testWidgets('resuming means watching: they leave soon', (tester) async {
      final h = await _viewing(tester);
      await _press(h, _ok);
      expect(_status(h), PlaybackStatus.paused);
      await _press(h, _right);
      await _press(h, _left);
      await tester.pump(const Duration(seconds: 60));
      expect(_visible(h), isTrue);
      await _press(h, _ok);
      expect(_status(h), PlaybackStatus.playing);
      await tester.pump(const Duration(seconds: 3));
      expect(_visible(h), isFalse);
    });

    testWidgets('after a panel the time starts again', (tester) async {
      final h = await _viewing(tester);
      await _press(h, _down);
      await h.focusTv('speed');
      await _press(h, _ok);
      await tester.pump(const Duration(seconds: 60));
      expect(h.page.tvInputMode, TvInputMode.panel);
      await _press(h, _back);
      await tester.pump(const Duration(seconds: 10));
      await _press(h, _left);
      expect(h.backend.seeks, isEmpty);
      expect(h.page.tvInputMode, TvInputMode.navigation);
      await tester.pump(const Duration(seconds: 16));
      expect(_visible(h), isFalse);
    });

    testWidgets('other media starts with the short time', (tester) async {
      final h = await _viewing(tester);
      await _press(h, _down);
      await h.openNext();
      await tester.pump(const Duration(seconds: 3));
      expect(_visible(h), isFalse);
    });
  });

  group('a held arrow', () {
    for (final (key, sign) in [(_right, 1), (_left, -1)]) {
      for (final every in [null, 30, 80, 200, 330, 1000]) {
        testWidgets('${key.debugName}, repeats: $every ms', (tester) async {
          final h = await _viewing(tester);
          await h.keyDown(key);
          expect(_moved(h), 10 * sign, reason: 'at once');
          await _hold(h, key, 490, every: every);
          expect(_jumps(h), 1);
          await _hold(h, key, 10, every: every);
          expect(_jumps(h), 2);
          expect(_moved(h), 40 * sign);
          await _hold(h, key, 2550, every: every);
          // 500, 700, … 2900 ms.
          expect(_jumps(h), 1 + 13);
          expect(_moved(h), (10 + 13 * 30) * sign);
          await h.keyUp(key);
          await tester.pump();
          await _expectStopped(h);
          expect(h.backend.value.position, h.tools.position);
          expect(_moved(h), (10 + 13 * 30) * sign);
          expect(_visible(h), isFalse);
          expect(_status(h), PlaybackStatus.playing);
        });
      }
    }

    testWidgets('never steps twice within 200 ms', (tester) async {
      final h = await _viewing(tester);
      await h.keyDown(_right);
      await _hold(h, _right, 4000, every: 20);
      await h.keyUp(_right);
      final at = [for (final e in h.log.intents(PlaybackIntentKind.seek)) e.at];
      for (var i = 1; i < at.length; i++) {
        expect(
          at[i] - at[i - 1],
          greaterThanOrEqualTo(const Duration(milliseconds: 200)),
        );
      }
      await _expectStopped(h);
    });

    testWidgets('released before the threshold: one jump', (tester) async {
      final h = await _viewing(tester);
      await h.keyDown(_right);
      await _hold(h, _right, 480, every: 50);
      await h.keyUp(_right);
      await _expectStopped(h);
      expect(_jumps(h), 1);
      expect(_moved(h), 10);
    });

    testWidgets('a slow engine gets one seek at a time and the last target', (
      tester,
    ) async {
      final h = await _viewing(
        tester,
        seekBehavior: const SeekBehavior.after(
          Duration(milliseconds: 1500),
          accept: Duration(milliseconds: 1200),
        ),
      );
      await h.keyDown(_right);
      await _hold(h, _right, 3000, every: 50);
      await h.keyUp(_right);
      const target = 10 + 13 * 30;
      expect(_moved(h), target);
      expect(h.backend.maxInFlight, 1);
      expect(h.backend.seeks.length, lessThan(5));
      await tester.pump(const Duration(seconds: 5));
      expect(h.backend.seeks.last, _start + const Duration(seconds: target));
      expect(h.backend.value.position, h.backend.seeks.last);
      await _expectStopped(h);
    });

    testWidgets('the other direction starts over', (tester) async {
      final h = await _viewing(tester);
      await h.keyDown(_right);
      await _hold(h, _right, 1000);
      expect(_moved(h), 10 + 3 * 30);
      await h.keyDown(_left);
      expect(_moved(h), 90);
      // The release of the first key does not end the second hold.
      await h.keyUp(_right);
      await _hold(h, _left, 490);
      expect(_moved(h), 90);
      await _hold(h, _left, 10);
      expect(_moved(h), 60);
      await h.keyUp(_left);
      await _expectStopped(h);
    });

    testWidgets('without a release it stops by itself', (tester) async {
      final h = await _viewing(tester);
      await h.keyDown(_left);
      await tester.pump(const Duration(seconds: 1));
      for (var i = 0; i < 100; i++) {
        await tester.pump(const Duration(milliseconds: 200));
      }
      // 500 … 9900 ms; at most ten seconds.
      expect(_jumps(h), lessThanOrEqualTo(1 + 48));
      await _expectStopped(h);
      await h.keyUp(_left);
      final before = _moved(h);
      await _press(h, _right);
      expect(_moved(h), before + 10);
    });

    testWidgets('repeats that end without a release stop it sooner', (
      tester,
    ) async {
      final h = await _viewing(tester);
      await h.keyDown(_right);
      await _hold(h, _right, 1000, every: 50);
      for (var i = 0; i < 15; i++) {
        await tester.pump(const Duration(milliseconds: 200));
      }
      // Two seconds after the last repeat.
      expect(_jumps(h), lessThanOrEqualTo(1 + 13));
      // What still arrives is not a new press.
      await h.keyRepeat(_right);
      await _expectStopped(h);
      await h.keyUp(_right);
    });

    testWidgets('repeats keep it going', (tester) async {
      final h = await _viewing(tester, position: Duration.zero);
      await h.keyDown(_right);
      await _hold(h, _right, 15000, every: 100);
      expect(h.tools.position.inSeconds, 10 + 73 * 30);
      await h.keyUp(_right);
      await _expectStopped(h);
    });

    for (final (key, position, end) in [
      (_right, const Duration(minutes: 119), const Duration(hours: 2)),
      (_left, const Duration(minutes: 1), Duration.zero),
    ]) {
      testWidgets('${key.debugName} ends at the edge', (tester) async {
        final h = await _viewing(tester, position: position);
        await h.keyDown(key);
        await _hold(h, key, 3000, every: 50);
        // 10, 40, 60.
        expect(_jumps(h), 3);
        expect(h.tools.position, end);
        await h.keyUp(key);
        await _expectStopped(h);
      });
    }

    testWidgets('a failed seek ends it', (tester) async {
      final h = await _viewing(
        tester,
        seekBehavior: SeekBehavior.fails(StateError('x')),
      );
      await h.keyDown(_right);
      await _hold(h, _right, 3000, every: 50);
      expect(_jumps(h), 1);
      expect(find.byKey(const Key('player-osd-retry')), findsOneWidget);
      await h.keyUp(_right);
      await _expectStopped(h);
    });

    final cancels = <String, Future<void> Function(PlayerHarness h)>{
      'the app goes to the background': (h) async {
        for (final state in [
          AppLifecycleState.inactive,
          AppLifecycleState.hidden,
          AppLifecycleState.paused,
        ]) {
          h.tester.binding.handleAppLifecycleStateChanged(state);
        }
        addTearDown(() {
          for (final state in [
            AppLifecycleState.hidden,
            AppLifecycleState.inactive,
            AppLifecycleState.resumed,
          ]) {
            h.tester.binding.handleAppLifecycleStateChanged(state);
          }
        });
      },
      'the window loses the input': (h) async {
        h.tester.binding.handleAppLifecycleStateChanged(
          AppLifecycleState.inactive,
        );
        addTearDown(
          () => h.tester.binding.handleAppLifecycleStateChanged(
            AppLifecycleState.resumed,
          ),
        );
      },
      'the focus moves': (h) async {
        FocusManager.instance.primaryFocus!.unfocus();
        await h.tester.pump();
      },
      'a page covers the player': (h) async {
        final navigator = Navigator.of(
          h.tester.element(find.byType(Focus).last),
        );
        navigator.push(
          PageRouteBuilder<void>(
            pageBuilder: (_, _, _) => const SizedBox.expand(),
          ),
        );
        await h.tester.pump();
        await h.tester.pump(const Duration(milliseconds: 20));
      },
      'OK pauses': (h) => _press(h, _ok),
      'Up shows the controls': (h) => _press(h, _up),
      'playback pauses from elsewhere': (h) async {
        await h.backend.pause();
        await h.tester.pump();
      },
      'playback fails': (h) async {
        h.backend.report(status: PlaybackStatus.error);
        await h.tester.pump();
      },
      'other media opens': (h) => h.openNext(),
      'the player leaves': (h) async {
        await h.tester.pumpWidget(const SizedBox());
      },
    };
    for (final MapEntry(key: name, value: cancel) in cancels.entries) {
      testWidgets('stops as $name', (tester) async {
        final h = await _viewing(tester);
        await h.keyDown(_right);
        await _hold(h, _right, 1000, every: 50);
        expect(_jumps(h), 4);
        await cancel(h);
        // The key is still held.
        await _hold(h, _right, 3000, every: 50);
        expect(_jumps(h), 4);
        expect(_toggles(h), name == 'OK pauses' ? 1 : 0);
        await h.keyUp(_right);
        await tester.pump(const Duration(seconds: 20));
        expect(_jumps(h), 4);
      });
    }

    testWidgets('turned off: it only shows and walks the controls', (
      tester,
    ) async {
      final h = await _viewing(
        tester,
        prefs: const PlayerPrefs(tvDirectControl: false),
      );
      await h.keyDown(_right);
      await _hold(h, _right, 3000, every: 100);
      await h.keyUp(_right);
      expect(h.backend.seeks, isEmpty);
      expect(_visible(h), isTrue);
      expect(_focused(), isNot('player-keyboard'));
      await _expectStopped(h);
    });

    testWidgets('in the controls it moves the focus only', (tester) async {
      final h = await _viewing(tester);
      await _press(h, _down);
      for (final key in [_right, _left]) {
        await h.keyDown(key);
        await _hold(h, key, 3000, every: 50);
        await h.keyUp(key);
      }
      await h.focusTv('speed');
      await _press(h, _ok);
      for (final key in [_right, _left]) {
        await h.keyDown(key);
        await _hold(h, key, 3000, every: 50);
        await h.keyUp(key);
      }
      expect(h.page.tvInputMode, TvInputMode.panel);
      expect(h.log.intents(PlaybackIntentKind.seek), isEmpty);
      expect(h.backend.seeks, isEmpty);
    });
  });

  testWidgets('a held arrow on the timeline previews at most 5 steps/s', (
    tester,
  ) async {
    final h = await _viewing(tester);
    await _press(h, _down);
    await h.focusTv('seek');
    await h.keyDown(_right);
    await _hold(h, _right, 2000, every: 20);
    await h.keyUp(_right);
    // One press, then repeats at 20, 220, … 1820 ms.
    final previews = h.log.intents(PlaybackIntentKind.seekPreview).toList();
    expect(previews, hasLength(1 + 10));
    expect(
      previews.last.target,
      _start + const Duration(seconds: 10 + 10 * 30),
    );
    expect(h.backend.seeks, isEmpty);
    await _press(h, _back);
    expect(h.backend.seeks, isEmpty);
  });

  testWidgets('a held OK boosts once and never toggles', (tester) async {
    final h = await _viewing(tester);
    await h.keyDown(_ok);
    await tester.pump();
    expect(_toggles(h), 0);
    await _hold(h, _ok, 3000, every: 50);
    await h.keyUp(_ok);
    await tester.pump(const Duration(seconds: 1));
    expect(_toggles(h), 0);
    expect(_status(h), PlaybackStatus.playing);
    expect(_count(h, PlaybackIntentKind.boostStart), 1);
    expect(_count(h, PlaybackIntentKind.boostEnd), 1);
    expect(h.backend.seeks, isEmpty);
  });

  group('media keys', () {
    for (final direct in [true, false]) {
      testWidgets('fast forward and rewind act in every state '
          '(direct control: $direct)', (tester) async {
        final h = await _viewing(
          tester,
          prefs: PlayerPrefs(tvDirectControl: direct),
        );
        await _press(h, _forward);
        expect(_moved(h), 30);
        expect(_visible(h), isFalse);
        await _press(h, _rewind);
        expect(_moved(h), 0);

        await _press(h, _down);
        await _press(h, _forward);
        expect(_moved(h), 30);
        expect(_focused(), 'tv-player-play');

        await h.focusTv('speed');
        await _press(h, _ok);
        await _press(h, _rewind);
        expect(_moved(h), 0);
        expect(h.page.tvInputMode, TvInputMode.panel);
        await _press(h, _back);

        // They seek for real and drop what was only previewed.
        await h.focusTv('seek');
        await _press(h, _right);
        expect(h.page.tvInputMode, TvInputMode.scrubbing);
        await _press(h, _forward);
        expect(_moved(h), 30);
        expect(h.page.tvInputMode, TvInputMode.navigation);
        expect(_jumps(h), 5);
        expect(_toggles(h), 0);
      });
    }

    testWidgets('held over the video they go on, elsewhere they do not', (
      tester,
    ) async {
      final h = await _viewing(tester);
      await h.keyDown(_forward);
      await _hold(h, _forward, 1000, every: 50);
      await h.keyUp(_forward);
      await _expectStopped(h);
      expect(_moved(h), 30 + 3 * 30);
      await _press(h, _down);
      await h.keyDown(_rewind);
      await _hold(h, _rewind, 1000, every: 50);
      await h.keyUp(_rewind);
      await _expectStopped(h);
      expect(_moved(h), 90);
    });

    testWidgets('nothing to seek in: ignored', (tester) async {
      final h = await _viewing(tester);
      h.backend.report(canSeek: false);
      await tester.pump();
      await _press(h, _forward);
      expect(h.backend.seeks, isEmpty);
      expect(_visible(h), isFalse);
      expect(_status(h), PlaybackStatus.playing);
    });

    testWidgets('Play and Pause go one way, Play/Pause toggles', (
      tester,
    ) async {
      final h = await _viewing(tester);
      Future<void> press(LogicalKeyboardKey key) async {
        await _press(h, key);
        await tester.pump(const Duration(milliseconds: 500));
      }

      await press(_play);
      expect(_status(h), PlaybackStatus.playing);
      expect(_toggles(h), 0);
      await press(_pause);
      await press(_pause);
      expect(_status(h), PlaybackStatus.paused);
      expect(_toggles(h), 1);
      await press(_play);
      await press(_play);
      expect(_status(h), PlaybackStatus.playing);
      expect(_toggles(h), 2);
      await press(_playPause);
      expect(_status(h), PlaybackStatus.paused);
      await press(_playPause);
      expect(_status(h), PlaybackStatus.playing);
      expect(_toggles(h), 4);
      await tester.pump(const Duration(seconds: 3));
      expect(_visible(h), isFalse, reason: 'playing again');
    });

    // The tvOS engine turns MPRemoteCommandCenter commands into the same
    // keys as a press of the button; one press can arrive both ways.
    for (final (first, second) in [
      (_playPause, _playPause),
      (_playPause, _play),
      (_pause, _playPause),
      (_pause, _pause),
    ]) {
      testWidgets('one press reported twice counts once '
          '(${first.debugName}, ${second.debugName})', (tester) async {
        final h = await _viewing(tester);
        await h.press(first);
        await tester.pump(const Duration(milliseconds: 60));
        await h.press(second);
        await tester.pump();
        expect(_toggles(h), 1);
        expect(_status(h), PlaybackStatus.paused);
        // The next press is one again.
        await tester.pump(const Duration(milliseconds: 400));
        await _press(h, _playPause);
        expect(_toggles(h), 2);
        expect(_status(h), PlaybackStatus.playing);
      });
    }

    testWidgets('separate Pause and Play keys never swallow each other', (
      tester,
    ) async {
      final h = await _viewing(tester);
      await h.press(_pause);
      await tester.pump(const Duration(milliseconds: 100));
      await h.press(_play);
      await tester.pump();
      expect(_status(h), PlaybackStatus.playing);
      expect(_toggles(h), 2);
    });

    testWidgets('the system paused already: Pause changes nothing', (
      tester,
    ) async {
      final h = await _viewing(tester);
      await h.backend.pause();
      await tester.pump();
      await _press(h, _pause);
      expect(_status(h), PlaybackStatus.paused);
      expect(_toggles(h), 0);
      expect(h.log.of(InteractionEvent.pause), hasLength(1));
    });

    testWidgets('Stop pauses at the start', (tester) async {
      final h = await _viewing(tester);
      await h.keyDown(LogicalKeyboardKey.mediaStop);
      await _hold(h, LogicalKeyboardKey.mediaStop, 1000, every: 50);
      await h.keyUp(LogicalKeyboardKey.mediaStop);
      await tester.pump();
      expect(_status(h), PlaybackStatus.paused);
      expect(h.backend.seeks, [Duration.zero]);
      expect(h.log.of(InteractionEvent.pause), hasLength(1));
      expect(h.exits, 0);
      expect(_focused(), 'tv-player-play');
    });

    testWidgets('no tracks: audio and subtitle keys say so', (tester) async {
      final h = await _viewing(tester);
      for (final key in [
        LogicalKeyboardKey.mediaAudioTrack,
        LogicalKeyboardKey.closedCaptionToggle,
      ]) {
        await _press(h, key);
        await tester.pump();
        expect(find.byKey(const Key('player-osd')), findsOneWidget);
        await tester.pump(const Duration(seconds: 2));
        expect(find.byKey(const Key('player-osd')), findsNothing);
      }
      expect(_visible(h), isFalse);
      expect(h.backend.seeks, isEmpty);
    });

    testWidgets('Next and Previous have nothing to do but stay here', (
      tester,
    ) async {
      final h = await _viewing(tester);
      for (final key in [
        LogicalKeyboardKey.mediaTrackNext,
        LogicalKeyboardKey.mediaTrackPrevious,
        _playPause,
        _forward,
      ]) {
        // Unhandled, Android would pass them on to other media apps.
        expect(await tester.sendKeyDownEvent(key), isTrue);
        expect(await tester.sendKeyUpEvent(key), isTrue);
        await tester.pump();
      }
      expect(h.backend.opened, hasLength(1));
      expect(h.exits, 0);
      expect(_moved(h), 30);
    });

    testWidgets('an error keeps them from the player', (tester) async {
      final h = await _viewing(tester);
      h.backend.report(status: PlaybackStatus.error);
      await tester.pump();
      for (final key in [_forward, _playPause, LogicalKeyboardKey.mediaStop]) {
        await _press(h, key);
      }
      expect(h.backend.seeks, isEmpty);
      expect(_toggles(h), 0);
      expect(h.log.of(InteractionEvent.pause), isEmpty);
    });
  });
}
