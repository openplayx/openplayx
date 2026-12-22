import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/presentation/player/state/seek_session.dart';
import 'package:openplayx/presentation/player/widgets/player_widgets.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

const _s10 = Duration(seconds: 10);
const _s20 = Duration(seconds: 20);
const _s60 = Duration(seconds: 60);

void main() {
  late int generation, cancels, changes, snaps;
  late bool canSeek;
  late Duration duration;
  late List<Duration> previews, commits;
  late SeekPreview preview;

  setUp(() {
    generation = 1;
    cancels = changes = snaps = 0;
    canSeek = true;
    duration = _s60;
    previews = [];
    commits = [];
    preview = SeekPreview(
      generation: () => generation,
      canSeek: () => canSeek,
      duration: () => duration,
      onPreview: previews.add,
      onCommit: commits.add,
      onCancel: () => cancels++,
      onChanged: () => changes++,
      onSnap: () => snaps++,
    );
  });

  test('100 updates submit nothing, a commit submits the last once', () {
    final session = preview.begin(_s10)!;
    expect((session.origin, session.target), (_s10, _s10));
    for (var i = 0; i < 100; i++) {
      session.update(Duration(milliseconds: 20000 + i));
    }
    expect(commits, isEmpty);
    expect(previews, hasLength(100));
    expect(preview.current, same(session));
    expect(session.commit(), isTrue);
    expect(session.commit(), isFalse);
    expect(session.cancel(), isFalse);
    expect(commits, [const Duration(milliseconds: 20099)]);
    expect(cancels, 0);
    expect(preview.current, isNull);
  });

  test('a cancelled session stays closed', () {
    final session = preview.begin(_s10)!..update(_s20);
    expect(preview.cancel(), isTrue);
    expect(preview.cancel(), isFalse);
    expect(session.active, isFalse);
    final before = changes;
    session.update(_s60);
    expect(session.commit(), isFalse);
    expect(session.target, _s20);
    expect(commits, isEmpty);
    expect((cancels, changes), (1, before));
  });

  test('targets are clamped to the media', () {
    final session = preview.begin(_s10)!;
    session.update(const Duration(seconds: -5));
    expect(session.target, Duration.zero);
    session.update(const Duration(hours: 1));
    expect(session.target, _s60);
    duration = _s20;
    session.update(_s60);
    expect(session.target, _s20);
  });

  group('precise', () {
    const ms = Duration(milliseconds: 1);

    SeekSession open(Duration origin, Duration length) {
      duration = length;
      return preview.begin(origin)!..keep();
    }

    test('refining neither moves nor submits', () {
      duration = const Duration(minutes: 10);
      final session = preview.begin(_s10)!..update(_s60);
      session.refine();
      expect(session.target, _s60);
      expect(session.range, (
        start: const Duration(seconds: 30),
        end: const Duration(seconds: 90),
      ));
      expect(previews, [_s60]);
      session.coarsen();
      expect((session.target, session.range), (_s60, null));
      expect(commits, isEmpty);
    });

    test('its range follows the length and stays inside the media', () {
      for (final (origin, length, start, end) in [
        (300, 600, 270, 330),
        (5, 600, 0, 60),
        (600, 600, 540, 600),
        // A quarter of a short title each way, more of a very long one.
        (20, 40, 10, 30),
        (1, 4, 0, 2),
        (14400, 28800, 14280, 14520),
        (36000, 720000, 35880, 36120),
      ]) {
        final session = open(
          Duration(seconds: origin),
          Duration(seconds: length),
        );
        expect(session.range, (
          start: Duration(seconds: start),
          end: Duration(seconds: end),
        ), reason: '$origin of $length');
        expect(session.target, Duration(seconds: origin));
        for (final (to, limit) in [(-9999999, start), (9999999, end)]) {
          session
            ..grab()
            ..drag(Duration(seconds: to));
          expect(session.target, Duration(seconds: limit));
          session.letGo();
        }
      }
      expect(commits, isEmpty);
    });

    test('steps move the range along, up to the ends of the media', () {
      final session = open(_s20, const Duration(minutes: 10));
      session.update(const Duration(seconds: 70));
      expect(session.range, (start: _s10, end: const Duration(seconds: 70)));
      session.update(const Duration(hours: 1));
      expect(session.target, const Duration(minutes: 10));
      expect(session.range!.end, const Duration(minutes: 10));
      session.update(-_s10);
      expect(session.range, (start: Duration.zero, end: _s60));
    });

    test('letting go keeps it, a commit submits once', () {
      final session = open(_s20, const Duration(minutes: 10))
        ..grab()
        ..drag(const Duration(seconds: 25))
        ..letGo();
      expect(session.active, isTrue);
      expect(commits, isEmpty);
      expect(session.commit(), isTrue);
      expect(session.commit(), isFalse);
      expect(commits, [const Duration(seconds: 25)]);
    });

    test('an interrupted drag is undone and stays without effect', () {
      final session = open(_s20, const Duration(minutes: 10))
        ..update(_s10)
        ..grab()
        ..drag(const Duration(seconds: 25))
        ..interrupt();
      expect(session.target, _s10);
      session
        ..drag(const Duration(seconds: 30))
        ..letGo();
      expect((session.target, session.active), (_s10, true));
      // Refined by a drag that goes on, it is not open yet.
      final held = preview.begin(_s10)!
        ..grab()
        ..drag(_s60)
        ..refine()
        ..interrupt();
      expect(held.active, isFalse);
      expect(commits, isEmpty);
    });

    test('ends with its media', () {
      final session = open(_s20, const Duration(minutes: 10));
      generation++;
      session
        ..grab()
        ..drag(_s10);
      expect(session.active, isFalse);
      expect(session.commit(), isFalse);
      expect(commits, isEmpty);
    });

    test('the origin holds a drag that comes back to it', () {
      duration = const Duration(minutes: 10);
      final session = preview.begin(_s60)!..grab();
      // It has to leave first.
      session.drag(_s60 + ms * 400);
      expect((session.atOrigin, snaps), (false, 0));
      session.drag(_s60 + ms * 1100);
      session.drag(_s60 + ms * 501);
      expect(session.atOrigin, isFalse);
      session.drag(_s60 + ms * 500);
      expect((session.atOrigin, session.target), (true, _s60));
      for (var i = 0; i < 10; i++) {
        session.drag(_s60 + ms * (i.isEven ? 999 : -400));
        expect((session.atOrigin, session.target), (true, _s60));
      }
      expect(snaps, 1);
      session.drag(_s60 - ms * 1001);
      expect(session.atOrigin, isFalse);
      expect(session.target, _s60 - ms * 1001);
      session.drag(_s60);
      expect(snaps, 2);
      session.letGo();
      expect(session.active, isFalse);
      expect(commits, isEmpty);
      expect(cancels, 1);
    });

    test('its hold is wide enough for a finger, narrow in a short clip', () {
      duration = const Duration(hours: 2);
      var session = preview.begin(_s60)!..grab();
      const perPixel = Duration(seconds: 9);
      session.drag(_s60 + perPixel * 17, perPixel: perPixel);
      session.drag(_s60 + perPixel * 8, perPixel: perPixel);
      expect(session.atOrigin, isTrue);
      session.drag(_s60 + perPixel * 16, perPixel: perPixel);
      expect(session.atOrigin, isTrue);
      session.drag(_s60 + perPixel * 17, perPixel: perPixel);
      expect(session.atOrigin, isFalse);

      duration = _s10;
      session = preview.begin(const Duration(seconds: 5))!..grab();
      session.drag(const Duration(milliseconds: 5500));
      session.drag(const Duration(milliseconds: 5250));
      expect(session.atOrigin, isFalse);
      session.drag(const Duration(milliseconds: 5200));
      expect(session.atOrigin, isTrue);
    });

    test('keys and buttons never stick to the origin', () {
      final session = open(_s20, const Duration(minutes: 10))
        ..update(const Duration(seconds: 22))
        ..update(_s20);
      expect((session.atOrigin, snaps), (false, 0));
      expect(session.commit(), isTrue);
      expect(commits, [_s20]);
    });
  });

  test('a new session replaces the old one', () {
    final old = preview.begin(_s10)!..update(_s20);
    final next = preview.begin(_s10)!;
    expect(cancels, 1);
    old.update(_s60);
    expect(old.commit(), isFalse);
    expect(old.cancel(), isFalse);
    expect(next.active, isTrue);
    expect(next.target, _s10);
  });

  test('a session never reaches other media', () {
    for (final use in <void Function(SeekSession)>[
      (session) => expect(session.commit(), isFalse),
      (session) => session.update(_s60),
      (_) => preview.sync(),
    ]) {
      cancels = 0;
      final session = preview.begin(_s10)!..update(_s20);
      generation++;
      expect(preview.current, isNull);
      use(session);
      expect(cancels, 1);
      expect(session.commit(), isFalse);
      expect(cancels, 1);
    }
    expect(commits, isEmpty);
  });

  test('media that cannot seek has no session', () {
    canSeek = false;
    expect(preview.begin(_s10), isNull);
    canSeek = true;
    final session = preview.begin(_s10)!;
    preview.sync();
    expect(session.active, isTrue);
    canSeek = false;
    preview.sync();
    expect(cancels, 1);
    canSeek = true;
    expect(session.commit(), isFalse);
    expect(commits, isEmpty);
  });

  test('dispose reports the drop without another change', () {
    final session = preview.begin(_s10)!;
    final before = changes;
    preview.dispose();
    preview.dispose();
    expect(session.commit(), isFalse);
    expect(commits, isEmpty);
    expect((cancels, changes), (1, before));
  });

  testWidgets('a seek bar removed under the finger drops its preview', (
    tester,
  ) async {
    await tester.pumpWidget(
      ShadApp(
        home: Center(
          child: PlayerSeekBar(
            value: 0,
            max: 60000,
            enabled: true,
            label: 'position',
            previewing: true,
            onSeekStart: () => preview.begin(_s10),
          ),
        ),
      ),
    );
    final gesture = await tester.startGesture(
      tester.getCenter(find.byType(PlayerSeekBar)),
    );
    await gesture.moveBy(const Offset(60, 0));
    await gesture.moveBy(const Offset(60, 0));
    expect(preview.current, isNotNull);
    await tester.pumpWidget(const SizedBox());
    expect(preview.current, isNull);
    expect(cancels, 1);
    await gesture.up();
    expect(commits, isEmpty);
  });
}
