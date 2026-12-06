import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/data/sources/cached_video_reader.dart';
import 'package:openplayx/data/sources/video_cache_pool.dart';

void main() {
  late Directory directory;
  late VideoCachePool pool;

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('opx-cached-reader-');
    pool = VideoCachePool(
      directory: () async => directory,
      limitBytes: 1024 * 1024,
    );
  });

  tearDown(() async {
    await pool.close();
    await directory.delete(recursive: true);
  });

  test('CachedVideoReader handles length, readByte, readInto, EOF, close, and unsupported ops', () async {
    final sourceFile = File('${directory.path}/source.bin');
    await sourceFile.writeAsBytes(Uint8List.fromList([10, 20, 30, 40, 50]));
    final cacheFile = await pool.file(
      scope: 's',
      path: '/video.mp4',
      version: const [5, 1, 1],
      length: 5,
    );

    final reader = CachedVideoReader(
      cacheFile,
      open: () => sourceFile.open(),
    );
    expect(await reader.length(), 5);
    expect(await reader.read(0), isEmpty);
    expect(await reader.readByte(), 10);

    final buf = List<int>.filled(4, 0);
    final read = await reader.readInto(buf, 1, 4);
    expect(read, 3);
    expect(buf, [0, 20, 30, 40]);

    expect(await reader.readByte(), 50);
    expect(await reader.readByte(), -1);
    expect(await reader.read(4), isEmpty);
    expect(() => reader.flush(), throwsUnsupportedError);

    await reader.close();
    await reader.close(); // Idempotent.
    await expectLater(reader.position(), throwsA(isA<FileSystemException>()));
  });

  test('CachedVideoReader cancels pending upstream open when closed concurrently', () async {
    final sourceFile = File('${directory.path}/pending.bin');
    await sourceFile.writeAsBytes(Uint8List.fromList([1, 2, 3]));
    final cacheFile = await pool.file(
      scope: 's',
      path: '/pending.mp4',
      version: const [3, 1, 1],
      length: 3,
    );
    final openStarted = Completer<void>();
    final openGate = Completer<RandomAccessFile>();
    final reader = CachedVideoReader(
      cacheFile,
      open: () {
        openStarted.complete();
        return openGate.future;
      },
    );

    final readFuture = reader.read(2);
    await openStarted.future;
    await reader.close();
    final opened = await sourceFile.open();
    openGate.complete(opened);
    await expectLater(readFuture, throwsA(isA<FileSystemException>()));
  });
}
