// After the network broke once, every connection that an HTTP source kept open
// is dead. Opening a film must not fail once for each of them (OPENP-503).
import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/configuration/source_configuration_service.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/data/sources/stream_range_reader.dart';
import 'package:sqlite3/sqlite3.dart';

import 'cloud_sources_test.dart' show Client, Response, config, tokens;

/// Answers for a film of every kind of source, and breaks all its connections
/// at once when told to.
class _Server {
  _Server._(this._listener) {
    _listener.listen((socket) {
      _open.add(socket);
      unawaited(socket.done.then((_) {}, onError: (Object _) {}));
      final received = <int>[];
      socket.listen(
        (bytes) {
          received.addAll(bytes);
          _answerAll(socket, received);
        },
        onError: (Object _) => _open.remove(socket),
        onDone: () => _open.remove(socket),
      );
    });
  }
  static Future<_Server> start() async =>
      _Server._(await ServerSocket.bind(InternetAddress.loopbackIPv4, 0));

  final ServerSocket _listener;
  final _open = <Socket>{};
  int requests = 0;

  /// Breaks the connection of every request instead of answering.
  bool breaking = false;
  int get port => _listener.port;
  int get openConnections => _open.length;

  void breakAll() {
    for (final socket in _open.toList()) {
      socket.destroy();
    }
    _open.clear();
  }

  Future<void> close() async {
    breakAll();
    await _listener.close();
  }

  void _answerAll(Socket socket, List<int> received) {
    while (true) {
      final text = latin1.decode(received);
      final head = text.indexOf('\r\n\r\n');
      if (head < 0) return;
      final length = RegExp(
        r'^content-length:\s*(\d+)',
        caseSensitive: false,
        multiLine: true,
      ).firstMatch(text.substring(0, head));
      final end = head + 4 + int.parse(length?[1] ?? '0');
      if (received.length < end) return;
      received.removeRange(0, end);
      requests++;
      if (breaking) {
        _open.remove(socket);
        socket.destroy();
        return;
      }
      final [method, target, ...] = text.split(' ');
      // Slow enough that requests sent together use connections of their own.
      Timer(const Duration(milliseconds: 20), () {
        if (!_open.contains(socket)) return;
        socket.add(_answer(method, Uri.parse(target).path));
      });
    }
  }

  List<int> _answer(String method, String path) {
    final version = {
      'Id': 'version',
      'Container': 'mp4',
      'Size': 1000,
      'SupportsDirectPlay': true,
    };
    final body = switch (path) {
      '/Users/user/Items/film' => jsonEncode({
        'Id': 'film',
        'MediaType': 'Video',
        'MediaSources': [version],
      }),
      '/Items/film/PlaybackInfo' => jsonEncode({
        'PlaySessionId': 'session',
        'MediaSources': [version],
      }),
      '/library/metadata/42' => jsonEncode({
        'MediaContainer': {
          'Metadata': [
            {
              'ratingKey': '42',
              'type': 'movie',
              'title': 'Film',
              'Media': [
                {
                  'Part': [
                    {'id': 7, 'key': '/library/parts/7/file.mp4', 'size': 1000},
                  ],
                },
              ],
            },
          ],
        },
      }),
      '/rootDesc.xml' =>
        '<root><device><service><serviceType>'
            'urn:schemas-upnp-org:service:ContentDirectory:1</serviceType>'
            '<controlURL>/control</controlURL></service></device></root>',
      '/control' =>
        '<Envelope><Body><BrowseResponse><Result>${const HtmlEscape().convert('<DIDL-Lite><item id="film"><title>Film</title>'
            '<class>object.item.videoItem</class>'
            '<res protocolInfo="http-get:*:video/mp4:*" size="1000">'
            'http://127.0.0.1:$port/film.mp4</res></item></DIDL-Lite>')}'
            '</Result><NumberReturned>1</NumberReturned>'
            '<TotalMatches>1</TotalMatches></BrowseResponse></Body></Envelope>',
      _ => null,
    };
    if (body != null) {
      return utf8.encode(
        'HTTP/1.1 200 OK\r\nContent-Length: ${utf8.encode(body).length}\r\n'
        '\r\n$body',
      );
    }
    return utf8.encode(
      'HTTP/1.1 206 Partial Content\r\nContent-Length: 1\r\n'
      'Content-Range: bytes 0-0/1000\r\n\r\n${method == 'HEAD' ? '' : 'x'}',
    );
  }
}

class _Clients extends HttpOverrides {
  _Clients(this.create);
  final HttpClient Function() create;
  @override
  HttpClient createHttpClient(SecurityContext? context) => create();
}

const _films = {
  SourceKind.webdav: '/media/film.mp4',
  SourceKind.s3: '/bucket/film.mp4',
  SourceKind.dlna: 'i:film',
  SourceKind.jellyfin: 'film',
  SourceKind.emby: 'film',
  SourceKind.plex: '/library/metadata/42',
};

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  // The binding answers every request with 400.
  HttpOverrides.global = null;
  late _Server server;
  late SourceConfigurationService configuration;
  late SourceManager sources;

  setUp(() async {
    server = await _Server.start();
    configuration = SourceConfigurationService(sqlite3.openInMemory());
    sources = SourceManager(configuration: configuration);
  });
  tearDown(() async {
    await sources.dispose();
    configuration.close();
    await server.close();
  });

  Future<void> add(SourceKind kind) => sources.save(
    SourceConfig(
      id: 'source',
      kind: kind,
      name: kind.name,
      address:
          'http://127.0.0.1:${server.port}${switch (kind) {
            SourceKind.webdav => '/media',
            SourceKind.s3 => '/bucket',
            SourceKind.dlna => '/rootDesc.xml',
            _ => '',
          }}',
      userId: kind.mediaBrowser ? 'user' : '',
      requestTimeoutSeconds: 5,
    ),
    kind.mediaBrowser || kind == SourceKind.plex ? 'token' : '',
  );

  for (final MapEntry(key: kind, value: film) in _films.entries) {
    test('a film on ${kind.name} opens after every connection broke', () async {
      await add(kind);
      Future<void> open() async =>
          (await sources.resolve(ResourceRef('source', film))).release();

      for (var round = 0; round < 5; round++) {
        await Future.wait([for (var i = 0; i < 4; i++) open()]);
        expect(server.openConnections, greaterThan(1));
        server.breakAll();
        await open();
        await open();
      }
    });
  }

  for (final kind in [
    SourceKind.onedrive,
    SourceKind.dropbox,
    SourceKind.googledrive,
  ]) {
    test('a folder on ${kind.name} opens when a connection broke', () async {
      var broken = 0;
      HttpOverrides.global = _Clients(
        () => Client((request) {
          if (broken++ == 0) throw const HttpException('Connection closed');
          final film = {
            'id': kind == SourceKind.dropbox ? 'id:film' : 'film',
            'name': 'Film.mp4',
            'size': 1000,
          };
          return Response(200, {
            'id': 'ROOT',
            'name': 'root',
            'driveType': 'personal',
            'user': {'permissionId': 'me'},
            'folder': {'childCount': 1},
            'mimeType': 'application/vnd.google-apps.folder',
            'value': [
              {...film, 'file': <String, Object>{}},
            ],
            'entries': [
              {...film, '.tag': 'file', 'path_lower': '/film.mp4'},
            ],
            'files': [
              {...film, 'size': '1000', 'mimeType': 'video/mp4'},
            ],
          });
        }),
      );
      addTearDown(() => HttpOverrides.global = null);
      final source = config(kind);
      await sources.save(source, tokens().encode());
      broken = 0;
      final page = await sources.browse(source.id, const BrowseRequest());
      expect(page.entries.single.name, 'Film.mp4');
      expect(broken, greaterThan(1));
    });
  }

  test('a server that breaks every connection is asked twice only', () async {
    await add(SourceKind.webdav);
    server.breaking = true;
    await expectLater(
      sources.resolve(const ResourceRef('source', '/media/film.mp4')),
      throwsA(
        isA<PluginException>().having(
          (e) => e.code,
          'code',
          'networkUnavailable',
        ),
      ),
    );
    expect(server.requests, 2);
  });

  test('only a connection that broke counts as one', () {
    SocketException socket(int code) =>
        SocketException('', osError: OSError('', code));
    expect(connectionBroke(const HttpException('closed')), isTrue);
    for (final reset in [32, 54, 104, 10054]) {
      expect(connectionBroke(socket(reset)), isTrue);
    }
    for (final refused in [61, 111, 10061]) {
      expect(connectionBroke(socket(refused)), isFalse);
    }
    expect(connectionBroke(const RangeStatusException('404')), isFalse);
    expect(connectionBroke(const RedirectException('', [])), isFalse);
    expect(connectionBroke(TimeoutException('')), isFalse);
    expect(connectionBroke(PluginException('notFound', '')), isFalse);
  });
}
