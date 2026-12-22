import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/presentation/player/input/tap_burst.dart';

const _ms = Duration(milliseconds: 1);
const _left = TapZone.left, _center = TapZone.center, _right = TapZone.right;

void main() {
  late List<String> log;
  late bool seekable;
  var window = _ms * 800;

  TapBurst create(WidgetTester tester) {
    log = [];
    seekable = true;
    window = _ms * 800;
    return TapBurst(
      now: tester.binding.clock.now,
      window: () => window,
      onSingle: () => log.add('single'),
      onCenter: () => log.add('center'),
      onSide: (side) {
        if (seekable) log.add(side.name);
        return seekable;
      },
    );
  }

  /// Taps each zone in turn, 100 ms from press to press.
  Future<void> tap(WidgetTester tester, TapBurst taps, List<TapZone> zones) =>
      Future.forEach(zones, (zone) async {
        taps.down(zone);
        await tester.pump(_ms * 40);
        taps.tap();
        await tester.pump(_ms * 60);
      });

  test('three columns; the borders belong to the sides', () {
    expect(TapZone.at(0, 300), _left);
    expect(TapZone.at(100, 300), _left);
    expect(TapZone.at(100.1, 300), _center);
    expect(TapZone.at(199.9, 300), _center);
    expect(TapZone.at(200, 300), _right);
    expect(TapZone.at(300, 300), _right);
  });

  for (final (zones, expected) in [
    ([_right], ['single']),
    ([_right, _right], ['right']),
    ([_right, _right, _right], ['right', 'right']),
    ([_left, _left, _left, _left], ['left', 'left', 'left']),
    ([_center, _center], ['center']),
    ([_center, _center, _center], ['center', 'single']),
    ([_center, _center, _center, _center], ['center', 'center']),
    ([_left, _right], ['single', 'single']),
    ([_right, _right, _left], ['right', 'single']),
    ([_right, _right, _left, _left, _left], ['right', 'left', 'left']),
    ([_right, _right, _left, _right, _right], ['right', 'single', 'right']),
    ([_right, _right, _center, _center], ['right', 'center']),
  ]) {
    testWidgets(zones.map((zone) => zone.name).join(', '), (tester) async {
      await tap(tester, create(tester), zones);
      await tester.pump(_ms * 300);
      expect(log, expected);
    });
  }

  testWidgets('the press decides, not how long it takes', (tester) async {
    final taps = create(tester);
    await tap(tester, taps, [_right]);
    // 60 ms after the first tap; pressed for longer than the double tap time.
    taps.down(_right);
    await tester.pump(_ms * 400);
    expect(log, isEmpty);
    taps.tap();
    expect(log, ['right']);
    await tester.pump(_ms * 800);
    taps.down(_right);
    await tester.pump(_ms * 100);
    taps.tap();
    expect(log, ['right', 'right']);
    await tester.pump(_ms * 801);
    taps.down(_right);
    taps.tap();
    expect(log, ['right', 'right']);
    await tester.pump(_ms * 300);
    expect(log, ['right', 'right', 'single']);
  });

  testWidgets('the window can change', (tester) async {
    final taps = create(tester);
    await tap(tester, taps, [_right, _right]);
    window = _ms * 50;
    await tap(tester, taps, [_right]);
    await tester.pump(_ms * 300);
    expect(log, ['right', 'single']);
  });

  testWidgets('taps that arrive together all count', (tester) async {
    final taps = create(tester);
    for (var i = 0; i < 4; i++) {
      taps.down(_right);
      taps.tap();
    }
    expect(log, ['right', 'right', 'right']);
    await tester.pump(const Duration(seconds: 1));
    expect(log, ['right', 'right', 'right']);
  });

  testWidgets('interrupt keeps the first tap, reset drops it', (tester) async {
    final taps = create(tester);
    await tap(tester, taps, [_right]);
    taps.interrupt();
    expect(log, ['single']);
    await tap(tester, taps, [_right]);
    taps.down(_right);
    taps.interrupt();
    expect(log, ['single', 'single']);
    await tester.pump(_ms * 100);
    await tap(tester, taps, [_right]);
    taps.reset();
    await tester.pump(const Duration(seconds: 1));
    expect(log, ['single', 'single']);
  });

  testWidgets('without a jump there is no burst', (tester) async {
    final taps = create(tester);
    seekable = false;
    await tap(tester, taps, [_right, _right, _right]);
    await tester.pump(_ms * 300);
    expect(log, ['single']);
    // It can also end a running one.
    seekable = true;
    await tap(tester, taps, [_right, _right]);
    seekable = false;
    await tap(tester, taps, [_right]);
    await tester.pump(_ms * 300);
    expect(log, ['single', 'right', 'single']);
  });

  testWidgets('a tap without a press is a single one', (tester) async {
    final taps = create(tester);
    taps.tap();
    taps.tap();
    expect(log, ['single', 'single']);
  });
}
