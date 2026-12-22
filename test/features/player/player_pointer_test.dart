import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/l10n/generated/app_localizations.dart';
import 'package:openplayx/presentation/player/player_page.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx_playback/playback.dart';

import '../../support/player_harness.dart';

const _mouse = PointerDeviceKind.mouse;
const _both = kPrimaryButton | kSecondaryButton;

Future<PlayerHarness> _open(
  WidgetTester tester, {
  TargetPlatform platform = TargetPlatform.macOS,
  Size? size,
}) async {
  final h = await PlayerHarness.open(
    tester,
    AppInteraction.desktop,
    position: const Duration(minutes: 2),
    platform: platform,
    size: size,
  );
  // Opening media sets the initial speed.
  h.backend.speeds.clear();
  return h;
}

/// Lets the double-click window pass.
Future<void> _settle(WidgetTester tester) async {
  await tester.pump(const Duration(milliseconds: 350));
  await tester.pumpAndSettle();
}

/// What the backend and the window were asked to do so far.
void _expectCalls(
  PlayerHarness h, {
  int pauses = 0,
  int plays = 0,
  int seeks = 0,
  List<bool> fullscreen = const [],
}) {
  expect(
    (
      pauses: h.log.of(InteractionEvent.pause).length,
      plays: h.log.of(InteractionEvent.play).length,
      seeks: h.backend.seeks.length,
      fullscreen: '${h.fullscreenCalls}',
    ),
    (pauses: pauses, plays: plays, seeks: seeks, fullscreen: '$fullscreen'),
  );
}

AppLocalizations _l(WidgetTester tester) =>
    AppLocalizations.of(tester.element(find.byType(PlayerPage)));

/// Mouse input on the desktop player (OPX-06): who gets a click, and what
/// the backend and the window are asked to do.
void main() {
  group('blank video', () {
    testWidgets('a click pauses once, after the double-click window', (
      tester,
    ) async {
      final h = await _open(tester);
      await h.click(h.videoAt(.2, .3));
      await tester.pump(const Duration(milliseconds: 299));
      _expectCalls(h);
      await tester.pump(const Duration(milliseconds: 1));
      _expectCalls(h, pauses: 1);
      await h.click(h.videoAt(.2, .3));
      await _settle(tester);
      _expectCalls(h, pauses: 1, plays: 1);
    });

    testWidgets('a double click only toggles full screen, once', (
      tester,
    ) async {
      final h = await _open(tester);
      for (final expected in [
        [true],
        [true, false],
      ]) {
        await h.click(h.videoAt(.2, .3));
        await tester.pump(const Duration(milliseconds: 100));
        await h.click(h.videoAt(.2, .3));
        await _settle(tester);
        _expectCalls(h, fullscreen: expected);
      }
    });

    testWidgets('a long press boosts until it is released, without a pause', (
      tester,
    ) async {
      final h = await _open(tester);
      final pointer = await h.pointerDown(h.videoAt(.2, .3), kind: _mouse);
      await tester.pump(const Duration(milliseconds: 600));
      expect(h.backend.speeds, [2]);
      await pointer.moveBy(const Offset(200, 60));
      await tester.pump();
      expect(h.backend.speeds, [2]);
      await pointer.up();
      await _settle(tester);
      expect(h.backend.speeds, [2, 1]);
      _expectCalls(h);
    });

    for (final (name, button) in [
      ('right', kSecondaryButton),
      ('middle', kTertiaryButton),
      ('back', kBackMouseButton),
    ]) {
      for (final platform in [TargetPlatform.macOS, TargetPlatform.windows]) {
        testWidgets('the $name button neither pauses, boosts nor toggles full '
            'screen (${platform.name})', (tester) async {
          final h = await _open(tester, platform: platform);
          await h.click(h.videoAt(.2, .3), button: button);
          await tester.pump(const Duration(milliseconds: 100));
          await h.click(h.videoAt(.2, .3), button: button);
          await _settle(tester);
          await h.press(LogicalKeyboardKey.escape);
          await _settle(tester);
          final pointer = await h.pointerDown(
            h.videoAt(.2, .3),
            kind: _mouse,
            buttons: button,
          );
          await tester.pump(const Duration(milliseconds: 600));
          await pointer.up();
          await _settle(tester);
          expect(h.backend.speeds, isEmpty);
          _expectCalls(h);
        });
      }
    }

    testWidgets('a press that is dragged away is not a click', (tester) async {
      final h = await _open(tester);
      for (final back in [false, true]) {
        final pointer = await h.pointerDown(h.videoAt(.2, .3), kind: _mouse);
        await pointer.moveBy(const Offset(120, 40));
        if (back) await pointer.moveBy(const Offset(-120, -40));
        await tester.pump();
        await pointer.up();
        await _settle(tester);
        _expectCalls(h);
      }
      // Neither does it count as half of a double click.
      final pointer = await h.pointerDown(h.videoAt(.2, .3), kind: _mouse);
      await pointer.moveBy(const Offset(60, 0));
      await pointer.up();
      await tester.pump(const Duration(milliseconds: 60));
      await h.click(h.videoAt(.2, .3));
      await _settle(tester);
      _expectCalls(h, pauses: 1);
    });

    testWidgets('a press dragged onto a control does not use it', (
      tester,
    ) async {
      final h = await _open(tester);
      final target = tester.getCenter(find.byTooltip(_l(tester).plFullscreen));
      final from = h.videoAt(.2, .3);
      final pointer = await h.pointerDown(from, kind: _mouse);
      await pointer.moveBy(target - from);
      await pointer.up();
      await _settle(tester);
      _expectCalls(h);
    });

    testWidgets('another button during a click drops the click', (
      tester,
    ) async {
      final h = await _open(tester);
      final pointer = await h.pointerDown(h.videoAt(.2, .3), kind: _mouse);
      await pointer.setButtons(_both);
      await pointer.setButtons(kSecondaryButton);
      await pointer.up();
      await _settle(tester);
      _expectCalls(h);
    });
  });

  group('controls', () {
    testWidgets('each button only does its own job', (tester) async {
      final h = await _open(tester);
      final l = _l(tester);
      await h.click(
        tester.getCenter(find.byKey(const ValueKey('player-play-pause'))),
      );
      await _settle(tester);
      _expectCalls(h, pauses: 1);
      await h.click(tester.getCenter(find.byTooltip(l.forward(10))));
      await _settle(tester);
      _expectCalls(h, pauses: 1, seeks: 1);
      await h.click(tester.getCenter(find.byTooltip(l.plFullscreen)));
      await _settle(tester);
      _expectCalls(h, pauses: 1, seeks: 1, fullscreen: [true]);
      await h.click(tester.getCenter(find.byTooltip(l.playbackSpeed)));
      await _settle(tester);
      expect(find.byKey(const Key('panel-speed')), findsOneWidget);
      _expectCalls(h, pauses: 1, seeks: 1, fullscreen: [true]);
    });

    testWidgets('disabled buttons and the bars around them keep the click', (
      tester,
    ) async {
      final h = await _open(tester);
      h.backend.report(canSeek: false);
      await tester.pump();
      final l = _l(tester);
      final bar = tester.getRect(find.byKey(const Key('player-control-bar')));
      final seekBar = tester.getRect(h.seekBar);
      for (final at in [
        tester.getCenter(find.byTooltip(l.forward(10))),
        tester.getCenter(find.byTooltip(l.rewind(10))),
        seekBar.center,
        // Between the seek bar and the edge of its pill.
        Offset(bar.left + 20, seekBar.bottom + 2),
        bar.bottomLeft + const Offset(4, -4),
      ]) {
        await h.click(at);
        await tester.pump(const Duration(milliseconds: 100));
        await h.click(at);
        await _settle(tester);
        _expectCalls(h);
      }
    });

    testWidgets('a press on a control released over the video does nothing', (
      tester,
    ) async {
      final h = await _open(tester);
      for (final control in [
        find.byKey(const ValueKey('player-play-pause')),
        find.byTooltip(_l(tester).plFullscreen),
      ]) {
        final from = tester.getCenter(control);
        final pointer = await h.pointerDown(from, kind: _mouse);
        await tester.pump(const Duration(milliseconds: 120));
        await pointer.moveBy(h.videoAt(.2, .3) - from);
        await tester.pump(const Duration(milliseconds: 600));
        await pointer.up();
        await _settle(tester);
        _expectCalls(h);
        expect(h.backend.speeds, isEmpty);
      }
    });
  });

  group('sliders', () {
    testWidgets('the seek bar keeps a drag that leaves it', (tester) async {
      final h = await _open(tester);
      final bar = tester.getRect(h.seekBar);
      final pointer = await h.pointerDown(bar.center, kind: _mouse);
      await pointer.moveBy(const Offset(40, 0));
      await tester.pump();
      await pointer.moveBy(Offset(0, h.videoAt(0, .3).dy - bar.center.dy));
      await tester.pump(const Duration(milliseconds: 600));
      _expectCalls(h);
      await pointer.up();
      await _settle(tester);
      _expectCalls(h, seeks: 1);
      expect(h.backend.speeds, isEmpty);
    });

    testWidgets('a double click on the seek bar only seeks', (tester) async {
      final h = await _open(tester);
      final at = tester.getCenter(h.seekBar);
      await h.click(at);
      await tester.pump(const Duration(milliseconds: 100));
      await h.click(at);
      await _settle(tester);
      _expectCalls(h, seeks: 2);
    });

    for (final (name, button) in [
      ('right', kSecondaryButton),
      ('middle', kTertiaryButton),
    ]) {
      testWidgets('the $name button does not end a seek-bar drag', (
        tester,
      ) async {
        final h = await _open(tester);
        final bar = tester.getRect(h.seekBar);
        final pointer = await h.pointerDown(bar.center, kind: _mouse);
        await pointer.moveBy(const Offset(40, 0));
        await tester.pump();
        await pointer.setButtons(kPrimaryButton | button);
        await tester.pump();
        _expectCalls(h);
        await pointer.moveBy(const Offset(60, 0));
        await pointer.setButtons(kPrimaryButton);
        await pointer.moveBy(const Offset(60, 0));
        await tester.pump();
        _expectCalls(h);
        await pointer.up();
        await _settle(tester);
        _expectCalls(h, seeks: 1);
        expect(
          h.backend.seeks.single.inMilliseconds,
          closeTo((.5 + 160 / bar.width) * 600000, 1000),
        );
      });
    }

    testWidgets('releasing the left button ends the drag while another one is '
        'held', (tester) async {
      final h = await _open(tester);
      final pointer = await h.pointerDown(
        tester.getCenter(h.seekBar),
        kind: _mouse,
      );
      await pointer.moveBy(const Offset(40, 0));
      await pointer.setButtons(_both);
      await pointer.setButtons(kSecondaryButton);
      await tester.pump();
      _expectCalls(h, seeks: 1);
      await pointer.moveBy(const Offset(40, 0));
      await pointer.up();
      await _settle(tester);
      _expectCalls(h, seeks: 1);
      expect(find.text(_l(tester).plStop), findsNothing);
    });

    testWidgets('another button during a click on the seek bar leaves it to '
        'the left one', (tester) async {
      final h = await _open(tester);
      final pointer = await h.pointerDown(
        tester.getCenter(h.seekBar),
        kind: _mouse,
      );
      await pointer.setButtons(_both);
      await tester.pump();
      _expectCalls(h);
      await pointer.setButtons(kPrimaryButton);
      await tester.pump();
      _expectCalls(h);
      await pointer.up();
      await _settle(tester);
      _expectCalls(h, seeks: 1);
      expect(h.backend.seeks.single, const Duration(minutes: 5));
    });

    testWidgets('Escape still drops a drag with two buttons', (tester) async {
      final h = await _open(tester);
      final pointer = await h.pointerDown(
        tester.getCenter(h.seekBar),
        kind: _mouse,
      );
      await pointer.moveBy(const Offset(40, 0));
      await pointer.setButtons(_both);
      await h.press(LogicalKeyboardKey.escape);
      await pointer.moveBy(const Offset(40, 0));
      await pointer.setButtons(kPrimaryButton);
      await pointer.up();
      await _settle(tester);
      _expectCalls(h);
    });

    testWidgets('the right button alone does not seek', (tester) async {
      final h = await _open(tester);
      final pointer = await h.pointerDown(
        tester.getCenter(h.seekBar),
        kind: _mouse,
        buttons: kSecondaryButton,
      );
      await pointer.moveBy(const Offset(60, 0));
      await pointer.up();
      await _settle(tester);
      _expectCalls(h);
    });

    testWidgets('the volume slider keeps a drag that leaves it', (
      tester,
    ) async {
      final h = await _open(tester);
      h.backend.value = PlayerSnapshot(
        status: PlaybackStatus.playing,
        position: const Duration(minutes: 2),
        duration: h.backend.duration,
        canSeek: true,
        volume: 50,
      );
      await tester.pump();
      final mouse = await tester.createGesture(kind: _mouse);
      addTearDown(mouse.removePointer);
      await mouse.addPointer(location: h.videoAt(.2, .3));
      await mouse.moveTo(
        tester.getCenter(find.byTooltip(_l(tester).playerVolume)),
      );
      await tester.pumpAndSettle();
      final slider = find.byKey(const Key('playback-volume'));
      final rect = tester.getRect(slider);
      await mouse.moveTo(rect.center);
      await mouse.down(rect.center);
      await tester.pump();
      await mouse.moveTo(rect.center + const Offset(10, 0));
      await mouse.moveTo(rect.center + const Offset(20, 0));
      await tester.pump();
      expect(h.backend.volumes.last, greaterThan(50));
      // Far above the bar and past the left end: still the slider's drag.
      await mouse.moveTo(h.videoAt(.2, .3));
      await tester.pumpAndSettle();
      expect(slider, findsOneWidget);
      expect(h.backend.volumes.last, 0);
      await mouse.up();
      await _settle(tester);
      expect(slider, findsNothing);
      _expectCalls(h);
      expect(h.backend.speeds, isEmpty);
    });
  });

  group('panels and menus', () {
    testWidgets('clicks on the docked panel do not reach the video', (
      tester,
    ) async {
      final h = await _open(tester);
      await h.click(
        tester.getCenter(find.byTooltip(_l(tester).plSettingsAndEffects)),
      );
      await _settle(tester);
      final panel = find.byKey(const Key('panel-settings'));
      final rect = tester.getRect(panel);
      expect(rect.left, 1280 - 360);
      // Clicks on the heading, an empty part and the edge of the panel.
      for (final at in [
        rect.topLeft + const Offset(30, 24),
        rect.bottomRight - const Offset(20, 20),
        rect.centerLeft + const Offset(2, 0),
      ]) {
        await h.click(at);
        await tester.pump(const Duration(milliseconds: 100));
        await h.click(at);
        await _settle(tester);
      }
      expect(panel, findsOneWidget);
      _expectCalls(h);
      // A click on the video beside it closes the panel first.
      await h.click(h.videoAt(.2, .3));
      await _settle(tester);
      expect(panel, findsNothing);
      _expectCalls(h);
    });

    for (final (name, size) in [
      ('settings over a narrow video', const Size(800, 600)),
      ('speed popover', const Size(1280, 720)),
    ]) {
      testWidgets('the $name keeps its clicks; one outside only closes it', (
        tester,
      ) async {
        final h = await _open(tester, size: size);
        final l = _l(tester);
        final speed = size.width > 900;
        await h.click(
          tester.getCenter(
            find.byTooltip(speed ? l.playbackSpeed : l.plSettingsAndEffects),
          ),
        );
        await _settle(tester);
        final panel = find.byKey(Key(speed ? 'panel-speed' : 'panel-settings'));
        await h.click(tester.getRect(panel).topLeft + const Offset(4, 4));
        await _settle(tester);
        expect(panel, findsOneWidget);
        await h.click(h.videoAt(.1, .3));
        await _settle(tester);
        expect(panel, findsNothing);
        _expectCalls(h);
      });
    }

    for (final platform in [
      TargetPlatform.macOS,
      TargetPlatform.windows,
      TargetPlatform.linux,
    ]) {
      testWidgets('a click outside the menu only closes it '
          '(${platform.name})', (tester) async {
        final h = await _open(tester, platform: platform);
        final stop = find.text(_l(tester).plStop);
        await h.click(h.videoAt(.2, .3), button: kSecondaryButton);
        await _settle(tester);
        expect(stop, findsOneWidget);
        await h.click(h.videoAt(.8, .3));
        await _settle(tester);
        expect(stop, findsNothing);
        _expectCalls(h);

        // The next click is an ordinary one again.
        await h.click(h.videoAt(.8, .3));
        await _settle(tester);
        _expectCalls(h, pauses: 1);
      });

      testWidgets('a held press outside the menu does not boost '
          '(${platform.name})', (tester) async {
        final h = await _open(tester, platform: platform);
        await h.click(h.videoAt(.2, .3), button: kSecondaryButton);
        await _settle(tester);
        final pointer = await h.pointerDown(h.videoAt(.8, .3), kind: _mouse);
        await tester.pump(const Duration(milliseconds: 600));
        await pointer.up();
        await _settle(tester);
        expect(h.backend.speeds, isEmpty);
        _expectCalls(h);
      });

      testWidgets('a menu item does only its own job (${platform.name})', (
        tester,
      ) async {
        final h = await _open(tester, platform: platform);
        final l = _l(tester);
        await h.click(h.videoAt(.2, .3), button: kSecondaryButton);
        await _settle(tester);
        await h.click(tester.getCenter(find.text(l.pause)));
        await _settle(tester);
        expect(find.text(l.plStop), findsNothing);
        _expectCalls(h, pauses: 1);
      });
    }

    testWidgets('a second right click moves the macOS menu', (tester) async {
      final h = await _open(tester);
      final stop = find.text(_l(tester).plStop);
      await h.click(h.videoAt(.1, .2), button: kSecondaryButton);
      await _settle(tester);
      final first = tester.getTopLeft(stop);
      await h.click(h.videoAt(.6, .2), button: kSecondaryButton);
      await _settle(tester);
      expect(tester.getTopLeft(stop).dx, greaterThan(first.dx + 300));
      _expectCalls(h);
    });
  });

  testWidgets('the Windows title bar and the video keep their own input', (
    tester,
  ) async {
    const channel = MethodChannel('openplayx/window_chrome');
    final calls = <String>[];
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call.method);
      return call.method == 'isMaximized' ? false : null;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    final h = await _open(tester, platform: TargetPlatform.windows);
    expect(tester.getTopLeft(find.byType(PlayerPage)).dy, 32);
    calls.clear();

    const title = Offset(400, 16);
    await h.click(title);
    await _settle(tester);
    expect(calls, isEmpty);
    await h.click(title);
    await tester.pump(const Duration(milliseconds: 100));
    await h.click(title);
    await _settle(tester);
    expect(calls, ['toggleMaximize']);
    // A drag that ends over the video belongs to the title bar.
    var pointer = await h.pointerDown(title, kind: _mouse);
    await pointer.moveBy(const Offset(0, 200));
    await tester.pump(const Duration(milliseconds: 600));
    await pointer.up();
    await _settle(tester);
    expect(calls, ['toggleMaximize', 'startDrag']);
    _expectCalls(h);

    // Dragging or double clicking the video does not move the window.
    calls.clear();
    pointer = await h.pointerDown(h.videoAt(.2, .3), kind: _mouse);
    await pointer.moveBy(const Offset(100, 0));
    await pointer.up();
    await _settle(tester);
    await h.click(h.videoAt(.2, .3));
    await tester.pump(const Duration(milliseconds: 100));
    await h.click(h.videoAt(.2, .3));
    await _settle(tester);
    expect(calls, isEmpty);
    _expectCalls(h, fullscreen: [true]);
  });
}
