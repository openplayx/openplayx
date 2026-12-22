import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';

import '../../support/player_harness.dart';

/// Numeric thresholds that no other test covers (OPX-22). All times are of
/// the virtual clock: they bound what the app itself waits for, not the
/// latency of a device or an engine.
const _ms = Duration(milliseconds: 1);
const _frame = Duration(milliseconds: 16);
const _feedback = Duration(milliseconds: 100);
const _start = Duration(minutes: 30);
const _length = Duration(hours: 1);
const _jump = Duration(seconds: 10);
final _osd = find.byKey(const Key('player-osd'));

/// Irregular, from a mash to a slow press.
const _gaps = [40, 90, 150, 60, 210, 75, 120];

const _engines = {
  'instant': SeekBehavior.after(Duration.zero),
  'slow': SeekBehavior.after(
    Duration(milliseconds: 900),
    accept: Duration(milliseconds: 400),
  ),
};

Future<PlayerHarness> _open(
  WidgetTester tester,
  AppInteraction interaction,
  SeekBehavior engine,
) => PlayerHarness.open(
  tester,
  interaction,
  position: _start,
  duration: _length,
  seekBehavior: engine,
);

/// The input was answered on the next frame: the target is exact and the
/// message tells the [total] of the jumps in this direction.
Future<void> _expectAnswer(
  PlayerHarness h,
  Duration target,
  Duration total,
  Duration since,
) async {
  await h.tester.pump(_frame);
  expect(h.log.elapsed - since, lessThanOrEqualTo(_feedback));
  expect(h.tools.position, target);
  expect(
    find.descendant(
      of: _osd,
      matching: find.text(
        '${total.isNegative ? '-' : '+'}${total.inSeconds.abs()} 秒',
      ),
    ),
    findsOneWidget,
  );
}

/// The engine got one seek at a time and ended at [target].
Future<void> _expectSettled(PlayerHarness h, Duration target) async {
  await h.tester.pump(const Duration(seconds: 3));
  expect(h.backend.maxInFlight, 1);
  expect(h.backend.seeks.last, target);
  expect(h.backend.value.position, target);
  expect(h.tools.position, target);
  expect(h.tools.seekStatus.waiting, isFalse);
}

void main() {
  for (final MapEntry(key: name, value: engine) in _engines.entries) {
    for (final (interaction, seconds, back, forward) in [
      (
        AppInteraction.desktop,
        10,
        LogicalKeyboardKey.arrowLeft,
        LogicalKeyboardKey.arrowRight,
      ),
      (
        AppInteraction.tv,
        30,
        LogicalKeyboardKey.mediaRewind,
        LogicalKeyboardKey.mediaFastForward,
      ),
    ]) {
      testWidgets('$name engine, ${interaction.name}: 42 quick jumps all count '
          'and answer on the next frame', (tester) async {
        final h = await _open(tester, interaction, engine);
        final step = Duration(seconds: seconds);
        var target = _start, total = Duration.zero;
        for (var i = 0; i < 42; i++) {
          // Runs of 1 to 5 in a direction, more of them forward.
          final ahead = i % 7 < 5;
          final since = h.log.elapsed;
          await h.press(ahead ? forward : back);
          final by = ahead ? step : -step;
          target += by;
          total = total.isNegative == by.isNegative ? total + by : by;
          await _expectAnswer(h, target, total, since);
          await tester.pump(_ms * _gaps[i % _gaps.length]);
        }
        expect(target, _start + step * 18);
        await _expectSettled(h, target);
      });
    }

    testWidgets('$name engine, mobile: 40 taps after a first one all count '
        'and answer on the next frame', (tester) async {
      final h = await _open(tester, AppInteraction.mobile, engine);
      var target = _start;
      for (final (x, sign, jumps) in [(.9, 1, 25), (.1, -1, 15)]) {
        final at = h.videoAt(x, .3);
        await h.tapAt(at);
        await tester.pump(_ms * 100);
        for (var i = 0; i < jumps; i++) {
          final since = h.log.elapsed;
          await h.tapAt(at);
          target += _jump * sign;
          await _expectAnswer(h, target, _jump * (sign * (i + 1)), since);
          await tester.pump(_ms * _gaps[i % _gaps.length]);
        }
      }
      expect(target, _start + _jump * 10);
      await _expectSettled(h, target);
    });
  }

  for (final interaction in [AppInteraction.desktop, AppInteraction.mobile]) {
    testWidgets('${interaction.name}: 30 drag updates each show on the next '
        'frame', (tester) async {
      final h = await _open(tester, interaction, _engines['slow']!);
      final bar = tester.getRect(h.seekBar);
      final pointer = await h.pointerDown(bar.center);
      Duration? last;
      for (var i = 0; i < 30; i++) {
        final since = h.log.elapsed;
        await pointer.moveBy(Offset(i.isEven ? 25 : -15, 0));
        await tester.pump(_frame);
        expect(h.log.elapsed - since, lessThanOrEqualTo(_feedback));
        final shown = h.page.previewTarget;
        expect(shown, isNotNull);
        expect(shown, isNot(last));
        last = shown;
      }
      expect(h.backend.seeks, isEmpty);
      await pointer.up();
      await tester.pump(const Duration(seconds: 3));
      expect(h.backend.seeks, [last]);
    });
  }

  // The test framework fails a test that leaves a timer behind.
  for (final interaction in AppInteraction.values) {
    for (final stop in [false, true]) {
      testWidgets(
        '${interaction.name}: ${stop ? 'stopping' : 'leaving'} in the '
        'middle of everything leaves no timer',
        (tester) async {
          final h = await _open(tester, interaction, _engines['slow']!);
          h.tools.setSleep(30);
          // A message, a seek under way and one waiting for it.
          unawaited(h.tools.seekAbsolute(_start + _jump));
          unawaited(h.tools.seekAbsolute(_start + _jump * 2));
          switch (interaction) {
            case AppInteraction.desktop:
              await h.press(LogicalKeyboardKey.arrowRight);
              final pointer = await h.pointerDown(tester.getCenter(h.seekBar));
              await pointer.moveBy(const Offset(40, 0));
            case AppInteraction.mobile:
              await h.tapAt(h.videoAt(.9, .3));
              await tester.pump(_ms * 100);
              await h.tapAt(h.videoAt(.9, .3));
              await h.pointerDown(h.videoAt(.3, .4));
              await tester.pump(_ms * 600);
            case AppInteraction.tv:
              await h.press(LogicalKeyboardKey.mediaFastForward);
              await h.focusTv('seek');
              await h.keyDown(LogicalKeyboardKey.arrowRight);
              await tester.pump(_ms * 500);
              await h.keyRepeat(LogicalKeyboardKey.arrowRight);
          }
          await tester.pump(_frame);
          expect(h.tools.seekStatus.waiting, isTrue);
          if (interaction == AppInteraction.mobile) {
            expect(h.backend.speedRequests, isNotEmpty);
          } else {
            expect(h.page.previewTarget, isNotNull);
          }
          if (stop) {
            expect(await h.page.stopPlayback(), isTrue);
            await tester.pump(_frame);
          }
          await tester.pumpWidget(const SizedBox());
          expect(tester.takeException(), isNull);
        },
      );
    }
  }
}
