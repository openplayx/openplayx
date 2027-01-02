import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/sources/file_sources.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:smb_connect/smb_connect.dart';
// SmbTransport is not exported by the package barrel.
// ignore: implementation_imports
import 'package:smb_connect/src/connect/smb_transport.dart';
// ignore: implementation_imports
import 'package:smb_connect/src/exceptions.dart' show SmbException;

class _Transport implements SmbTransport {
  @override
  bool isClosed = false;
  @override
  Duration idleFor = Duration.zero;
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Sink implements StreamConsumer<List<int>> {
  _Sink(this.fs, this.path);
  final _MemorySmb fs;
  final String path;
  @override
  Future<void> addStream(Stream<List<int>> stream) async {
    await for (final chunk in stream) {
      if (fs.failWrites) throw StateError('NT_STATUS_ACCESS_DENIED');
      if (fs.failOnceNetwork) {
        fs.failOnceNetwork = false;
        fs.files[path] = Uint8List.fromList([...fs.files[path]!, chunk.first]);
        throw const SocketException('network changed');
      }
      fs.files[path] = Uint8List.fromList([...fs.files[path]!, ...chunk]);
    }
  }

  @override
  Future<void> close() async {}
}

/// In-memory share: paths → bytes, plus a set of folders.
class _MemorySmb implements SmbConnect {
  final files = <String, Uint8List>{};
  final folders = <String>{'/movie', '/movie/Film'};
  bool failWrites = false;
  Object? folderFailure;
  bool failOnceNetwork = false;
  final renames = <(String, String)>[];

  @override
  final _Transport transport = _Transport();

  @override
  Future<SmbFile> file(String path) async {
    if (folders.contains(path)) {
      return SmbFile(path, path, 'movie', 0, 0, 0, 0x10, 0, true);
    }
    final bytes = files[path];
    return bytes == null
        ? SmbFile.notExists(path, path, 'movie')
        : SmbFile(path, path, 'movie', 0, 0, 0, 0x80, bytes.length, true);
  }

  @override
  Future<SmbFile> createFolder(String path) async {
    if (folderFailure case final failure?) throw failure;
    folders.add(path);
    return file(path);
  }

  @override
  Future<SmbFile> createFile(String path) async {
    files.putIfAbsent(path, () => Uint8List(0));
    return file(path);
  }

  @override
  Future<IOSink> openWrite(SmbFile file, {bool append = false}) async =>
      IOSink(_Sink(this, file.path));

  @override
  Future<SmbFile> rename(
    SmbFile srcFile,
    String dstPath, {
    bool replace = false,
  }) async {
    if (files.containsKey(dstPath) && !replace) throw 'exists';
    renames.add((srcFile.path, dstPath));
    files[dstPath] = files.remove(srcFile.path)!;
    return file(dstPath);
  }

  @override
  Future<SmbFile> delete(SmbFile file) async {
    if (transport.isClosed) throw const SocketException('closed');
    files.remove(file.path);
    return SmbFile.notExists(file.path, file.path, 'movie');
  }

  @override
  Future<List<SmbFile>> listShares() async => [
    await file('/movie'),
    SmbFile('/hidden\$', '/hidden\$', 'hidden\$', 0, 0, 0, 0x10, 0, true),
  ];

  @override
  Future<List<SmbFile>> listFiles(
    SmbFile folder, [
    String wildcard = "*",
  ]) async => [
    for (final path in {...folders, ...files.keys})
      if (path.startsWith('${folder.path}/') &&
          !path.substring(folder.path.length + 1).contains('/'))
        await file(path),
  ];

  @override
  Future<Stream<Uint8List>> openRead(
    SmbFile file, [
    int? start,
    int? end,
  ]) async => Stream.value(files[file.path]!);

  @override
  Future<void> echo() async {}
  @override
  Future<void> close() async => transport.isClosed = true;
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  const config = SourceConfig(
    id: 'smb-1',
    kind: SourceKind.smb,
    name: 'NAS',
    address: 'smb://nas.test',
  );
  const near = ResourceRef('smb-1', '/movie/Film/film.mkv');

  test('SMB browsing filters shares and pages files; attachments enforce existence and quotas', () async {
    final memory = _MemorySmb();
    memory.files['/movie/Film/film.nfo'] = Uint8List.fromList(
      utf8.encode('<movie/>'),
    );
    memory.files['/movie/Film/poster.jpg'] = Uint8List.fromList([1, 2, 3]);
    final plugin = SmbPlugin.withAccess(
      config,
      SmbAccess(config, '', connector: (_) async => memory),
    );
    addTearDown(plugin.dispose);
    final context = CallContext.forInstance(config.id);
    expect(plugin.manifest.id, 'source.smb');
    final shares = await plugin.browse(const BrowseRequest(), context);
    expect(shares.entries.map((e) => e.ref.id), ['/movie']);
    final folders = await plugin.browse(
      const BrowseRequest(node: ResourceRef('smb-1', '/movie')),
      context,
    );
    expect(folders.entries.single.isFolder, isTrue);
    final page = await plugin.browse(
      const BrowseRequest(node: ResourceRef('smb-1', '/movie/Film'), limit: 1),
      context,
    );
    expect(page.nextOffset, 1);
    final rest = await plugin.browse(
      const BrowseRequest(
        node: ResourceRef('smb-1', '/movie/Film'),
        offset: 1,
        limit: 1,
      ),
      context,
    );
    expect(rest.entries, hasLength(1));
    final attachment = const ResourceRef('smb-1', '/movie/Film/film.nfo');
    expect(
      utf8.decode(
        await plugin.readAttachment(attachment, context, maxBytes: 20),
      ),
      '<movie/>',
    );
    for (final (ref, limit, code) in [
      (attachment, 2, 'quotaExceeded'),
      (const ResourceRef('smb-1', '/movie/Film/missing.nfo'), 20, 'notFound'),
      (const ResourceRef('smb-1', '/movie/Film'), 20, 'invalidInput'),
      (const ResourceRef('smb-1', '/movie/Film/film.mkv'), 20, 'invalidInput'),
    ]) {
      await expectLater(
        plugin.readAttachment(ref, context, maxBytes: limit),
        throwsA(isA<PluginException>().having((e) => e.code, 'code', code)),
      );
    }
    await expectLater(
      plugin.browse(
        const BrowseRequest(node: ResourceRef('smb-1', '/movie/Film/film.nfo')),
        context,
      ),
      throwsA(isA<PluginException>()),
    );
    await expectLater(
      plugin.resolve(
        const ResolveRequest(ResourceRef('smb-1', '/movie/missing.mkv')),
        context,
      ),
      throwsA(isA<PluginException>()),
    );
    final restricted = config.copyWith(allowedPaths: ['Film']);
    final scoped = SmbPlugin.withAccess(
      restricted,
      SmbAccess(restricted, '', connector: (_) async => _MemorySmb()),
    );
    addTearDown(scoped.dispose);
    await expectLater(
      scoped.resolve(
        const ResolveRequest(ResourceRef('smb-1', '/private/film.mkv')),
        context,
      ),
      throwsA(isA<PluginException>()),
    );
  });

  late _MemorySmb fs;
  late SmbPlugin plugin;
  late File clip;

  setUp(() async {
    fs = _MemorySmb();
    plugin = SmbPlugin.withAccess(
      config,
      SmbAccess(config, 'pw', connector: (_) async => fs),
    );
    final dir = await Directory.systemTemp.createTemp('smb-write');
    addTearDown(() => dir.delete(recursive: true));
    clip = File('${dir.path}/clip.mp4')
      ..writeAsBytesSync(utf8.encode('x' * 200000));
  });

  Future<SourceEntry> write(String name) =>
      plugin.writeNewFile(near, name, clip, CallContext.forInstance('smb-1'));

  test('writes into the OpenPlayX folder of the same share via a temp '
      'file', () async {
    final entry = await write('Film [clip 10m00s-11m00s].mp4');
    expect(entry.ref.instanceId, 'smb-1');
    expect(entry.ref.id, '/movie/OpenPlayX/Film [clip 10m00s-11m00s].mp4');
    expect(fs.folders, contains('/movie/OpenPlayX'));
    expect(fs.files[entry.ref.id], clip.readAsBytesSync());
    expect(fs.renames.single.$1, contains('/movie/OpenPlayX/.openplayx-'));
    expect(fs.files.keys.where((k) => k.endsWith('.part')), isEmpty);
  });

  test('never overwrites an existing file', () async {
    fs.folders.add('/movie/OpenPlayX');
    fs.files['/movie/OpenPlayX/a.mp4'] = Uint8List.fromList([1, 2, 3]);
    final entry = await write('a.mp4');
    expect(entry.name, 'a (2).mp4');
    expect(fs.files['/movie/OpenPlayX/a.mp4'], [1, 2, 3]);
  });

  test(
    'a failed upload removes the temp file and reports writeFailed',
    () async {
      fs.failWrites = true;
      await expectLater(
        write('a.mp4'),
        throwsA(
          isA<PluginException>().having((e) => e.code, 'code', 'writeFailed'),
        ),
      );
      expect(fs.files, isEmpty);
    },
  );

  // OPENP-427: both used to be reported as writeFailed.
  test(
    'a share without write permission is told from a failed write',
    () async {
      for (final (failure, code) in [
        (SmbException('Access is denied.'), 'permissionDenied'),
        (SmbException('The disk is full.'), 'writeFailed'),
      ]) {
        fs.folderFailure = failure;
        await expectLater(
          write('a.mp4'),
          throwsA(isA<PluginException>().having((e) => e.code, 'code', code)),
        );
      }
      expect(fs.files, isEmpty);
    },
  );

  test('rejects names that could escape the folder', () async {
    for (final name in ['../a.mp4', 'a/b.mp4', '.hidden', 'a\\b.mp4']) {
      await expectLater(write(name), throwsA(isA<PluginException>()));
    }
    expect(fs.files, isEmpty);
  });
  test(
    'streaming writes target the configured root or relative folder',
    () async {
      const target = SourceConfig(
        id: 'smb-1',
        kind: SourceKind.smb,
        name: 'NAS',
        address: 'smb://nas.test/movie',
      );
      plugin = SmbPlugin.withAccess(
        target,
        SmbAccess(target, 'pw', connector: (_) async => fs),
      );
      final context = CallContext.forInstance('smb-1');
      final first = await plugin.writeNewStream(
        Stream.value([1, 2, 3]),
        3,
        'a.mp4',
        context,
      );
      expect(first.ref.id, '/movie/OpenPlayX/Downloads/a.mp4');
      final root = await plugin.writeNewStream(
        Stream.value([4]),
        1,
        'a.mp4',
        context,
        folder: '',
      );
      expect(root.ref.id, '/movie/a.mp4');
      final renamed = await plugin.writeNewStream(
        Stream.value([5]),
        1,
        'a.mp4',
        context,
        folder: '',
      );
      expect(renamed.ref.id, '/movie/a (2).mp4');
      expect(fs.files['/movie/a.mp4'], [4]);
      expect(fs.files.keys.where((p) => p.endsWith('.part')), isEmpty);
    },
  );

  test('stream rejects traversal, wrong length and cancellation without publishing', () async {
    const target = SourceConfig(
      id: 'smb-1',
      kind: SourceKind.smb,
      name: 'NAS',
      address: 'smb://nas.test/movie',
    );
    plugin = SmbPlugin.withAccess(
      target,
      SmbAccess(target, 'pw', connector: (_) async => fs),
    );
    final context = CallContext.forInstance('smb-1');
    for (final folder in ['../other', '/other', 'a/../other', r'a\other']) {
      await expectLater(
        plugin.writeNewStream(
          Stream.value([1]),
          1,
          'a.mp4',
          context,
          folder: folder,
        ),
        throwsA(isA<PluginException>()),
      );
    }
    await expectLater(
      plugin.writeNewStream(Stream.value([1]), 2, 'a.mp4', context),
      throwsA(isA<PluginException>()),
    );
    final cancellation = SourceWriteCancellation()..cancel();
    await expectLater(
      plugin.writeNewStream(
        Stream.value([1]),
        1,
        'a.mp4',
        context,
        cancellation: cancellation,
      ),
      throwsA(isA<PluginException>()),
    );
    expect(fs.renames, isEmpty);
    expect(fs.files, isEmpty);
  });
  test(
    'SMB reconnects and appends after a partially acknowledged chunk',
    () async {
      const target = SourceConfig(
        id: 'smb-1',
        kind: SourceKind.smb,
        name: 'NAS',
        address: 'smb://nas.test/movie',
      );
      fs.failOnceNetwork = true;
      plugin = SmbPlugin.withAccess(
        target,
        SmbAccess(
          target,
          'pw',
          connector: (_) async {
            fs.transport.isClosed = false;
            return fs;
          },
        ),
      );
      final saved = await plugin.writeNewStream(
        Stream.fromIterable([
          [1, 2],
          [3, 4],
        ]),
        4,
        'a.mp4',
        CallContext.forInstance('smb-1'),
      );
      expect(fs.files[saved.ref.id], [1, 2, 3, 4]);
      expect(fs.files.keys.where((p) => p.endsWith('.part')), isEmpty);
    },
  );

  // OPENP-16: cancelling closes the connection that had to remove the file.
  test(
    'SMB removes the unfinished file of a cancelled write, or names it',
    () async {
      const target = SourceConfig(
        id: 'smb-1',
        kind: SourceKind.smb,
        name: 'NAS',
        address: 'smb://nas.test/movie',
      );
      for (final online in [true, false]) {
        fs = _MemorySmb();
        fs.files['/movie/.openplayx-0123456789ab.part'] = Uint8List(1);
        var connections = 0;
        plugin = SmbPlugin.withAccess(
          target,
          SmbAccess(
            target,
            'pw',
            connector: (_) async {
              if (++connections > 1 && !online) {
                throw const SocketException('offline');
              }
              fs.transport.isClosed = false;
              return fs;
            },
          ),
        );
        final cancellation = SourceWriteCancellation();
        Object? failure;
        try {
          await plugin.writeNewStream(
            () async* {
              yield [1, 2];
              cancellation.cancel();
              yield [3, 4];
            }(),
            4,
            'a.mp4',
            CallContext.forInstance('smb-1'),
            folder: '',
            cancellation: cancellation,
          );
        } catch (error) {
          failure = error;
        }
        final left = fs.files.keys.toSet()
          ..remove('/movie/.openplayx-0123456789ab.part');
        expect(left, hasLength(online ? 0 : 1));
        expect(
          failure,
          isA<PluginException>().having(
            (e) => e.leftover,
            'leftover',
            left.firstOrNull,
          ),
        );
        // That of another transfer is not touched.
        expect(fs.files, contains('/movie/.openplayx-0123456789ab.part'));
      }
    },
  );
}
