import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/playback/models/playback_intent.dart';
import 'package:openplayx/presentation/player/widgets/player_widgets.dart';
import 'package:openplayx/presentation/shared/adaptations/tv/tv_action.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx_playback/playback.dart';

import '../../support/player_harness.dart';

const _s120 = Duration(seconds: 120);

/// Every way to preview a position before it is submitted.
enum _Surface {
  desktopBar(AppInteraction.desktop),
  mobileBar(AppInteraction.mobile),
  mobileSwipe(AppInteraction.mobile),
  tvTimeline(AppInteraction.tv);

  const _Surface(this.interaction);
  final AppInteraction interaction;
}

/// A preview in progress. [finish] is what would have submitted it.
class _Preview {
  _Preview(this.h, this.surface, this.pointer);
  final PlayerHarness h;
  final _Surface surface;
  final HarnessPointer? pointer;

  static Future<_Preview> start(PlayerHarness h, _Surface surface) async {
    HarnessPointer? pointer;
    if (surface == _Surface.tvTimeline) {
      await h.focusTv('seek');
      await h.press(LogicalKeyboardKey.arrowRight);
    } else {
      pointer = await h.pointerDown(
        surface == _Surface.mobileSwipe
            ? h.videoAt(.3, .3)
            : h.tester.getCenter(h.seekBar),
      );
      await pointer.moveBy(const Offset(60, 0));
      await pointer.moveBy(const Offset(60, 0));
    }
    await h.tester.pump();
    return _Preview(h, surface, pointer);
  }

  Future<void> update() async {
    if (pointer == null) {
      await h.keyDown(LogicalKeyboardKey.arrowRight);
      await h.keyUp(LogicalKeyboardKey.arrowRight);
    } else {
      await pointer!.moveBy(const Offset(1, 0));
    }
  }

  Future<void> finish() async {
    if (pointer == null) {
      await h.press(LogicalKeyboardKey.select);
    } else {
      await pointer!.moveBy(const Offset(40, 0));
      await pointer!.up();
    }
    await h.tester.pumpAndSettle();
  }
}

Future<PlayerHarness> _open(
  WidgetTester tester,
  _Surface surface, {
  bool paused = false,
}) async {
  final h = await PlayerHarness.open(
    tester,
    surface.interaction,
    position: _s120,
  );
  if (paused) {
    await h.backend.pause();
    await tester.pump();
  }
  return h;
}

/// Position drawn by the timeline, in milliseconds.
double _shown(PlayerHarness h, _Surface surface) {
  if (surface != _Surface.tvTimeline) {
    return h.tester.widget<PlayerSeekBar>(h.seekBar).value;
  }
  final bar = h.tester.widget<LinearProgressIndicator>(
    find.descendant(
      of: find.byKey(const ValueKey('tv-player-seek')),
      matching: find.byType(LinearProgressIndicator),
    ),
  );
  return bar.value! * h.backend.value.duration.inMilliseconds;
}

int _cancels(PlayerHarness h) =>
    h.log.intents(PlaybackIntentKind.seekCancel).length;

void _expectNothingPreviewed(PlayerHarness h, _Surface surface) {
  expect(find.byKey(const Key('seek-feedback')), findsNothing);
  if (h.seekBar.evaluate().isNotEmpty ||
      find.byKey(const ValueKey('tv-player-seek')).evaluate().isNotEmpty) {
    expect(
      _shown(h, surface),
      closeTo(h.backend.value.position.inMilliseconds, 1),
    );
  }
}

void main() {
  for (final surface in _Surface.values) {
    group(surface.name, () {
      for (final paused in [false, true]) {
        final state = paused ? 'paused' : 'playing';
        final status = paused ? PlaybackStatus.paused : PlaybackStatus.playing;

        testWidgets('$state: 100 updates do not seek, finishing seeks once', (
          tester,
        ) async {
          final h = await _open(tester, surface, paused: paused);
          final commands = h.log.entries
              .where((e) => e.event == InteractionEvent.pause)
              .length;
          final preview = await _Preview.start(h, surface);
          for (var i = 0; i < 100; i++) {
            await preview.update();
          }
          expect(h.backend.seeks, isEmpty);
          expect(h.tools.position, _s120);
          await preview.finish();
          expect(h.backend.seeks, hasLength(1));
          expect(
            h.backend.seeks.single,
            h.log.intents(PlaybackIntentKind.seekPreview).last.target,
          );
          expect(_cancels(h), 0);
          expect(h.backend.value.status, status);
          expect(h.log.of(InteractionEvent.play), isEmpty);
          expect(h.log.of(InteractionEvent.pause), hasLength(commands));
        });

        testWidgets('$state: Esc only drops the preview', (tester) async {
          final h = await _open(tester, surface, paused: paused);
          final preview = await _Preview.start(h, surface);
          await h.keyDown(LogicalKeyboardKey.escape);
          await h.keyRepeat(LogicalKeyboardKey.escape);
          await h.keyUp(LogicalKeyboardKey.escape);
          await tester.pump();
          expect(h.exits, 0);
          expect(_cancels(h), 1);
          expect(h.page.controlsVisibility.value, isTrue);
          _expectNothingPreviewed(h, surface);
          await preview.finish();
          expect(h.backend.seeks, isEmpty);
          expect(h.backend.value.status, status);
          expect(h.backend.value.position, _s120);
          expect(_cancels(h), 1);
        });
      }

      testWidgets('Back only drops the preview', (tester) async {
        final h = await _open(tester, surface);
        final preview = await _Preview.start(h, surface);
        await h.press(LogicalKeyboardKey.goBack);
        await tester.pump();
        expect(h.exits, 0);
        expect(_cancels(h), 1);
        _expectNothingPreviewed(h, surface);
        await preview.finish();
        expect(h.backend.seeks, isEmpty);
      });

      final triggers = <String, Future<void> Function(PlayerHarness)>{
        'background': (h) async {
          h.tester.binding.handleAppLifecycleStateChanged(
            AppLifecycleState.paused,
          );
          // Frames are off in the background; look at the state anyway.
          h.tester.binding.scheduleForcedFrame();
          await h.tester.pump();
          _expectNothingPreviewed(h, surface);
          h.tester.binding.handleAppLifecycleStateChanged(
            AppLifecycleState.resumed,
          );
        },
        'other media': (h) async {
          h.backend.startPosition = const Duration(seconds: 5);
          await h.openNext();
        },
        'stop': (h) => h.page.stopPlayback(),
        'a playback error': (h) async =>
            h.backend.report(status: PlaybackStatus.error),
        'media that stops being seekable': (h) async =>
            h.backend.report(canSeek: false),
        'a route on top': (h) async {
          unawaited(
            Navigator.of(h.page.context).push(
              PageRouteBuilder<void>(
                opaque: false,
                pageBuilder: (_, _, _) => const SizedBox.shrink(),
              ),
            ),
          );
          await h.tester.pump();
          await h.tester.pump();
          _expectNothingPreviewed(h, surface);
          Navigator.of(h.page.context).pop();
        },
      };
      for (final MapEntry(key: name, value: trigger) in triggers.entries) {
        testWidgets('$name drops the preview', (tester) async {
          final h = await _open(tester, surface);
          final preview = await _Preview.start(h, surface);
          await trigger(h);
          await tester.pump();
          expect(_cancels(h), 1);
          _expectNothingPreviewed(h, surface);
          await preview.finish();
          expect(h.backend.seeks, isEmpty);
          expect(_cancels(h), 1);
        });
      }

      testWidgets('leaving the page drops the preview and its timers', (
        tester,
      ) async {
        final h = await _open(tester, surface);
        final preview = await _Preview.start(h, surface);
        // Flutter's own double-tap recognizer times the press for 40 ms.
        await tester.pump(const Duration(milliseconds: 40));
        await tester.pumpWidget(const SizedBox());
        expect(_cancels(h), 1);
        await preview.pointer?.up();
        await tester.pump();
        expect(h.backend.seeks, isEmpty);
      });

      testWidgets('the controls hide again after a dropped preview', (
        tester,
      ) async {
        final h = await _open(tester, surface);
        final preview = await _Preview.start(h, surface);
        await h.playFor(const Duration(seconds: 6));
        expect(h.page.controlsVisibility.value, isTrue);
        await h.press(LogicalKeyboardKey.escape);
        await preview.pointer?.up();
        // Playback went on during the preview and does not go back.
        expect(h.tools.position, const Duration(seconds: 126));
        // Longer on TV, where the focus is in the controls.
        await h.playFor(
          Duration(seconds: surface == _Surface.tvTimeline ? 16 : 6),
        );
        expect(h.page.controlsVisibility.value, isFalse);
        expect(h.backend.seeks, isEmpty);
      });

      if (surface != _Surface.tvTimeline) {
        testWidgets('a cancelled pointer drops the preview', (tester) async {
          final h = await _open(tester, surface);
          final preview = await _Preview.start(h, surface);
          await preview.pointer!.cancel();
          await tester.pumpAndSettle();
          expect(h.backend.seeks, isEmpty);
          expect(_cancels(h), 1);
          _expectNothingPreviewed(h, surface);
          expect(h.backend.value.status, PlaybackStatus.playing);

          // The next drag works as before.
          final next = await _Preview.start(h, surface);
          await next.finish();
          expect(h.backend.seeks, hasLength(1));
        });

        testWidgets('a second finger drops the preview', (tester) async {
          final h = await _open(tester, surface);
          final preview = await _Preview.start(h, surface);
          final second = await h.pointerDown(h.videoAt(.7, .3));
          await tester.pump();
          expect(_cancels(h), 1);
          _expectNothingPreviewed(h, surface);
          // Neither the second finger nor the one that stays takes it up again.
          await tester.pump(const Duration(milliseconds: 400));
          await second.up();
          await preview.pointer!.moveBy(const Offset(40, 0));
          await preview.finish();
          expect(h.backend.seeks, isEmpty);
          expect(h.backend.value.status, PlaybackStatus.playing);
          // Let the double-tap window of the second finger pass.
          await tester.pump(const Duration(seconds: 1));
        });
      }
    });
  }

  testWidgets('desktop: a panel or dialog drops the preview', (tester) async {
    final h = await _open(tester, _Surface.desktopBar);
    var preview = await _Preview.start(h, _Surface.desktopBar);
    await h.keyDown(LogicalKeyboardKey.shiftLeft);
    await h.press(LogicalKeyboardKey.slash);
    await h.keyUp(LogicalKeyboardKey.shiftLeft);
    await tester.pump();
    expect(_cancels(h), 1);
    await preview.finish();
    expect(h.backend.seeks, isEmpty);
    await h.press(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(h.exits, 0);

    preview = await _Preview.start(h, _Surface.desktopBar);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.metaLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyT);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.metaLeft);
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('jump-to-time-input')), findsOneWidget);
    expect(_cancels(h), 2);
    await preview.finish();
    expect(h.backend.seeks, isEmpty);
  });

  testWidgets('desktop: Esc drops the preview before it closes a panel', (
    tester,
  ) async {
    final h = await _open(tester, _Surface.desktopBar);
    await tester.tap(find.byTooltip(h.page.l.plSettingsAndEffects));
    await tester.pumpAndSettle();
    final panel = find.byKey(const Key('panel-settings'));
    expect(panel, findsOneWidget);
    final preview = await _Preview.start(h, _Surface.desktopBar);
    await h.press(LogicalKeyboardKey.escape);
    await preview.finish();
    expect(panel, findsOneWidget);
    expect(h.backend.seeks, isEmpty);
    await h.press(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(panel, findsNothing);
    expect(h.exits, 0);
    await h.press(LogicalKeyboardKey.escape);
    expect(h.exits, 1);
  });

  testWidgets('mobile: locking drops the preview', (tester) async {
    for (final surface in [_Surface.mobileBar, _Surface.mobileSwipe]) {
      final h = await _open(tester, surface);
      await h.tap(find.byKey(const ValueKey('player-more')));
      await tester.pumpAndSettle();
      final lock = tester
          .widget<InkWell>(
            find
                .ancestor(
                  of: find.text(h.page.l.plLockShort),
                  matching: find.byType(InkWell),
                )
                .first,
          )
          .onTap!;
      await h.press(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      final preview = await _Preview.start(h, surface);
      lock();
      await tester.pump();
      expect(_cancels(h), 1);
      _expectNothingPreviewed(h, surface);
      await preview.finish();
      expect(h.backend.seeks, isEmpty);
      await tester.pump(const Duration(seconds: 4));
      await tester.pumpWidget(const SizedBox());
    }
  });

  testWidgets('TV: opening a panel drops the preview, Back closes one layer', (
    tester,
  ) async {
    final h = await _open(tester, _Surface.tvTimeline);
    await _Preview.start(h, _Surface.tvTimeline);
    tester
        .widget<TvAction>(find.byKey(const ValueKey('tv-player-speed')))
        .onPressed!();
    await tester.pumpAndSettle();
    expect(_cancels(h), 1);
    _expectNothingPreviewed(h, _Surface.tvTimeline);
    await h.press(LogicalKeyboardKey.goBack);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('tv-panel-speed')), findsNothing);
    expect(h.page.controlsVisibility.value, isTrue);
    expect(h.exits, 0);
    expect(h.backend.seeks, isEmpty);
  });

  testWidgets('mobile: a swipe armed on one media does not reach the next', (
    tester,
  ) async {
    final h = await _open(tester, _Surface.mobileSwipe);
    final pointer = await h.pointerDown(h.videoAt(.3, .3));
    // The gesture has started but has not picked an axis yet.
    await pointer.moveBy(const Offset(20, 0));
    await pointer.moveBy(const Offset(4, 0));
    h.backend.startPosition = Duration.zero;
    await h.openNext();
    await pointer.moveBy(const Offset(100, 0));
    await pointer.up();
    await tester.pumpAndSettle();
    expect(h.backend.seeks, isEmpty);
  });

  testWidgets('mobile: pinch and vertical drags report no seek', (
    tester,
  ) async {
    final h = await _open(tester, _Surface.mobileSwipe);
    final pointer = await h.pointerDown(h.videoAt(.8, .3));
    await pointer.moveBy(const Offset(0, 30));
    await pointer.moveBy(const Offset(0, 60));
    await tester.pump();
    expect(find.byKey(const Key('volume-feedback')), findsOneWidget);
    await pointer.up();
    await tester.pump(const Duration(seconds: 1));
    expect(find.byKey(const Key('volume-feedback')), findsNothing);
    expect(h.log.intents(PlaybackIntentKind.seekPreview), isEmpty);
    expect(_cancels(h), 0);
    expect(h.backend.seeks, isEmpty);
  });
}
