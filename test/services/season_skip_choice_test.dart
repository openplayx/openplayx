import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx_ffmpeg/openplayx_ffmpeg.dart';
import 'package:openplayx/capabilities/media_processing/season_skip_service.dart';

SeasonRepeat _repeat(
  int i,
  (int, int) at,
  int j,
  (int, int) other, [
  double confidence = .95,
]) => (
  i,
  j,
  FingerprintMatch(
    at.$1 * 1000,
    at.$2 * 1000,
    other.$1 * 1000,
    other.$2 * 1000,
    confidence,
  ),
);

Map<int, (int, int)> _choose(List<SeasonRepeat> repeats) => {
  for (final MapEntry(:key, :value) in chooseSeasonRepeats(repeats).entries)
    key: (value.startMs ~/ 1000, value.endMs ~/ 1000),
};

void main() {
  const logo = (0, 25);

  test('titles win over a logo that is a better copy', () {
    expect(
      _choose([
        _repeat(0, logo, 1, logo, .999),
        _repeat(0, logo, 2, logo, .999),
        _repeat(1, (290, 330), 2, (330, 370), .96),
      ]),
      // The first episode has other titles, and only the logo in common.
      {1: (290, 330), 2: (330, 370)},
    );
  });

  test('what most episodes share wins over a longer recap of two', () {
    const titles = (100, 140), recap = (0, 90);
    expect(
      _choose([
        _repeat(0, recap, 1, recap),
        _repeat(0, titles, 2, titles),
        _repeat(0, titles, 3, titles),
        _repeat(1, titles, 2, titles),
        _repeat(1, titles, 3, titles),
        _repeat(2, titles, 3, titles),
      ]),
      {for (var i = 0; i < 4; i++) i: titles},
    );
  });

  test('two sets of titles in a season are both kept', () {
    expect(
      _choose([
        _repeat(0, (0, 40), 1, (2, 42)),
        _repeat(2, (0, 50), 3, (4, 54)),
      ]),
      {0: (0, 40), 1: (2, 42), 2: (0, 50), 3: (4, 54)},
    );
  });

  test('one pair that matched further does not move the interval', () {
    expect(
      _choose([
        _repeat(0, (10, 60), 1, (10, 60)),
        _repeat(0, (10, 50), 2, (10, 50)),
        _repeat(0, (10, 50), 3, (10, 50)),
      ])[0],
      (10, 50),
    );
  });

  test('nothing in common gives nothing', () {
    expect(_choose([]), isEmpty);
  });
}
