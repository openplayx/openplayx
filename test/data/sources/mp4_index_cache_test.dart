import 'dart:io';
import 'dart:async';
import 'dart:math';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/data/sources/cached_file_range.dart';
import 'package:openplayx/data/sources/mp4_index_cache.dart';
import 'package:openplayx/data/sources/stream_gateway.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:smb_connect/smb_connect.dart';

Uint8List atom(String type, int payload, {bool extended = false}) {
  final h = extended ? 16 : 8;
  final b = Uint8List(h + payload);
  final d = ByteData.sublistView(b)..setUint32(0, extended ? 1 : b.length);
  b.setRange(4, 8, type.codeUnits);
  if (extended) d.setUint64(8, b.length);
  for (var i = h; i < b.length; i++) {
    b[i] = i % 251;
  }
  return b;
}

class Reader implements RandomAccessFile {
  Reader(this.data, {this.onRead});
  final Uint8List data;
  final void Function()? onRead;
  int offset = 0;
  bool closed = false;
  final reads = <(int, int)>[];
  @override
  Future<int> position() async => offset;
  @override
  Future<RandomAccessFile> setPosition(int v) async {
    offset = v;
    return this;
  }

  @override
  Future<Uint8List> read(int length) async {
    final n = min(length, data.length - offset);
    reads.add((offset, n));
    final b = Uint8List.sublistView(data, offset, offset + n);
    offset += n;
    onRead?.call();
    return b;
  }

  @override
  Future<void> close() async {
    closed = true;
  }

  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

void main() {
  final ftyp = atom('ftyp', 24),
      moov = atom('moov', 80 * 1024),
      mdat = atom('mdat', 200 * 1024, extended: true);
  Uint8List movie(bool front) => Uint8List.fromList([
    ...ftyp,
    if (front) ...moov,
    ...mdat,
    if (!front) ...moov,
  ]);
  for (final front in [true, false]) {
    test(
      'preserves original offsets: moov ${front ? 'head' : 'tail'}, extended mdat',
      () async {
        final b = movie(front);
        final owner = Object(), reader = Reader(b), cache = Mp4IndexCache();
        final v = (b.length, 1, 2);
        await cache.prepare(
          scope: owner,
          path: 'movie',
          length: b.length,
          version: v,
          open: () async => reader,
          unchanged: () async => true,
          wanted: () => true,
        );
        final ranges = cache.lookup(owner, 'movie', v);
        expect(ranges, isNotEmpty);
        for (final r in ranges) {
          expect(r.bytes, b.sublist(r.offset, r.end));
          expect(() => r.bytes[0] = 42, throwsUnsupportedError);
        }
        final offset = front ? ftyp.length : ftyp.length + mdat.length;
        expect(
          ranges.any(
            (r) => r.offset <= offset && r.end >= offset + moov.length,
          ),
          isTrue,
        );
        expect(reader.closed, isTrue);
        expect(
          reader.reads.fold<int>(0, (n, r) => n + r.$2),
          lessThan(160 * 1024),
        );
        expect(cache.lookup(Object(), 'movie', v), isEmpty);
        expect(cache.lookup(owner, 'movie', (b.length, 2, 2)), isEmpty);
      },
    );
  }
  test('expiry, LRU budget and runtime invalidation release entries', () async {
    var now = DateTime(2026);
    final cache = Mp4IndexCache(maxBytes: 180 * 1024, now: () => now);
    final owner = Object(), b = movie(false);
    final v = (b.length, 1, 1);
    Future<void> fill(String p) => cache.prepare(
      scope: owner,
      path: p,
      length: b.length,
      version: v,
      open: () async => Reader(b),
      unchanged: () async => true,
      wanted: () => true,
    );
    await fill('one');
    await fill('two');
    expect(cache.lookup(owner, 'one', v), isEmpty);
    expect(cache.lookup(owner, 'two', v), isNotEmpty);
    now = now.add(const Duration(minutes: 6));
    expect(cache.lookup(owner, 'two', v), isEmpty);
    await fill('three');
    cache.clear(owner);
    expect(cache.lookup(owner, 'three', v), isEmpty);
  });
  test('cancelled or changing files never publish partial indexes', () async {
    final b = movie(false), owner = Object(), cache = Mp4IndexCache();
    var wanted = true;
    final reader = Reader(b, onRead: () => wanted = false);
    final v = (b.length, 1, 1);
    await cache.prepare(
      scope: owner,
      path: 'movie',
      length: b.length,
      version: v,
      open: () async => reader,
      unchanged: () async => true,
      wanted: () => wanted,
    );
    expect(reader.closed, isTrue);
    expect(cache.lookup(owner, 'movie', v), isEmpty);
    await cache.prepare(
      scope: owner,
      path: 'movie',
      length: b.length,
      version: v,
      open: () async => Reader(b),
      unchanged: () async => false,
      wanted: () => true,
    );
    expect(cache.lookup(owner, 'movie', v), isEmpty);
  });
  test(
    'oversized or malformed atoms fall back without unbounded reads',
    () async {
      for (final b in [
        Uint8List(256),
        Uint8List.fromList([...ftyp, ...moov]),
        Uint8List.fromList([
          ...ftyp,
          ...[
            0,
            0,
            0,
            1,
            109,
            111,
            111,
            118,
            255,
            255,
            255,
            255,
            255,
            255,
            255,
            255,
          ],
        ]),
      ]) {
        final cache = Mp4IndexCache(maxEntryBytes: 64 * 1024), owner = Object();
        final v = (b.length, 1, 1);
        await cache.prepare(
          scope: owner,
          path: 'bad',
          length: b.length,
          version: v,
          open: () async => Reader(b),
          unchanged: () async => true,
          wanted: () => true,
        );
        expect(cache.lookup(owner, 'bad', v), isEmpty);
      }
    },
  );
  test(
    'HTTP cached/remote boundaries and suffix ranges are byte exact',
    () async {
      final data = Uint8List.fromList(List.generate(1024, (i) => i % 251));
      final readers = <Reader>[];
      final stream = await StreamGateway.randomAccess(
        length: data.length,
        cachedRanges: [
          CachedFileRange(0, Uint8List.sublistView(data, 0, 100)),
          CachedFileRange(300, Uint8List.sublistView(data, 300, 400)),
          CachedFileRange(900, Uint8List.sublistView(data, 900)),
        ],
        open: () async {
          final r = Reader(data);
          readers.add(r);
          return r;
        },
      );
      final client = HttpClient();
      addTearDown(() async {
        client.close(force: true);
        await stream.release();
      });
      for (final (start, end) in [
        (0, 99),
        (50, 500),
        (301, 399),
        (850, 1023),
        (0, 1023),
      ]) {
        final req = await client.getUrl(stream.uri);
        req.headers.set('Range', 'bytes=$start-$end');
        final response = await req.close();
        expect(response.statusCode, 206);
        expect(
          await response.fold<List<int>>([], (a, b) => a..addAll(b)),
          data.sublist(start, end + 1),
        );
      }
      expect(readers.every((r) => r.closed), isTrue);
      for (final r in readers) {
        for (final (offset, count) in r.reads) {
          expect(
            offset >= 100 &&
                (offset + count <= 300 ||
                    offset >= 400 && offset + count <= 900),
            isTrue,
          );
        }
      }
      final before = readers.length;
      final req = await client.getUrl(stream.uri);
      req.headers.set('Range', 'bytes=-100');
      await (await req.close()).drain<void>();
      expect(readers.length, before);
    },
  );
  test('cached index does not inflate the first remote video READ', () async {
    final data = Uint8List(1024 * 1024);
    final cacheEnd = 512 * 1024;
    final sizes = <int>[];
    final stream = await StreamGateway.randomAccess(
      length: data.length,
      cachedRanges: [
        CachedFileRange(0, Uint8List.sublistView(data, 0, cacheEnd)),
      ],
      open: () async => throw StateError('Unexpected fallback'),
      progressiveOpen: (SmbReadRamp ramp) async {
        sizes.add(ramp.readSize);
        return Reader(data);
      },
    );
    final client = HttpClient();
    addTearDown(() async {
      client.close(force: true);
      await stream.release();
    });
    final req = await client.getUrl(stream.uri);
    req.headers.set('Range', 'bytes=0-${cacheEnd + 65536 - 1}');
    await (await req.close()).drain<void>();
    expect(sizes, [65536]);
  });
  test(
    'clearing memory also prevents an in-flight index from publishing',
    () async {
      final bytes = movie(false), owner = Object(), cache = Mp4IndexCache();
      final checking = Completer<void>(), unchanged = Completer<bool>();
      final pending = cache.prepare(
        scope: owner,
        path: 'movie',
        length: bytes.length,
        version: (bytes.length, 1, 1),
        open: () async => Reader(bytes),
        unchanged: () {
          checking.complete();
          return unchanged.future;
        },
        wanted: () => true,
      );
      await checking.future;
      cache.clearAll();
      unchanged.complete(true);
      await pending;
      expect(cache.lookup(owner, 'movie', (bytes.length, 1, 1)), isEmpty);
    },
  );
  test('cancellation remains idempotent when a page becomes hidden', () {
    var visible = true, calls = 0;
    final token = PlaybackPreparationCancellation(wanted: () => visible);
    token.listen(() => calls++);
    visible = false;
    expect(token.cancelled, isTrue);
    token.cancel();
    token.cancel();
    expect(calls, 1);
  });
}
