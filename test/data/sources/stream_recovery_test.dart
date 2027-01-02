import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:dartssh2/dartssh2.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/sources/network_file_sources.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/data/sources/stream_range_reader.dart';
import 'package:openplayx/data/sources/video_cache_pool.dart';

final _payload = Uint8List.fromList(
  List.generate(600 * 1024, (i) => (i * 7 + i ~/ 256) % 251),
);

/// Closing [socket] then sends RST, so the peer reads ECONNRESET.
void _reset(Socket socket) {
  final linger = Uint8List(8)..buffer.asByteData().setInt32(0, 1, Endian.host);
  socket.setRawOption(
    Platform.isMacOS
        ? RawSocketOption(0xffff, 0x0080, linger)
        : RawSocketOption(1, 13, linger),
  );
  socket.destroy();
}

enum _Drop { reset, close }

/// FTP server that cuts transfers and control connections on request.
class _FlakyFtp {
  _FlakyFtp._(this._server, this.mdtm);
  final ServerSocket _server;

  /// With MDTM the App plays through the disk cache, without it directly.
  final bool mdtm;
  final controls = <Socket>[];
  final offsets = <int>[];

  /// Data connections to cut, and the bytes each sends before that.
  int drops = 0, dropAfter = 100 * 1024;
  _Drop drop = _Drop.reset;

  /// Control connections up to this index answer 421 to SIZE, like a server
  /// that announces its idle timeout.
  int idleTimeouts = 0;

  int get port => _server.port;
  Future<void> close() async {
    await _server.close();
    for (final control in controls) {
      control.destroy();
    }
  }

  static Future<_FlakyFtp> start({bool mdtm = false, int port = 0}) async {
    final server = await ServerSocket.bind(InternetAddress.loopbackIPv4, port);
    final ftp = _FlakyFtp._(server, mdtm);
    server.listen(ftp._serve);
    return ftp;
  }

  void _serve(Socket control) {
    final index = controls.length;
    controls.add(control);
    unawaited(control.done.catchError((Object _) {}));
    void say(String line) => control.write('$line\r\n');
    ServerSocket? passive;
    var rest = 0;
    say('220 ready');
    control
        .cast<List<int>>()
        .transform(utf8.decoder)
        .transform(const LineSplitter())
        .listen((line) async {
          final parts = line.split(' ');
          switch (parts.first) {
            case 'USER':
              say('331 password');
            case 'PASS':
              say('230 ok');
            case 'TYPE' || 'OPTS':
              say('200 ok');
            case 'MLSD':
              final socket = await passive!.first;
              say('150 listing');
              socket.write('type=file;size=${_payload.length}; clip.mkv\r\n');
              await socket.close();
              say('226 done');
            case 'SIZE' when index < idleTimeouts:
              say('421 Idle timeout, closing control connection');
              await control.flush();
              control.destroy();
            case 'SIZE':
              say('213 ${_payload.length}');
            case 'MDTM':
              say(mdtm ? '213 20261231070000' : '502 no');
            case 'EPSV':
              passive = await ServerSocket.bind(
                InternetAddress.loopbackIPv4,
                0,
              );
              say('229 Entering (|||${passive!.port}|)');
            case 'REST':
              rest = int.parse(parts.last);
              say('350 ok');
            case 'RETR':
              final socket = await passive!.first;
              unawaited(socket.done.catchError((Object _) {}));
              offsets.add(rest);
              say('150 sending');
              if (drops > 0) {
                drops--;
                if (dropAfter > 0) {
                  socket.add(_payload.sublist(rest, rest + dropAfter));
                  await socket.flush();
                }
                // Let the client read what was sent before the reset.
                await Future<void>.delayed(const Duration(milliseconds: 50));
                drop == _Drop.reset ? _reset(socket) : await socket.close();
                return;
              }
              try {
                socket.add(_payload.sublist(rest));
                await socket.flush();
                await socket.close();
              } catch (_) {}
            default:
              say('502 no');
          }
        }, onError: (Object _) {});
  }
}

SourceConfig _config(int port) => SourceConfig(
  id: 'flaky',
  kind: SourceKind.ftp,
  name: 'FTP',
  address: 'ftp://127.0.0.1:$port/pub',
  username: 'viewer',
);

final _context = CallContext.forInstance('flaky');
const _clip = ResolveRequest(ResourceRef('flaky', '/pub/clip.mkv'));

Future<List<int>> _play(PlayableStream stream, {int start = 0}) async {
  final client = HttpClient();
  try {
    final request = await client.getUrl(stream.uri);
    request.headers.set('Range', 'bytes=$start-');
    final response = await request.close();
    return await response.fold<List<int>>([], (a, b) => a..addAll(b));
  } finally {
    client.close(force: true);
  }
}

Future<VideoCachePool> _pool({required bool enabled}) async {
  final dir = await Directory.systemTemp.createTemp('opx-recovery-');
  final pool = VideoCachePool(
    directory: () async => dir,
    limitBytes: enabled ? 16 * 1024 * 1024 : 0,
  );
  addTearDown(() async {
    await pool.close();
    await dir.delete(recursive: true);
  });
  return pool;
}

class _FakeSsh implements SSHClient {
  @override
  bool isClosed = false;
  @override
  void close() => isClosed = true;
  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

class _FakeSftp implements SftpClient {
  _FakeSftp(this.ssh, this.offsets, {required this.dropAfter});
  final _FakeSsh ssh;
  final List<int> offsets;

  /// The session dies after this many bytes of a transfer; null: never.
  final int? dropAfter;

  @override
  Future<SftpFileAttrs> stat(String path, {bool followLink = true}) async {
    if (ssh.isClosed) throw SftpAbortError('Connection closed');
    return SftpFileAttrs(
      size: _payload.length,
      modifyTime: 1735600000,
      mode: const SftpFileMode.value(0x81a4),
    );
  }

  @override
  Future<SftpFile> open(
    String path, {
    SftpFileOpenMode mode = SftpFileOpenMode.read,
  }) async {
    if (ssh.isClosed) throw SftpAbortError('Connection closed');
    return _FakeSftpFile(this);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

class _FakeSftpFile implements SftpFile {
  _FakeSftpFile(this.client);
  final _FakeSftp client;

  @override
  Stream<Uint8List> read({
    int? length,
    int offset = 0,
    int? chunkSize,
    int? maxPendingRequests,
    void Function(int bytesRead)? onProgress,
  }) async* {
    client.offsets.add(offset);
    final drop = client.dropAfter;
    if (drop != null && offset + length! > drop) {
      client.ssh.isClosed = true;
      throw SftpAbortError('Connection closed');
    }
    yield Uint8List.sublistView(_payload, offset, offset + length!);
  }

  @override
  Future<void> close() async {}
  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

void main() {
  for (final mdtm in [false, true]) {
    for (final drop in _Drop.values) {
      test('FTP resumes a transfer after ${drop.name} (cache: $mdtm)', () async {
        final ftp = await _FlakyFtp.start(mdtm: mdtm);
        addTearDown(ftp.close);
        ftp
          ..drops = 2
          ..drop = drop;
        final plugin = FtpPlugin(
          _config(ftp.port),
          'secret',
          cachePool: await _pool(enabled: mdtm),
        );
        addTearDown(plugin.dispose);
        final stream = await plugin.resolve(_clip, _context);
        addTearDown(stream.release);

        final bytes = await _play(stream, start: 1000);
        expect(bytes.length, _payload.length - 1000);
        expect(bytes, _payload.sublist(1000));
        // Continues where the last one broke off instead of starting over.
        expect(ftp.offsets.first, 1000);
        expect(ftp.offsets, hasLength(3));
        expect(ftp.offsets[1], greaterThan(ftp.offsets[0]));
        expect(ftp.offsets[2], greaterThan(ftp.offsets[1]));
      });
    }
  }

  test('FTP gives up when the server keeps cutting without progress', () async {
    final ftp = await _FlakyFtp.start();
    addTearDown(ftp.close);
    ftp
      ..drops = 1000
      ..dropAfter = 0;
    final plugin = FtpPlugin(
      _config(ftp.port),
      'secret',
      cachePool: await _pool(enabled: false),
    );
    addTearDown(plugin.dispose);
    final stream = await plugin.resolve(_clip, _context);
    addTearDown(stream.release);
    await expectLater(_play(stream), throwsA(isA<HttpException>()));
    expect(ftp.offsets, hasLength(4));
  });

  test('FTP reconnects when an idle control connection answers 421', () async {
    final ftp = await _FlakyFtp.start();
    addTearDown(ftp.close);
    ftp.idleTimeouts = 1;
    final plugin = FtpPlugin(
      _config(ftp.port),
      'secret',
      cachePool: await _pool(enabled: false),
    );
    addTearDown(plugin.dispose);
    await plugin.browse(const BrowseRequest(), _context);
    final stream = await plugin.resolve(_clip, _context);
    addTearDown(stream.release);
    expect(ftp.controls, hasLength(2));
  });

  test('FTP connects again after a failed connection attempt', () async {
    final probe = await ServerSocket.bind(InternetAddress.loopbackIPv4, 0);
    final port = probe.port;
    await probe.close();
    final plugin = FtpPlugin(
      _config(port),
      'secret',
      cachePool: await _pool(enabled: false),
    );
    addTearDown(plugin.dispose);
    await expectLater(plugin.resolve(_clip, _context), throwsA(anything));

    final ftp = await _FlakyFtp.start(port: port);
    addTearDown(ftp.close);
    final stream = await plugin.resolve(_clip, _context);
    addTearDown(stream.release);
    expect(await _play(stream), _payload);
  });

  for (final cached in [false, true]) {
    test('SFTP resumes on a new session (cache: $cached)', () async {
      final sessions = <List<int>>[];
      final plugin = SftpPlugin(
        const SourceConfig(
          id: 'flaky',
          kind: SourceKind.sftp,
          name: 'SFTP',
          address: 'sftp://127.0.0.1:22/pub',
          username: 'viewer',
        ),
        'secret',
        connector: () async {
          final ssh = _FakeSsh();
          final drop = sessions.isEmpty ? 100 * 1024 : null;
          sessions.add([]);
          return (ssh, _FakeSftp(ssh, sessions.last, dropAfter: drop));
        },
        cachePool: await _pool(enabled: cached),
      );
      addTearDown(plugin.dispose);
      final stream = await plugin.resolve(_clip, _context);
      addTearDown(stream.release);
      expect(await _play(stream), _payload);
      expect(sessions, hasLength(2));
      expect(sessions.first.first, 0);
      // The request that did not fit any more is the first one sent again.
      expect(sessions.last.first, 2 * sftpReadChunk);
    });
  }

  test('an HTTP range refused by the server is not asked for again', () async {
    var requests = 0;
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    addTearDown(() => server.close(force: true));
    server.listen((request) async {
      requests++;
      request.response.statusCode = HttpStatus.forbidden;
      await request.response.close();
    });
    final client = HttpClient();
    addTearDown(() => client.close(force: true));
    final file = httpRangeRandomAccessFile(
      client: client,
      uri: Uri.parse('http://127.0.0.1:${server.port}/movie.mkv'),
      length: 100,
      timeout: const Duration(seconds: 5),
    );
    addTearDown(file.close);
    await expectLater(file.read(10), throwsA(isA<HttpException>()));
    expect(requests, 1);
  });
}
