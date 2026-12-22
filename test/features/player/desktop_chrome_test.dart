import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/presentation/player/state/desktop_chrome.dart';

const _top = ChromeLayer.top,
    _center = ChromeLayer.center,
    _bottom = ChromeLayer.bottom;
const _all = {_top, _center, _bottom};

void main() {
  test('the lock hides everything, whatever else holds', () {
    for (final mode in DesktopControlsMode.values) {
      expect(
        resolveDesktopChrome(
          mode: mode,
          locked: true,
          full: true,
          held: _all,
          lit: _top,
        ),
        isEmpty,
      );
    }
  });

  test('full controls win over held and lit layers', () {
    for (final mode in DesktopControlsMode.values) {
      expect(
        resolveDesktopChrome(
          mode: mode,
          locked: false,
          full: true,
          held: {_bottom},
          lit: _top,
        ),
        _all,
      );
    }
  });

  test('edge shows the held layers and the lit bar, classic nothing', () {
    Set<ChromeLayer> layers(
      DesktopControlsMode mode, {
      Set<ChromeLayer> held = const {},
      ChromeLayer? lit,
    }) => resolveDesktopChrome(
      mode: mode,
      locked: false,
      full: false,
      held: held,
      lit: lit,
    );
    const edge = DesktopControlsMode.edge;
    expect(layers(edge), isEmpty);
    expect(layers(edge, lit: _top), {_top});
    expect(layers(edge, held: {_bottom}), {_bottom});
    expect(layers(edge, held: {_bottom}, lit: _top), {_bottom, _top});
    expect(
      layers(DesktopControlsMode.classic, held: {_bottom}, lit: _top),
      isEmpty,
    );
  });

  test('edges are lanes that leave the middle free, also in short windows', () {
    expect(chromeLayerNear(0, 720), _top);
    expect(chromeLayerNear(71, 720), _top);
    expect(chromeLayerNear(72, 720), isNull);
    expect(chromeLayerNear(600, 720), isNull);
    expect(chromeLayerNear(601, 720), _bottom);
    expect(chromeLayerNear(720, 720), _bottom);
    expect(chromeLayerNear(-1, 720), isNull);
    expect(chromeLayerNear(721, 720), isNull);
    for (final (y, layer) in [
      (49.0, _top),
      (50.0, null),
      (150.0, null),
      (151.0, _bottom),
    ]) {
      expect(chromeLayerNear(y, 200), layer);
    }
  });
}
