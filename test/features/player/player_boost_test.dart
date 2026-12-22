import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/playback/models/playback_intent.dart';
import 'package:openplayx/capabilities/playback/models/playback_tools_state.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/presentation/player/player_page.dart';
import 'package:openplayx/presentation/player/state/player_prefs.dart';
import 'package:openplayx/presentation/player/state/tv_input_mode.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx_playback/playback.dart';

import '../../support/player_harness.dart';

const _ms = Duration(milliseconds: 1);
const _ok = LogicalKeyboardKey.select;
const _touch = AppInteraction.mobile;
const _mouse = AppInteraction.desktop;
const _tv = AppInteraction.tv;
final _osd = find.byKey(const Key('player-osd'));
const _failed = '调整失败，请重试。';

extension on PlayerHarness {
  bool get boosting => tools.state.boosting;

  /// What the engine took last; its snapshot forgets that when it stops.
  double get real => backend.speeds.last;
  PlaybackStatus get status => backend.value.status;
  int count(PlaybackIntentKind kind) => log.intents(kind).length;
  int get toggles => count(PlaybackIntentKind.playToggle);
  Offset get spot => videoAt(.3, .3);

  Future<HarnessPointer> down([Offset? at]) => pointerDown(
    at ?? spot,
    kind: defaultTargetPlatform == TargetPlatform.macOS
        ? PointerDeviceKind.mouse
        : PointerDeviceKind.touch,
  );

  /// Holds the bare video long enough for a boost.
  Future<HarnessPointer> hold([Offset? at]) async {
    final pointer = await down(at);
    await tester.pump(_ms * 550);
    return pointer;
  }

  /// Whatever was still due happened; the engine plays at [speed].
  Future<void> expectSettled(double speed) async {
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(seconds: 40));
    await tester.pump();
    expect(boosting, isFalse);
    expect(real, speed);
    expect(tools.state.speed, speed);
  }
}

Future<PlayerHarness> _open(
  WidgetTester tester,
  AppInteraction interaction, {
  double speed = 1,
  PlayerPrefs prefs = const PlayerPrefs(),
}) async {
  final h = await PlayerHarness.open(
    tester,
    interaction,
    position: const Duration(minutes: 2),
    duration: const Duration(hours: 2),
    prefs: prefs,
  );
  if (speed != 1) {
    expect(await h.tools.setSpeed(speed), speed);
    await tester.pump();
  }
  if (interaction == _tv) {
    await tester.pump(const Duration(seconds: 3));
    await tester.pump();
    expect(h.page.tvInputMode, TvInputMode.viewing);
  }
  h.backend.speedRequests.clear();
  return h;
}

void _lifecycle(PlayerHarness h, List<AppLifecycleState> states) {
  for (final state in states) {
    h.tester.binding.handleAppLifecycleStateChanged(state);
  }
}

void main() {
  test('boost speed: 2×, one above from 2× on, never past the maximum', () {
    for (final (speed, boost) in [
      (0.25, 2.0),
      (1.0, 2.0),
      (1.95, 2.0),
      (2.0, 3.0),
      (2.35, 3.35),
      (3.0, 4.0),
      (3.5, 4.0),
      (4.0, 4.0),
    ]) {
      expect(boostSpeed(speed), boost, reason: '$speed');
    }
  });

  for (final interaction in [_touch, _mouse]) {
    group(interaction.name, () {
      for (final (speed, boost) in [
        (1.0, 2.0),
        (1.5, 2.0),
        (2.0, 3.0),
        (3.5, 4.0),
      ]) {
        testWidgets('$speed → $boost → $speed', (tester) async {
          final h = await _open(tester, interaction, speed: speed);
          final press = await h.hold();
          expect(h.real, boost);
          expect(h.tools.state.speed, speed);
          expect(_osd, findsOneWidget);
          expect(find.textContaining(formatSpeed(boost)), findsWidgets);
          await press.up();
          await tester.pump();
          expect(h.real, speed);
          expect(h.backend.speedRequests, [boost, speed]);
          expect(h.status, PlaybackStatus.playing);
          await h.expectSettled(speed);
          expect(h.backend.speedRequests, [boost, speed]);
          expect(h.toggles, 0);
        });
      }

      testWidgets('at the maximum there is nothing to boost', (tester) async {
        final h = await _open(tester, interaction, speed: 4);
        final press = await h.hold();
        expect(h.boosting, isFalse);
        await press.up();
        await h.expectSettled(4);
        expect(h.backend.speedRequests, isEmpty);
        expect(h.status, PlaybackStatus.playing);
      });

      for (final status in [
        PlaybackStatus.paused,
        PlaybackStatus.opening,
        PlaybackStatus.ended,
      ]) {
        testWidgets('nothing happens while ${status.name}', (tester) async {
          final h = await _open(tester, interaction);
          h.backend.report(status: status);
          await tester.pump();
          final press = await h.hold();
          expect(h.boosting, isFalse);
          await press.up();
          await h.expectSettled(1);
          expect(h.backend.speedRequests, isEmpty);
          expect(h.status, status);
          expect(h.toggles, 0);
        });
      }

      testWidgets('turned off: a long press does nothing', (tester) async {
        final h = await _open(
          tester,
          interaction,
          prefs: const PlayerPrefs(holdToBoost: false),
        );
        final press = await h.hold();
        await press.up();
        await h.expectSettled(1);
        expect(h.backend.speedRequests, isEmpty);
        expect(h.toggles, 0);
      });

      final ends = <String, Future<void> Function(PlayerHarness h)>{
        'inactive': (h) async {
          _lifecycle(h, [AppLifecycleState.inactive]);
          addTearDown(() => _lifecycle(h, [AppLifecycleState.resumed]));
        },
        'other media': (h) => h.openNext(),
        'stop': (h) => h.page.stopPlayback(),
        'exit': (h) async {
          h.page.handleBack();
        },
        'a page on top': (h) async {
          Navigator.of(h.tester.element(find.byType(PlayerPage))).push(
            PageRouteBuilder<void>(
              opaque: false,
              transitionDuration: Duration.zero,
              pageBuilder: (_, _, _) => const SizedBox.expand(),
            ),
          );
          await h.tester.pump();
        },
        'pause from elsewhere': (h) => h.backend.pause(),
        'the end': (h) async => h.backend.report(status: PlaybackStatus.ended),
        'an error': (h) async => h.backend.report(status: PlaybackStatus.error),
        'another speed': (h) async => h.tools.setSpeed(1.5),
        'a cancelled pointer': (_) async {},
        'a second pointer': (h) async {
          final second = await h.pointerDown(h.videoAt(.6, .3));
          await h.tester.pump();
          expect(h.boosting, isFalse);
          await second.up();
        },
      };
      for (final MapEntry(key: name, value: end) in ends.entries) {
        testWidgets('ends with $name', (tester) async {
          final h = await _open(tester, interaction, speed: 1.5);
          final press = await h.hold();
          expect(h.real, 2);
          name == 'a cancelled pointer' ? await press.cancel() : await end(h);
          await tester.pump();
          await tester.pump();
          expect(h.boosting, isFalse);
          expect(h.real, 1.5);
          // The rest of the press does nothing.
          if (name != 'a cancelled pointer') {
            await press.moveBy(const Offset(0, -80));
            await tester.pump();
            expect(h.tools.state.speed, 1.5);
            await press.up();
          }
          await h.expectSettled(1.5);
          expect(h.toggles, 0);
        });
      }

      testWidgets('leaving the player leaves nothing behind', (tester) async {
        final h = await _open(tester, interaction, speed: 1.5);
        final press = await h.hold();
        await tester.pumpWidget(const SizedBox());
        await press.up();
        await tester.pump(const Duration(minutes: 1));
        expect(tester.takeException(), isNull);
      });
    });
  }

  group('commands', () {
    testWidgets('slow: a quick release still ends at the old speed', (
      tester,
    ) async {
      final h = await _open(tester, _touch, speed: 1.5);
      h.backend.speedDelay = _ms * 700;
      final press = await h.hold();
      expect(h.boosting, isTrue);
      expect(h.real, 1.5);
      await press.up();
      expect(h.boosting, isFalse);
      await tester.pump(_ms * 700);
      expect(h.real, 2);
      await tester.pump(_ms * 700);
      expect(h.real, 1.5);
      await h.expectSettled(1.5);
      expect(h.backend.speedRequests, [2, 1.5]);
    });

    testWidgets('slow: many presses do not pile up', (tester) async {
      final h = await _open(tester, _touch, speed: 1.5);
      h.backend.speedDelay = const Duration(seconds: 3);
      for (var i = 0; i < 6; i++) {
        final press = await h.hold();
        await press.up();
        await tester.pump(_ms * 20);
      }
      await h.expectSettled(1.5);
      expect(h.backend.maxSpeedsInFlight, 1);
      expect(h.backend.speedRequests.length, lessThanOrEqualTo(4));
      expect(h.backend.speedRequests.last, 1.5);
    });

    for (final error in [StateError('x'), UnsupportedError('speed')]) {
      testWidgets('${error.runtimeType}: no boost, a message, the old speed', (
        tester,
      ) async {
        final h = await _open(tester, _touch, speed: 1.5);
        h.backend.speedError = (speed) => speed == 1.5 ? null : error;
        final press = await h.hold();
        expect(h.boosting, isFalse);
        expect(find.text(_failed), findsOneWidget);
        await press.moveBy(const Offset(0, -80));
        await press.up();
        await h.expectSettled(1.5);
        expect(find.text(_failed), findsNothing);
        expect(h.status, PlaybackStatus.playing);
      });
    }

    testWidgets('slow failure after a lock: back to the old speed', (
      tester,
    ) async {
      final h = await _open(tester, _touch, speed: 1.5);
      h.backend
        ..speedDelay = _ms * 500
        ..speedError = (speed) => speed == 2 ? StateError('x') : null;
      final press = await h.hold();
      await press.moveBy(const Offset(0, -80));
      expect(h.tools.state.speed, 2);
      await press.up();
      await tester.pump(_ms * 500);
      expect(h.tools.state.speed, 1.5);
      expect(find.text(_failed), findsOneWidget);
      await h.expectSettled(1.5);
    });

    testWidgets('a failed release is tried again', (tester) async {
      final h = await _open(tester, _touch, speed: 1.5);
      final press = await h.hold();
      var failures = 1;
      h.backend.speedError = (_) => failures-- > 0 ? StateError('x') : null;
      await press.up();
      await tester.pump();
      expect(h.real, 1.5);
      expect(find.text(_failed), findsNothing);
      await h.expectSettled(1.5);
    });

    testWidgets('a release that cannot work shows the real speed', (
      tester,
    ) async {
      final h = await _open(tester, _touch, speed: 1.5);
      final press = await h.hold();
      h.backend.speedError = (_) => StateError('x');
      await press.up();
      await tester.pump();
      expect(find.text(_failed), findsOneWidget);
      await h.expectSettled(2);
      h.backend.speedError = null;
      expect(await h.tools.setSpeed(1), 1);
      await h.expectSettled(1);
    });

    testWidgets('other media keeps the chosen speed', (tester) async {
      final h = await _open(tester, _touch, speed: 1.5);
      h.backend.speedDelay = _ms * 300;
      final press = await h.hold();
      final opening = h.page.playSelection(h.nextSelection());
      for (var i = 0; i < 6; i++) {
        await tester.pump(_ms * 300);
      }
      await opening;
      await press.up();
      await h.expectSettled(1.5);
      expect(h.backend.session, 2);
    });

    testWidgets('a stream that reconnects goes on at the chosen speed', (
      tester,
    ) async {
      final h = await _open(tester, _touch, speed: 1.5);
      await h.page.playSelection(
        SourceSelection(
          'stream',
          PlayableStream(
            Uri.https('media.example.test', '/stream'),
            fallback: () async =>
                PlayableStream(Uri.https('media.example.test', '/again')),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final press = await h.hold();
      expect(h.real, 2);
      h.backend.report(status: PlaybackStatus.error);
      await tester.pump(_ms);
      await tester.pump(_ms);
      expect(h.backend.opened.last.path, '/again');
      expect(h.status, PlaybackStatus.playing);
      expect(h.backend.value.speed, 1.5);
      await press.up();
      await h.expectSettled(1.5);
      expect(find.text(_failed), findsNothing);
    });

    testWidgets('media that cannot change speed plays at 1× anyway', (
      tester,
    ) async {
      final h = await _open(tester, _touch, speed: 1.5);
      h.backend.speedError = (_) => UnsupportedError('speed');
      await h.backend.stop();
      h.backend.report();
      await h.page.playSelection(h.nextSelection());
      await tester.pump();
      expect(h.page.controller.state.error, isNull);
      expect(h.status, PlaybackStatus.playing);
      expect(h.tools.state.speed, 1);
      expect(find.text(_failed), findsOneWidget);
      await tester.pump(const Duration(seconds: 5));
    });

    testWidgets('an engine that starts over gets the speed again', (
      tester,
    ) async {
      final h = await _open(tester, _touch, speed: 1.5);
      h.backend.value = const PlayerSnapshot(status: PlaybackStatus.opening);
      await tester.pump();
      h.backend.value = const PlayerSnapshot(
        status: PlaybackStatus.playing,
        duration: Duration(minutes: 1),
        canSeek: true,
      );
      await tester.pump();
      expect(h.backend.value.speed, 1.5);
      await h.expectSettled(1.5);
    });
  });

  group('touch', () {
    for (final (speed, locked) in [(1.0, 2.0), (3.5, 4.0)]) {
      testWidgets('swiping up locks $speed at $locked', (tester) async {
        final h = await _open(tester, _touch, speed: speed);
        final press = await h.hold();
        await press.moveBy(const Offset(0, -80));
        await tester.pump();
        expect(find.textContaining('已锁定'), findsOneWidget);
        await press.up();
        await h.expectSettled(locked);
        expect(clampSpeed(locked), locked);
        // Again: one above, up to the maximum.
        final again = await h.hold();
        await again.moveBy(const Offset(0, -80));
        await again.up();
        await h.expectSettled(boostSpeed(locked));
        expect(h.tools.state.speed, lessThanOrEqualTo(maxSpeed));
      });
    }

    testWidgets('screen edges and system gesture areas do not boost', (
      tester,
    ) async {
      tester.view.systemGestureInsets = const FakeViewPadding(right: 60);
      final h = await _open(tester, _touch);
      await tester.pump(const Duration(seconds: 5));
      final size = tester.view.physicalSize;
      for (final at in [
        Offset(10, size.height / 3),
        Offset(size.width - 50, size.height / 3),
        Offset(size.width / 3, 8),
        Offset(size.width / 3, size.height - 8),
      ]) {
        final press = await h.hold(at);
        expect(h.boosting, isFalse, reason: '$at');
        await press.up();
      }
      final press = await h.hold(Offset(size.width - 70, size.height / 3));
      expect(h.boosting, isTrue);
      await press.up();
      await h.expectSettled(1);
      expect(h.backend.speedRequests, [2, 1]);
    });

    testWidgets('controls, two fingers, pinches and swipes come first', (
      tester,
    ) async {
      final h = await _open(tester, _touch);
      for (final control in [
        find.byKey(const ValueKey('player-more')),
        h.seekBar,
      ]) {
        final press = await h.hold(tester.getCenter(control));
        expect(h.boosting, isFalse);
        await press.cancel();
        await tester.pump();
      }
      // Two resting fingers.
      var a = await h.down();
      var b = await h.down(h.videoAt(.6, .3));
      await tester.pump(_ms * 600);
      expect(h.boosting, isFalse);
      await b.up();
      await a.up();
      await tester.pump();
      // A pinch.
      a = await h.down();
      b = await h.down(h.videoAt(.6, .3));
      await a.moveBy(const Offset(-60, 0));
      await b.moveBy(const Offset(60, 0));
      await tester.pump(_ms * 600);
      await b.up();
      await a.up();
      await tester.pump();
      // Swipes that pause on the way.
      for (final way in const [Offset(40, 0), Offset(0, 40)]) {
        final swipe = await h.down();
        await swipe.moveBy(way);
        await swipe.moveBy(way);
        await tester.pump(_ms * 600);
        expect(h.boosting, isFalse);
        await swipe.up();
        await tester.pump();
      }
      await h.expectSettled(1);
      expect(h.backend.speedRequests, isEmpty);
    });

    testWidgets('locked: nothing', (tester) async {
      final h = await _open(tester, _touch);
      await h.tap(find.byKey(const ValueKey('player-more')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('锁定'));
      await tester.pumpAndSettle();
      final press = await h.hold();
      expect(h.boosting, isFalse);
      await press.up();
      await tester.pump(const Duration(seconds: 5));
      expect(h.backend.speedRequests, isEmpty);
    });

    testWidgets('a panel ends it', (tester) async {
      final h = await _open(tester, _touch);
      final press = await h.hold();
      await h.tap(find.byKey(const ValueKey('player-more')));
      await tester.pumpAndSettle();
      expect(h.boosting, isFalse);
      expect(h.real, 1);
      await press.up();
      await tester.pump();
      expect(find.byKey(const Key('panel-more')), findsOneWidget);
    });
  });

  testWidgets('desktop: a panel or two pointers do not boost', (tester) async {
    final h = await _open(tester, _mouse);
    final a = await h.pointerDown(h.spot);
    final b = await h.pointerDown(h.videoAt(.6, .3));
    await tester.pump(_ms * 600);
    expect(h.boosting, isFalse);
    await a.up();
    await b.up();
    await h.expectSettled(1);
    expect(h.backend.speedRequests, isEmpty);
  });

  group('tv', () {
    testWidgets('a short OK toggles once, on the release', (tester) async {
      final h = await _open(tester, _tv);
      await h.keyDown(_ok);
      await tester.pump(_ms * 440);
      expect(h.toggles, 0);
      await h.keyUp(_ok);
      await tester.pump();
      expect(h.toggles, 1);
      expect(h.status, PlaybackStatus.paused);
      await tester.pump(const Duration(seconds: 1));
      expect(h.backend.speedRequests, isEmpty);
      expect(h.count(PlaybackIntentKind.boostStart), 0);
    });

    for (final repeats in [true, false]) {
      testWidgets('5 s of OK boost, repeats: $repeats', (tester) async {
        final h = await _open(tester, _tv, speed: 1.5);
        await h.keyDown(_ok);
        await tester.pump(_ms * 440);
        expect(h.boosting, isFalse);
        await tester.pump(_ms * 10);
        await tester.pump();
        expect(h.boosting, isTrue);
        expect(h.real, 2);
        expect(_osd, findsOneWidget);
        for (var i = 0; i < 91; i++) {
          await tester.pump(_ms * 50);
          if (repeats) await h.keyRepeat(_ok);
        }
        expect(h.real, 2);
        expect(h.page.controlsVisibility.value, isFalse);
        await h.keyUp(_ok);
        await tester.pump();
        expect(h.real, 1.5);
        await h.expectSettled(1.5);
        expect(h.toggles, 0);
        expect(h.status, PlaybackStatus.playing);
        expect(h.page.controlsVisibility.value, isFalse);
      });
    }

    testWidgets('a lost release ends the boost; the next OK acts at once', (
      tester,
    ) async {
      final h = await _open(tester, _tv);
      await h.keyDown(_ok);
      await tester.pump(const Duration(seconds: 29));
      expect(h.boosting, isTrue);
      await tester.pump(const Duration(seconds: 1));
      await tester.pump();
      expect(h.boosting, isFalse);
      expect(h.real, 1);
      expect(h.toggles, 0);
      // Android makes up the missing release when the key comes again.
      HardwareKeyboard.instance.handleKeyEvent(
        const KeyUpEvent(
          physicalKey: PhysicalKeyboardKey.select,
          logicalKey: _ok,
          timeStamp: Duration.zero,
          synthesized: true,
        ),
      );
      await h.keyDown(_ok);
      expect(h.toggles, 1);
      await h.keyUp(_ok);
      await tester.pump();
      expect(h.status, PlaybackStatus.paused);
      expect(h.toggles, 1);
    });

    testWidgets('paused: holding OK does not play, a short OK does', (
      tester,
    ) async {
      final h = await _open(tester, _tv);
      await h.press(_ok);
      await tester.pump();
      await tester.pump();
      expect(h.status, PlaybackStatus.paused);
      for (final hidden in [false, true]) {
        if (hidden) {
          await h.keyDown(LogicalKeyboardKey.goBack);
          await h.keyUp(LogicalKeyboardKey.goBack);
          await tester.pump();
          expect(h.page.tvInputMode, TvInputMode.viewing);
        }
        await h.keyDown(_ok);
        await tester.pump(const Duration(seconds: 2));
        await h.keyUp(_ok);
        await tester.pump();
        expect(h.status, PlaybackStatus.paused, reason: 'hidden: $hidden');
      }
      await h.keyDown(_ok);
      await h.keyUp(_ok);
      await tester.pump();
      expect(h.status, PlaybackStatus.playing);
      expect(h.backend.speedRequests, isEmpty);
      await h.expectSettled(1);
    });

    for (final (name, prefs) in [
      ('direct control off', const PlayerPrefs(tvDirectControl: false)),
      ('boost off', const PlayerPrefs(holdToBoost: false)),
    ]) {
      testWidgets('$name: OK acts on the press', (tester) async {
        final h = await _open(tester, _tv, prefs: prefs);
        await h.keyDown(_ok);
        await tester.pump();
        expect(h.toggles, prefs.tvDirectControl ? 1 : 0);
        expect(h.page.controlsVisibility.value, isTrue);
        await tester.pump(const Duration(seconds: 2));
        await h.keyUp(_ok);
        expect(h.backend.speedRequests, isEmpty);
        expect(h.boosting, isFalse);
        await h.expectSettled(1);
      });
    }

    testWidgets('at 4× and without speed control OK acts on the press', (
      tester,
    ) async {
      var h = await _open(tester, _tv, speed: 4);
      await h.keyDown(_ok);
      expect(h.toggles, 1);
      await h.keyUp(_ok);
      await tester.pump(const Duration(seconds: 1));
      await tester.pumpWidget(const SizedBox());

      h = await _open(tester, _tv);
      h.backend.speedError = (speed) =>
          speed == 1 ? null : UnsupportedError('speed');
      await h.keyDown(_ok);
      await tester.pump(_ms * 500);
      await tester.pump();
      expect(find.text(_failed), findsOneWidget);
      expect(h.boosting, isFalse);
      await h.keyUp(_ok);
      expect(h.toggles, 0);
      await h.keyDown(_ok);
      expect(h.toggles, 1);
      await h.keyUp(_ok);
      await h.expectSettled(1);
    });

    final ends = <String, Future<void> Function(PlayerHarness h)>{
      'another key': (h) => h.keyDown(LogicalKeyboardKey.arrowUp),
      'the background': (h) async {
        _lifecycle(h, [AppLifecycleState.inactive, AppLifecycleState.hidden]);
        addTearDown(
          () => _lifecycle(h, [
            AppLifecycleState.inactive,
            AppLifecycleState.resumed,
          ]),
        );
      },
      'a lost focus': (h) async {
        FocusManager.instance.primaryFocus!.unfocus();
        await h.tester.pump();
      },
      'a pause': (h) => h.backend.pause(),
      'an error': (h) async => h.backend.report(status: PlaybackStatus.error),
      'other media': (h) => h.openNext(),
      'stop': (h) => h.page.stopPlayback(),
    };
    for (final MapEntry(key: name, value: end) in ends.entries) {
      for (final held in [true, false]) {
        testWidgets('$name ends ${held ? 'a boost' : 'a press'}', (
          tester,
        ) async {
          final h = await _open(tester, _tv, speed: 1.5);
          await h.keyDown(_ok);
          await tester.pump(_ms * (held ? 1000 : 200));
          expect(h.boosting, held);
          await end(h);
          await tester.pump();
          await tester.pump();
          expect(h.boosting, isFalse);
          expect(h.real, 1.5);
          await tester.pump(const Duration(seconds: 1));
          await h.keyUp(_ok);
          await h.expectSettled(1.5);
          expect(h.toggles, 0);
          expect(h.count(PlaybackIntentKind.boostStart), held ? 1 : 0);
        });
      }
    }

    testWidgets('leaving while OK is held throws nothing', (tester) async {
      final h = await _open(tester, _tv);
      await h.keyDown(_ok);
      await tester.pump(const Duration(seconds: 1));
      expect(h.boosting, isTrue);
      await tester.pumpWidget(const SizedBox());
      expect(tester.takeException(), isNull);
      await h.keyUp(_ok);
      await tester.pump(const Duration(minutes: 1));
    });

    testWidgets('quick presses toggle once each', (tester) async {
      final h = await _open(tester, _tv);
      for (var i = 1; i <= 6; i++) {
        await h.keyDown(_ok);
        await tester.pump(_ms * 60);
        await h.keyUp(_ok);
        await tester.pump(_ms * 60);
        expect(h.toggles, i);
      }
      await h.expectSettled(1);
      expect(h.backend.speedRequests, isEmpty);
    });
  });
}
