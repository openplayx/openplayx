// ignore_for_file: implementation_imports
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:smb_connect/smb_connect.dart';
import 'package:smb_connect/src/configuration.dart';
import 'package:smb_connect/src/connect/impl/base_configuration.dart';
import 'package:smb_connect/src/connect/smb_tree.dart';
import 'package:smb_connect/src/connect/smb_random_access_file.dart';
import 'package:smb_connect/src/smb/ntlm_password_authenticator.dart';
import 'package:openplayx/data/sources/video_cache_pool.dart';
import 'package:openplayx/core/diagnostics/playback_startup.dart';
import 'package:openplayx/data/sources/cached_video_reader.dart';

class Tree implements SmbTree {
  Tree(this.config);
  @override
  final Configuration config;
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class Controller extends SmbRandomAccessFileController {
  Controller(SmbFile file, SmbTree tree, this.data)
    : super(file, tree, FileMode.read);
  final Uint8List data;
  final reads = <int>[];
  @override
  Future<int?> open() async => data.length;
  @override
  Future<void> close() async {}
  @override
  bool get supportsConcurrentReads => true;
  @override
  int get maxReadSize => 1024 * 1024;
  @override
  Future<int> read(Uint8List b, int offset, int length) async {
    reads.add(offset);
    final n = min(length, data.length - offset);
    b.setRange(0, n, data, offset);
    return n;
  }

  @override
  Future<int> write(List<int> b, int position, int offset, int length) =>
      throw UnsupportedError('read only');
}

void main() {
  test(
    'SMB pipeline downloads not yet consumed by the player survive restart',
    () async {
      final dir = await Directory.systemTemp.createTemp('opx-preload-cache-');
      var pool = VideoCachePool(
        directory: () async => dir,
        limitBytes: 8 * 1024 * 1024,
      );
      try {
        final data = Uint8List.fromList(
          List.generate(4 * 1024 * 1024, (i) => i % 251),
        );
        final config = BaseConfiguration(
          credentials: NtlmPasswordAuthenticator(),
          username: '',
          password: '',
          domain: '',
          readBufferSize: 1024 * 1024,
        );
        final smbFile = SmbFile(
          '/video/movie.mp4',
          r'\movie.mp4',
          'video',
          0,
          1,
          0,
          0,
          data.length,
          true,
        );
        final controller = Controller(smbFile, Tree(config), data);
        final file = await pool.file(
          scope: 'identity',
          path: '/video/movie.mp4',
          version: [data.length, 1, 0],
          length: data.length,
        );
        final startup = PlaybackStartup(emit: (_, _) {});
        addTearDown(() => startup.finish('cancelled'));
        final ramp = SmbReadRamp(sequentialBytes: SmbReadRamp.warmBytes);
        final reader = CachedVideoReader(
          file,
          ramp: ramp,
          startup: startup,
          open: () async => SmbRandomAccessFile(smbFile, controller, 0, ramp),
        );
        expect(await reader.read(65536), data.sublist(0, 65536));
        await pool.flush();
        expect(controller.reads, contains(2 * 1024 * 1024));
        expect((await pool.stats()).bytes, greaterThan(65536));
        expect(startup.properties['source_read_bytes'], greaterThan(65536));
        expect(startup.properties['cache_status'], 'miss');
        await reader.close();
        await pool.close();
        pool = VideoCachePool(directory: () async => dir);
        final restored = await pool.file(
          scope: 'identity',
          path: '/video/movie.mp4',
          version: [data.length, 1, 0],
          length: data.length,
        );
        final replay = PlaybackStartup(emit: (_, _) {});
        addTearDown(() => replay.finish('cancelled'));
        final cached = CachedVideoReader(
          restored,
          startup: replay,
          open: () async => throw StateError('Must not reopen network'),
        );
        await cached.setPosition(2 * 1024 * 1024 + 123);
        expect(
          await cached.read(4096),
          data.sublist(2 * 1024 * 1024 + 123, 2 * 1024 * 1024 + 123 + 4096),
        );
        expect(replay.properties['cache_read_bytes'], 4096);
        expect(replay.properties['source_read_bytes'], 0);
        expect(replay.properties['cache_status'], 'hit');
        await cached.close();
      } finally {
        await pool.close();
        await dir.delete(recursive: true);
      }
    },
  );
}
