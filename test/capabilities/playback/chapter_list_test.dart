import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/playback/adapters/file_chapters.dart';
import 'package:openplayx/capabilities/playback/models/chapter_list.dart';
import 'package:openplayx/core/capabilities/media_chapter.dart';

MediaChapter _at(int seconds, [String? name]) =>
    MediaChapter(Duration(seconds: seconds), name);
Duration _s(num seconds) => Duration(milliseconds: (seconds * 1000).round());
const _duration = Duration(minutes: 10);

void main() {
  test('nothing to use without chapters, a second one or a duration', () {
    expect(ChapterList(const [], _duration).isEmpty, isTrue);
    expect(ChapterList([_at(0)], _duration).isEmpty, isTrue);
    expect(ChapterList([_at(60)], _duration).isEmpty, isTrue);
    final three = [_at(0), _at(60), _at(120)];
    expect(ChapterList(three, Duration.zero).isEmpty, isTrue);
    expect(ChapterList(three, -_duration).isEmpty, isTrue);
    expect(ChapterList(three, _duration).items, hasLength(3));
  });

  test('puts them in order and drops what cannot be right', () {
    final list = ChapterList([
      _at(300, 'C'),
      _at(-5, 'before'),
      _at(0, ' A '),
      _at(60),
      _at(60, 'B'),
      _at(60, 'B again'),
      _at(600, 'at the end'),
      _at(900, 'after'),
      _at(120, '  '),
    ], _duration);
    expect(
      [for (final c in list.items) (c.start.inSeconds, c.name)],
      [(0, 'A'), (60, 'B'), (120, null), (300, 'C')],
    );
  });

  test('finds the current one', () {
    final list = ChapterList([_at(10), _at(60), _at(120)], _duration);
    expect(list.indexAt(_s(5)), isNull);
    expect(list.indexAt(_s(10)), 0);
    expect(list.indexAt(_s(59)), 0);
    expect(list.indexAt(_s(119)), 1);
    expect(list.indexAt(_s(599)), 2);
    // Engines may stop at a frame just before the start.
    expect(list.indexAt(_s(59.7)), 1);
  });

  test('previous returns to the start of a chapter that has begun', () {
    final list = ChapterList([_at(0), _at(60), _at(120)], _duration);
    expect(list.previous(_s(1))?.start, isNull);
    expect(list.previous(_s(3))?.start, _s(0));
    expect(list.previous(_s(62.9))?.start, _s(0));
    expect(list.previous(_s(63))?.start, _s(60));
    expect(list.previous(_s(59.8))?.start, _s(0));
    expect(list.previous(_s(500))?.start, _s(120));
  });

  test('next ends with the last one', () {
    final list = ChapterList([_at(10), _at(60), _at(120)], _duration);
    expect(list.next(_s(0))?.start, _s(10));
    expect(list.next(_s(30))?.start, _s(60));
    // Not the same one again after a seek that ended a frame early.
    expect(list.next(_s(59.8))?.start, _s(120));
    expect(list.next(_s(120)), isNull);
    expect(list.next(_s(599)), isNull);
  });

  test('survives the way to another window', () {
    final raw = MediaChapter.toJson([_at(0, 'A'), _at(60)]);
    expect(
      [for (final c in MediaChapter.fromJson(raw)) (c.start, c.name)],
      [(Duration.zero, 'A'), (_s(60), null)],
    );
    expect(MediaChapter.fromJson(null), isEmpty);
    expect(
      MediaChapter.fromJson([
        1,
        {'start': 'x'},
        {'name': 'x'},
      ]),
      isEmpty,
    );
  });

  test('reads the list of mpv', () {
    expect(
      [
        for (final c in mpvChapters([
          {'title': 'Opening', 'time': 0.0},
          {'title': '(unnamed)', 'time': 90.5},
          {'time': 95},
          {'title': 'broken'},
          {'title': 'broken', 'time': double.nan},
          'x',
        ]))
          (c.start, c.name),
      ],
      [(Duration.zero, 'Opening'), (_s(90.5), null), (_s(95), null)],
    );
    expect(mpvChapters(null), isEmpty);
    expect(mpvChapters('x'), isEmpty);
  });
}
