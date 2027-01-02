import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/data/sources/media_server_sources.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/data/sources/read_patience.dart';
import 'package:openplayx/data/sources/stream_range_reader.dart';
import 'package:openplayx/data/sources/video_cache_pool.dart';

final _data = List.generate(600 * 1024, (i) => i % 251);

void main() {
  // The binding blocks HTTP by default.
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() => HttpOverrides.global = null);

  /// [serve] gets the number of the request, from 0, and its first byte.
  Future<HttpServer> start(
    Future<void> Function(int n, int start, HttpResponse response) serve,
  ) async {
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    addTearDown(() => server.close(force: true));
    var n = 0;
    server.listen((request) async {
      final range = request.headers.value('range')!.substring(6).split('-');
      try {
        await serve(n++, int.parse(range[0]), request.response);
      } catch (_) {}
    });
    return server;
  }

  void media(HttpResponse response, int start) => response
    ..bufferOutput = false
    ..statusCode = HttpStatus.partialContent
    ..contentLength = _data.length - start;

  StreamRangeRandomAccessFile open(
    HttpServer server, {
    Duration timeout = const Duration(seconds: 5),
  }) {
    final client = HttpClient();
    addTearDown(() => client.close(force: true));
    final file = httpRangeRandomAccessFile(
      client: client,
      uri: Uri.parse('http://127.0.0.1:${server.port}/film.mkv'),
      length: _data.length,
      timeout: timeout,
    );
    addTearDown(file.close);
    return file;
  }

  test('a transfer that goes silent is resumed', () async {
    final starts = <int>[];
    final server = await start((n, start, response) async {
      starts.add(start);
      media(response, start);
      if (n == 0) {
        response.add(_data.sublist(0, 100 * 1024));
        await response.flush();
        return; // Nothing more, and no end either.
      }
      response.add(_data.sublist(start));
      await response.close();
    });
    final file = open(server, timeout: const Duration(milliseconds: 300));
    expect(
      await file.read(_data.length).timeout(const Duration(seconds: 10)),
      _data,
    );
    expect(starts, [0, 100 * 1024]);
  });

  test('a player gets the first bytes of a new transfer at once', () async {
    final file = StreamRangeRandomAccessFile(
      length: 20,
      path: 'film.mkv',
      openStream: (start, end) async* {
        yield List.filled(5, 1);
        yield List.filled(15, 2);
      },
    );
    file.patience = ReadPatience.playing;
    expect(await file.read(20), List.filled(5, 1));
    // From then on in larger parts.
    expect(await file.read(15), List.filled(15, 2));
  });

  testWidgets('silence is given up before the player loses patience', (
    tester,
  ) async {
    // The usual limit of a source is as long as the patience of libmpv.
    final starts = <int>[];
    final file = StreamRangeRandomAccessFile(
      length: 20,
      path: 'film.mkv',
      openStream: (start, end) async* {
        starts.add(start);
        // A disk may have to start first, which takes longer.
        if (start == 0) {
          await Future<void>.delayed(const Duration(seconds: 25));
          yield List.filled(10, 1);
          await Completer<void>().future;
        }
        yield List.filled(10, 2);
      },
    );
    List<int>? bytes;
    unawaited(file.read(10).then((value) => bytes = value));
    await tester.pump(const Duration(seconds: 24));
    expect(bytes, isNull);
    await tester.pump(const Duration(seconds: 1));
    expect(bytes, List.filled(10, 1));

    bytes = null;
    unawaited(file.read(10).then((value) => bytes = value));
    await tester.pump(const Duration(seconds: 9));
    expect(starts, [0]);
    // The silence, the dead connection that does not confirm its end, and the
    // wait before the next attempt.
    for (var i = 0; i < 3; i++) {
      await tester.pump(const Duration(seconds: 1));
    }
    expect(starts, [0, 10]);
    expect(bytes, List.filled(10, 2));
    await file.close();
  });

  group('a slow connection', () {
    // 1 KiB every 50 ms: all of a read of 256 KiB would take 13 seconds.
    Future<HttpServer> slow() => start((n, start, response) async {
      media(response, start);
      for (var at = start; at < _data.length; at += 1024) {
        response.add(_data.sublist(at, min(at + 1024, _data.length)));
        await response.flush();
        await Future<void>.delayed(const Duration(milliseconds: 50));
      }
      await response.close();
    });

    test('hands over what has arrived', () async {
      final file = open(await slow());
      final watch = Stopwatch()..start();
      final first = await file.read(256 * 1024);
      final second = await file.read(256 * 1024);
      expect(watch.elapsed, lessThan(const Duration(seconds: 4)));
      expect(first, isNotEmpty);
      expect(second, isNotEmpty);
      expect([...first, ...second], _data.sublist(0, await file.position()));
    });

    test('still answers an exact read in full', () async {
      final file = open(await slow())..exactReads = true;
      expect(await file.read(30 * 1024), _data.sublist(0, 30 * 1024));
    });

    test('keeps bytes coming to the player', () async {
      final server = await slow();
      final client = HttpClient(), player = HttpClient();
      addTearDown(() => client.close(force: true));
      addTearDown(() => player.close(force: true));
      final stream = await openCachedVideoStream(
        cacheFile: null,
        config: const SourceConfig(
          id: 's',
          kind: SourceKind.webdav,
          name: 's',
          address: 'http://127.0.0.1',
        ),
        length: _data.length,
        filename: 'film.mkv',
        openSource: () async => httpRangeRandomAccessFile(
          client: client,
          uri: Uri.parse('http://127.0.0.1:${server.port}/film.mkv'),
          length: _data.length,
          timeout: const Duration(seconds: 5),
        ),
      );
      addTearDown(stream.release);
      final watch = Stopwatch()..start();
      final response = await (await player.getUrl(stream.uri)).close();
      await response.first;
      expect(watch.elapsed, lessThan(const Duration(seconds: 3)));
    });
  });

  test('a paused player is not taken for silence', () async {
    var requests = 0;
    final server = await start((n, start, response) async {
      requests++;
      media(response, start);
      response.add(_data.sublist(start));
      await response.close();
    });
    final file = open(server, timeout: const Duration(milliseconds: 200));
    final first = await file.read(1000);
    await Future<void>.delayed(const Duration(milliseconds: 900));
    expect([...first, ...await file.read(_data.length)], _data);
    expect(requests, 1);
  });

  for (final status in [429, 503]) {
    test('HTTP $status is asked again after the wait it names', () async {
      final times = <Duration>[];
      final watch = Stopwatch()..start();
      final server = await start((n, start, response) async {
        times.add(watch.elapsed);
        if (n == 0) {
          response
            ..statusCode = status
            ..headers.set('retry-after', '1');
        } else {
          media(response, start);
          response.add(_data.sublist(start));
        }
        await response.close();
      });
      final file = open(server);
      final bytes = <int>[];
      while (bytes.length < _data.length) {
        bytes.addAll(await file.read(_data.length - bytes.length));
      }
      expect(bytes, _data);
      expect(times, hasLength(2));
      expect(
        times[1] - times[0],
        greaterThan(const Duration(milliseconds: 900)),
      );
    });
  }

  test('a server that stays in trouble is given up', () async {
    var requests = 0;
    final server = await start((n, start, response) async {
      requests++;
      response.statusCode = 500;
      await response.close();
    });
    await expectLater(
      open(server).read(10),
      throwsA(isA<RangeStatusException>()),
    );
    expect(requests, 4);
  });

  for (final (status, wait) in [(403, null), (404, null), (429, '3600')]) {
    test('HTTP $status is final (Retry-After: $wait)', () async {
      var requests = 0;
      final server = await start((n, start, response) async {
        requests++;
        response.statusCode = status;
        if (wait != null) response.headers.set('retry-after', wait);
        await response.close();
      });
      await expectLater(
        open(server).read(10),
        throwsA(
          isA<RangeStatusException>().having(
            (e) => e.statusCode,
            'statusCode',
            status,
          ),
        ),
      );
      expect(requests, 1);
    });
  }

  test('a short jump forward stays on the open transfer', () async {
    final starts = <int>[];
    final server = await start((n, start, response) async {
      starts.add(start);
      media(response, start);
      for (var at = start; at < _data.length; at += 10000) {
        response.add(_data.sublist(at, (at + 10000).clamp(0, _data.length)));
        await response.flush();
      }
      await response.close();
    });
    final file = open(server);
    expect(await file.read(10), _data.sublist(0, 10));
    await file.setPosition(200 * 1024);
    expect(await file.read(5000), _data.sublist(200 * 1024, 200 * 1024 + 5000));
    expect(starts, [0]);
    await file.setPosition(20);
    expect(await file.read(100), _data.sublist(20, 120));
    expect(starts, [0, 20]);
  });

  test('playback resumes with the cache switched off', () async {
    final starts = <int>[];
    final server = await start((n, start, response) async {
      starts.add(start);
      media(response, start);
      if (starts.length == 1) {
        response.add(_data.sublist(0, 100 * 1024));
        await response.close(); // Too early, which breaks the connection.
        return;
      }
      response.add(_data.sublist(start));
      await response.close();
    });
    final pool = VideoCachePool(
      directory: () async => fail('The cache is off'),
      limitBytes: 0,
    );
    addTearDown(pool.close);
    final source = SourceHttp(
      SourceConfig(
        id: 'jf',
        kind: SourceKind.jellyfin,
        name: '',
        address: 'http://127.0.0.1:${server.port}',
      ),
      'token',
      cachePool: pool,
    );
    addTearDown(source.close);
    final stream = await source.stream(
      'Videos/1/stream',
      contentLength: _data.length,
      cacheVersion: 'v1',
    );
    addTearDown(stream.release);
    final player = HttpClient();
    addTearDown(() => player.close(force: true));
    final response = await (await player.getUrl(stream.uri)).close();
    expect(await response.expand((c) => c).toList(), _data);
    expect(starts, hasLength(2));
    expect(starts.first, 0);
    expect(starts.last, greaterThan(0));
  });
}
