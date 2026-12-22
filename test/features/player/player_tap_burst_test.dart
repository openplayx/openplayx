import 'dart:ui' show SemanticsAction, SemanticsActionEvent;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/presentation/player/player_page.dart';
import 'package:openplayx/presentation/player/state/player_prefs.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx_playback/playback.dart';

import '../../support/player_harness.dart';

/// Double tap and further single taps on one side of the phone player
/// (OPX-09).
const _ms = Duration(milliseconds: 1);
const _landscape = Size(844, 390);
const _portrait = Size(390, 844);

Duration _s(int seconds) => Duration(seconds: seconds);

Future<PlayerHarness> _open(
  WidgetTester tester, {
  int at = 120,
  Size size = _landscape,
  SeekBehavior seekBehavior = const SeekBehavior.after(Duration.zero),
  PlayerPrefs prefs = const PlayerPrefs(),
  Widget Function(Widget page)? wrap,
}) => PlayerHarness.open(
  tester,
  AppInteraction.mobile,
  position: _s(at),
  size: size,
  seekBehavior: seekBehavior,
  prefs: prefs,
  wrap: wrap,
);

/// Points clear of every control.
extension on PlayerHarness {
  Offset get left => videoAt(.1, .3);
  Offset get center => videoAt(.5, .25);
  Offset get right => videoAt(.9, .3);

  bool get controls => page.controlsVisibility.value;

  Future<void> taps(Offset at, int count, {int gap = 100}) async {
    for (var i = 0; i < count; i++) {
      await tapAt(at);
      await tester.pump(_ms * gap);
    }
  }

  /// Everything that was still due happened, without another seek or toggle.
  Future<void> expectQuiet({required bool controls}) async {
    final submitted = backend.seeks.length;
    await tester.pump(_ms * 400);
    expect(this.controls, controls);
    expect(backend.seeks, hasLength(submitted));
  }
}

void main() {
  for (final (name, size) in [
    ('landscape', _landscape),
    ('portrait', _portrait),
  ]) {
    group(name, () {
      for (final (side, sign) in [('left', -1), ('right', 1)]) {
        for (final (count, jumps) in [(2, 1), (3, 2), (4, 3), (6, 5)]) {
          testWidgets('$count taps on the $side jump $jumps times', (
            tester,
          ) async {
            final h = await _open(tester, size: size);
            final at = sign < 0 ? h.left : h.right;
            await h.taps(at, count);
            expect(h.tools.position, _s(120 + sign * jumps * 10));
            expect(h.backend.seeks, hasLength(jumps));
            expect(
              find.text('${sign < 0 ? '-' : '+'}${jumps * 10} 秒'),
              findsOneWidget,
            );
            await h.expectQuiet(controls: true);
            expect(h.backend.value.position, _s(120 + sign * jumps * 10));
            expect(h.backend.value.status, PlaybackStatus.playing);
          });
        }
      }
    });
  }

  testWidgets('each tap of a burst jumps at once, before any frame', (
    tester,
  ) async {
    final h = await _open(tester);
    await h.taps(h.right, 2);
    expect(h.backend.seeks, [_s(130)]);
    await h.tapAt(h.right);
    expect(h.tools.position, _s(140));
    await tester.pump(_ms * 60);
    await h.tapAt(h.right);
    expect(h.tools.position, _s(150));
    await h.expectQuiet(controls: true);
  });

  testWidgets('taps count until 800 ms after the last one', (tester) async {
    final h = await _open(tester);
    await h.taps(h.right, 2, gap: 100);
    // The second tap was 100 ms ago.
    await tester.pump(_ms * 699);
    await h.tapAt(h.right);
    expect(h.tools.position, _s(140));
    // Every tap starts the time again.
    await tester.pump(_ms * 800);
    await h.tapAt(h.right);
    expect(h.tools.position, _s(150));
    await tester.pump(_ms * 801);
    await h.tapAt(h.right);
    expect(h.tools.position, _s(150));
    expect(h.controls, isTrue);
    await tester.pump(_ms * 300);
    expect(h.controls, isFalse);
    // Two taps start a new burst.
    await h.taps(h.right, 2);
    expect(h.tools.position, _s(160));
    await h.expectQuiet(controls: false);
  });

  testWidgets('step and window follow the preferences', (tester) async {
    final h = await _open(
      tester,
      prefs: PlayerPrefs(doubleTapJump: _s(15), tapBurstWindow: _ms * 400),
    );
    await h.taps(h.right, 3);
    expect(h.tools.position, _s(150));
    await tester.pump(_ms * 301);
    await h.taps(h.right, 1);
    expect(h.tools.position, _s(150));
    await tester.pump(_ms * 300);
    expect(h.controls, isFalse);
  });

  testWidgets('a single tap only toggles the controls, after 300 ms', (
    tester,
  ) async {
    final h = await _open(tester);
    for (final at in [h.left, h.center, h.right]) {
      final before = h.controls;
      await h.tapAt(at);
      await tester.pump(_ms * 299);
      expect(h.controls, before);
      await tester.pump(_ms);
      expect(h.controls, !before);
      await tester.pump(_ms * 200);
    }
    expect(h.backend.seeks, isEmpty);
    expect(h.backend.value.status, PlaybackStatus.playing);
  });

  group('a burst ends with', () {
    /// Three jumps, then [between] within the window. The next tap must be
    /// a single one again.
    void ends(String name, Future<void> Function(PlayerHarness h) between) {
      testWidgets(name, (tester) async {
        final h = await _open(tester);
        await h.taps(h.right, 4);
        expect(h.tools.position, _s(150));
        await between(h);
        final position = h.tools.position;
        final seeks = h.backend.seeks.length;
        final before = h.controls;
        await h.tapAt(h.right);
        expect(h.backend.seeks, hasLength(seeks));
        await tester.pump(_ms * 300);
        expect(h.controls, !before);
        expect(h.tools.position, position);
        await tester.pump(const Duration(seconds: 1));
      });
    }

    ends('a control', (h) async {
      final muted = h.backend.value.volume == 0;
      await h.tap(find.byKey(const ValueKey('player-mute')));
      await h.tester.pump(_ms * 50);
      expect(h.backend.value.volume == 0, !muted);
    });
    ends('two fingers', (h) async {
      final a = await h.pointerDown(h.videoAt(.8, .3));
      final b = await h.pointerDown(h.videoAt(.8, .6));
      await a.up();
      await b.up();
      await h.tester.pump(_ms * 50);
      expect(h.backend.value.status, PlaybackStatus.paused);
    });
    ends('a pinch', (h) async {
      final a = await h.pointerDown(h.videoAt(.4, .3));
      final b = await h.pointerDown(h.videoAt(.6, .3));
      await a.moveBy(const Offset(-60, 0));
      await b.moveBy(const Offset(60, 0));
      await a.up();
      await b.up();
      await h.tester.pump(_ms * 50);
    });
    ends('a horizontal swipe', (h) async {
      final swipe = await h.pointerDown(h.right);
      await swipe.moveBy(const Offset(-50, 0));
      await swipe.moveBy(const Offset(-50, 0));
      await swipe.up();
      await h.tester.pump(_ms * 50);
      expect(h.backend.seeks, hasLength(4));
    });
    ends('a vertical swipe', (h) async {
      final swipe = await h.pointerDown(h.right);
      await swipe.moveBy(const Offset(0, 40));
      await swipe.moveBy(const Offset(0, 40));
      await swipe.up();
      await h.tester.pump(_ms * 50);
      expect(h.backend.volumes, isNotEmpty);
    });
    ends('a short slip of the finger', (h) async {
      final slip = await h.pointerDown(h.right);
      await slip.moveBy(const Offset(0, 25));
      await slip.up();
      await h.tester.pump(_ms * 50);
    });
    ends('a long press', (h) async {
      final press = await h.pointerDown(h.right);
      await h.tester.pump(_ms * 550);
      expect(h.tools.state.boosting, isTrue);
      await press.up();
      await h.tester.pump(_ms * 50);
      expect(h.tools.state.boosting, isFalse);
    });
    ends('a cancelled touch', (h) async {
      final touch = await h.pointerDown(h.right);
      await touch.cancel();
      await h.tester.pump(_ms * 50);
    });
    ends('the background', (h) async {
      for (final state in [
        AppLifecycleState.inactive,
        AppLifecycleState.hidden,
        AppLifecycleState.paused,
        AppLifecycleState.hidden,
        AppLifecycleState.inactive,
        AppLifecycleState.resumed,
      ]) {
        h.tester.binding.handleAppLifecycleStateChanged(state);
      }
      await h.tester.pump(_ms * 50);
    });
    ends('a panel', (h) async {
      await h.tap(find.byKey(const ValueKey('player-more')));
      await h.tester.pump(_ms * 50);
      expect(find.byKey(const Key('panel-more')), findsOneWidget);
      expect(h.page.handleBack(), isTrue);
      await h.tester.pump(_ms * 50);
      expect(find.byKey(const Key('panel-more')), findsNothing);
    });
    ends('other media', (h) async {
      await h.page.playSelection(h.nextSelection());
      await h.tester.pump(_ms * 50);
      expect(h.tools.position, _s(120));
    });
    ends('another page on top', (h) async {
      final navigator = Navigator.of(h.tester.element(find.byType(PlayerPage)));
      navigator.push(
        PageRouteBuilder<void>(
          opaque: false,
          transitionDuration: Duration.zero,
          reverseTransitionDuration: Duration.zero,
          pageBuilder: (_, _, _) => const SizedBox.expand(),
        ),
      );
      await h.tester.pump(_ms * 50);
      navigator.pop();
      await h.tester.pump(_ms * 50);
      await h.tester.pump();
    });
  });

  testWidgets('the other side ends a burst and counts as a first tap', (
    tester,
  ) async {
    final h = await _open(tester);
    await h.taps(h.right, 4);
    expect(h.tools.position, _s(150));
    // Alone it is a single tap.
    await h.tapAt(h.left);
    expect(h.tools.position, _s(150));
    expect(h.controls, isTrue);
    await tester.pump(_ms * 300);
    expect(h.controls, isFalse);

    // Followed by another it is a double tap, without a toggle between.
    await h.taps(h.right, 3);
    expect(h.tools.position, _s(170));
    await h.tapAt(h.left);
    expect(h.tools.position, _s(170));
    await tester.pump(_ms * 100);
    await h.tapAt(h.left);
    expect(h.tools.position, _s(160));
    await tester.pump(_ms * 100);
    await h.tapAt(h.left);
    expect(h.tools.position, _s(150));
    await h.expectQuiet(controls: false);
  });

  testWidgets('the centre ends a burst; its double tap pauses once', (
    tester,
  ) async {
    final h = await _open(tester);
    await h.taps(h.right, 3);
    expect(h.tools.position, _s(140));
    await h.taps(h.center, 1);
    await h.tapAt(h.center);
    await tester.pump(_ms * 100);
    expect(h.log.of(InteractionEvent.pause), hasLength(1));
    expect(h.tools.position, _s(140));
    // The centre has no burst: the third tap is a first one again.
    await h.tapAt(h.center);
    await tester.pump(_ms * 100);
    expect(h.log.of(InteractionEvent.play), isEmpty);
    await h.tapAt(h.center);
    await tester.pump(_ms * 100);
    expect(h.log.of(InteractionEvent.play), hasLength(1));
    // Nor does the right side go on.
    await h.taps(h.right, 1);
    expect(h.tools.position, _s(140));
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('taps on both sides of a border are two single taps', (
    tester,
  ) async {
    final h = await _open(tester);
    final inside = Offset(844 * 2 / 3 - 4, h.right.dy);
    final outside = Offset(844 * 2 / 3 + 4, h.right.dy);
    await h.taps(inside, 1);
    await h.taps(outside, 1);
    await tester.pump(_ms * 300);
    expect(h.backend.seeks, isEmpty);
    expect(h.backend.value.status, PlaybackStatus.playing);
    expect(h.controls, isTrue);

    // Alternating, only the pair counts.
    await h.taps(outside, 2);
    expect(h.tools.position, _s(130));
    await h.taps(inside, 1);
    await h.taps(outside, 1);
    expect(h.tools.position, _s(130));
    await h.taps(outside, 1);
    expect(h.tools.position, _s(140));
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('a second press that becomes a swipe leaves a single tap', (
    tester,
  ) async {
    final h = await _open(tester);
    await h.taps(h.right, 1);
    final swipe = await h.pointerDown(h.right);
    await tester.pump(_ms * 250);
    // Not decided while the finger is down.
    expect(h.controls, isTrue);
    await swipe.moveBy(const Offset(0, 40));
    await swipe.moveBy(const Offset(0, 40));
    await swipe.up();
    await tester.pump(_ms * 50);
    expect(h.controls, isFalse);
    expect(h.backend.seeks, isEmpty);
    await h.expectQuiet(controls: false);
  });

  testWidgets('a first tap before two fingers does nothing', (tester) async {
    final h = await _open(tester);
    await h.taps(h.right, 1);
    final a = await h.pointerDown(h.videoAt(.8, .3));
    final b = await h.pointerDown(h.videoAt(.8, .6));
    await a.up();
    await b.up();
    await tester.pump(_ms * 50);
    expect(h.log.of(InteractionEvent.pause), hasLength(1));
    expect(h.backend.seeks, isEmpty);
    await h.expectQuiet(controls: true);
  });

  testWidgets('locked, taps only show the unlock control', (tester) async {
    final h = await _open(tester);
    final more = find.byKey(const ValueKey('player-more'));
    await h.taps(h.right, 4);
    await h.tap(more);
    await tester.pumpAndSettle();
    final lock = find.text('锁定');
    await h.tap(lock);
    await tester.pump(_ms * 50);
    await h.taps(h.right, 5);
    await h.taps(h.center, 2);
    expect(find.byKey(const Key('slide-to-unlock')), findsOneWidget);
    expect(h.backend.seeks, hasLength(3));
    expect(h.backend.value.status, PlaybackStatus.playing);
    await tester.pump(const Duration(seconds: 4));
  });

  for (final confirm in [300, 1500]) {
    testWidgets('a backend that takes $confirm ms gets only these targets', (
      tester,
    ) async {
      final h = await _open(
        tester,
        seekBehavior: SeekBehavior.after(_ms * confirm, accept: _ms * 100),
      );
      await h.taps(h.right, 4, gap: 150);
      expect(h.tools.position, _s(150));
      expect(find.text('+30 秒'), findsOneWidget);
      await tester.pump(const Duration(seconds: 4));
      await tester.pumpAndSettle();
      expect(h.backend.value.position, _s(150));
      expect(h.backend.seeks.last, _s(150));
      expect(h.backend.seeks.length, lessThanOrEqualTo(3));
      expect(h.backend.maxInFlight, 1);
    });
  }

  testWidgets('a burst stops at the end and at the start', (tester) async {
    var h = await _open(tester, at: 585);
    await h.taps(h.right, 5);
    expect(h.tools.position, _s(600));
    expect(find.text('+15 秒'), findsOneWidget);
    await h.expectQuiet(controls: true);

    await tester.pumpWidget(const SizedBox());
    h = await _open(tester, at: 15);
    await h.taps(h.left, 5);
    expect(h.tools.position, Duration.zero);
    expect(find.text('-15 秒'), findsOneWidget);
    await h.expectQuiet(controls: true);
  });

  testWidgets('media that cannot seek: no jump, no burst', (tester) async {
    final h = await _open(tester);
    h.backend.report(canSeek: false);
    await tester.pump();
    await h.taps(h.right, 2);
    expect(find.byKey(const Key('player-osd')), findsNothing);
    await h.expectQuiet(controls: true);
    // Nothing swallows the next single tap.
    await h.tapAt(h.right);
    await tester.pump(_ms * 300);
    expect(h.controls, isFalse);
    expect(h.backend.seeks, isEmpty);
  });

  testWidgets('paused media jumps and stays paused', (tester) async {
    final h = await _open(tester);
    h.backend.report(status: PlaybackStatus.paused);
    await tester.pump();
    await h.taps(h.right, 4);
    expect(h.tools.position, _s(150));
    await tester.pump(const Duration(seconds: 1));
    expect(h.backend.value.status, PlaybackStatus.paused);
    expect(h.log.of(InteractionEvent.play), isEmpty);
  });

  testWidgets('ended media goes back but not on', (tester) async {
    final h = await _open(tester);
    h.backend.report(status: PlaybackStatus.ended, position: _s(600));
    await tester.pump();
    await h.taps(h.right, 4);
    expect(h.backend.seeks, isEmpty);
    await h.taps(h.left, 3);
    expect(h.backend.seeks.last, _s(580));
    await tester.pump(const Duration(seconds: 10));
  });

  testWidgets('right to left: the right side still goes forward', (
    tester,
  ) async {
    final h = await _open(
      tester,
      wrap: (page) =>
          Directionality(textDirection: TextDirection.rtl, child: page),
    );
    await h.taps(h.right, 4);
    expect(h.tools.position, _s(150));
    await h.taps(h.left, 3);
    expect(h.tools.position, _s(130));
    await tester.pump(const Duration(seconds: 1));
  });

  for (final kind in [PointerDeviceKind.mouse, PointerDeviceKind.stylus]) {
    testWidgets('a ${kind.name} taps like a finger', (tester) async {
      final h = await _open(tester);
      for (var i = 0; i < 4; i++) {
        final press = await h.pointerDown(h.right, kind: kind);
        await tester.pump(_ms * 30);
        await press.up();
        await tester.pump(_ms * 70);
      }
      expect(h.tools.position, _s(150));
      await h.expectQuiet(controls: true);
    });
  }

  testWidgets('another mouse button is no tap', (tester) async {
    final h = await _open(tester);
    await h.taps(h.right, 2);
    await h.click(h.right, button: kSecondaryButton);
    await tester.pump(_ms * 50);
    expect(h.tools.position, _s(130));
    await h.taps(h.right, 1);
    expect(h.tools.position, _s(130));
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('a screen reader tap toggles the controls and never seeks', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    final h = await _open(tester);
    for (var i = 0; i < 4; i++) {
      final before = h.controls;
      final node = tester.getSemantics(find.byKey(const Key('video-gestures')));
      tester.binding.performSemanticsAction(
        SemanticsActionEvent(
          type: SemanticsAction.tap,
          viewId: tester.view.viewId,
          nodeId: node.id,
        ),
      );
      expect(h.controls, !before);
      await tester.pump(_ms * 100);
    }
    expect(h.backend.seeks, isEmpty);
    await h.expectQuiet(controls: true);
    semantics.dispose();
  });

  testWidgets('leaving the player leaves no timer behind', (tester) async {
    var h = await _open(tester);
    // The test fails by itself when a timer is still pending at its end.
    await h.taps(h.right, 1);
    await tester.pumpWidget(const SizedBox());
    h = await _open(tester);
    await h.taps(h.right, 4);
    await tester.pumpWidget(const SizedBox());
    await tester.pump();
  });

  group('system Back', () {
    testWidgets('drops a seek preview, then closes the panel, then leaves', (
      tester,
    ) async {
      final h = await _open(tester);
      final swipe = await h.pointerDown(h.videoAt(.3, .3));
      await swipe.moveBy(const Offset(40, 0));
      await swipe.moveBy(const Offset(80, 0));
      await tester.pump();
      expect(h.page.handleBack(), isTrue);
      await swipe.up();
      await tester.pump();
      expect(h.backend.seeks, isEmpty);

      await h.tap(find.byKey(const ValueKey('player-more')));
      await tester.pumpAndSettle();
      await h.tap(find.text('倍速'));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('panel-speed')), findsOneWidget);
      expect(h.page.handleBack(), isTrue);
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('panel-speed')), findsNothing);
      expect(h.page.handleBack(), isFalse);
    });

    testWidgets('a locked player lets it through', (tester) async {
      final h = await _open(tester);
      await h.tap(find.byKey(const ValueKey('player-more')));
      await tester.pumpAndSettle();
      await h.tap(find.text('锁定'));
      await tester.pumpAndSettle();
      expect(h.page.handleBack(), isFalse);
      await tester.pump(const Duration(seconds: 4));
    });

    testWidgets('a panel hidden by an error does not hold it', (tester) async {
      final h = await _open(tester);
      await h.tap(find.byKey(const ValueKey('player-more')));
      await tester.pumpAndSettle();
      h.backend.report(status: PlaybackStatus.error);
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('panel-more')), findsNothing);
      expect(h.page.handleBack(), isFalse);
    });

    testWidgets('desktop: an open panel does not change it', (tester) async {
      final h = await PlayerHarness.open(tester, AppInteraction.desktop);
      await h.keyDown(LogicalKeyboardKey.shiftLeft);
      await h.press(LogicalKeyboardKey.slash);
      await h.keyUp(LogicalKeyboardKey.shiftLeft);
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('panel-help')), findsOneWidget);
      expect(h.page.handleBack(), isFalse);
      expect(find.byKey(const Key('panel-help')), findsOneWidget);
    });
  });
}
