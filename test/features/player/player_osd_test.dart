import 'dart:async';

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/playback/models/seek_status.dart';
import 'package:openplayx/presentation/player/state/video_frame.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx_playback/playback.dart';

import '../../support/player_harness.dart';

const _s120 = Duration(seconds: 120);
const _s130 = Duration(seconds: 130);
const _ms = Duration(milliseconds: 1);
const _slow = SeekBehavior.after(Duration(seconds: 3));

final _osd = find.byKey(const Key('player-osd'));
final _waiting = find.byKey(const Key('player-osd-waiting'));
final _confirmed = find.byKey(const Key('player-osd-confirmed'));
final _retry = find.byKey(const Key('player-osd-retry'));

Finder _inOsd(String text) =>
    find.descendant(of: _osd, matching: find.text(text));

Future<void> _hideControls(PlayerHarness h) async {
  await h.tester.pump(const Duration(seconds: 6));
  await h.tester.pump(const Duration(seconds: 1));
  expect(h.page.controlsVisibility.value, isFalse);
}

/// One short jump through the usual input of [interaction]. On phones a
/// single tap [again] follows the double tap.
Future<void> _forward(
  PlayerHarness h,
  AppInteraction interaction, {
  bool again = false,
}) async {
  switch (interaction) {
    case AppInteraction.desktop:
      await h.press(LogicalKeyboardKey.arrowRight);
    case AppInteraction.mobile:
      if (!again) {
        await h.tapAt(h.videoAt(.9, .4));
        await h.tester.pump(_ms * 50);
      }
      await h.tapAt(h.videoAt(.9, .4));
    case AppInteraction.tv:
      if (!h.page.controlsVisibility.value) {
        await h.press(LogicalKeyboardKey.arrowDown);
        await h.tester.pump();
      }
      await h.focusTv('forward');
      await h.press(LogicalKeyboardKey.select);
  }
  await h.tester.pump();
}

void main() {
  for (final interaction in AppInteraction.values) {
    group(interaction.name, () {
      testWidgets('+10 five seconds before the end shows +5', (tester) async {
        final h = await PlayerHarness.open(
          tester,
          interaction,
          position: const Duration(seconds: 595),
          seekBehavior: _slow,
        );
        await _forward(h, interaction);
        expect(_osd, findsOneWidget);
        expect(_inOsd('+5 秒'), findsOneWidget);
        expect(_inOsd('10:00'), findsOneWidget);
        // Nothing is left to jump: the total stays true.
        await _forward(h, interaction);
        expect(_inOsd('+5 秒'), findsOneWidget);
        await tester.pump(const Duration(seconds: 5));
      });

      testWidgets('three jumps share one message with their total', (
        tester,
      ) async {
        final h = await PlayerHarness.open(
          tester,
          interaction,
          position: _s120,
          seekBehavior: _slow,
        );
        for (final total in ['+10 秒', '+20 秒', '+30 秒']) {
          await _forward(h, interaction, again: total != '+10 秒');
          expect(_osd, findsOneWidget);
          expect(_inOsd(total), findsOneWidget);
          await tester.pump(_ms * 50);
        }
        expect(_inOsd('02:30'), findsOneWidget);
        await tester.pump(const Duration(seconds: 8));
        expect(_osd, findsNothing);
        // A new burst counts from zero.
        await _forward(h, interaction);
        expect(_inOsd('+10 秒'), findsOneWidget);
        await tester.pump(const Duration(seconds: 5));
      });

      testWidgets('a slow seek waits, then confirms', (tester) async {
        final h = await PlayerHarness.open(
          tester,
          interaction,
          position: _s120,
          seekBehavior: _slow,
        );
        await _forward(h, interaction);
        for (var i = 0; i < 5; i++) {
          expect(_waiting, findsOneWidget);
          expect(_confirmed, findsNothing);
          await tester.pump(_ms * 500);
        }
        expect(_inOsd('正在定位…'), findsOneWidget);
        await tester.pump(_ms * 500);
        await tester.pump();
        expect(_waiting, findsNothing);
        expect(_confirmed, findsOneWidget);
        await tester.pump(_ms * 900);
        await tester.pump();
        expect(_osd, findsNothing);
      });

      testWidgets('a failed and a timed out seek can be retried', (
        tester,
      ) async {
        final h = await PlayerHarness.open(
          tester,
          interaction,
          position: _s120,
        );
        h.backend.nextSeeks.addAll([
          SeekBehavior.fails(StateError('https://nas.test/?token=secret')),
          const SeekBehavior.silent(),
          _slow,
        ]);
        await _forward(h, interaction);
        await tester.pump();
        expect(_inOsd('定位失败'), findsOneWidget);
        expect(_inOsd('02:10'), findsOneWidget);
        expect(find.textContaining('secret'), findsNothing);
        expect(_confirmed, findsNothing);

        String? focused() => FocusManager.instance.primaryFocus?.debugLabel;
        Future<void> retry() async {
          if (interaction == AppInteraction.tv) {
            // Reached from the transport row with the D-pad alone.
            expect(focused(), isNot('tv-player-retry'));
            if (!h.page.controlsVisibility.value) {
              // The way in is the same as to any other control.
              await h.press(LogicalKeyboardKey.arrowUp);
              await tester.pump();
              expect(focused(), 'tv-player-play');
            }
            for (var i = 0; i < 5 && focused() != 'tv-player-retry'; i++) {
              await h.press(LogicalKeyboardKey.arrowUp);
              await tester.pump();
            }
            await h.press(LogicalKeyboardKey.select);
            await tester.pump();
            await tester.pump();
            // The button is gone, the remote still works.
            expect(focused(), 'tv-player-play');
          } else {
            await h.tap(_retry);
          }
          await tester.pump();
        }

        await retry();
        expect(h.backend.seeks, [_s130, _s130]);
        expect(_waiting, findsOneWidget);
        expect(_retry, findsNothing);
        await tester.pump(h.tools.seekTimeout);
        await tester.pump();
        expect(_inOsd('定位超时'), findsOneWidget);
        await retry();
        expect(h.backend.seeks, [_s130, _s130, _s130]);
        await tester.pump(const Duration(seconds: 3));
        await tester.pump();
        expect(_confirmed, findsOneWidget);
        expect(h.tools.seekStatus.phase, SeekPhase.idle);
        await tester.pump(const Duration(seconds: 1));
      });

      testWidgets('a paused seek neither fails nor keeps waiting', (
        tester,
      ) async {
        final h = await PlayerHarness.open(
          tester,
          interaction,
          position: _s120,
          seekBehavior: const SeekBehavior.silent(),
        );
        await h.backend.pause();
        await tester.pump();
        await _forward(h, interaction);
        await tester.pump();
        expect(h.tools.seekStatus.phase, SeekPhase.confirming);
        expect(_inOsd('02:10'), findsOneWidget);
        expect(_waiting, findsNothing);
        expect(_confirmed, findsNothing);
        await tester.pump(const Duration(seconds: 1));
        expect(_osd, findsNothing);
        await tester.pump(const Duration(seconds: 30));
        expect(_osd, findsNothing);
        // Playing again, the target is still open.
        await h.backend.play();
        await tester.pump();
        expect(_waiting, findsOneWidget);
        h.backend.report(position: _s130);
        await tester.pump();
        expect(_confirmed, findsOneWidget);
        await tester.pump(const Duration(seconds: 1));
      });

      testWidgets('hidden controls stay hidden while a message shows', (
        tester,
      ) async {
        final h = await PlayerHarness.open(
          tester,
          interaction,
          position: _s120,
        );
        await _hideControls(h);
        switch (interaction) {
          case AppInteraction.desktop:
            await h.press(LogicalKeyboardKey.arrowRight);
            await tester.pump();
            expect(_osd, findsOneWidget);
            expect(h.page.controlsVisibility.value, isFalse);
            await h.press(LogicalKeyboardKey.arrowUp);
            await h.scroll(h.videoAt(.5, .5), const Offset(0, 40));
          case AppInteraction.mobile:
            await _forward(h, interaction);
          case AppInteraction.tv:
            await h.press(LogicalKeyboardKey.arrowRight);
            await tester.pump();
            expect(_osd, findsOneWidget);
            expect(h.page.controlsVisibility.value, isFalse);
            h.backend.seekBehavior = SeekBehavior.fails(StateError('x'));
            await h.press(LogicalKeyboardKey.arrowRight);
        }
        await tester.pump();
        await tester.pump();
        expect(_osd, findsOneWidget);
        expect(h.page.controlsVisibility.value, isFalse);
        await tester.pump(const Duration(seconds: 1));
      });
    });
  }

  testWidgets('jumps at a boundary say so', (tester) async {
    final h = await PlayerHarness.open(tester, AppInteraction.desktop);
    await h.press(LogicalKeyboardKey.arrowLeft);
    await tester.pump();
    expect(_inOsd('已到开头'), findsOneWidget);
    expect(_inOsd('00:00'), findsOneWidget);
    expect(_waiting, findsNothing);
    expect(_confirmed, findsNothing);
    await tester.pump(const Duration(seconds: 1));
    expect(_osd, findsNothing);

    h.backend.report(position: const Duration(seconds: 3));
    await tester.pump();
    await h.press(LogicalKeyboardKey.arrowLeft);
    await tester.pump();
    expect(_inOsd('-3 秒'), findsOneWidget);
    await tester.pump(const Duration(seconds: 1));

    h.backend.report(position: const Duration(minutes: 10));
    await tester.pump();
    await h.press(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    expect(_inOsd('已到结尾'), findsOneWidget);
    await tester.pump(const Duration(seconds: 1));

    // Ended media stays ended instead of starting over.
    h.backend.report(status: PlaybackStatus.ended);
    await tester.pump();
    final seeks = h.backend.seeks.length;
    await h.press(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    expect(_inOsd('已到结尾'), findsOneWidget);
    expect(h.backend.seeks, hasLength(seeks));
    expect(h.backend.value.status, PlaybackStatus.ended);
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('the opposite direction counts again', (tester) async {
    final h = await PlayerHarness.open(
      tester,
      AppInteraction.desktop,
      position: _s120,
      seekBehavior: _slow,
    );
    for (final (key, text, target) in [
      (LogicalKeyboardKey.arrowRight, '+10 秒', '02:10'),
      (LogicalKeyboardKey.arrowRight, '+20 秒', '02:20'),
      (LogicalKeyboardKey.arrowLeft, '-10 秒', '02:10'),
      (LogicalKeyboardKey.arrowLeft, '-20 秒', '02:00'),
      (LogicalKeyboardKey.arrowRight, '+10 秒', '02:10'),
    ]) {
      await h.press(key);
      await tester.pump();
      expect(_osd, findsOneWidget);
      expect(_inOsd(text), findsOneWidget);
      expect(_inOsd(target), findsOneWidget);
    }
    await tester.pump(const Duration(seconds: 8));
  });

  testWidgets('a reported position that still buffers is no success', (
    tester,
  ) async {
    final h = await PlayerHarness.open(
      tester,
      AppInteraction.desktop,
      position: _s120,
      seekBehavior: _slow,
    );
    await h.press(LogicalKeyboardKey.arrowRight);
    h.backend.report(isBuffering: true);
    await tester.pump(const Duration(seconds: 3));
    await tester.pump();
    expect(h.tools.seekStatus.phase, SeekPhase.idle);
    expect(_waiting, findsOneWidget);
    expect(_inOsd('正在缓冲…'), findsOneWidget);
    expect(_confirmed, findsNothing);
    h.backend.report(isBuffering: false);
    await tester.pump();
    expect(_confirmed, findsOneWidget);
    await tester.pump(const Duration(seconds: 1));

    // Engines that always report buffering: progress is the proof.
    h.backend.report(isBuffering: true);
    await h.press(LogicalKeyboardKey.arrowRight);
    await tester.pump(const Duration(seconds: 3));
    await tester.pump();
    expect(_confirmed, findsNothing);
    h.backend.report(position: const Duration(milliseconds: 140500));
    await tester.pump();
    expect(_confirmed, findsOneWidget);
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('volume, speed and seek take turns in one place', (tester) async {
    final h = await PlayerHarness.open(
      tester,
      AppInteraction.desktop,
      position: _s120,
      seekBehavior: _slow,
    );
    await h.press(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    await h.press(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    expect(_osd, findsOneWidget);
    expect(_inOsd('+10 秒'), findsNothing);
    expect(_inOsd('${h.backend.value.volume}%'), findsOneWidget);
    await h.press(LogicalKeyboardKey.bracketRight);
    await tester.pump();
    await tester.pump();
    expect(_osd, findsOneWidget);
    expect(_inOsd('${h.backend.value.volume}%'), findsNothing);
    // The seek is still open once the message is over.
    await tester.pump(_ms * 950);
    expect(_waiting, findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets('a failed resume shows a way to retry', (tester) async {
    final h = await PlayerHarness.open(tester, AppInteraction.mobile);
    h.backend.seekBehavior = SeekBehavior.fails(StateError('x'));
    await h.tools.seekToResume(_s120);
    await tester.pump();
    expect(_inOsd('定位失败'), findsOneWidget);
    h.backend.seekBehavior = const SeekBehavior.after(Duration.zero);
    await h.tap(_retry);
    await tester.pump();
    await tester.pump();
    expect(h.backend.value.position, _s120);
    expect(_confirmed, findsOneWidget);
    await tester.pump(const Duration(seconds: 1));
  });

  group('cleared by', () {
    final actions = <String, Future<void> Function(PlayerHarness h)>{
      'other media': (h) {
        h.backend.startPosition = Duration.zero;
        return h.openNext();
      },
      'stop': (h) async {
        await h.page.stopPlayback();
        await h.tester.pump();
      },
      'exit': (h) async {
        await h.press(LogicalKeyboardKey.escape);
        await h.tester.pump();
      },
      'a media error': (h) async {
        h.backend.report(status: PlaybackStatus.error);
        await h.tester.pump();
      },
    };
    for (final failed in [false, true]) {
      for (final MapEntry(key: name, value: action) in actions.entries) {
        testWidgets('$name, ${failed ? 'failed' : 'waiting'}', (tester) async {
          final h = await PlayerHarness.open(
            tester,
            AppInteraction.desktop,
            position: _s120,
            seekBehavior: failed
                ? SeekBehavior.fails(StateError('x'))
                : const SeekBehavior.silent(),
          );
          await h.press(LogicalKeyboardKey.arrowRight);
          await tester.pump();
          await tester.pump();
          expect(failed ? _retry : _waiting, findsOneWidget);
          await action(h);
          expect(_osd, findsNothing);
          // The harness keeps the page after an exit; there the title plays
          // on, and what fails later is news.
          if (name == 'exit') return;
          for (var i = 0; i < 15; i++) {
            await tester.pump(const Duration(seconds: 1));
            expect(_osd, findsNothing);
          }
        });
      }
    }

    testWidgets('lock', (tester) async {
      final h = await PlayerHarness.open(
        tester,
        AppInteraction.mobile,
        position: _s120,
        seekBehavior: const SeekBehavior.silent(),
      );
      await _forward(h, AppInteraction.mobile);
      expect(_osd, findsOneWidget);
      await h.tap(find.byTooltip('更多播放设置'));
      await tester.pumpAndSettle(
        _ms * 100,
        EnginePhase.sendSemanticsUpdate,
        const Duration(seconds: 30),
      );
      await h.tap(find.text('锁定').first);
      await tester.pump();
      expect(_osd, findsNothing);
      // A failure while locked offers nothing to press.
      for (var i = 0; i < 15; i++) {
        await tester.pump(const Duration(seconds: 1));
        expect(_osd, findsNothing);
      }
      expect(h.tools.seekStatus.phase, SeekPhase.timedOut);
    });

    testWidgets('a cancelled preview', (tester) async {
      final h = await PlayerHarness.open(
        tester,
        AppInteraction.mobile,
        position: _s120,
      );
      final pointer = await h.pointerDown(h.videoAt(.3, .3));
      await pointer.moveBy(const Offset(40, 0));
      await pointer.moveBy(const Offset(100, 0));
      await tester.pump();
      expect(_osd, findsOneWidget);
      await pointer.cancel();
      await tester.pump();
      expect(_osd, findsNothing);
      expect(h.backend.seeks, isEmpty);
      await tester.pump(const Duration(seconds: 1));
    });
  });

  testWidgets('a slow command reports nothing to a locked player or the next '
      'media', (tester) async {
    final gate = Completer<void>();
    final h = await PlayerHarness.open(tester, AppInteraction.desktop);
    h.backend.volumeGate = gate.future;
    await h.press(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    await h.openNext();
    gate.complete();
    await tester.pump();
    await tester.pump();
    expect(_osd, findsNothing);
  });

  testWidgets('leaving with a message on screen leaves no timer', (
    tester,
  ) async {
    final h = await PlayerHarness.open(
      tester,
      AppInteraction.desktop,
      position: _s120,
      seekBehavior: SeekBehavior.fails(StateError('x')),
    );
    await h.press(LogicalKeyboardKey.arrowRight);
    await h.press(LogicalKeyboardKey.arrowUp);
    await tester.pump();
    expect(_osd, findsOneWidget);
    // The test framework fails on timers that outlive the page.
    await tester.pumpWidget(const SizedBox());
  });

  test('the message area avoids the subtitles of every picture', () {
    Rect area(
      Size screen, {
      Size video = const Size(1920, 1080),
      VideoFrameSettings settings = const VideoFrameSettings(),
      int turns = 0,
      double scale = 1,
    }) => osdArea(
      screen: screen,
      frame: Offset.zero & screen,
      video: video,
      settings: settings,
      quarterTurns: turns,
      subtitleScale: scale,
      insets: EdgeInsets.zero,
    );
    const wide = Size(1600, 900);
    expect(area(wide).top, 64);
    expect(area(wide).bottom, 720);
    expect(area(wide, scale: 2).bottom, 540);
    // Letterboxed: the picture is 400 high in the middle.
    expect(
      area(const Size(800, 900), video: const Size(2, 1)).bottom,
      closeTo(650 - 80, .01),
    );
    // Subtitles turn with the picture: to the left, the top and the right.
    expect(area(wide, turns: 1).left, greaterThan(500));
    expect(area(wide, turns: 2).top, 180);
    expect(area(wide, turns: 3).right, lessThan(1100));
    // A short window moves the message up instead.
    final short = area(const Size(320, 180), scale: 2);
    expect(short.bottom, 108);
    expect(short.top, 52);
    // A cropped picture keeps its visible part free.
    expect(
      area(
        const Size(1600, 400),
        settings: const VideoFrameSettings(mode: VideoFitMode.fill),
      ).bottom,
      320,
    );
  });

  testWidgets('the controls below a message take the tap', (tester) async {
    final h = await PlayerHarness.open(
      tester,
      AppInteraction.desktop,
      position: _s120,
      seekBehavior: SeekBehavior.fails(StateError('x')),
    );
    await h.press(LogicalKeyboardKey.arrowUp);
    await tester.pump();
    await h.tap(_osd);
    await tester.pump(_ms * 400);
    expect(h.backend.value.status, PlaybackStatus.paused);
    await h.press(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    await tester.pump();
    // Only the button of a failed seek takes input, not the card around it.
    await h.tapAt(tester.getRect(_osd).centerLeft + const Offset(8, 0));
    await tester.pump(_ms * 400);
    expect(h.backend.value.status, PlaybackStatus.playing);
    expect(h.backend.seeks, hasLength(1));
    await h.tap(_retry);
    await tester.pump(_ms * 400);
    expect(h.backend.value.status, PlaybackStatus.playing);
    expect(h.backend.seeks, hasLength(2));
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('desktop keys reach the retry, and get the player back', (
    tester,
  ) async {
    final h = await PlayerHarness.open(
      tester,
      AppInteraction.desktop,
      position: _s120,
      seekBehavior: SeekBehavior.fails(StateError('x')),
    );
    String? focused() => FocusManager.instance.primaryFocus?.debugLabel;
    await h.press(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    await tester.pump();
    expect(_retry, findsOneWidget);
    expect(focused(), 'player-keyboard');
    for (var i = 0; i < 40 && focused() != 'tv-player-retry'; i++) {
      await h.press(LogicalKeyboardKey.tab);
      await tester.pump();
    }
    // It stays as long as it is focused.
    await tester.pump(const Duration(seconds: 30));
    expect(_retry, findsOneWidget);
    h.backend.seekBehavior = _slow;
    await h.press(LogicalKeyboardKey.enter);
    await tester.pump();
    await tester.pump();
    expect(h.backend.seeks, hasLength(2));
    expect(focused(), 'player-keyboard');
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets('screen readers hear a burst once', (tester) async {
    final semantics = tester.ensureSemantics();
    final h = await PlayerHarness.open(
      tester,
      AppInteraction.desktop,
      position: _s120,
    );
    final heard = <String>[];
    void listen() {
      if (_osd.evaluate().isEmpty) return;
      final node = tester.getSemantics(_osd);
      if (node.flagsCollection.isLiveRegion &&
          node.label.isNotEmpty &&
          (heard.isEmpty || heard.last != node.label)) {
        heard.add(node.label);
      }
    }

    for (var i = 0; i < 4; i++) {
      await h.press(LogicalKeyboardKey.arrowRight);
      for (var j = 0; j < 3; j++) {
        await tester.pump(_ms * 50);
        listen();
      }
    }
    expect(heard, isEmpty);
    for (var i = 0; i < 12; i++) {
      await tester.pump(_ms * 100);
      listen();
    }
    expect(heard, ['已定位到 02:40']);
    semantics.dispose();
  });

  group('layout', () {
    for (final (size, interaction) in const [
      (Size(320, 568), AppInteraction.mobile),
      (Size(568, 320), AppInteraction.mobile),
      (Size(844, 390), AppInteraction.mobile),
      (Size(320, 600), AppInteraction.desktop),
      (Size(480, 320), AppInteraction.desktop),
      (Size(960, 540), AppInteraction.tv),
    ]) {
      for (final textScale in [1.0, 3.0]) {
        testWidgets(
          '${interaction.name} ${size.width}x${size.height}, text ×$textScale: '
          'inside the screen and above the subtitles',
          (tester) async {
            tester.platformDispatcher.textScaleFactorTestValue = textScale;
            addTearDown(tester.platformDispatcher.clearAllTestValues);
            // Other parts of the player may not fit; only the message counts.
            final overflows = <String>[];
            final report = FlutterError.onError;
            FlutterError.onError = (details) {
              final text = '$details';
              if (text.contains('overflowed') && !text.contains('PlayerOsd')) {
                return;
              }
              overflows.add(text);
            };
            addTearDown(() => FlutterError.onError = report);
            final h = await PlayerHarness.open(
              tester,
              interaction,
              size: size,
              position: _s120,
              seekBehavior: SeekBehavior.fails(StateError('x')),
            );
            await h.tools.seekAbsolute(const Duration(minutes: 9));
            await tester.pump();
            await tester.pump();
            FlutterError.onError = report;
            expect(_retry, findsOneWidget);
            final osd = tester.getRect(_osd);
            final button = tester.getRect(_retry);
            for (final text
                in find
                    .descendant(of: _osd, matching: find.byType(RichText))
                    .evaluate()) {
              final paragraph = text.renderObject! as RenderParagraph;
              expect(paragraph.didExceedMaxLines, isFalse);
              final rect = tester.getRect(find.byWidget(text.widget));
              expect(osd.inflate(.5).expandToInclude(rect), osd.inflate(.5));
            }
            expect(overflows, isEmpty);
            expect(osd.left, greaterThanOrEqualTo(0));
            expect(osd.top, greaterThanOrEqualTo(0));
            expect(osd.right, lessThanOrEqualTo(size.width));
            expect(osd.contains(button.center), isTrue);
            // The native subtitles use the bottom fifth of the picture.
            final width = size.width, height = size.height;
            final picture = width * 9 / 16 < height ? width * 9 / 16 : height;
            final subtitles = (height + picture) / 2 - picture * .2;
            expect(osd.bottom, lessThanOrEqualTo(subtitles));
            await tester.pump(const Duration(seconds: 1));
          },
        );
      }
    }
  });
}
