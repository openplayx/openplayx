import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/data/sources/video_cache_pool.dart';
import 'package:openplayx/data/sources/cached_video_reader.dart';

void main() {
  late Directory directory;
  late List<VideoCachePool> pools;
  VideoCachePool pool([int limit = 512 * 1024 * 1024]) {
    final result = VideoCachePool(
      directory: () async => directory,
      limitBytes: limit,
    );
    pools.add(result);
    return result;
  }

  Future<VideoCacheFile> file(
    VideoCachePool p, {
    String scope = 'account/source',
    int version = 1,
    int length = 32,
  }) => p.file(
    scope: scope,
    path: '/movie.mp4',
    version: [length, version, 1],
    length: length,
  );
  setUp(() async {
    directory = await Directory.systemTemp.createTemp('opx-video-pool-');
    pools = [];
  });
  tearDown(() async {
    for (final p in pools) {
      await p.close();
    }
    await directory.delete(recursive: true);
  });

  test(
    'cached segments, quota and LRU survive closing and reopening the pool',
    () async {
      var p = pool(8);
      var f = await file(p);
      await f.write(0, [1, 2, 3, 4]);
      await f.write(4, [5, 6, 7, 8]);
      expect(await f.read(0, 4), [1, 2, 3, 4]);
      await f.write(8, [9, 10, 11, 12]);
      expect(await f.read(4, 4), isNull);
      expect((await p.stats()).bytes, 8);
      await p.close();
      p = pool();
      f = await file(p);
      expect((await p.stats()).limitBytes, 8);
      expect(await f.read(0, 4), [1, 2, 3, 4]);
      expect(await f.read(8, 4), [9, 10, 11, 12]);
      await f.write(12, [13, 14, 15, 16]);
      expect(await f.read(0, 4), isNull);
      expect(await f.read(12, 4), [13, 14, 15, 16]);
    },
  );

  test(
    'same source/file version reuses data; identity and version changes do not',
    () async {
      final p = pool();
      final first = await file(p);
      await first.write(0, [1, 2, 3, 4]);
      expect(await (await file(p)).read(0, 4), [1, 2, 3, 4]);
      expect(await (await file(p, scope: 'other-account')).read(0, 4), isNull);
      final updated = await file(p, version: 2);
      expect(await updated.read(0, 4), isNull);
      await first.write(0, [9, 9, 9, 9]);
      expect(await updated.read(0, 4), isNull);
      expect((await p.stats()).bytes, 0);
    },
  );

  test(
    'clear rejects already active readers and late read-ahead writes',
    () async {
      final p = pool();
      final old = await file(p);
      await old.write(0, [1, 2, 3, 4]);
      final clear = p.clear();
      final late = old.write(8, [5, 6, 7, 8]);
      await clear;
      await late;
      expect((await p.stats()).bytes, 0);
      expect(await old.read(0, 4), isNull);
      final fresh = await file(p);
      await fresh.write(0, [3, 2, 1]);
      expect(await fresh.read(0, 3), [3, 2, 1]);
      await p.clear();
      await p.close();
      final reopened = pool();
      expect((await reopened.stats()).bytes, 0);
    },
  );

  test(
    'shrinking applies immediately; zero disables reads/writes and persists',
    () async {
      final p = pool(32);
      final f = await file(p);
      await f.write(0, List.filled(8, 1));
      await f.write(8, List.filled(8, 2));
      await p.setLimit(8);
      expect((await p.stats()).bytes, 8);
      await p.setLimit(0);
      await f.write(0, [1, 2, 3]);
      expect((await p.stats()).bytes, 0);
      await p.close();
      final next = pool();
      expect((await next.stats()).limitBytes, 0);
      expect(await (await file(next)).read(0, 1), isNull);
    },
  );

  test('contained writes do not grow quota and sparse overlapping reads stay exact', () async {
    final p = pool();
    final f = await file(p);
    await f.write(4, [4, 5, 6, 7, 8, 9]);
    await f.write(6, [6, 7]);
    expect((await p.stats()).bytes, 6);
    expect(await f.read(5, 10), [5, 6, 7, 8, 9]);
    expect(await f.nextOffset(0), 4);
    await f.write(0, List.generate(16, (i) => i));
    expect((await p.stats()).bytes, 16);
    expect(await f.read(0, 16), List.generate(16, (i) => i));
  });

  test(
    'corrupt blocks fall back and orphan/staged files are removed at reopen',
    () async {
      var p = pool();
      var f = await file(p);
      await f.write(0, [1, 2, 3, 4]);
      final blobs = Directory('${directory.path}/blocks');
      final blob = await blobs
          .list()
          .where((e) => e.path.endsWith('.bin'))
          .first;
      await File(blob.path).writeAsBytes([9, 9, 9, 9]);
      expect(await f.read(0, 4), isNull);
      expect((await p.stats()).bytes, 0);
      await f.write(0, [1, 2, 3, 4]);
      await p.close();
      await File('${blobs.path}/orphan.tmp').writeAsBytes([1]);
      await File('${blobs.path}/${'a' * 32}.bin').writeAsBytes([2]);
      p = pool();
      f = await file(p);
      expect(await f.read(0, 4), [1, 2, 3, 4]);
      expect(await blobs.list().length, 1);
    },
  );

  test('two connections serialize writes, share LRU and honor cross-connection clear', () async {
    final a = pool(8), b = pool();
    final fa = await file(a), fb = await file(b);
    await Future.wait([
      fa.write(0, [1, 2, 3, 4]),
      fb.write(4, [5, 6, 7, 8]),
    ]);
    expect(await fa.read(0, 4), [1, 2, 3, 4]);
    await fb.write(8, [9, 10, 11, 12]);
    expect(await fa.read(4, 4), isNull);
    expect((await a.stats()).bytes, 8);
    expect((await b.stats()).bytes, 8);
    await a.clear();
    await fb.write(4, [1, 1, 1, 1]);
    expect((await b.stats()).bytes, 0);
  });

  test(
    'reader reuses persisted ranges after restart without opening an upstream',
    () async {
      var p = pool();
      var f = await file(p);
      await f.write(4, [4, 5, 6, 7, 8, 9]);
      await p.close();
      p = pool();
      f = await file(p);
      var opens = 0;
      final reader = CachedVideoReader(
        f,
        open: () async {
          opens++;
          throw StateError('No network expected');
        },
      );
      await reader.setPosition(5);
      expect(await reader.read(3), [5, 6, 7]);
      expect(opens, 0);
      await reader.close();
    },
  );

  test(
    'a damaged cache index is rebuilt without touching source files',
    () async {
      final source = File('${directory.path}/unrelated-video.mp4');
      await source.writeAsBytes([7, 8, 9]);
      await File('${directory.path}/index.sqlite3')
          .writeAsBytes(List.filled(100, 42));
      final p = pool();
      expect((await p.stats()).bytes, 0);
      expect(await source.readAsBytes(), [7, 8, 9]);
      final f = await file(p);
      await f.write(0, [1, 2]);
      expect(await f.read(0, 2), [1, 2]);
    },
  );

  test(
    'old in-flight data is discarded, new playback reads can cache after clear',
    () async {
      final p = pool();
      final active = await file(p);
      final oldTicket = p.generation;
      await p.clear();
      await active.downloaded(0, [1, 2], oldTicket);
      expect((await p.stats()).bytes, 0);
      await active.downloaded(8, [8, 9], p.generation);
      expect((await p.stats()).bytes, 2);
      expect(await active.read(8, 2), [8, 9]);
    },
  );
}
