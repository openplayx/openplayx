import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/l10n/generated/app_localizations.dart';
import 'package:openplayx/presentation/player/player_page.dart';
import 'package:openplayx/presentation/player/state/desktop_chrome.dart';
import 'package:openplayx/presentation/player/state/player_prefs.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx_playback/playback.dart';

import '../../support/player_harness.dart';

const _edge = DesktopControlsMode.edge;
const _bothEdge = PlayerPrefs(windowControls: _edge, fullscreenControls: _edge);
const _all = {ChromeLayer.top, ChromeLayer.center, ChromeLayer.bottom};
const _top = {ChromeLayer.top}, _bottom = {ChromeLayer.bottom};
const _none = <ChromeLayer>{};
const _desktops = [
  TargetPlatform.macOS,
  TargetPlatform.windows,
  TargetPlatform.linux,
];

Duration _ms(int value) => Duration(milliseconds: value);

/// A playing player whose controls have left by themselves.
Future<PlayerHarness> _open(
  WidgetTester tester, {
  PlayerPrefs prefs = const PlayerPrefs(),
  TargetPlatform platform = TargetPlatform.macOS,
  Size? size,
  bool fullscreen = false,
}) async {
  final h = await PlayerHarness.open(
    tester,
    AppInteraction.desktop,
    position: const Duration(minutes: 2),
    platform: platform,
    prefs: prefs,
    size: size,
  );
  if (fullscreen) await _toggleFullscreen(h);
  await _idle(tester);
  expect(_shown(tester), _none);
  return h;
}

Future<void> _toggleFullscreen(PlayerHarness h) async {
  await h.press(LogicalKeyboardKey.keyF);
  await h.tester.pumpAndSettle();
}

/// Lets every hide timer and fade end.
Future<void> _idle(WidgetTester tester) async {
  await tester.pump(const Duration(seconds: 3));
  await tester.pumpAndSettle();
}

Set<ChromeLayer> _layers(PlayerHarness h) => h.page.desktopLayers;

/// The layers as drawn: their opacity, not the state behind it.
Set<ChromeLayer> _shown(WidgetTester tester) => {
  for (final (layer, control) in [
    (ChromeLayer.top, find.byTooltip(_l(tester).back)),
    (ChromeLayer.center, find.byKey(const ValueKey('player-play-pause'))),
    (ChromeLayer.bottom, find.byKey(const Key('player-control-bar'))),
  ])
    if (tester
            .widget<AnimatedOpacity>(
              find
                  .ancestor(of: control, matching: find.byType(AnimatedOpacity))
                  .first,
            )
            .opacity ==
        1)
      layer,
};

AppLocalizations _l(WidgetTester tester) =>
    AppLocalizations.of(tester.element(find.byType(PlayerPage)));

MouseCursor _cursor(WidgetTester tester) =>
    tester.binding.mouseTracker.debugDeviceActiveCursor(1)!;

int _count(PlayerHarness h, InteractionEvent event) => h.log.of(event).length;

void main() {
  group('edge', () {
    for (final platform in _desktops) {
      testWidgets('full screen: the middle shows nothing, each edge only its '
          'bar (${platform.name})', (tester) async {
        final h = await _open(
          tester,
          platform: platform,
          prefs: const PlayerPrefs(fullscreenControls: _edge),
          fullscreen: true,
        );
        final mouse = await h.mouse(h.videoAt(.5, .5));
        for (var i = 0; i < 40; i++) {
          await mouse.moveTo(h.videoAt(.3 + i * .01, .4 + (i % 5) * .04));
          await tester.pump(_ms(100));
          expect(_shown(tester), _none);
        }
        await mouse.moveTo(h.videoAt(.5, .97));
        await tester.pump();
        expect(_shown(tester), _bottom);
        await mouse.moveTo(h.videoAt(.5, .03));
        await tester.pump();
        expect(_shown(tester), _top);
        expect(h.page.controlsVisibility.value, isFalse);
        await mouse.leave();
        await _idle(tester);
      });
    }

    testWidgets('a bar leaves 2 s after the mouse, whatever moves in the '
        'middle', (tester) async {
      final h = await _open(tester, prefs: _bothEdge);
      final mouse = await h.mouse(h.videoAt(.5, .5));
      for (final (y, bar) in [(.97, _bottom), (.03, _top)]) {
        await mouse.moveTo(h.videoAt(.5, y));
        // Resting there keeps it.
        await tester.pump(const Duration(seconds: 5));
        expect(_shown(tester), bar);
        await mouse.moveTo(h.videoAt(.5, .5));
        for (var i = 0; i < 19; i++) {
          await tester.pump(_ms(100));
          await mouse.moveTo(h.videoAt(.5, .5 + (i % 2) * .02));
          expect(_shown(tester), bar);
        }
        await tester.pump(_ms(99));
        expect(_shown(tester), bar);
        await tester.pump(_ms(1));
        expect(_shown(tester), _none);
      }
      await mouse.leave();
      await _idle(tester);
    });

    testWidgets('coming back restarts the 2 s', (tester) async {
      final h = await _open(tester, prefs: _bothEdge);
      final mouse = await h.mouse(h.videoAt(.5, .97));
      await tester.pump();
      expect(_shown(tester), _bottom);
      await mouse.moveTo(h.videoAt(.5, .5));
      await tester.pump(_ms(1000));
      await mouse.moveTo(h.videoAt(.5, .97));
      await tester.pump(_ms(900));
      await mouse.moveTo(h.videoAt(.5, .5));
      await tester.pump(_ms(1900));
      expect(_shown(tester), _bottom);
      await tester.pump(_ms(100));
      expect(_shown(tester), _none);
      await _idle(tester);
    });

    testWidgets('a bar leaves 2 s after the mouse left the window', (
      tester,
    ) async {
      final h = await _open(tester, prefs: _bothEdge);
      final mouse = await h.mouse(h.videoAt(.5, .97));
      await tester.pump(const Duration(seconds: 4));
      expect(_shown(tester), _bottom);
      await mouse.leave();
      await tester.pump(_ms(1999));
      expect(_shown(tester), _bottom);
      await tester.pump(_ms(1));
      expect(_shown(tester), _none);
      await tester.pumpAndSettle();
    });

    testWidgets('the part of a tall bar outside the lane keeps it', (
      tester,
    ) async {
      final h = await _open(tester, prefs: _bothEdge);
      final bar = tester.getRect(find.byKey(const Key('player-control-bar')));
      expect(bar.height, greaterThan(120));
      final edge = bar.topCenter + const Offset(0, 5);
      final mouse = await h.mouse(edge);
      await mouse.moveTo(edge + const Offset(4, 0));
      await tester.pump();
      expect(_shown(tester), _none);
      await mouse.moveTo(h.videoAt(.5, .97));
      await tester.pump();
      await mouse.moveTo(edge);
      await tester.pump(const Duration(seconds: 5));
      expect(_shown(tester), _bottom);
      await mouse.leave();
      await _idle(tester);
    });

    testWidgets('I shows everything; then only the bar at the mouse stays', (
      tester,
    ) async {
      final h = await _open(tester, prefs: _bothEdge);
      await h.press(LogicalKeyboardKey.keyI);
      await tester.pump();
      expect(_shown(tester), _all);
      final mouse = await h.mouse(h.videoAt(.5, .97));
      await tester.pump(const Duration(seconds: 2));
      expect(_shown(tester), _bottom);
      // It hides all of them too, until the mouse moves again.
      await h.press(LogicalKeyboardKey.keyI);
      await tester.pump();
      expect(_shown(tester), _all);
      await h.press(LogicalKeyboardKey.keyI);
      await tester.pumpAndSettle();
      expect(_shown(tester), _none);
      await mouse.moveTo(h.videoAt(.51, .97));
      await tester.pump();
      expect(_shown(tester), _bottom);
      await mouse.leave();
      await _idle(tester);
    });

    testWidgets('the centre buttons stay while the mouse is on them', (
      tester,
    ) async {
      final h = await _open(tester, prefs: _bothEdge);
      await h.press(LogicalKeyboardKey.keyI);
      await tester.pump();
      final mouse = await h.mouse(
        tester.getCenter(find.byTooltip(_l(tester).forward(10))),
      );
      await tester.pump(const Duration(seconds: 5));
      expect(_shown(tester), _all);
      await mouse.moveTo(h.videoAt(.2, .5));
      await tester.pump();
      await tester.pump(const Duration(seconds: 2));
      expect(_shown(tester), _none);
      await _idle(tester);
    });

    testWidgets('the cursor follows movement and rests after 2 s', (
      tester,
    ) async {
      final h = await _open(tester, prefs: _bothEdge);
      final mouse = await h.mouse(h.videoAt(.5, .5));
      await mouse.moveTo(h.videoAt(.51, .5));
      await tester.pump();
      expect(_cursor(tester), isNot(SystemMouseCursors.none));
      await tester.pump(const Duration(seconds: 2));
      await tester.pump();
      expect(_shown(tester), _none);
      expect(_cursor(tester), SystemMouseCursors.none);
      await mouse.moveTo(h.videoAt(.5, .97));
      await tester.pump(const Duration(seconds: 5));
      expect(_cursor(tester), isNot(SystemMouseCursors.none));
      await mouse.leave();
      await _idle(tester);
    });

    testWidgets('a pause and an error show everything and keep it', (
      tester,
    ) async {
      final h = await _open(tester, prefs: _bothEdge);
      final mouse = await h.mouse(h.videoAt(.2, .5));
      // A bar on its way out does not take the full controls along.
      await mouse.moveTo(h.videoAt(.5, .97));
      await tester.pump();
      await mouse.moveTo(h.videoAt(.2, .5));
      await tester.pump(_ms(1500));
      await h.press(LogicalKeyboardKey.space);
      await tester.pump(const Duration(seconds: 6));
      expect(_shown(tester), _all);
      // Hidden by hand they come back with the mouse, as before.
      await h.press(LogicalKeyboardKey.keyI);
      await tester.pump();
      expect(_shown(tester), _none);
      await mouse.moveTo(h.videoAt(.2, .52));
      await tester.pump();
      expect(_shown(tester), _all);
      await h.press(LogicalKeyboardKey.space);
      await _idle(tester);
      expect(_shown(tester), _none);
      h.backend.report(status: PlaybackStatus.error);
      await tester.pump(const Duration(seconds: 6));
      expect(_layers(h), _all);
      expect(find.byKey(const ValueKey('player-error-back')), findsOneWidget);
      await mouse.leave();
      await _idle(tester);
    });

    testWidgets('a panel keeps the bar it opened from', (tester) async {
      final h = await _open(tester, prefs: _bothEdge);
      final mouse = await h.mouse(h.videoAt(.5, .97));
      await tester.pump();
      final button = tester.getCenter(find.byTooltip(_l(tester).playbackSpeed));
      await mouse.moveTo(button);
      await mouse.down(button);
      await mouse.up();
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('panel-speed')), findsOneWidget);
      await mouse.moveTo(h.videoAt(.3, .03));
      await tester.pump(const Duration(seconds: 6));
      expect(_shown(tester), _bottom);
      await h.press(LogicalKeyboardKey.escape);
      await tester.pump(_ms(1900));
      expect(find.byKey(const Key('panel-speed')), findsNothing);
      expect(_shown(tester), _bottom);
      await mouse.leave();
      await _idle(tester);
      expect(_shown(tester), _none);
    });

    testWidgets('a dialog shows everything', (tester) async {
      final h = await _open(tester, prefs: _bothEdge);
      final time = tester.getCenter(find.byKey(const Key('playback-time')));
      final mouse = await h.mouse(time);
      await tester.pump();
      expect(_shown(tester), _bottom);
      await h.click(time);
      await tester.pump(_ms(100));
      await h.click(time);
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('jump-to-time-input')), findsOneWidget);
      await tester.pump(const Duration(seconds: 6));
      expect(_shown(tester), _all);
      await h.tap(find.text(_l(tester).cancel));
      await tester.pumpAndSettle();
      await mouse.moveTo(h.videoAt(.2, .5));
      await _idle(tester);
      expect(_shown(tester), _none);
    });

    testWidgets('a drag of the timeline keeps the bottom bar', (tester) async {
      final h = await _open(tester, prefs: _bothEdge);
      final bar = tester.getCenter(h.seekBar);
      final mouse = await h.mouse(bar);
      await tester.pump();
      await mouse.down(bar);
      await mouse.moveTo(bar + const Offset(60, 0));
      await tester.pump();
      await mouse.moveTo(h.videoAt(.6, .5));
      await tester.pump(const Duration(seconds: 6));
      expect(_shown(tester), _bottom);
      expect(h.backend.seeks, isEmpty);
      await mouse.up();
      await tester.pump();
      expect(h.backend.seeks, hasLength(1));
      expect(_shown(tester), _bottom);
      await tester.pump(const Duration(seconds: 2));
      expect(_shown(tester), _none);
      await _idle(tester);
    });

    testWidgets('the keyboard focus shows and keeps its layer', (tester) async {
      final h = await _open(tester, prefs: _bothEdge);
      Focus.of(
        tester.element(
          find.descendant(
            of: find.byTooltip(_l(tester).playerVolume),
            matching: find.byType(Icon),
          ),
        ),
      ).requestFocus();
      await tester.pump();
      await tester.pump();
      expect(_shown(tester), _bottom);
      await tester.pump(const Duration(seconds: 6));
      expect(_shown(tester), _bottom);
      // Hiding by hand never leaves the focus on something invisible.
      await h.press(LogicalKeyboardKey.keyI);
      await tester.pump();
      await h.press(LogicalKeyboardKey.keyI);
      await tester.pumpAndSettle();
      expect(_shown(tester), _none);
      expect(FocusManager.instance.primaryFocus!.debugLabel, 'player-keyboard');
    });

    testWidgets('no timer outlives the page', (tester) async {
      final h = await _open(tester, prefs: _bothEdge);
      final mouse = await h.mouse(h.videoAt(.5, .97));
      await mouse.moveTo(h.videoAt(.5, .5));
      await tester.pump(_ms(100));
      await tester.pumpWidget(const SizedBox());
    });
  });

  group('modes', () {
    testWidgets('window and full screen each have their own', (tester) async {
      final h = await _open(
        tester,
        prefs: const PlayerPrefs(fullscreenControls: _edge),
      );
      final mouse = await h.mouse(h.videoAt(.2, .5));
      await mouse.moveTo(h.videoAt(.2, .52));
      await tester.pump();
      expect(_shown(tester), _all);
      await _toggleFullscreen(h);
      await tester.pump(const Duration(seconds: 2));
      await tester.pump();
      expect(_shown(tester), _none);
      await mouse.moveTo(h.videoAt(.2, .5));
      await tester.pump();
      expect(_shown(tester), _none);
      await _toggleFullscreen(h);
      expect(_shown(tester), _none);
      await mouse.moveTo(h.videoAt(.2, .52));
      await tester.pump();
      expect(_shown(tester), _all);
      await _idle(tester);
      expect(_shown(tester), _none);
    });

    testWidgets('leaving edge at a bar keeps the controls until the mouse '
        'goes', (tester) async {
      final h = await _open(
        tester,
        prefs: const PlayerPrefs(fullscreenControls: _edge),
        fullscreen: true,
      );
      final mouse = await h.mouse(h.videoAt(.5, .97));
      await tester.pump();
      expect(_shown(tester), _bottom);
      final button = tester.getCenter(
        find.byTooltip(_l(tester).plExitFullscreen),
      );
      await mouse.moveTo(button);
      await mouse.down(button);
      await mouse.up();
      await tester.pumpAndSettle();
      expect(h.fullscreenCalls, [true, false]);
      await tester.pump(const Duration(seconds: 5));
      expect(_shown(tester), _all);
      await mouse.leave();
      await _idle(tester);
      expect(_shown(tester), _none);
    });
  });

  testWidgets('new preferences apply to the open player', (tester) async {
    final h = await _open(tester);
    final mouse = await h.mouse(h.videoAt(.2, .5));
    await h.setPrefs(_bothEdge);
    await tester.pump();
    await mouse.moveTo(h.videoAt(.2, .52));
    await tester.pump();
    expect(_shown(tester), _none);
    await mouse.moveTo(h.videoAt(.2, .97));
    await tester.pump();
    expect(_shown(tester), _bottom);
    await h.setPrefs(const PlayerPrefs());
    await tester.pump();
    expect(_shown(tester), _all);
    await mouse.leave();
    await _idle(tester);
    expect(_shown(tester), _none);
  });

  testWidgets('the centre buttons can move to the bottom bar', (tester) async {
    final h = await _open(tester);
    final play = find.byKey(const ValueKey('player-play-pause'));
    final inBar = find.descendant(
      of: find.byKey(const Key('player-control-bar')),
      matching: play,
    );
    expect(play, findsOneWidget);
    expect(inBar, findsNothing);
    await h.setPrefs(const PlayerPrefs(centerButtons: false));
    await tester.pump();
    expect(play, findsOneWidget);
    expect(inBar, findsOneWidget);
    final mouse = await h.mouse(h.videoAt(.2, .5));
    await mouse.moveTo(h.videoAt(.2, .52));
    await tester.pumpAndSettle();
    await h.click(tester.getCenter(play));
    await tester.pump();
    expect(_count(h, InteractionEvent.pause), 1);
    await h.click(tester.getCenter(find.byTooltip(_l(tester).forward(10))));
    await tester.pump();
    expect(h.backend.seeks, hasLength(1));
    // The middle still says that it loads.
    expect(find.byKey(const Key('player-loading')), findsNothing);
    h.backend.report(status: PlaybackStatus.opening);
    await tester.pump();
    final loading = find.byKey(const Key('player-loading'));
    expect(loading, findsOneWidget);
    expect(tester.getCenter(loading).dy, lessThan(tester.getTopLeft(inBar).dy));
    expect(inBar, findsOneWidget);
    h.backend.report(status: PlaybackStatus.paused);
    await h.setPrefs(const PlayerPrefs());
    await tester.pump();
    expect(inBar, findsNothing);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('picture in picture keeps its few controls together', (
    tester,
  ) async {
    const channel = MethodChannel('openplayx/picture_in_picture');
    final messenger = tester.binding.defaultBinaryMessenger;
    Future<void> changed(bool active) => messenger.handlePlatformMessage(
      channel.name,
      const StandardMethodCodec().encodeMethodCall(
        MethodCall('changed', active),
      ),
      (_) {},
    );
    messenger.setMockMethodCallHandler(channel, (call) async {
      if (call.method == 'enter') await changed(true);
      if (call.method == 'exit') await changed(false);
      return true;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    final h = await _open(tester, prefs: _bothEdge, size: const Size(480, 270));
    final l = _l(tester);
    final mouse = await h.mouse(h.videoAt(.2, .5));
    await h.press(LogicalKeyboardKey.keyI);
    await tester.pump();
    await h.tap(find.byTooltip(l.plPictureInPicture));
    await tester.pumpAndSettle();
    final exit = find.byTooltip(l.plExitPictureInPicture);
    expect(exit.hitTestable(), findsOneWidget);
    expect(find.byKey(const Key('edge-progress')), findsNothing);
    await _idle(tester);
    expect(exit.hitTestable(), findsNothing);
    await mouse.moveTo(h.videoAt(.2, .55));
    await tester.pump();
    expect(exit.hitTestable(), findsOneWidget);
    expect(find.byTooltip(l.close).hitTestable(), findsOneWidget);
    await h.press(LogicalKeyboardKey.escape);
    await _idle(tester);
    await mouse.moveTo(h.videoAt(.2, .5));
    await tester.pump();
    expect(_shown(tester), _none);
    await mouse.leave();
    await _idle(tester);
  });

  testWidgets('edge: keys and the wheel show their message, not the bars', (
    tester,
  ) async {
    final h = await _open(tester, prefs: _bothEdge);
    await h.press(LogicalKeyboardKey.arrowRight);
    await tester.pump(_ms(50));
    expect(find.byKey(const Key('player-osd')), findsOneWidget);
    expect(_shown(tester), _none);
    await h.scroll(h.videoAt(.2, .5), const Offset(0, 40));
    await tester.pump(_ms(50));
    expect(find.byKey(const Key('volume-feedback')), findsOneWidget);
    expect(_shown(tester), _none);
    await _idle(tester);
  });

  group('timer', () {
    for (final mode in DesktopControlsMode.values) {
      final prefs = PlayerPrefs(windowControls: mode);
      for (final platform in _desktops) {
        testWidgets('an open menu keeps the controls (${mode.name}, '
            '${platform.name})', (tester) async {
          final h = await _open(tester, prefs: prefs, platform: platform);
          await h.press(LogicalKeyboardKey.keyI);
          await tester.pump(_ms(1000));
          await h.click(h.videoAt(.2, .5), button: kSecondaryButton);
          await tester.pumpAndSettle();
          final item = find.text(_l(tester).plStop);
          expect(item, findsOneWidget);
          await tester.pump(const Duration(seconds: 10));
          expect(_shown(tester), _all);
          await h.press(LogicalKeyboardKey.escape);
          await tester.pumpAndSettle();
          if (item.evaluate().isNotEmpty) {
            await h.click(h.videoAt(.9, .5));
            await tester.pumpAndSettle();
          }
          expect(item, findsNothing);
          expect(h.exits, 0);
          expect(_shown(tester), _all);
          await _idle(tester);
          expect(_shown(tester), _none);
        });
      }

      testWidgets('the focus on a control keeps it (${mode.name})', (
        tester,
      ) async {
        final h = await _open(tester, prefs: prefs);
        await h.press(LogicalKeyboardKey.keyI);
        await tester.pump(_ms(1000));
        Focus.of(
          tester.element(
            find.descendant(
              of: find.byTooltip(_l(tester).playerVolume),
              matching: find.byType(Icon),
            ),
          ),
        ).requestFocus();
        await tester.pump(const Duration(seconds: 6));
        expect(_shown(tester), _all);
        // A click on the video takes the focus back, and pauses.
        await h.click(h.videoAt(.2, .5));
        await tester.pump(_ms(350));
        await h.press(LogicalKeyboardKey.space);
        await _idle(tester);
        expect(_shown(tester), _none);
      });
    }
  });

  group('hidden and fading bars let the mouse through', () {
    for (final mode in DesktopControlsMode.values) {
      for (final fading in [false, true]) {
        for (final platform in _desktops) {
          testWidgets('${mode.name}, ${fading ? 'fading' : 'hidden'}, '
              '${platform.name}', (tester) async {
            final h = await _open(
              tester,
              platform: platform,
              prefs: PlayerPrefs(windowControls: mode),
            );
            await h.backend.setVolume(50);
            await tester.pump();
            final mouse = await h.mouse(h.videoAt(.2, .5));
            // Events at a bar without a movement there, which would show it.
            Future<void> hide() async {
              await mouse.moveTo(h.videoAt(.2, .5));
              await _idle(tester);
              if (!fading) return;
              await h.press(LogicalKeyboardKey.keyI);
              await tester.pumpAndSettle();
              await h.press(LogicalKeyboardKey.keyI);
              await tester.pump(_ms(50));
            }

            final l = _l(tester);
            final spots = [
              tester.getCenter(find.byTooltip(l.back)),
              tester.getCenter(find.byTooltip(l.forward(10))),
              tester.getCenter(h.seekBar),
              tester.getCenter(find.byTooltip(l.plFullscreen)),
            ];
            for (final at in spots) {
              await hide();
              expect(_layers(h), _none);
              final pauses = _count(h, InteractionEvent.pause);
              await h.click(at);
              await tester.pump(_ms(350));
              await tester.pump();
              expect(_count(h, InteractionEvent.pause), pauses + 1);
              await h.press(LogicalKeyboardKey.space);

              await hide();
              expect(_layers(h), _none);
              final volumes = h.backend.volumes.length;
              await h.scroll(at, const Offset(0, 100));
              await tester.pump(_ms(10));
              expect(h.backend.volumes.length, volumes + 1);

              await hide();
              expect(_layers(h), _none);
              await h.click(at, button: kSecondaryButton);
              await tester.pumpAndSettle();
              final item = find.text(l.plStop);
              expect(item, findsOneWidget);
              // The other side: the menu, whose items differ by system, opens
              // where the click was.
              final left = at.dx < h.videoAt(.5, .5).dx;
              await h.click(h.videoAt(left ? .98 : .02, .5));
              await tester.pumpAndSettle();
              expect(item, findsNothing);
            }
            expect(h.backend.seeks, isEmpty);
            expect(h.fullscreenCalls, isEmpty);
            expect(h.exits, 0);
            await _idle(tester);
          });
        }
      }
    }
  });

  group('thin progress', () {
    final line = find.byKey(const Key('edge-progress'));
    double opacity(WidgetTester tester) => tester
        .widget<AnimatedOpacity>(
          find.ancestor(of: line, matching: find.byType(AnimatedOpacity)).first,
        )
        .opacity;

    testWidgets('shows the position under the hidden bar, 2 px high, and '
        'takes no input', (tester) async {
      final h = await _open(tester, prefs: _bothEdge);
      expect(opacity(tester), 1);
      final mouse = await h.mouse(h.videoAt(.2, .5));
      final rect = tester.getRect(line);
      expect(rect, const Rect.fromLTRB(0, 718, 1280, 720));
      expect(
        tester
            .getSize(
              find.descendant(
                of: find.descendant(
                  of: line,
                  matching: find.byType(FractionallySizedBox),
                ),
                matching: find.byType(ColoredBox),
              ),
            )
            .width,
        closeTo(1280 * .2, .5),
      );
      expect(line.hitTestable(), findsNothing);
      await h.click(rect.center);
      await tester.pump(_ms(350));
      await tester.pump();
      expect(h.backend.seeks, isEmpty);
      expect(_count(h, InteractionEvent.pause), 1);
      expect(opacity(tester), 0);
      await h.press(LogicalKeyboardKey.space);
      await _idle(tester);
      // Only the top bar: the line stays.
      await mouse.moveTo(h.videoAt(.5, .03));
      await tester.pump();
      expect(_shown(tester), _top);
      expect(opacity(tester), 1);
      await mouse.leave();
      await _idle(tester);
    });

    testWidgets('can be turned off and is not part of classic', (tester) async {
      await _open(
        tester,
        prefs: const PlayerPrefs(
          windowControls: _edge,
          fullscreenControls: _edge,
          edgeProgress: false,
        ),
      );
      expect(line, findsNothing);
      await tester.pumpWidget(const SizedBox());
      await _open(tester);
      expect(line, findsNothing);
    });

    testWidgets('needs a known duration', (tester) async {
      final h = await _open(tester, prefs: _bothEdge);
      h.backend.report(duration: Duration.zero);
      await tester.pump();
      expect(line, findsNothing);
    });
  });

  group('classic', () {
    testWidgets('is the default', (tester) async {
      const prefs = PlayerPrefs();
      expect(prefs.windowControls, DesktopControlsMode.classic);
      expect(prefs.fullscreenControls, DesktopControlsMode.classic);
    });

    for (final fullscreen in [false, true]) {
      testWidgets('any movement shows everything, 2 s without one hides it '
          '(full screen: $fullscreen)', (tester) async {
        final h = await _open(tester, fullscreen: fullscreen);
        final mouse = await h.mouse(h.videoAt(.2, .5));
        await tester.pump();
        expect(_shown(tester), _none);
        // Also where a hidden bar is.
        for (final at in [
          h.videoAt(.2, .4),
          h.videoAt(.2, .99),
          h.videoAt(.4, .01),
        ]) {
          await mouse.moveTo(at);
          await tester.pump();
          expect(_shown(tester), _all);
          expect(h.page.controlsVisibility.value, isTrue);
          await mouse.moveTo(h.videoAt(.2, .5));
          await tester.pump(_ms(1500));
          expect(_shown(tester), _all);
          await mouse.moveTo(h.videoAt(.21, .5));
          await tester.pump(_ms(1999));
          expect(_shown(tester), _all);
          await tester.pump(_ms(1));
          expect(_shown(tester), _none);
          await tester.pumpAndSettle();
          expect(_cursor(tester), SystemMouseCursors.none);
        }
      });
    }

    testWidgets('the mouse on a bar keeps everything', (tester) async {
      final h = await _open(tester);
      final mouse = await h.mouse(h.videoAt(.5, .5));
      for (final y in [.97, .01]) {
        await mouse.moveTo(h.videoAt(.5, y));
        await tester.pump();
        await tester.pump(const Duration(seconds: 6));
        expect(_shown(tester), _all);
      }
      await mouse.leave();
      await tester.pump();
      await tester.pump(const Duration(seconds: 2));
      expect(_shown(tester), _none);
      await tester.pumpAndSettle();
    });

    testWidgets('a panel shows everything', (tester) async {
      final h = await _open(tester);
      await h.press(LogicalKeyboardKey.keyI);
      await tester.pump();
      await h.click(tester.getCenter(find.byTooltip(_l(tester).playbackSpeed)));
      await tester.pump(const Duration(seconds: 6));
      expect(_shown(tester), _all);
      await h.press(LogicalKeyboardKey.escape);
      await _idle(tester);
      expect(_shown(tester), _none);
    });
  });
}
