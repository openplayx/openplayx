import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/media_processing/season_skip_service.dart';

SkipSegment _s(String kind, int start, int end, {bool corrected = false}) =>
    SkipSegment(kind, start * 1000, end * 1000, .9, corrected: corrected);

SkipSegment? _pick(
  List<SkipSegment> segments,
  int at, {
  int duration = 1200,
  String? dismissed,
}) => activeSkipSegment(
  segments,
  position: Duration(seconds: at),
  duration: Duration(seconds: duration),
  dismissed: dismissed,
);

void main() {
  test('offers a segment from its start until its end', () {
    final intro = _s('intro', 10, 40), outro = _s('outro', 1100, 1200);
    for (final (at, expected) in [
      (9, null),
      (10, intro),
      (39, intro),
      (40, null),
      (1100, outro),
      (1199, outro),
    ]) {
      expect(_pick([intro, outro], at), same(expected), reason: '$at');
    }
    expect(_pick([intro, outro], 20, dismissed: 'intro'), isNull);
    expect(_pick([intro, outro], 1150, dismissed: 'intro'), same(outro));
  });

  test('overlaps give one answer in any order', () {
    final intro = _s('intro', 10, 90), outro = _s('outro', 60, 100);
    for (final list in [
      [intro, outro],
      [outro, intro],
    ]) {
      expect(_pick(list, 30), same(intro));
      expect(_pick(list, 70), same(outro));
      expect(_pick(list, 70, dismissed: 'outro'), same(intro));
    }
    final short = _s('intro', 10, 30);
    expect(_pick([intro, short], 20), same(short));
    expect(_pick([short, intro], 20), same(short));
  });

  test('ignores what cannot be right', () {
    for (final segment in [
      _s('intro', 40, 10),
      _s('intro', 20, 20),
      _s('intro', -10, 40),
      _s('intro', 10, 1300),
      _s('outro', 100, 1100),
      _s('commercial', 10, 40),
    ]) {
      expect(_pick([segment], 20), isNull, reason: '${segment.toJson()}');
      expect(_pick([segment], 150), isNull, reason: '${segment.toJson()}');
    }
    expect(_pick([_s('intro', 10, 40)], 20, duration: 0), isNull);
    // What the viewer set stays, however long it is.
    expect(_pick([_s('outro', 100, 1100, corrected: true)], 150), isNotNull);
  });

  test('an end just past the media is its end', () {
    final outro = SkipSegment('outro', 1100000, 1201500, .9);
    final offered = _pick([outro], 1150);
    expect(offered?.endMs, 1200000);
    expect(offered?.startMs, 1100000);
  });
}
