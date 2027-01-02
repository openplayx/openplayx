import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:dartssh2/dartssh2.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/sources/file_sources.dart';
import 'package:openplayx/data/sources/network_file_sources.dart';
import 'package:openplayx/data/sources/source_config.dart';

class _Ssh implements SSHClient {
  bool closed = false;
  @override
  void close() => closed = true;
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _File implements SftpFile {
  _File(this.data, this.fs) : ssh = fs.ssh;
  final _Ssh? ssh;
  final _Sftp fs;
  final List<int> data;
  @override
  Future<void> writeBytes(Uint8List bytes, {int offset = 0}) async {
    if (ssh?.closed ?? false) return Completer<void>().future;
    expect(offset, lessThanOrEqualTo(data.length));
    while (data.length < offset + bytes.length) {
      data.add(0);
    }
    data.setRange(offset, offset + bytes.length, bytes);
    if (fs.failOnceNetwork) {
      fs.failOnceNetwork = false;
      throw const SocketException('lost acknowledgement');
    }
  }

  @override
  Future<Uint8List> readBytes({int offset = 0, int? length}) async =>
      Uint8List.fromList(
        data.sublist(offset, length == null ? null : offset + length),
      );
  @override
  Stream<Uint8List> read({
    int offset = 0,
    int? length,
    void Function(int)? onProgress,
    int chunkSize = 32768,
    int maxPendingRequests = 64,
  }) => Stream.value(
    Uint8List.fromList(
      data.sublist(offset, length == null ? null : offset + length),
    ),
  );
  // Like the real one, without an answer on a closed connection.
  @override
  Future<void> close() =>
      ssh?.closed ?? false ? Completer<void>().future : Future.value();
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Refusing implements SftpFile {
  @override
  Future<void> writeBytes(Uint8List bytes, {int offset = 0}) async =>
      throw SftpStatusError(SftpStatusCode.failure, 'refused');
  @override
  Future<void> close() async {}
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Sftp implements SftpClient {
  final files = <String, List<int>>{};
  bool failOnceNetwork = false;
  Object? readFailure, folderFailure;

  /// Stores a removed file once more, like rclone when it notices late that
  /// the connection of the writer is gone.
  bool storesLate = false;

  /// Opens existing files too and refuses to write to them, like rclone.
  bool ignoresExclusive = false;
  _Ssh? ssh;
  @override
  Future<List<SftpName>> listdir(String path) async {
    if (readFailure != null) throw readFailure!;
    return [
      SftpName(filename: '.', longname: '.', attr: SftpFileAttrs()),
      SftpName(
        filename: 'dangling',
        longname: '',
        attr: SftpFileAttrs(mode: const SftpFileMode.value(0xa000)),
      ),
      for (final p in {...folders, ...files.keys})
        if (p != path &&
            p.startsWith(path == '/' ? '/' : '$path/') &&
            !p.substring(path == '/' ? 1 : path.length + 1).contains('/'))
          SftpName(
            filename: p.split('/').last,
            longname: '',
            attr: await stat(p),
          ),
    ];
  }

  @override
  Stream<List<SftpName>> readdir(String path) async* {
    yield await listdir(path);
  }

  final folders = <String>{'/'};
  @override
  Future<SftpFileAttrs> stat(String path, {bool followLink = true}) async {
    if (readFailure != null) throw readFailure!;
    if (folders.contains(path)) {
      return SftpFileAttrs(mode: const SftpFileMode.value(0x4000));
    }
    if (files.containsKey(path)) {
      return SftpFileAttrs(
        mode: const SftpFileMode.value(0x8000),
        size: files[path]!.length,
      );
    }
    throw SftpStatusError(SftpStatusCode.noSuchFile, 'missing');
  }

  @override
  Future<void> mkdir(String path, [SftpFileAttrs? attrs]) async {
    if (folderFailure case final failure?) throw failure;
    folders.add(path);
  }

  @override
  Future<SftpFile> open(
    String path, {
    SftpFileOpenMode mode = SftpFileOpenMode.read,
  }) async {
    if (mode.flag & SftpFileOpenMode.create.flag == 0) {
      return _File(files[path]!, this);
    }
    expect(mode.flag & SftpFileOpenMode.exclusive.flag, isNonZero);
    expect(mode.flag & SftpFileOpenMode.truncate.flag, 0);
    if (files.containsKey(path)) {
      if (ignoresExclusive) return _Refusing();
      throw SftpStatusError(SftpStatusCode.failure, 'exists');
    }
    return _File(files[path] = [], this);
  }

  @override
  Future<void> remove(String path) async {
    if (ssh?.closed ?? false) throw const SocketException('closed');
    final data = files.remove(path);
    if (storesLate && data != null) {
      storesLate = false;
      Timer(const Duration(milliseconds: 200), () => files[path] = data);
    }
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  test('SFTP browse, attachments and ranged playback reuse a session and translate protocol failures', () async {
    final fs = _Sftp()..files['/film.nfo'] = [1, 2, 3, 4];
    fs.folders.add('/Movies');
    var connections = 0;
    final plugin = SftpPlugin(
      const SourceConfig(
        id: 's',
        name: 'SFTP',
        kind: SourceKind.sftp,
        address: 'sftp://nas',
        username: 'test',
      ),
      '',
      connector: () async {
        connections++;
        return (_Ssh(), fs);
      },
    );
    addTearDown(plugin.dispose);
    final context = CallContext.forInstance('s');
    final listing = await plugin.browse(const BrowseRequest(), context);
    expect(listing.entries.map((e) => e.name).toSet(), {'Movies', 'film.nfo'});
    expect(
      await plugin.readAttachment(
        const ResourceRef('s', '/film.nfo'),
        context,
        maxBytes: 4,
      ),
      [1, 2, 3, 4],
    );
    await expectLater(
      plugin.read('/film.nfo', 2),
      throwsA(
        isA<PluginException>().having((e) => e.code, 'code', 'quotaExceeded'),
      ),
    );
    final stream = await plugin.open('/film.nfo', 'film.nfo');
    final client = HttpClient();
    try {
      final request = await client.getUrl(stream.uri);
      request.headers.set('Range', 'bytes=1-2');
      final response = await request.close();
      expect(response.statusCode, 206);
      expect(await response.fold<List<int>>([], (a, b) => a..addAll(b)), [
        2,
        3,
      ]);
    } finally {
      client.close(force: true);
      await stream.release();
    }
    expect(connections, 1);
    await expectLater(
      plugin.open('/Movies', 'Movies'),
      throwsA(isA<PluginException>()),
    );
    for (final (error, code) in [
      (SftpStatusError(SftpStatusCode.noSuchFile, 'missing'), 'notFound'),
      (
        SftpStatusError(SftpStatusCode.permissionDenied, 'private'),
        'permissionDenied',
      ),
      (
        SftpStatusError(SftpStatusCode.failure, 'failure'),
        'networkUnavailable',
      ),
      (StateError('disconnected'), 'networkUnavailable'),
    ]) {
      fs.readFailure = error;
      for (final operation in [
        () => plugin.list('/'),
        () => plugin.open('/film.nfo', 'film.nfo'),
        () => plugin.read('/film.nfo', 4),
      ]) {
        await expectLater(
          operation(),
          throwsA(isA<PluginException>().having((e) => e.code, 'code', code)),
        );
      }
    }
  });

  test('folder paths stay absolute and source relative', () {
    expect(writeFolder('/', null), '/OpenPlayX/Downloads');
    expect(writeFolder('/', ''), '/');
    expect(writeFolder('/movie', 'Films'), '/movie/Films');
    expect(
      () => writeFolder('/movie', '../other'),
      throwsA(isA<PluginException>()),
    );
  });
  test(
    'SFTP uses exclusive creation, auto renames and removes failed uploads',
    () async {
      final fs = _Sftp()..files['/a.mp4'] = [9];
      final plugin = SftpPlugin(
        const SourceConfig(
          id: 's',
          name: 'SFTP',
          kind: SourceKind.sftp,
          address: 'sftp://nas',
          username: 'test',
        ),
        '',
        connector: () async => (_Ssh(), fs),
      );
      final context = CallContext.forInstance('s');
      final entry = await plugin.writeNewStream(
        Stream.value([1, 2]),
        2,
        'a.mp4',
        context,
        folder: '',
      );
      expect(entry.ref.id, '/a (2).mp4');
      expect(fs.files['/a.mp4'], [9]);
      expect(fs.files[entry.ref.id], [1, 2]);
      await expectLater(
        plugin.writeNewStream(Stream.value([1]), 2, 'bad.mp4', context),
        throwsA(isA<PluginException>()),
      );
      expect(fs.files.keys.where((p) => p.contains('bad.mp4')), isEmpty);
    },
  );
  // OPENP-427: the error of the protocol used to come through as it was.
  test('SFTP says when a folder may not be created', () async {
    final fs = _Sftp();
    final plugin = SftpPlugin(
      const SourceConfig(
        id: 's',
        name: 'SFTP',
        kind: SourceKind.sftp,
        address: 'sftp://nas',
        username: 'test',
      ),
      '',
      connector: () async => (_Ssh(), fs),
    );
    for (final (status, expected) in [
      (
        SftpStatusCode.permissionDenied,
        isA<PluginException>().having(
          (e) => e.code,
          'code',
          'permissionDenied',
        ),
      ),
      // A full disk, for one, is no matter of permission.
      (SftpStatusCode.failure, isA<SftpStatusError>()),
    ]) {
      fs.folderFailure = SftpStatusError(status, 'refused');
      await expectLater(
        plugin.writeNewStream(
          Stream.value([1]),
          1,
          'a.mp4',
          CallContext.forInstance('s'),
          folder: 'OpenPlayX',
        ),
        throwsA(expected),
      );
    }
    expect(fs.files, isEmpty);
  });
  test('SFTP reconnects and rewrites only the chunk whose acknowledgement was lost', () async {
    final fs = _Sftp()..failOnceNetwork = true;
    final plugin = SftpPlugin(
      const SourceConfig(
        id: 's',
        name: 'SFTP',
        kind: SourceKind.sftp,
        address: 'sftp://nas',
        username: 'test',
      ),
      '',
      connector: () async => (_Ssh(), fs),
    );
    final entry = await plugin.writeNewStream(
      Stream.fromIterable([
        [1, 2],
        [3, 4],
      ]),
      4,
      'a.mp4',
      CallContext.forInstance('s'),
      folder: '',
    );
    expect(fs.files[entry.ref.id], [1, 2, 3, 4]);
  });
  for (final (name, renamed) in [
    ('a.mp4', 'a (2).mp4'),
    ('影片 100%.mp4', '影片 100% (2).mp4'),
    ('a%20.mp4', 'a%20 (2).mp4'),
  ]) {
    test(
      'WebDAV streams PUT then MOVE with Overwrite F, retries name collisions: $name',
      () async {
        final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
        addTearDown(() => server.close(force: true));
        final files = <String, List<int>>{
          '/$name': [9],
        };
        final methods = <String>[];
        server.listen((req) async {
          methods.add(req.method);
          // Store decoded filesystem paths, matching a real WebDAV server.
          final path = Uri.decodeComponent(req.uri.path);
          final res = req.response;
          switch (req.method) {
            case 'MKCOL':
              res.statusCode = 201;
            case 'PUT':
              expect(req.headers.value('if-none-match'), '*');
              files[path] = await req.expand((chunk) => chunk).toList();
              res.statusCode = 201;
            case 'MOVE':
              expect(req.headers.value('overwrite'), 'F');
              final target = Uri.decodeComponent(
                Uri.parse(req.headers.value('destination')!).path,
              );
              if (files.containsKey(target)) {
                res.statusCode = 412;
              } else {
                files[target] = files.remove(path)!;
                res.statusCode = 201;
              }
            case 'DELETE':
              files.remove(path);
              res.statusCode = 204;
            default:
              res.statusCode = 405;
          }
          await res.close();
        });
        final plugin = WebDavPlugin(
          SourceConfig(
            id: 'w',
            name: 'WebDAV',
            kind: SourceKind.webdav,
            address: 'http://127.0.0.1:${server.port}',
          ),
          '',
        );
        addTearDown(plugin.dispose);
        final result = await plugin.writeNewStream(
          Stream.fromIterable([
            [1],
            [2, 3],
          ]),
          3,
          name,
          CallContext.forInstance('w'),
          folder: '',
        );
        expect(result.ref.id, '/$renamed');
        expect(files['/$name'], [9]);
        expect(files['/$renamed'], [1, 2, 3]);
        expect(files.keys.where((p) => p.endsWith('.part')), isEmpty);
        expect(methods, ['PUT', 'MOVE', 'MOVE']);
      },
    );
  }

  group('SFTP and files it did not write (OPENP-16)', () {
    const config = SourceConfig(
      id: 's',
      name: 'SFTP',
      kind: SourceKind.sftp,
      address: 'sftp://nas',
      username: 'test',
    );
    final context = CallContext.forInstance('s');

    // The existing file was opened, refused the data and was then removed as
    // if it were the unfinished one.
    test('keeps an existing file on a server that ignores EXCL', () async {
      final fs = _Sftp()
        ..ignoresExclusive = true
        ..files['/a.mp4'] = [9];
      final plugin = SftpPlugin(
        config,
        '',
        connector: () async => (_Ssh(), fs),
      );
      final entry = await plugin.writeNewStream(
        Stream.value([1, 2]),
        2,
        'a.mp4',
        context,
        folder: '',
      );
      expect(entry.ref.id, '/a (2).mp4');
      expect(fs.files, {
        '/a.mp4': [9],
        '/a (2).mp4': [1, 2],
      });
    });

    for (final online in [true, false]) {
      test('${online ? 'removes' : 'names'} the unfinished file of a cancelled '
          'write', () async {
        final fs = _Sftp()
          ..storesLate = true
          ..files['/a.mp4'] = [9];
        var connections = 0;
        final plugin = SftpPlugin(
          config,
          '',
          connector: () async {
            if (++connections > 1 && !online) {
              throw const SocketException('offline');
            }
            return (fs.ssh = _Ssh(), fs);
          },
        );
        final cancellation = SourceWriteCancellation();
        await expectLater(
          plugin.writeNewStream(
            () async* {
              yield [1, 2];
              cancellation.cancel();
              yield [3, 4];
            }(),
            4,
            'a.mp4',
            context,
            folder: '',
            cancellation: cancellation,
          ),
          throwsA(
            isA<PluginException>().having(
              (e) => e.leftover,
              'leftover',
              online ? null : '/a (2).mp4',
            ),
          ),
        );
        expect(fs.files.keys, ['/a.mp4', if (!online) '/a (2).mp4']);
      });
    }
  });

  for (final (put, delete, leftover) in [
    (500, 204, false),
    (500, 404, false),
    (500, 503, true),
    // Nothing was created.
    (403, 403, false),
  ]) {
    test('WebDAV after PUT $put and DELETE $delete', () async {
      final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      addTearDown(() => server.close(force: true));
      String? created;
      final removed = <String>{};
      server.listen((req) async {
        await req.drain<void>();
        if (req.method == 'PUT') created = req.uri.path;
        if (req.method == 'DELETE') removed.add(req.uri.path);
        req.response.statusCode = req.method == 'PUT' ? put : delete;
        await req.response.close();
      });
      final plugin = WebDavPlugin(
        SourceConfig(
          id: 'w',
          name: 'WebDAV',
          kind: SourceKind.webdav,
          address: 'http://127.0.0.1:${server.port}',
        ),
        '',
      );
      addTearDown(plugin.dispose);
      Object? failure;
      try {
        await plugin.writeNewStream(
          Stream.value([1]),
          1,
          'a.mp4',
          CallContext.forInstance('w'),
          folder: '',
        );
      } catch (error) {
        failure = error;
      }
      expect(
        failure,
        isA<PluginException>().having(
          (e) => e.leftover,
          'leftover',
          leftover ? created : null,
        ),
      );
      expect(removed, {if (put == 500) created});
    });
  }

  // The rest of the data had nobody to go to, and its error neither.
  test('WebDAV cancels quietly and removes the unfinished file', () async {
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    addTearDown(() => server.close(force: true));
    final removed = <String>[];
    server.listen((req) async {
      try {
        await req.drain<void>();
        if (req.method == 'DELETE') removed.add(req.uri.path);
        req.response.statusCode = 204;
        await req.response.close();
      } catch (_) {}
    });
    final plugin = WebDavPlugin(
      SourceConfig(
        id: 'w',
        name: 'WebDAV',
        kind: SourceKind.webdav,
        address: 'http://127.0.0.1:${server.port}',
      ),
      '',
    );
    addTearDown(plugin.dispose);
    final cancellation = SourceWriteCancellation();
    final unhandled = <Object>[];
    Object? failure;
    await runZonedGuarded(() async {
      try {
        await plugin.writeNewStream(
          () async* {
            yield Uint8List(1 << 20);
            await Future<void>.delayed(const Duration(milliseconds: 50));
            cancellation.cancel();
            await Future<void>.delayed(const Duration(milliseconds: 50));
          }(),
          1 << 21,
          'a.mp4',
          CallContext.forInstance('w'),
          folder: '',
          cancellation: cancellation,
        );
      } catch (error) {
        failure = error;
      }
    }, (error, _) => unhandled.add(error));
    await Future<void>.delayed(const Duration(milliseconds: 200));
    expect(failure, isNotNull);
    expect(unhandled, isEmpty);
    expect(removed.single, endsWith('.part'));
  });
}
