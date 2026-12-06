// ignore_for_file: implementation_imports
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/sources/file_sources.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/data/sources/video_cache_pool.dart';
import 'package:smb_connect/smb_connect.dart';
import 'package:smb_connect/src/connect/smb_transport.dart';

class Transport implements SmbTransport {
  @override
  bool isClosed = false;
  @override
  Duration idleFor = Duration.zero;
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class Connection implements SmbConnect {
  Connection(this.media, {this.version = 1, this.forbidReads = false});
  final File media;
  final int version;
  final bool forbidReads;
  int opens = 0, stats = 0;
  @override
  final Transport transport = Transport();
  @override
  Future<SmbFile> file(String path) async {
    stats++;
    return SmbFile(
      path,
      path,
      'video',
      0,
      version,
      0,
      0,
      media.lengthSync(),
      true,
    );
  }

  @override
  Future<RandomAccessFile> open(
    SmbFile f, {
    FileMode mode = FileMode.read,
    SmbReadRamp? readRamp,
  }) async {
    opens++;
    if (forbidReads) throw StateError('Network content must not be opened');
    return media.open();
  }

  @override
  Future<void> close() async {
    transport.isClosed = true;
  }

  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

void main() {
  test(
    'new provider and pool reuse video ranges; changed file invalidates them',
    () async {
      final root = await Directory.systemTemp.createTemp('opx-playback-disk-');
      final media = File('${root.path}/source.mp4')
        ..writeAsBytesSync(List.generate(1024, (i) => i % 251));
      final client = HttpClient();
      final pools = <VideoCachePool>[];
      final plugins = <SmbPlugin>[];
      const config = SourceConfig(
        id: 'source',
        kind: SourceKind.smb,
        name: 'NAS',
        address: 'smb://fixture/video',
      );
      Future<List<int>> request(SmbPlugin plugin) async {
        final stream = await plugin.resolve(
          const ResolveRequest(ResourceRef('source', '/video/source.mp4')),
          CallContext.forInstance('source'),
        );
        try {
          final req = await client.getUrl(stream.uri);
          req.headers.set('Range', 'bytes=200-299');
          final res = await req.close();
          expect(res.statusCode, 206);
          return await res.fold<List<int>>([], (a, b) => a..addAll(b));
        } finally {
          await stream.release();
        }
      }

      SmbPlugin provider(Connection c) {
        final pool = VideoCachePool(
          directory: () async => Directory('${root.path}/cache'),
        );
        pools.add(pool);
        final p = SmbPlugin.withAccess(
          config,
          SmbAccess(config, 'same-credential', connector: (_) async => c),
          cachePool: pool,
        );
        plugins.add(p);
        return p;
      }

      try {
        final first = Connection(media), p1 = provider(first);
        expect(await request(p1), media.readAsBytesSync().sublist(200, 300));
        expect(first.opens, 1);
        await p1.dispose();
        await pools.last.close();
        final second = Connection(media, forbidReads: true),
            p2 = provider(second);
        expect(await request(p2), media.readAsBytesSync().sublist(200, 300));
        expect(second.opens, 0);
        expect(second.stats, greaterThan(0));
        await p2.dispose();
        await pools.last.close();
        media.writeAsBytesSync(List.filled(1024, 42));
        final changed = Connection(media, version: 2), p3 = provider(changed);
        expect(await request(p3), List.filled(100, 42));
        expect(changed.opens, 1);
      } finally {
        client.close(force: true);
        for (final p in plugins) {
          await p.dispose();
        }
        for (final p in pools) {
          await p.close();
        }
        await root.delete(recursive: true);
      }
    },
  );
}
