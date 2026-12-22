import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/presentation/player/input/scroll_steps.dart';

Duration _ms(num milliseconds) =>
    Duration(microseconds: (milliseconds * 1000).round());

/// [ScrollSteps] on a clock of its own. Steps are logged as `v` or `h`.
class _Scroll {
  _Scroll({TargetPlatform platform = TargetPlatform.macOS, double ratio = 1})
    : units = WheelUnits.of(platform, ratio);
  final WheelUnits units;
  DateTime now = DateTime.utc(2026);
  late final steps = ScrollSteps(
    now: () => now,
    onStep: (axis, count) {
      log.add('${axis == Axis.horizontal ? 'h' : 'v'}$count');
      at.add(now);
      net += count;
    },
  );
  final log = <String>[];
  final at = <DateTime>[];
  int net = 0;

  /// Events of a wheel, each followed by [every].
  void wheel(
    double dx,
    double dy, {
    int count = 1,
    num every = 10,
    bool shift = false,
    bool allowed = true,
    bool hasNotches = true,
    Object? scope,
  }) {
    for (var i = 0; i < count; i++) {
      steps.wheel(
        Offset(dx, dy),
        units: units,
        horizontal: shift,
        allowed: allowed,
        hasNotches: hasNotches,
        scope: scope,
      );
      wait(every);
    }
  }

  void fingers(
    double dx,
    double dy, {
    int count = 1,
    num every = 10,
    double scale = 1,
    double rotation = 0,
    bool shift = false,
    bool allowed = true,
    Object? scope,
  }) {
    for (var i = 0; i < count; i++) {
      steps.trackpadMove(
        Offset(dx, dy),
        scale: scale,
        rotation: rotation,
        horizontal: shift,
        allowed: allowed,
        scope: scope,
      );
      wait(every);
    }
  }

  void wait(num milliseconds) => now = now.add(_ms(milliseconds));

  /// The most steps within any one second.
  int get busiestSecond => at.fold(
    0,
    (most, start) => math.max(
      most,
      [
        for (final (i, time) in at.indexed)
          if (!time.isBefore(start) && time.difference(start) < _ms(1000))
            int.parse(log[i].substring(1)).abs(),
      ].fold(0, (sum, steps) => sum + steps),
    ),
  );
}

void main() {
  group('wheel notches', () {
    test('one step each, whatever the size', () {
      for (final (platform, ratio, sizes) in [
        // Lines of 40, sped up by the system, and a slow turn's tenth of one.
        (TargetPlatform.macOS, 1.0, [40.0, 120.0, 400.0, 4.000244]),
        // Three lines, one line and a fast turn, at 100%, 150% and 200%.
        (TargetPlatform.windows, 1.0, [100.0, 33.0, 300.0]),
        (TargetPlatform.windows, 1.5, [100 / 1.5, 33 / 1.5]),
        (TargetPlatform.windows, 2.0, [50.0, 16.5]),
        (TargetPlatform.linux, 1.0, [53.0, 106.0, 26.5]),
      ]) {
        for (final size in sizes) {
          final scroll = _Scroll(platform: platform, ratio: ratio)
            ..wheel(0, size, count: 4, every: 120);
          expect(scroll.log, [
            'v1',
            'v1',
            'v1',
            'v1',
          ], reason: '$platform x$ratio: $size');
        }
      }
    });

    test('a turn back counts at once', () {
      final scroll = _Scroll()
        ..wheel(0, 40, count: 3, every: 50)
        ..wheel(0, -40, count: 2, every: 50);
      expect(scroll.log, ['v1', 'v1', 'v1', 'v-1', 'v-1']);
    });

    test('a tilted wheel right after a turned one changes the axis', () {
      final scroll = _Scroll()
        ..wheel(0, 40, every: 50)
        ..wheel(40, 0, every: 50);
      expect(scroll.log, ['v1', 'h1']);
    });

    test('Shift means the horizontal axis, whichever axis is reported', () {
      final scroll = _Scroll()
        ..wheel(0, 40, shift: true, every: 50)
        ..wheel(40, 0, shift: true, every: 50)
        ..wheel(0, -40, shift: true, every: 50)
        ..wheel(0, -40, every: 50);
      expect(scroll.log, ['h1', 'h1', 'h-1', 'v-1']);
    });

    test('parts of a notch add up to one (high resolution wheels)', () {
      final scroll = _Scroll(platform: TargetPlatform.windows)
        ..wheel(0, 12.5, count: 16, every: 100);
      expect(scroll.log, ['v1', 'v1']);
    });
  });

  group('smooth events', () {
    test('100 in a second do a step per distance', () {
      final scroll = _Scroll()..wheel(0, 1, count: 100);
      expect(scroll.log, ['v1', 'v1']);
      for (final platform in [TargetPlatform.windows, TargetPlatform.linux]) {
        final scroll = _Scroll(platform: platform)..wheel(0, 1, count: 100);
        expect(scroll.net, inInclusiveRange(1, 2), reason: platform.name);
      }
    });

    test('are never notches of a device without them', () {
      final scroll = _Scroll()
        ..wheel(0, 30, every: 100, hasNotches: false)
        ..wheel(0, 30, every: 100, hasNotches: false);
      expect(scroll.log, ['v1']);
    });

    test('a jittering axis does not leak into the other one', () {
      final scroll = _Scroll();
      final random = math.Random(1);
      for (var i = 0; i < 200; i++) {
        scroll.wheel((random.nextDouble() - .5) * 30, 3, every: 8);
      }
      expect(scroll.log.map((step) => step[0]).toSet(), {scroll.log.first[0]});

      final swipe = _Scroll();
      for (var i = 0; i < 100; i++) {
        // Single events of the other axis may even be the larger ones.
        swipe.fingers(i % 5 == 4 ? 60 : 1, 8);
      }
      expect(swipe.log.toSet(), {'v1'});
    });

    test('a turn starts from zero, without undoing the rest first', () {
      final scroll = _Scroll()..fingers(0, 13, count: 3);
      expect(scroll.log, isEmpty);
      scroll.fingers(0, -13, count: 3);
      expect(scroll.log, isEmpty);
      scroll.fingers(0, -1);
      expect(scroll.log, ['v-1']);
    });

    test('the rest goes with the session', () {
      final scroll = _Scroll()
        ..wheel(0, 3, count: 13)
        ..wait(200)
        ..wheel(0, 3, count: 13);
      expect(scroll.log, isEmpty);
      scroll
        ..fingers(39, 0)
        ..steps.end()
        ..fingers(39, 0)
        ..steps.trackpadStart()
        ..fingers(0, 39);
      expect(scroll.log, isEmpty);
      // The new session has its own axis.
      scroll.fingers(0, 1);
      expect(scroll.log, ['v1']);
    });
  });

  group('limits', () {
    test('unknown inertia ends after the steps of one session', () {
      final scroll = _Scroll();
      var speed = 200.0;
      while (speed > .5) {
        scroll.wheel(speed, 0, every: 16);
        speed *= .995;
      }
      expect(scroll.at.last.difference(scroll.at.first), lessThan(_ms(3000)));
      expect(scroll.net, ScrollSteps.maxPerSession);
      expect(scroll.busiestSecond, ScrollSteps.maxPerSecond);
      // A pause makes it a new gesture.
      scroll
        ..wait(200)
        ..wheel(40, 0);
      expect(scroll.net, ScrollSteps.maxPerSession + 1);
    });

    test('hold for any events in any order', () {
      for (var seed = 0; seed < 50; seed++) {
        final random = math.Random(seed);
        final scroll = _Scroll(
          platform: TargetPlatform.values[random.nextInt(6)],
        );
        for (var i = 0; i < 2000; i++) {
          final dx = random.nextDouble() * 200, dy = random.nextDouble() * 20;
          switch (random.nextInt(20)) {
            case 0:
              scroll.steps.trackpadStart();
            case 1:
              scroll.steps.end();
            case < 11:
              scroll.wheel(dx, dy, every: random.nextInt(30));
            default:
              scroll.fingers(dx, dy, every: random.nextInt(30));
          }
        }
        expect(scroll.busiestSecond, lessThanOrEqualTo(10));
      }
    });

    test('one jump of the fingers is limited too', () {
      final scroll = _Scroll()..fingers(5000, 0);
      expect(scroll.log, ['h10']);
      scroll.fingers(39, 0);
      expect(scroll.log, ['h10'], reason: 'nothing is made up for later');
    });

    test('a turn back is not held up by them', () {
      final scroll = _Scroll()
        ..wheel(0, 40, count: 30)
        ..wheel(0, -40);
      expect(scroll.log.last, 'v-1');
      expect(scroll.net, 9);
    });
  });

  group('trackpad', () {
    test('a pinch or a turn of the fingers is no scrolling', () {
      final scroll = _Scroll();
      for (var i = 1; i <= 50; i++) {
        // As on Windows, where a pinch also moves.
        scroll.fingers(-20, -10, scale: 1 + i * .03);
      }
      scroll.steps.end();
      for (var i = 1; i <= 50; i++) {
        scroll.fingers(-20, -10, rotation: i * .11);
      }
      expect(scroll.log, isEmpty);
    });

    test('fingers that drift apart a little keep scrolling', () {
      final scroll = _Scroll()..fingers(0, 10, count: 4);
      for (var i = 1; i <= 8; i++) {
        scroll.fingers(0, 10, scale: 1 + i * .01);
      }
      expect(scroll.net, 3);
    });

    test('Shift counts for the whole gesture', () {
      final scroll = _Scroll()
        ..fingers(0, 40, shift: true)
        ..fingers(0, 40);
      expect(scroll.log, ['h1', 'h1']);
    });

    test('a pause ends a gesture whose end is not reported', () {
      final scroll = _Scroll()
        ..fingers(0, 10, count: 80)
        ..wait(300)
        ..fingers(10, 0, count: 4);
      expect(scroll.log.last, 'h1');
    });
  });

  group('silence', () {
    test(
      'a gesture begun or going on while nothing is allowed stays silent',
      () {
        final scroll = _Scroll()
          ..wheel(0, 40, count: 3, allowed: false)
          ..wheel(0, 40, count: 50);
        expect(scroll.log, isEmpty);
        scroll
          ..wait(200)
          ..wheel(0, 40);
        expect(scroll.log, ['v1']);

        scroll
          ..steps.trackpadStart()
          ..fingers(0, 39)
          ..fingers(0, 40, allowed: false)
          ..fingers(0, 40, count: 5);
        expect(scroll.log, ['v1']);
        scroll
          ..steps.end()
          ..fingers(0, 40);
        expect(scroll.log, ['v1', 'v1']);
      },
    );

    test('a gesture does not go on in another scope', () {
      final scroll = _Scroll()
        ..wheel(40, 0, scope: 1)
        ..wheel(40, 0, scope: 2, count: 5);
      expect(scroll.log, ['h1']);
      scroll
        ..wait(200)
        ..wheel(40, 0, scope: 2);
      expect(scroll.log, ['h1', 'h1']);
    });

    test('a clock set back does not block anything', () {
      final scroll = _Scroll()..wheel(0, 40, count: 10);
      scroll
        ..now = scroll.now.subtract(const Duration(hours: 1))
        ..wheel(0, 40);
      expect(scroll.net, 11);
    });
  });
}
