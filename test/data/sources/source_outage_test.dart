import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/sources/read_patience.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/data/sources/stream_range_reader.dart';
import 'package:openplayx/data/sources/video_cache_pool.dart';

/// Reads of a film whose source is away for longer than a short hiccup.
/// libVLC takes a stream that breaks off for the end of the film (OPENP-478).
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final delays = RetrySchedule.delays;
  final longestOutage = RetrySchedule.longestOutage;
  setUp(() {
    HttpOverrides.global = null;
    RetrySchedule.delays = [
      for (final _ in delays) const Duration(milliseconds: 5),
    ];
  });
  tearDown(() {
    RetrySchedule.delays = delays;
    RetrySchedule.longestOutage = longestOutage;
  });

  final film = List.generate(600 * 1024, (i) => i % 251);

  group('the schedule', () {
    List<Duration?> pauses(
      ReadPatience patience, {
      required bool away,
      bool answer = false,
    }) {
      RetrySchedule.delays = delays;
      final schedule = RetrySchedule()..patience = patience;
      return [
        for (var i = 0; i < 6; i++) schedule.next(away: away, answer: answer),
      ];
    }

    test('is short while a film is opened', () {
      for (final away in [false, true]) {
        expect(pauses(ReadPatience.opening, away: away), [
          ...delays,
          null,
          null,
          null,
        ]);
      }
    });
    test('goes on during a film while the source is away', () {
      const soon = Duration(milliseconds: 500);
      expect(pauses(ReadPatience.playing, away: true), [
        delays.first,
        soon,
        soon,
        soon,
        soon,
        soon,
      ]);
      expect(pauses(ReadPatience.playing, away: false), [
        ...delays,
        null,
        null,
        null,
      ]);
    });
    test('does not hurry a gateway that answers for the source', () {
      expect(pauses(ReadPatience.playing, away: true, answer: true), [
        ...delays,
        delays.last,
        delays.last,
        delays.last,
      ]);
    });
    test('ends when nobody wants the bytes', () {
      expect(pauses(ReadPatience.gone, away: true), everyElement(isNull));
    });
    test('ends at some point, and progress starts it over', () async {
      RetrySchedule.longestOutage = const Duration(milliseconds: 20);
      final schedule = RetrySchedule()..patience = ReadPatience.playing;
      expect(schedule.next(away: true), isNotNull);
      await Future<void>.delayed(const Duration(milliseconds: 30));
      expect(schedule.next(away: true), isNull);
      schedule.reset();
      expect(schedule.next(away: true), isNotNull);
    });
  });

  for (final cached in [false, true]) {
    final cache = 'cache ${cached ? 'on' : 'off'}';

    /// The film as the player gets it. [read] answers each transfer.
    Future<PlayableStream> open(
      Stream<List<int>> Function(int start) read,
    ) async {
      final folder = await Directory.systemTemp.createTemp('opx-outage-');
      final pool = VideoCachePool(
        directory: () async => folder,
        limitBytes: cached ? 16 * 1024 * 1024 : 0,
      );
      final stream = await openCachedVideoStream(
        cacheFile: cached
            ? await pool.file(
                scope: 's',
                path: 'film',
                version: ['1'],
                length: film.length,
              )
            : null,
        config: const SourceConfig(
          id: 's',
          kind: SourceKind.webdav,
          name: 's',
          address: 'http://127.0.0.1',
        ),
        length: film.length,
        filename: 'film.mkv',
        openSource: () async => StreamRangeRandomAccessFile(
          length: film.length,
          path: 'film.mkv',
          openStream: (start, _) => read(start),
        ),
      );
      addTearDown(() async {
        await stream.release();
        await pool.close();
        await folder.delete(recursive: true);
      });
      return stream;
    }

    Future<HttpClientResponse> ask(Uri uri, {String? range}) async {
      final client = HttpClient();
      addTearDown(() => client.close(force: true));
      final request = await client.getUrl(uri);
      if (range != null) request.headers.set('range', range);
      return request.close();
    }

    for (final (name, error) in [
      ('unreachable', const SocketException('away') as Object),
      (
        'behind a gateway that answers 502',
        const RangeStatusException('Bad gateway', statusCode: 502),
      ),
      (
        'not reached by its Connector',
        const PluginException('unreachable', '', retryable: true),
      ),
    ]) {
      test('a film goes on after its source was $name ($cache)', () async {
        var asked = 0;
        final stream = await open((start) async* {
          if (asked++ == 0) yield film.sublist(0, 300 * 1024);
          if (asked < 12) throw error;
          yield film.sublist(start);
        });
        final response = await ask(stream.uri);
        expect(await response.expand((c) => c).toList(), film);
        expect(asked, 12);
      });
    }

    test('a jump waits for a source that is away ($cache)', () async {
      var away = 0;
      final stream = await open((start) async* {
        if (start > 0 && away++ < 10) throw const SocketException('away');
        yield film.sublist(start);
      });
      await (await ask(stream.uri, range: 'bytes=0-9')).drain<void>();
      final response = await ask(stream.uri, range: 'bytes=500000-');
      expect(await response.expand((c) => c).toList(), film.sublist(500000));
    });

    test('a film that cannot be opened fails soon ($cache)', () async {
      var asked = 0;
      final stream = await open((start) async* {
        asked++;
        throw const SocketException('away');
      });
      await expectLater(
        ask(stream.uri).then((response) => response.drain<void>()),
        throwsA(isA<HttpException>()),
      );
      expect(asked, delays.length + 1);
    });

    test('a film that is shorter than it was ends soon ($cache)', () async {
      var asked = 0;
      final stream = await open((start) async* {
        if (asked++ == 0) yield film.sublist(0, 300 * 1024);
      });
      await expectLater(
        ask(stream.uri).then((response) => response.drain<void>()),
        throwsA(isA<HttpException>()),
      );
      expect(asked, lessThan(10));
    });

    test('jumps during an outage do not pile up readers ($cache)', () async {
      final asked = <int, int>{};
      final stream = await open((start) async* {
        asked.update(start, (n) => n + 1, ifAbsent: () => 1);
        if (start == 0) yield film.sublist(0, 300 * 1024);
        throw const SocketException('away');
      });
      // Gets the start of the film and waits for the rest.
      for (final start in [0, 400000, 410000, 420000, 430000]) {
        unawaited(
          ask(stream.uri, range: 'bytes=$start-')
              .then((response) => response.drain<void>())
              .catchError((Object _) {}),
        );
        while ((asked[start == 0 ? 300 * 1024 : start] ?? 0) < 2) {
          await Future<void>.delayed(const Duration(milliseconds: 5));
        }
      }
      Future<Map<int, int>> during(Duration time) async {
        final before = Map.of(asked);
        await Future<void>.delayed(time);
        return {
          for (final MapEntry(:key, :value) in asked.entries)
            if (value > (before[key] ?? 0)) key: value,
        };
      }

      await Future<void>.delayed(const Duration(milliseconds: 100));
      expect((await during(const Duration(milliseconds: 200))).keys, {
        410000,
        420000,
        430000,
      });
      // The viewer left.
      await stream.release();
      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect(await during(const Duration(milliseconds: 200)), isEmpty);
    });
  }
}
