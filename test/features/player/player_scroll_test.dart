import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/playback/models/playback_intent.dart';
import 'package:openplayx/l10n/generated/app_localizations.dart';
import 'package:openplayx/presentation/player/player_page.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx_playback/playback.dart';

import '../../support/player_harness.dart';

const _up = Offset(0, -40), _down = Offset(0, 40);
const _start = Duration(minutes: 2);

Duration _s(int seconds) => Duration(seconds: seconds);
Duration _ms(int milliseconds) => Duration(milliseconds: milliseconds);

Future<PlayerHarness> _open(
  WidgetTester tester, {
  TargetPlatform platform = TargetPlatform.macOS,
  SeekBehavior seekBehavior = const SeekBehavior.after(Duration.zero),
  Size? size,
  int volume = 50,
}) async {
  final h = await PlayerHarness.open(
    tester,
    AppInteraction.desktop,
    position: _start,
    platform: platform,
    seekBehavior: seekBehavior,
    size: size,
  );
  await h.backend.setVolume(volume);
  h.backend.volumes.clear();
  await tester.pump();
  return h;
}

AppLocalizations _l(WidgetTester tester) =>
    AppLocalizations.of(tester.element(find.byType(PlayerPage)));

/// [count] wheel events, one [every] so often.
Future<void> _wheel(
  PlayerHarness h,
  Offset at,
  Offset delta, {
  int count = 1,
  Duration every = const Duration(milliseconds: 10),
}) async {
  for (var i = 0; i < count; i++) {
    await h.scroll(at, delta);
    await h.tester.pump(every);
  }
}

/// Two fingers that move by [delta] in [count] equal steps.
Future<void> _swipe(
  PlayerHarness h,
  Offset at,
  Offset delta, {
  int count = 10,
  double scale = 1,
}) async {
  final fingers = await h.trackpad(at);
  for (var i = 1; i <= count; i++) {
    await fingers.moveBy(
      delta / count.toDouble(),
      scale: 1 + (scale - 1) * i / count,
    );
    await h.tester.pump(_ms(10));
  }
  await fingers.up();
  await h.tester.pump();
}

/// Lets every message and the hide timer of the page go.
Future<void> _settle(WidgetTester tester) async {
  await tester.pump(_s(3));
  await tester.pumpAndSettle();
}

/// Scrolling on the desktop player (OPX-13): how much one gesture does, and
/// which part of the player gets it.
void main() {
  group('over the video', () {
    for (final (platform, notch) in [
      (TargetPlatform.macOS, 40.0),
      (TargetPlatform.windows, 100.0),
      (TargetPlatform.linux, 53.0),
    ]) {
      testWidgets('one notch is one step (${platform.name})', (tester) async {
        final h = await _open(tester, platform: platform);
        final at = h.videoAt(.2, .3);
        await _wheel(h, at, Offset(0, -notch));
        expect(h.backend.volumes, [55]);
        await tester.pump(_ms(300));
        await _wheel(h, at, Offset(0, notch));
        expect(h.backend.volumes, [55, 50]);
        expect(h.backend.seeks, isEmpty);
        await tester.pump(_ms(300));
        await _wheel(h, at, Offset(notch, 0));
        await tester.pump(_ms(300));
        await _wheel(h, at, Offset(-notch, 0));
        expect(h.backend.seeks, [_s(123), _s(120)]);
        expect(h.backend.volumes, hasLength(2));
        await _settle(tester);
      });
    }

    testWidgets('a notch of a scaled Windows display is one step', (
      tester,
    ) async {
      final h = await _open(tester, platform: TargetPlatform.windows);
      tester.view.devicePixelRatio = 2;
      tester.view.physicalSize = const Size(2560, 1440);
      await tester.pumpAndSettle();
      // The engine reports pixels of the display: 100 for three lines.
      await _wheel(h, h.videoAt(.2, .3), const Offset(0, -50));
      expect(h.backend.volumes, [55]);
      await _settle(tester);
    });

    testWidgets('Shift and the wheel seek, whichever axis the system reports', (
      tester,
    ) async {
      final h = await _open(tester);
      final at = h.videoAt(.2, .3);
      await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
      await _wheel(h, at, _down);
      await tester.pump(_ms(300));
      await _wheel(h, at, const Offset(40, 0));
      await tester.pump(_ms(300));
      await _wheel(h, at, _up);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
      expect(h.backend.seeks, [_s(123), _s(126), _s(123)]);
      expect(h.backend.volumes, isEmpty);
      // Released, the next notch is volume again at once.
      await _wheel(h, at, _up);
      expect(h.backend.volumes, [55]);
      await _settle(tester);
    });

    testWidgets('100 small deltas in a second do two steps, not 100', (
      tester,
    ) async {
      final h = await _open(tester);
      final at = h.videoAt(.2, .3);
      await _wheel(h, at, const Offset(1, 0), count: 100);
      expect(h.backend.seeks, [_s(123), _s(126)]);
      await tester.pump(_ms(300));
      await _wheel(h, at, const Offset(0, 1), count: 100);
      expect(h.backend.volumes, [45, 40]);
      expect(h.backend.seeks, hasLength(2));
      await _settle(tester);
    });

    testWidgets('a wheel that keeps turning stops after 20 steps', (
      tester,
    ) async {
      final h = await _open(tester);
      final at = h.videoAt(.2, .3);
      await _wheel(h, at, const Offset(120, 0), count: 100);
      expect(h.tools.position, _s(150));
      await _wheel(h, at, const Offset(120, 0), count: 1000);
      expect(h.tools.position, _s(180));
      // Turned back it answers again.
      await _wheel(h, at, const Offset(-120, 0));
      expect(h.tools.position, _s(177));
      await _settle(tester);
    });

    testWidgets('a trackpad sets the volume or seeks, by distance', (
      tester,
    ) async {
      final h = await _open(tester);
      final at = h.videoAt(.2, .3);
      // Fingers up, as on the wheel and on a phone.
      await _swipe(h, at, const Offset(6, -90));
      expect(h.backend.volumes, [55, 60]);
      await _swipe(h, at, const Offset(0, 90));
      expect(h.backend.volumes, [55, 60, 55, 50]);
      expect(h.backend.seeks, isEmpty);
      await _swipe(h, at, const Offset(90, 6));
      expect(h.backend.seeks, [_s(123), _s(126)]);
      await _swipe(h, at, const Offset(-90, 0));
      expect(h.tools.position, _s(120));
      expect(h.backend.volumes, hasLength(4));
      _expectNoClicks(h);
      await _settle(tester);
    });

    testWidgets('a long trackpad swipe is bounded and ends with the fingers', (
      tester,
    ) async {
      final h = await _open(tester);
      final at = h.videoAt(.2, .3);
      await _swipe(h, at, const Offset(10000, 0), count: 100);
      expect(h.tools.position, _s(150));
      // Windows and macOS report a stopped inertia, no movement of it.
      await tester.sendEventToBinding(
        PointerScrollInertiaCancelEvent(
          position: at,
          kind: PointerDeviceKind.trackpad,
        ),
      );
      await tester.pump(_s(2));
      expect(h.tools.position, _s(150));
      await _settle(tester);
    });

    testWidgets('a pinch neither seeks nor changes the volume', (tester) async {
      final h = await _open(tester);
      final at = h.videoAt(.2, .3);
      await _swipe(h, at, Offset.zero, scale: 2);
      await _swipe(h, at, const Offset(300, 200), scale: 1.5);
      await _swipe(h, at, const Offset(-20, 300), scale: .6);
      expect(h.backend.seeks, isEmpty);
      expect(h.backend.volumes, isEmpty);
      await _settle(tester);
    });

    testWidgets('the rest of a short swipe is not kept', (tester) async {
      final h = await _open(tester);
      final at = h.videoAt(.2, .3);
      for (var i = 0; i < 5; i++) {
        await _swipe(h, at, const Offset(30, 0));
        await _wheel(h, at, const Offset(1, 0), count: 30);
        await tester.pump(_ms(300));
      }
      expect(h.backend.seeks, isEmpty);
      await _settle(tester);
    });
  });

  group('commands', () {
    testWidgets('a slow volume command gets only the latest volume', (
      tester,
    ) async {
      final h = await _open(tester);
      final gate = Completer<void>();
      h.backend.volumeGate = gate.future;
      await _wheel(h, h.videoAt(.2, .3), _up, count: 6, every: _ms(120));
      expect(h.backend.volumes, isEmpty);
      gate.complete();
      await tester.pump();
      await tester.pump();
      expect(h.backend.volumes, [55, 80]);
      expect(h.backend.value.volume, 80);
      expect(find.text('80%'), findsWidgets);
      await _settle(tester);
    });

    testWidgets('steps build on the volume asked for, not on a late report', (
      tester,
    ) async {
      final h = await _open(tester);
      final at = h.videoAt(.2, .3);
      void report(int volume) => h.backend.value = PlayerSnapshot(
        status: PlaybackStatus.playing,
        position: _start,
        duration: h.backend.duration,
        canSeek: true,
        volume: volume,
      );
      await _wheel(h, at, _up, every: Duration.zero);
      report(50);
      await _wheel(h, at, _up, every: Duration.zero);
      report(55);
      await _wheel(h, at, _up, every: Duration.zero);
      expect(h.backend.volumes, [55, 60, 65]);
      // Changed elsewhere long after: that volume counts.
      report(20);
      await tester.pump(_s(2));
      await _wheel(h, at, _up);
      expect(h.backend.volumes.last, 25);
      await _settle(tester);
    });

    testWidgets('a failed volume command does not count', (tester) async {
      final h = await _open(tester);
      final at = h.videoAt(.2, .3);
      final gate = Completer<void>();
      h.backend.volumeGate = gate.future;
      await _wheel(h, at, _up);
      gate.completeError(StateError('x'));
      await tester.pump();
      h.backend.volumeGate = null;
      await tester.pump(_ms(300));
      await _wheel(h, at, _up);
      expect(h.backend.volumes, [55]);
      await _settle(tester);
    });

    testWidgets('mute takes its turn after the wheel', (tester) async {
      final h = await _open(tester);
      final gate = Completer<void>();
      h.backend.volumeGate = gate.future;
      await _wheel(h, h.videoAt(.2, .3), _up, count: 2, every: _ms(120));
      await h.press(LogicalKeyboardKey.keyM);
      gate.complete();
      await tester.pump();
      await tester.pump();
      expect(h.backend.volumes, [55, 0]);
      expect(h.backend.value.volume, 0);
      await h.press(LogicalKeyboardKey.keyM);
      await tester.pump();
      expect(h.backend.volumes.last, 60);
      await _settle(tester);
    });

    testWidgets('a volume command that never ends does not block later ones', (
      tester,
    ) async {
      final h = await _open(tester);
      final at = h.videoAt(.2, .3);
      final gate = Completer<void>();
      h.backend.volumeGate = gate.future;
      await _wheel(h, at, _up);
      h.backend.volumeGate = null;
      await tester.pump(_s(5));
      await _wheel(h, at, _up);
      expect(h.backend.volumes, [60]);
      await _wheel(h, at, _up);
      expect(h.backend.volumes, [60, 65]);
      await _settle(tester);
    });

    testWidgets('slow seeks are not queued up', (tester) async {
      final h = await _open(
        tester,
        seekBehavior: SeekBehavior.after(_ms(900), accept: _ms(900)),
      );
      await _wheel(
        h,
        h.videoAt(.2, .3),
        const Offset(40, 0),
        count: 8,
        every: _ms(110),
      );
      expect(h.tools.position, _s(144));
      await tester.pump(_s(3));
      expect(h.backend.maxInFlight, 1);
      expect(h.backend.seeks, hasLength(lessThanOrEqualTo(2)));
      expect(h.backend.value.position, _s(144));
      await _settle(tester);
    });

    testWidgets('nothing is left when the page goes', (tester) async {
      final h = await _open(tester);
      final at = h.videoAt(.2, .3);
      await h.scroll(at, _up);
      final fingers = await h.trackpad(at);
      await fingers.moveBy(const Offset(100, 0));
      // The test framework fails on timers that outlive the page.
      await tester.pumpWidget(const SizedBox());
      await fingers.up();
      expect(tester.takeException(), isNull);
    });
  });

  group('routing', () {
    testWidgets('the timeline seeks on both axes, without a drag', (
      tester,
    ) async {
      final h = await _open(tester);
      final bar = tester.getRect(h.seekBar);
      final at = Offset(bar.left + bar.width * .8, bar.center.dy);
      await _wheel(h, at, _down);
      await tester.pump(_ms(300));
      await _wheel(h, at, const Offset(-40, 0));
      expect(h.backend.seeks, [_s(123), _s(120)]);
      final fingers = await h.trackpad(at);
      for (var i = 0; i < 9; i++) {
        await fingers.moveBy(const Offset(10, 0));
        await tester.pump(_ms(10));
      }
      await fingers.up();
      await tester.pump();
      expect(h.backend.seeks.skip(2), [_s(123), _s(126)]);
      expect(h.log.intents(PlaybackIntentKind.seekPreview), isEmpty);
      expect(h.backend.volumes, isEmpty);
      await _settle(tester);
    });

    testWidgets('a wheel turned during a drag of the timeline does nothing', (
      tester,
    ) async {
      final h = await _open(tester);
      final bar = tester.getRect(h.seekBar);
      final drag = await h.pointerDown(
        bar.center,
        kind: PointerDeviceKind.mouse,
      );
      await drag.moveBy(const Offset(40, 0));
      await drag.moveBy(const Offset(40, 0));
      await _wheel(h, bar.center, _down);
      await _wheel(h, h.videoAt(.2, .3), _up);
      expect(h.backend.seeks, isEmpty);
      expect(h.backend.volumes, isEmpty);
      await drag.cancel();
      await tester.pump();
      expect(h.backend.seeks, isEmpty);
      await _settle(tester);
    });

    testWidgets('the volume control only sets the volume', (tester) async {
      final h = await _open(tester);
      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      addTearDown(mouse.removePointer);
      await mouse.addPointer(location: h.videoAt(.2, .3));
      final button = tester.getCenter(find.byTooltip(_l(tester).playerVolume));
      await _wheel(h, button, _up);
      expect(h.backend.volumes, [55]);
      await mouse.moveTo(button);
      await tester.pumpAndSettle();
      final slider = tester.getRect(find.byKey(const Key('playback-volume')));
      final at = slider.centerLeft + const Offset(10, 0);
      await tester.pump(_ms(300));
      await _wheel(h, at, _down);
      await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
      await _wheel(h, at, _down);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
      expect(h.backend.volumes, [55, 50, 45]);
      // Steps of the trackpad, not a drag to where the pointer is.
      await _swipe(h, at, const Offset(50, 0));
      await _swipe(h, at, const Offset(0, 50));
      expect(h.backend.volumes, [55, 50, 45, 50, 45]);
      expect(h.backend.seeks, isEmpty);
      await _settle(tester);
    });

    for (final size in [const Size(1280, 480), const Size(800, 480)]) {
      testWidgets('a panel keeps its scrolling, also at its end '
          '(${size.width.round()})', (tester) async {
        final h = await _open(tester, size: size);
        await tester.tap(find.byTooltip(_l(tester).plSettingsAndEffects));
        await tester.pumpAndSettle();
        final panel = find.byKey(const Key('panel-settings'));
        final list = find.descendant(
          of: panel,
          matching: find.byType(Scrollable),
        );
        final position = tester.state<ScrollableState>(list.last).position;
        expect(position.maxScrollExtent, greaterThan(100));
        final at = tester.getRect(list.last).topCenter + const Offset(0, 30);
        await _wheel(h, at, _down);
        expect(position.pixels, greaterThan(0));
        await _wheel(h, at, const Offset(0, 100), count: 60);
        expect(position.pixels, position.maxScrollExtent);
        await _wheel(h, at, const Offset(100, 0), count: 5);
        await _swipe(h, at, const Offset(0, -200));
        await _swipe(h, at, const Offset(200, 0));
        await tester.pumpAndSettle();
        expect(h.backend.volumes, isEmpty);
        expect(h.backend.seeks, isEmpty);
        await _settle(tester);
      });
    }

    testWidgets('an open popover keeps the video still', (tester) async {
      final h = await _open(tester);
      await tester.tap(find.byTooltip(_l(tester).playbackSpeed));
      await tester.pumpAndSettle();
      for (final at in [
        tester.getCenter(find.byKey(const Key('panel-speed'))),
        h.videoAt(.2, .3),
      ]) {
        await _wheel(h, at, _down);
        await _wheel(h, at, const Offset(40, 0));
        await _swipe(h, at, const Offset(200, 0));
        await _swipe(h, at, const Offset(0, 200));
      }
      expect(h.backend.volumes, isEmpty);
      expect(h.backend.seeks, isEmpty);
      await _settle(tester);
    });

    for (final platform in [TargetPlatform.macOS, TargetPlatform.windows]) {
      testWidgets('an open menu keeps the video still (${platform.name})', (
        tester,
      ) async {
        final h = await _open(tester, platform: platform);
        final outside = h.videoAt(.8, .6);
        await h.click(h.videoAt(.2, .2), button: kSecondaryButton);
        await tester.pumpAndSettle();
        final stop = find.text(_l(tester).plStop);
        expect(stop, findsOneWidget);
        for (final at in [tester.getCenter(stop), outside]) {
          await _wheel(h, at, const Offset(0, -100));
          await _wheel(h, at, const Offset(100, 0));
          await _swipe(h, at, const Offset(200, 0));
          await _swipe(h, at, const Offset(0, 200));
        }
        expect(h.backend.volumes, isEmpty);
        expect(h.backend.seeks, isEmpty);
        // The same gesture does not go on once the menu is closed.
        for (var i = 0; i < 5; i++) {
          await _wheel(h, outside, const Offset(0, -100));
        }
        await h.press(LogicalKeyboardKey.escape);
        if (stop.evaluate().isNotEmpty) await h.click(outside);
        await tester.pumpAndSettle();
        expect(stop, findsNothing);
        await tester.pump(_ms(400));
        await _wheel(h, outside, const Offset(0, -100));
        expect(h.backend.volumes, [55]);
        await _settle(tester);
      });
    }
  });

  group('without a media to control', () {
    testWidgets('media that cannot seek still has a volume', (tester) async {
      final h = await _open(tester);
      h.backend.report(canSeek: false);
      await tester.pump();
      final at = h.videoAt(.2, .3);
      await _wheel(h, at, const Offset(40, 0));
      await _swipe(h, at, const Offset(200, 0));
      final bar = tester.getCenter(h.seekBar);
      await _wheel(h, bar, _down);
      await _swipe(h, bar, const Offset(200, 0));
      expect(h.backend.seeks, isEmpty);
      expect(h.backend.volumes, isEmpty);
      await tester.pump(_ms(300));
      await _wheel(h, at, _up);
      expect(h.backend.volumes, [55]);
      await _settle(tester);
    });

    testWidgets('failed playback takes no scrolling', (tester) async {
      final h = await _open(tester);
      h.backend.report(status: PlaybackStatus.error);
      await tester.pumpAndSettle();
      final at = h.videoAt(.2, .3);
      await _wheel(h, at, _up);
      await _wheel(h, at, const Offset(40, 0));
      await _swipe(h, at, const Offset(200, 0));
      await _swipe(h, at, const Offset(0, -200));
      expect(h.backend.volumes, isEmpty);
      expect(h.backend.seeks, isEmpty);
      await _settle(tester);
    });

    testWidgets('a gesture does not go on in the next media', (tester) async {
      final h = await _open(tester);
      final at = h.videoAt(.2, .3);
      final fingers = await h.trackpad(at);
      await fingers.moveBy(const Offset(50, 0));
      await tester.pump();
      expect(h.backend.seeks, [_s(123)]);
      await h.page.playSelection(h.nextSelection());
      await tester.pump(_ms(20));
      await fingers.moveBy(const Offset(100, 0));
      await tester.pump(_ms(20));
      await fingers.moveBy(const Offset(100, 0));
      await tester.pump();
      expect(h.backend.session, 2);
      expect(h.backend.seeks, hasLength(1));
      await fingers.up();
      await _swipe(h, at, const Offset(50, 0));
      expect(h.backend.seeks, hasLength(2));
      await _settle(tester);
    });
  });

  testWidgets('phones do not take the desktop scrolling', (tester) async {
    final h = await PlayerHarness.open(
      tester,
      AppInteraction.mobile,
      position: _start,
    );
    await _wheel(h, const Offset(300, 200), _up);
    await _wheel(h, const Offset(300, 200), const Offset(40, 0));
    expect(h.backend.seeks, isEmpty);
    expect(h.backend.volumes, isEmpty);
    await tester.pump(_s(5));
    await tester.pumpAndSettle();
  });
}

void _expectNoClicks(PlayerHarness h) {
  expect(h.log.of(InteractionEvent.pause), isEmpty);
  expect(h.log.of(InteractionEvent.play), isEmpty);
}
