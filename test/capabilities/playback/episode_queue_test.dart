import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/playback/models/episode_queue.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';

import '../../support/series_library.dart';

void main() {
  late SeriesLibrary library;
  setUp(() => library = SeriesLibrary());
  tearDown(() => library.service.close());

  EpisodeQueue load(int episode, {int season = 1, String source = 'test'}) =>
      EpisodeQueue.load(
        library.service,
        SeriesLibrary.ref(episode, season: season, source: source),
      );
  List<int> numbers(EpisodeQueue q) => [for (final e in q.episodes) e.episode];

  test('lists the season in order, with its ends', () {
    for (final episode in [10, 2, 1]) {
      library.add(episode, title: 'Part $episode');
    }
    final first = load(1);
    expect(numbers(first), [1, 2, 10]);
    expect(first.isEmpty, isFalse);
    expect(first.current?.episode, 1);
    expect(first.previous, isNull);
    expect(first.next?.episode, 2);
    expect(first.next?.ref.id, '/show/s1e2.mkv');
    expect(first.next?.name, 's1e2.mkv');
    final last = load(10);
    expect(last.previous?.episode, 2);
    expect(last.next, isNull);
  });

  test('nothing for unknown media, a film or a lone episode', () {
    expect(load(1).isEmpty, isTrue);
    library.add(1);
    expect(load(1).isEmpty, isTrue);
    expect(load(1).next, isNull);
    const film = ResourceRef('test', '/film.mkv');
    library.add(null, kind: 'movie', file: film);
    library.add(2);
    expect(EpisodeQueue.load(library.service, film).isEmpty, isTrue);
  });

  test('stays in the season', () {
    library
      ..add(1)
      ..add(2)
      ..add(1, season: 2)
      ..add(2, season: 2);
    expect(load(2).next, isNull);
    expect(load(1, season: 2).previous, isNull);
    expect(load(1, season: 2).next?.season, 2);
  });

  test('leaves out what has no number or no file to play', () {
    library
      ..add(1)
      ..add(2)
      ..add(3)
      ..add(null, file: const ResourceRef('test', '/show/special.mkv'));
    library.service.db.execute(
      'UPDATE evidence SET available=0 WHERE resource_id IN '
      "(SELECT id FROM resources WHERE item='/show/s1e2.mkv')",
    );
    expect(numbers(load(1)), [1, 3]);
    expect(load(1).next?.episode, 3);
  });

  test('another file of the same episode is not the next one', () {
    library
      ..add(1)
      ..add(1, source: 'other')
      ..add(2);
    for (final source in ['test', 'other']) {
      final queue = load(1, source: source);
      expect(queue.current?.ref.instanceId, source);
      expect(queue.next?.episode, 2);
      expect(queue.previous, isNull);
    }
    expect(load(2).previous?.episode, 1);
  });

  test('moves within the list it has', () {
    library
      ..add(1)
      ..add(2)
      ..add(3);
    final queue = load(1);
    expect(queue.moveTo(SeriesLibrary.ref(3)).current?.episode, 3);
    expect(queue.moveTo(SeriesLibrary.ref(3)).next, isNull);
    expect(queue.moveTo(const ResourceRef('test', '/x')).isEmpty, isTrue);
    expect(queue.moveTo(null).isEmpty, isTrue);
  });
}
