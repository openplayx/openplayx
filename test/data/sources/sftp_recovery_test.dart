import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:dartssh2/dartssh2.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/configuration/source_configuration_service.dart';
import 'package:openplayx/data/sources/network_file_sources.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/data/sources/video_cache_pool.dart';
import 'package:sqlite3/sqlite3.dart';

const _folder = SftpFileMode.value(0x4000);
const _file = SftpFileMode.value(0x8000);
const _link = SftpFileMode.value(0xa000);

final _payload = Uint8List.fromList(List.generate(300 * 1024, (i) => i % 251));

class _Ssh implements SSHClient {
  @override
  bool isClosed = false;
  @override
  void close() => isClosed = true;
  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

/// One session on [tree]: path → children, null for a file. [links] maps a
/// path to its target; other paths below a link resolve through it.
class _Sftp implements SftpClient {
  _Sftp(this.tree, this.links);
  final Map<String, List<String>?> tree;
  final Map<String, String> links;

  /// A half-open socket: requests are sent and never answered.
  bool silent = false;
  bool silentAfterChunk = false;
  int requests = 0;

  Future<T> _answer<T>(T Function() value) async {
    requests++;
    if (silent) return Completer<T>().future;
    return value();
  }

  String _real(String path) {
    for (var changed = true; changed;) {
      changed = false;
      for (final MapEntry(:key, :value) in links.entries) {
        if (path == key || path.startsWith('$key/')) {
          path = value + path.substring(key.length);
          changed = true;
        }
      }
    }
    return path;
  }

  @override
  Future<String> absolute(String path) => _answer(() => _real(path));

  @override
  Future<SftpFileAttrs> stat(String path, {bool followLink = true}) =>
      _answer(() {
        final real = _real(path);
        if (path != '.' && !tree.containsKey(real)) {
          throw SftpStatusError(SftpStatusCode.noSuchFile, 'missing');
        }
        final folder = path == '.' || tree[real] != null;
        return SftpFileAttrs(
          mode: folder ? _folder : _file,
          size: folder ? null : _payload.length,
        );
      });

  @override
  Stream<List<SftpName>> readdir(String path) async* {
    yield await _answer(
      () => [
        for (final name in tree[_real(path)]!)
          SftpName(
            filename: name,
            longname: '',
            attr: SftpFileAttrs(
              mode: links.containsKey('${_real(path)}/$name')
                  ? _link
                  : tree['${_real(path)}/$name'] == null
                  ? _file
                  : _folder,
              size: 1,
            ),
          ),
      ],
    );
  }

  @override
  Future<SftpFile> open(
    String path, {
    SftpFileOpenMode mode = SftpFileOpenMode.read,
  }) => _answer(() => _Handle(this));
  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

class _Handle implements SftpFile {
  _Handle(this.client);
  final _Sftp client;
  @override
  Stream<Uint8List> read({
    int? length,
    int offset = 0,
    int? chunkSize,
    int? maxPendingRequests,
    void Function(int bytesRead)? onProgress,
  }) async* {
    if (client.silentAfterChunk && offset + length! > 100 * 1024) {
      client.silent = true;
      await Completer<void>().future;
    }
    yield Uint8List.sublistView(_payload, offset, offset + length!);
  }

  @override
  Future<void> close() => client._answer(() {});
  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

SourceConfig _config({int port = 22, int seconds = 1}) => SourceConfig(
  id: 'nas',
  kind: SourceKind.sftp,
  name: 'SFTP',
  address: 'sftp://127.0.0.1:$port/pub',
  username: 'viewer',
  requestTimeoutSeconds: seconds,
);
final _context = CallContext.forInstance('nas');

Matcher _fails(String code) =>
    throwsA(isA<PluginException>().having((e) => e.code, 'code', code));

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late List<_Sftp> sessions;
  late Map<String, List<String>?> tree;
  late Map<String, String> links;
  setUp(() {
    HttpOverrides.global = null;
    sessions = [];
    tree = {
      '/pub': ['films'],
      '/pub/films': ['Arrival.mkv'],
      '/pub/films/Arrival.mkv': null,
    };
    links = {};
  });
  tearDown(() => SftpPlugin.debugConnector = null);
  Future<(SSHClient, SftpClient)> connect() async {
    final session = _Sftp(tree, links);
    sessions.add(session);
    return (_Ssh(), session);
  }

  SourceManager manager() {
    SftpPlugin.debugConnector = connect;
    final configuration = SourceConfigurationService(sqlite3.openInMemory());
    final sources = SourceManager(
      configuration: configuration,
      videoCache: VideoCachePool(
        directory: () async => Directory.systemTemp,
        limitBytes: 0,
      ),
    );
    addTearDown(() async {
      await sources.dispose();
      configuration.close();
    });
    return sources;
  }

  for (final (name, answer) in <(String, void Function(Socket))>[
    ('never answers', (socket) => socket.listen((_) {})),
    ('hangs up', (socket) => socket.destroy()),
  ]) {
    test('a server that $name is not a wrong password', () async {
      final server = await ServerSocket.bind(InternetAddress.loopbackIPv4, 0);
      addTearDown(server.close);
      server.listen((socket) {
        unawaited(socket.done.catchError((Object _) {}));
        answer(socket);
      });
      final plugin = SftpPlugin(_config(port: server.port), 'secret');
      addTearDown(plugin.dispose);
      await expectLater(
        plugin.browse(const BrowseRequest(), _context),
        throwsA(
          anyOf(
            isA<IOException>(),
            isA<TimeoutException>(),
            isA<PluginException>().having(
              (e) => e.code,
              'code',
              'networkUnavailable',
            ),
          ),
        ),
      );
    });
  }

  test('only a refused password asks to sign in again', () {
    bool refused(Object error, {bool answered = true, bool closed = true}) =>
        sshLoginRefused(error, answered: answered, closed: closed);
    expect(refused(SSHAuthFailError('all methods failed')), isTrue);
    expect(refused(SSHAuthAbortError('connection closed')), isTrue);
    expect(
      refused(SSHAuthAbortError('connection closed'), answered: false),
      isFalse,
    );
    expect(
      refused(
        SSHAuthAbortError('lost', SSHSocketError(const SocketException('x'))),
      ),
      isFalse,
    );
    expect(refused(TimeoutException('login')), isFalse);
  });

  test('a dead session is replaced within one request', () async {
    final sources = manager();
    await sources.save(_config(), 'secret');
    await sources.browse('nas', const BrowseRequest());
    sessions.single.silent = true;
    // Another folder: the first one is still in the page cache.
    final page = await sources.browse(
      'nas',
      const BrowseRequest(node: ResourceRef('nas', '/pub/films')),
    );
    expect(page.entries.single.name, 'Arrival.mkv');
    expect(sessions, hasLength(2));
  });

  test('a server that stays silent is asked twice at most', () async {
    final plugin = SftpPlugin(
      _config(),
      'secret',
      connector: () async {
        final session = await connect();
        sessions.last.silent = sessions.length > 1;
        return session;
      },
    );
    addTearDown(plugin.dispose);
    await plugin.browse(const BrowseRequest(), _context);
    sessions.single.silent = true;
    await expectLater(
      plugin.browse(
        const BrowseRequest(node: ResourceRef('nas', '/pub/films')),
        _context,
      ),
      throwsA(isA<TimeoutException>()),
    );
    expect(sessions, hasLength(2));
  });

  test('a network change replaces a dead session, not a live one', () async {
    final sources = manager();
    await sources.save(_config(seconds: 2), 'secret');
    await sources.browse('nas', const BrowseRequest());

    sources.networkChanged();
    await Future<void>.delayed(const Duration(milliseconds: 50));
    await sources.browse(
      'nas',
      const BrowseRequest(node: ResourceRef('nas', '/pub/films')),
    );
    expect(sessions, hasLength(1));

    sessions.single.silent = true;
    final before = sessions.single.requests;
    sources.networkChanged();
    // The probe runs out after half a second and drops the session.
    await Future<void>.delayed(const Duration(milliseconds: 700));
    expect(sessions.single.requests, before + 1);
    await sources
        .resolve(const ResourceRef('nas', '/pub/films/Arrival.mkv'))
        .then((stream) => stream.release());
    expect(sessions, hasLength(2));
    // The dead session was not asked again.
    expect(sessions.first.requests, before + 1);
  });

  test('playback goes on when the server falls silent', () async {
    final plugin = SftpPlugin(
      _config(),
      'secret',
      connector: () async {
        final session = await connect();
        sessions.last.silentAfterChunk = sessions.length == 1;
        return session;
      },
      cachePool: VideoCachePool(
        directory: () async => Directory.systemTemp,
        limitBytes: 0,
      ),
    );
    addTearDown(plugin.dispose);
    final stream = await plugin.resolve(
      const ResolveRequest(ResourceRef('nas', '/pub/films/Arrival.mkv')),
      _context,
    );
    addTearDown(stream.release);
    final client = HttpClient();
    addTearDown(() => client.close(force: true));
    final response = await (await client.getUrl(stream.uri)).close();
    final bytes = await response.fold<List<int>>([], (a, b) => a..addAll(b));
    expect(bytes, _payload);
    expect(sessions, hasLength(2));
  });

  test('a scan follows links to folders but not in circles', () async {
    tree = {
      '/pub': ['films', 'again', 'up', 'extra'],
      '/pub/films': ['Arrival.mkv', 'self'],
      '/pub/films/Arrival.mkv': null,
      '/disk2': ['Dune.mkv', 'back'],
      '/disk2/Dune.mkv': null,
    };
    links = {
      '/pub/again': '/pub',
      '/pub/up': '/pub',
      '/pub/films/self': '/pub/films',
      '/pub/extra': '/disk2',
      '/disk2/back': '/disk2',
    };
    final sources = manager();
    await sources.save(_config(seconds: 5), 'secret');
    final library = LibraryService(sqlite3.openInMemory());
    addTearDown(library.close);
    await library.scan(library.addFileSource('nas'), sources);
    expect(
      library.db
          .select('SELECT item FROM resource_locators ORDER BY item')
          .map((r) => r['item'])
          .toList(),
      ['/pub/extra/Dune.mkv', '/pub/films/Arrival.mkv'],
    );
  }, timeout: const Timeout(Duration(seconds: 20)));

  test('a repeated folder is found without real paths', () async {
    Future<String?> unknown(String path) async => path;
    expect(await linkRepeats('/a', '/a/b/b', '/a/b/b', unknown), isTrue);
    expect(await linkRepeats('/a', '/a/b/c', '/a/b/c', unknown), isFalse);
  });

  test('a missing file keeps its own error', () async {
    final sources = manager();
    await sources.save(_config(), 'secret');
    await expectLater(
      sources.resolve(const ResourceRef('nas', '/pub/none.mkv')),
      _fails('notFound'),
    );
    expect(sessions, hasLength(1));
  });
}
