// ignore_for_file: implementation_imports
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/sources/file_sources.dart';
import 'package:openplayx/data/sources/read_patience.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/data/sources/video_cache_pool.dart';
import 'package:smb_connect/smb_connect.dart';
import 'package:smb_connect/src/connect/smb_transport.dart';

class _Transport implements SmbTransport {
  @override
  bool isClosed = false;
  @override
  Duration idleFor = Duration.zero;
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class _Connection implements SmbConnect {
  _Connection(this.media, {this.failure, this.version = 1});
  final File media;
  final int version;

  /// What READs below [failAt] are followed by; null: the file is read whole.
  final Object? failure;
  final reads = <int>[];
  int opens = 0;

  /// What the ramp of the last reader had grown to when it was opened.
  int? warm;
  @override
  final _Transport transport = _Transport();
  @override
  Future<SmbFile> file(String path) async {
    final size = media.lengthSync();
    return SmbFile(path, path, 'video', 0, version, 0, 0, size, true);
  }

  @override
  Future<RandomAccessFile> open(
    SmbFile f, {
    FileMode mode = FileMode.read,
    SmbReadRamp? readRamp,
  }) async {
    opens++;
    warm = readRamp?.sequentialBytes;
    return _Handle(await media.open(), this, readRamp);
  }

  @override
  Future<void> close() async => transport.isClosed = true;
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

const _failAt = 300 * 1024;

class _Handle implements RandomAccessFile {
  _Handle(this.file, this.connection, this.ramp);
  final SmbReadRamp? ramp;
  final RandomAccessFile file;
  final _Connection connection;
  @override
  Future<int> position() => file.position();
  @override
  Future<RandomAccessFile> setPosition(int position) async {
    await file.setPosition(position);
    return this;
  }

  @override
  Future<Uint8List> read(int count) async {
    final start = await file.position();
    connection.reads.add(start);
    if (connection.failure != null && start + count > _failAt) {
      if (start >= _failAt) throw connection.failure!;
      count = _failAt - start;
    }
    final bytes = await file.read(count);
    ramp?.recordRead(bytes.length);
    return bytes;
  }

  @override
  Future<int> readInto(List<int> buffer, [int start = 0, int? end]) async {
    final bytes = await read((end ?? buffer.length) - start);
    buffer.setRange(start, start + bytes.length, bytes);
    return bytes.length;
  }

  @override
  Future<int> length() => file.length();
  @override
  Future<void> close() => file.close();
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

const _config = SourceConfig(
  id: 'nas',
  kind: SourceKind.smb,
  name: 'NAS',
  address: 'smb://192.168.1.9/video',
);

void main() {
  late Directory root;
  late File media;
  late List<_Connection> connections;
  final delays = RetrySchedule.delays;
  final longestOutage = RetrySchedule.longestOutage;
  setUp(() async {
    root = await Directory.systemTemp.createTemp('opx-smb-resume-');
    media = File('${root.path}/film.mkv');
    await media.writeAsBytes(List.generate(900 * 1024, (i) => i % 251));
    connections = [];
    RetrySchedule.delays = [
      for (final _ in delays) const Duration(milliseconds: 1),
    ];
  });
  tearDown(() async {
    RetrySchedule.delays = delays;
    RetrySchedule.longestOutage = longestOutage;
    await root.delete(recursive: true);
  });

  Future<List<int>> play(
    _Connection Function(int index) connect, {
    bool cached = false,
    String range = 'bytes=1000-',
    Future<void> Function(HttpClient client, Uri uri)? then,
  }) async {
    var asked = 0;
    final pool = VideoCachePool(
      directory: () async => Directory('${root.path}/cache'),
      limitBytes: cached ? 16 * 1024 * 1024 : 0,
    );
    final plugin = SmbPlugin.withAccess(
      _config,
      SmbAccess(
        _config,
        '',
        connector: (_) async {
          connections.add(connect(asked++));
          return connections.last;
        },
      ),
      cachePool: pool,
    );
    final client = HttpClient();
    try {
      final stream = await plugin.resolve(
        const ResolveRequest(ResourceRef('nas', '/video/film.mkv')),
        CallContext.forInstance('nas'),
      );
      try {
        final request = await client.getUrl(stream.uri);
        request.headers.set('Range', range);
        final response = await request.close();
        final bytes = await response.fold<List<int>>(
          [],
          (a, b) => a..addAll(b),
        );
        await then?.call(client, stream.uri);
        return bytes;
      } finally {
        await stream.release();
      }
    } finally {
      client.close(force: true);
      await plugin.dispose();
      await pool.close();
    }
  }

  for (final cached in [false, true]) {
    test(
      'SMB playback goes on after a lost connection (cache: $cached)',
      () async {
        final bytes = await play(
          (index) => _Connection(
            media,
            failure: index == 0 ? StateError('StreamSink is closed') : null,
          ),
          cached: cached,
        );
        expect(bytes, (await media.readAsBytes()).sublist(1000));
        expect(connections, hasLength(2));
        expect(connections.first.transport.isClosed, isTrue);
        // Continues where it broke off instead of starting over.
        expect(connections.last.reads.first, greaterThanOrEqualTo(_failAt));
        // With a small READ: the player has been waiting long enough.
        expect(connections.last.warm, 0);
      },
    );

    test(
      'SMB playback waits for a server that is away (cache: $cached)',
      () async {
        // The film plays, then the server cannot be reached for a while.
        final bytes = await play((index) {
          if (index > 0 && index < 10) throw const SocketException('away');
          return _Connection(
            media,
            failure: index == 0 ? StateError('StreamSink is closed') : null,
          );
        }, cached: cached);
        expect(bytes, (await media.readAsBytes()).sublist(1000));
      },
    );

    test('a jump waits for a server that is away (cache: $cached)', () async {
      var attempts = 0;
      late List<int> jumped;
      await play(
        (index) {
          attempts++;
          if (index > 0 && index < 10) throw const SocketException('away');
          return _Connection(media);
        },
        cached: cached,
        then: (client, uri) async {
          connections.first.transport.isClosed = true;
          final request = await client.getUrl(uri);
          request.headers.set('Range', 'bytes=-5000');
          final response = await request.close();
          jumped = await response.fold<List<int>>([], (a, b) => a..addAll(b));
        },
        range: 'bytes=0-999',
      );
      expect(jumped, (await media.readAsBytes()).sublist(900 * 1024 - 5000));
      expect(attempts, greaterThan(9));
    });

    test('SMB gives up at some point (cache: $cached)', () async {
      RetrySchedule.longestOutage = const Duration(milliseconds: 100);
      await expectLater(
        play(
          (_) => _Connection(media, failure: StateError('gone')),
          cached: cached,
        ),
        throwsA(isA<HttpException>()),
      );
      expect(connections.length, greaterThan(delays.length + 1));
    });
  }

  test('a refused read is final', () async {
    await expectLater(
      play(
        (_) => _Connection(
          media,
          failure: const FileSystemException('Access denied'),
        ),
      ),
      throwsA(isA<HttpException>()),
    );
    expect(connections.single.opens, 1);
  });

  test('another file under the same name is not continued', () async {
    await expectLater(
      play(
        (index) => _Connection(
          media,
          version: index + 1,
          failure: index == 0 ? StateError('gone') : null,
        ),
      ),
      throwsA(isA<HttpException>()),
    );
    expect(connections.last.opens, 0);
  });
}
