import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:dartssh2/dartssh2.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/metadata/media_name_parser.dart';
import 'package:openplayx/capabilities/metadata/metadata_queue_runner.dart';
import 'package:openplayx/capabilities/metadata/metadata_service.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/metadata_capability.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/sources/file_sources.dart';
import 'package:openplayx/data/sources/network_file_sources.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:smb_connect/smb_connect.dart';
// SmbTransport is not exported by the package barrel.
// ignore: implementation_imports
import 'package:smb_connect/src/connect/smb_transport.dart';
import 'package:sqlite3/sqlite3.dart';

import '../support/library_test_helpers.dart';
import 'metadata_background_test.dart' show TestArtwork, TestMetadataProvider;

/// The same small tree on every kind of server. As on a real one, a file is
/// only found under its exact address.
const _nfo =
    '<movie><title>Local title</title><year>2014</year>'
    '<uniqueid type="tmdb">1</uniqueid></movie>';
final _files = <String, List<int>>{
  '/media/films/Alpha.mp4': [1, 2, 3],
  '/media/films/Alpha.nfo': utf8.encode(_nfo),
  '/media/films/Alpha-poster.jpg': [4],
  '/media/Root.mp4': [1],
  '/media/Root.nfo': utf8.encode(_nfo),
};
const _folders = {'/media', '/media/films'};

Iterable<String> _children(String folder) => [
  ..._folders,
  ..._files.keys,
].where((p) => p.startsWith('$folder/') && !p.contains('/', folder.length + 1));

Future<HttpServer> _serve(Future<void> Function(HttpRequest) answer) async {
  final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
  addTearDown(() => server.close(force: true));
  server.listen((request) async {
    await answer(request);
    await request.response.close();
  });
  return server;
}

Future<SourceCapability> _webDav() async {
  final server = await _serve((request) async {
    final path = request.uri.path;
    if (request.method == 'PROPFIND') {
      final folder = path.replaceFirst(RegExp(r'/$'), '');
      request.response.statusCode = 207;
      request.response.write(
        '<D:multistatus xmlns:D="DAV:">${[folder, ..._children(folder)].map((p) => '<D:response><D:href>$p${_folders.contains(p) ? '/' : ''}</D:href><D:propstat><D:prop><D:resourcetype>${_folders.contains(p) ? '<D:collection/>' : ''}</D:resourcetype></D:prop></D:propstat></D:response>').join()}</D:multistatus>',
      );
    } else if (_files[path] case final bytes?) {
      request.response.add(bytes);
    } else {
      request.response.statusCode = 404;
    }
  });
  return WebDavPlugin(
    _config(SourceKind.webdav, 'http://127.0.0.1:${server.port}/media'),
    '',
  );
}

Future<SourceCapability> _s3() async {
  final server = await _serve((request) async {
    final prefix = request.uri.queryParameters['prefix'];
    if (prefix != null) {
      final folder = '/media/$prefix'.replaceFirst(RegExp(r'/$'), '');
      request.response.write(
        '<ListBucketResult><IsTruncated>false</IsTruncated>${_children(folder).map((p) => _folders.contains(p) ? '<CommonPrefixes><Prefix>${p.substring(7)}/</Prefix></CommonPrefixes>' : '<Contents><Key>${p.substring(7)}</Key><Size>1</Size></Contents>').join()}</ListBucketResult>',
      );
    } else if (_files[request.uri.path] case final bytes?) {
      request.response.add(bytes);
    } else {
      request.response.statusCode = 404;
    }
  });
  return S3Plugin(
    _config(SourceKind.s3, 'http://127.0.0.1:${server.port}/media'),
    '',
  );
}

Future<SourceCapability> _ftp() async {
  final server = await ServerSocket.bind(InternetAddress.loopbackIPv4, 0);
  addTearDown(server.close);
  server.listen((control) {
    unawaited(control.done.catchError((Object _) {}));
    late ServerSocket data;
    Future<void> send(List<int> bytes) async {
      final socket = await data.first;
      control.write('150 sending\r\n');
      socket.add(bytes);
      await socket.close();
      control.write('226 done\r\n');
    }

    control.write('220 ready\r\n');
    control
        .cast<List<int>>()
        .transform(utf8.decoder)
        .transform(const LineSplitter())
        .listen((line) async {
          final space = line.indexOf(' ');
          final verb = space < 0 ? line : line.substring(0, space);
          // Like most servers, this one takes `//` for `/`.
          final path = line
              .substring(space + 1)
              .replaceAll(RegExp('/+'), '/')
              .replaceFirst(RegExp(r'/$'), '');
          switch (verb) {
            case 'USER':
              control.write('230 ok\r\n');
            case 'TYPE' || 'OPTS':
              control.write('200 ok\r\n');
            case 'EPSV':
              data = await ServerSocket.bind(InternetAddress.loopbackIPv4, 0);
              control.write('229 Entering (|||${data.port}|)\r\n');
            case 'MLSD':
              await send(
                utf8.encode(
                  _children(path)
                      .map(
                        (p) =>
                            'type=${_folders.contains(p) ? 'dir' : 'file'};size=1; ${p.split('/').last}\r\n',
                      )
                      .join(),
                ),
              );
            case 'SIZE' when _files.containsKey(path):
              control.write('213 ${_files[path]!.length}\r\n');
            case 'RETR' when _files.containsKey(path):
              await send(_files[path]!);
            default:
              control.write('550 no\r\n');
          }
        }, onError: (_) {});
  });
  return FtpPlugin(
    _config(SourceKind.ftp, 'ftp://127.0.0.1:${server.port}/media'),
    '',
  );
}

class _Ssh implements SSHClient {
  @override
  bool isClosed = false;
  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

class _Sftp implements SftpClient {
  /// As on a real server, `//` and a last `/` change nothing.
  static String _real(String path) =>
      path.replaceAll(RegExp('/+'), '/').replaceFirst(RegExp(r'/$'), '');
  static SftpFileAttrs _attr(String path) => SftpFileAttrs(
    mode: SftpFileMode.value(_folders.contains(path) ? 0x4000 : 0x8000),
    size: _files[path]?.length,
  );
  @override
  Future<SftpFileAttrs> stat(String path, {bool followLink = true}) async =>
      _attr(_real(path));
  @override
  Stream<List<SftpName>> readdir(String path) => Stream.value([
    for (final p in _children(_real(path)))
      SftpName(filename: p.split('/').last, longname: '', attr: _attr(p)),
  ]);
  @override
  Future<SftpFile> open(
    String path, {
    SftpFileOpenMode mode = SftpFileOpenMode.read,
  }) async => _SftpFile(Uint8List.fromList(_files[_real(path)]!));
  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

class _SftpFile implements SftpFile {
  _SftpFile(this.bytes);
  final Uint8List bytes;
  @override
  Future<Uint8List> readBytes({int? length, int offset = 0}) async => bytes;
  @override
  Future<void> close() async {}
  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

Future<SourceCapability> _sftp() async {
  SftpPlugin.debugConnector = () async => (_Ssh(), _Sftp());
  addTearDown(() => SftpPlugin.debugConnector = null);
  return SftpPlugin(_config(SourceKind.sftp, 'sftp://127.0.0.1/media'), '');
}

class _SmbTransport implements SmbTransport {
  @override
  bool isClosed = false;
  @override
  Duration idleFor = Duration.zero;
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Smb implements SmbConnect {
  static SmbFile _entry(String path) => SmbFile(
    path,
    path,
    'media',
    0,
    0,
    0,
    _folders.contains(path) ? 0x10 : 0x80,
    _files[path]?.length ?? 0,
    true,
  );
  @override
  final _SmbTransport transport = _SmbTransport();

  /// Windows refuses a name that ends with a separator.
  @override
  Future<SmbFile> file(String path) async =>
      _folders.contains(path) || _files.containsKey(path)
      ? _entry(path)
      : SmbFile.notExists(path, path, 'media');
  @override
  Future<List<SmbFile>> listFiles(
    SmbFile folder, [
    String wildcard = '*',
  ]) async => _children(folder.path).map(_entry).toList();
  @override
  Future<Stream<Uint8List>> openRead(
    SmbFile file, [
    int? start,
    int? end,
  ]) async => Stream.value(Uint8List.fromList(_files[file.path]!));

  @override
  Future<void> close() async {}
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Future<SourceCapability> _smb() async {
  final config = _config(SourceKind.smb, 'smb://nas.test/media');
  return SmbPlugin.withAccess(
    config,
    SmbAccess(config, '', connector: (_) async => _Smb()),
  );
}

SourceConfig _config(SourceKind kind, String address) => SourceConfig(
  id: 'nas',
  kind: kind,
  name: '',
  address: address,
  requestTimeoutSeconds: 5,
);

class _Sources extends SourceManager {
  _Sources(this.plugin, this.config);
  final SourceCapability plugin;
  final SourceConfig config;
  final _context = CallContext.forInstance('nas');
  @override
  List<SourceConfig> get configs => [config];
  @override
  Future<void> load() async {}
  @override
  Future<void> reload() async {}
  @override
  Future<BrowseResult> browse(String id, BrowseRequest request) =>
      plugin.browse(request, _context);
  @override
  Future<List<int>> readAttachment(
    ResourceRef ref, {
    int maxBytes = 1024 * 1024,
  }) => (plugin as SourceAttachmentCapability).readAttachment(
    ref,
    _context,
    maxBytes: maxBytes,
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() => HttpOverrides.global = null);

  for (final (kind, connect) in [
    (SourceKind.webdav, _webDav),
    (SourceKind.s3, _s3),
    (SourceKind.ftp, _ftp),
    (SourceKind.sftp, _sftp),
    (SourceKind.smb, _smb),
  ]) {
    group(kind.name, () {
      late LibraryService library;
      late _Sources sources;
      late MetadataService service;
      setUp(() async {
        final plugin = await connect();
        sources = _Sources(
          plugin,
          _config(kind, switch (plugin) {
            final RemoteFilePlugin p => p.config.address,
            final SmbPlugin p => p.config.address,
            _ => throw StateError('$plugin'),
          }),
        );
        library = LibraryService(sqlite3.openInMemory());
        service = MetadataService(library, sources);
      });
      tearDown(() async {
        await service.dispose();
        await (sources.plugin as Plugin).dispose();
        library.close();
      });
      String add(String path) {
        final media = library.register(
          SourceEntry(
            ResourceRef('nas', path),
            path.split('/').last,
            isFolder: false,
          ),
        );
        addToLibrary(library, media);
        return media;
      }

      test('a folder lists the same with and without a last slash', () async {
        Future<List<String>> list(String path) async => [
          for (final e in await sources.browseDirectory(
            ResourceRef('nas', path),
          ))
            e.ref.id,
        ];
        final plain = await list('/media/films');
        expect(plain, hasLength(3));
        if (kind != SourceKind.smb) {
          expect(await list('/media/films/'), plain);
          expect(await list('/media/'), await list('/media'));
        }
      });

      test('reads the NFO and the cover beside a film', () async {
        for (final path in ['/media/films/Alpha.mp4', '/media/Root.mp4']) {
          final media = add(path);
          await service.importSidecars(media);
          expect(library.metadata.latestJob(media)!['stage'], 'completed');
          expect(library.metadata.fields(media)['title'], 'Local title');
          expect(library.metadata.association(media)!.key, contains('tmdb'));
          // Addressed as a scan would address it.
          expect(
            library.metadata.observations(media).single.ref.id,
            path.replaceFirst('.mp4', '.nfo'),
          );
        }
      });

      test('takes the cover of a film without an NFO', () async {
        final nfo = _files.remove('/media/films/Alpha.nfo')!;
        addTearDown(() => _files['/media/films/Alpha.nfo'] = nfo);
        final media = add('/media/films/Alpha.mp4');
        await service.importSidecars(media);
        expect(
          library.metadata.artworkCandidates(media).single.source?.id,
          '/media/films/Alpha-poster.jpg',
        );
      });

      test('a film that stayed unmatched gets its NFO after the update', () async {
        final media = add('/media/films/Alpha.mp4');
        final worker = MetadataQueueRunner(
          library,
          sources,
          registry: MetadataRegistry()
            ..register('tmdb', TestMetadataProvider()),
          artwork: TestArtwork(sources),
        );
        addTearDown(worker.dispose);
        await worker.reconcile();
        library.db.execute(
          "UPDATE metadata_queue SET state='unmatched' WHERE media_id=?",
          [media],
        );
        // The rule of v1.2.9, which missed the files beside the film.
        library.metadata.setSetting(
          'nameRule',
          '${MediaNameEvidence.ruleVersion}/${MetadataQueueRunner.matchRule}/cover-one-fifth-v2',
        );
        await worker.reconcile();
        await worker.runBatch();
        expect(worker.queue.item(media)!['state'], 'completed');
        expect(library.metadata.fields(media)['title'], 'Local title');
      });

      test('an NFO completes a film that was matched online', () async {
        final media = add('/media/films/Alpha.mp4');
        final beside = Map.of(_files)
          ..removeWhere((path, _) => path.endsWith('.mp4'));
        addTearDown(() => _files.addAll(beside));
        _files.removeWhere((path, _) => beside.containsKey(path));
        final worker = MetadataQueueRunner(
          library,
          sources,
          registry: MetadataRegistry()
            ..register('tmdb', TestMetadataProvider()..searchTitle = 'Alpha'),
          artwork: TestArtwork(sources),
        );
        addTearDown(worker.dispose);
        await worker.reconcile();
        await worker.runBatch();
        _files.addAll(beside);
        expect(library.metadata.fields(media)['title'], '已识别影片');
        await service.importSidecars(media);
        final fields = library.metadata.fields(media);
        expect(fields['title'], 'Local title');
        expect(fields['overview'], 'Provider synopsis');
      });

      test('an NFO known with two slashes stays the same one', () async {
        final media = add('/media/films/Alpha.mp4');
        _files['/media/films/Alpha.nfo'] = utf8.encode(
          '<movie><title>Plain</title></movie>',
        );
        addTearDown(() => _files['/media/films/Alpha.nfo'] = utf8.encode(_nfo));
        // What v1.2.9 stored for a choice of the user over FTP and SFTP.
        const old = MetadataRef(
          'nfo:nas',
          MediaKind.movie,
          '/media/films//Alpha.nfo',
        );
        library.transaction(
          () => library.metadata.apply(
            media,
            const MetadataRecord(
              ref: old,
              fields: {'title': 'Before', 'overview': 'Removed since'},
            ),
            sourceKey: 'nfo:nas:${old.id}',
            authority: 200,
            expectedRevision: library.metadata.revision(media),
            operationId: 'before',
            select: true,
            userConfirmed: true,
          ),
        );
        await service.importSidecars(media);
        expect(library.metadata.latestJob(media)!['stage'], 'completed');
        expect(library.metadata.confirmed(media), isTrue);
        expect(
          library.metadata.association(media)!.id,
          '/media/films/Alpha.nfo',
        );
        expect(library.metadata.observations(media), hasLength(1));
        expect(library.metadata.fields(media)['title'], 'Plain');
        expect(library.metadata.fields(media)['overview'], isNull);
      });
    });
  }
}
