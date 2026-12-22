import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/presentation/player/input/remote_hold.dart';

const _ok = LogicalKeyboardKey.select;
const _left = LogicalKeyboardKey.arrowLeft;

/// Short and long press of one key, as OPX-10 needs them for OK.
void main() {
  late RemoteHold hold;
  late List<String> log;
  setUp(() {
    hold = RemoteHold();
    log = [];
  });

  void press({bool starts = true, Duration? every}) {
    hold.press(_ok);
    hold.claim(
      onShort: () => log.add('short'),
      onHold: () {
        log.add('hold');
        return starts;
      },
      onEnd: () => log.add('end'),
      every: every,
    );
  }

  const ms = Duration(milliseconds: 1);

  testWidgets('released early: only short', (tester) async {
    press();
    await tester.pump(ms * 499);
    hold.release(_ok);
    expect(log, ['short']);
    await tester.pump(const Duration(minutes: 1));
    expect(log, ['short']);
    expect(hold.claims(_ok), isFalse);
  });

  testWidgets('held: starts once, ends once, never short', (tester) async {
    press();
    await tester.pump(ms * 500);
    expect(log, ['hold']);
    await tester.pump(const Duration(seconds: 3));
    expect(log, ['hold']);
    hold.release(_ok);
    expect(log, ['hold', 'end']);
    hold.release(_ok);
    hold.cancel();
    expect(log, ['hold', 'end']);
  });

  testWidgets('cancelled before the threshold: nothing at all', (tester) async {
    press();
    await tester.pump(ms * 300);
    hold.cancel();
    expect(hold.claims(_ok), isTrue, reason: 'its repeats stay away');
    await tester.pump(const Duration(seconds: 1));
    hold.release(_ok);
    expect(log, isEmpty);
    expect(hold.claims(_ok), isFalse);
  });

  testWidgets('cancelled while held: ends, the release adds nothing', (
    tester,
  ) async {
    press();
    await tester.pump(ms * 600);
    hold.cancel();
    hold.release(_ok);
    expect(log, ['hold', 'end']);
  });

  testWidgets('a hold that could not start has nothing to end', (tester) async {
    press(starts: false, every: ms * 200);
    await tester.pump(const Duration(seconds: 2));
    hold.release(_ok);
    expect(log, ['hold']);
  });

  testWidgets('another key takes over', (tester) async {
    press();
    await tester.pump(ms * 600);
    hold.press(_left);
    expect(log, ['hold', 'end']);
    hold.release(_ok);
    expect(hold.claims(_left), isFalse);
    hold.claim(onShort: () => log.add('left'));
    hold.release(_left);
    expect(log, ['hold', 'end', 'left']);
  });

  testWidgets('a lost release ends the hold, repeats prove it is down', (
    tester,
  ) async {
    press();
    await tester.pump(RemoteHold.limit);
    expect(log, ['hold', 'end']);
    log.clear();

    press();
    for (var i = 0; i < 40; i++) {
      await tester.pump(ms * 500);
      hold.repeat(_ok);
    }
    expect(log, ['hold']);
    await tester.pump(RemoteHold.silence);
    expect(log, ['hold', 'end']);
    // A repeat after that starts nothing.
    hold.repeat(_ok);
    await tester.pump(const Duration(minutes: 1));
    expect(log, ['hold', 'end']);
  });

  testWidgets('a press released before it was handled holds nothing', (
    tester,
  ) async {
    hold.press(_ok);
    hold.release(_ok);
    hold.claim(onHold: () => throw StateError('held'));
    await tester.pump(const Duration(seconds: 1));
    expect(hold.claims(_ok), isFalse);
  });

  testWidgets('only a real release proves that releases arrive', (
    tester,
  ) async {
    expect(hold.tellsReleases, isFalse, reason: 'no key is down');
    press();
    expect(hold.tellsReleases, isTrue);
    await tester.pump(RemoteHold.limit);
    // It never came; the system makes it up as the key goes down again.
    hold.release(_ok, synthesized: true);
    press();
    expect(hold.tellsReleases, isFalse);
    hold.release(_ok);
    press();
    expect(hold.tellsReleases, isTrue);
    // Down again without a release in between.
    press();
    expect(hold.tellsReleases, isFalse);
    // Other keys are not affected.
    hold.press(_left);
    expect(hold.tellsReleases, isTrue);
  });

  testWidgets('a hold may wait longer for its release', (tester) async {
    hold.press(_ok);
    hold.claim(
      onHold: () => true,
      onEnd: () => log.add('end'),
      lostAfter: const Duration(seconds: 30),
    );
    await tester.pump(const Duration(milliseconds: 29999));
    expect(log, isEmpty);
    await tester.pump(ms);
    expect(log, ['end']);
  });
}
