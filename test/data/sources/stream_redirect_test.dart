import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/data/sources/media_server_sources.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/data/sources/stream_range_reader.dart';
import 'package:openplayx/data/sources/video_cache_pool.dart';

final _data = List.generate(600 * 1024, (i) => i % 251);
const _secret = 'top-secret-token';

/// Everything a server was asked, as one text to look for secrets in.
class _Server {
  _Server(this._server, this._answer) {
    _server.listen((request) async {
      final headers = StringBuffer();
      request.headers.forEach(
        (name, values) => headers.writeln('$name: $values'),
      );
      requests.add((uri: request.uri, headers: '$headers'));
      try {
        await _answer(request);
        await request.response.close();
      } catch (_) {
        // The reader left, or the transfer broke on purpose.
      }
    });
  }

  static Future<_Server> start(
    Future<void> Function(HttpRequest request) answer,
  ) async {
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    addTearDown(() => server.close(force: true));
    return _Server(server, answer);
  }

  final HttpServer _server;
  final Future<void> Function(HttpRequest request) _answer;
  final requests = <({Uri uri, String headers})>[];
  Uri at(String path, {String host = '127.0.0.1'}) =>
      Uri.parse('http://$host:${_server.port}$path');
  String get log => requests.map((r) => '${r.uri}\n${r.headers}').join('\n');
}

Future<void> _redirect(
  HttpRequest request,
  Object location, [
  int status = 302,
]) async {
  request.response
    ..statusCode = status
    ..headers.set('location', '$location')
    ..write('Moved');
}

/// Sends the range asked for; with [breakAfter] only that many bytes of it.
Future<void> _send(HttpRequest request, {int? breakAfter}) async {
  final range = request.headers.value('range')!.substring(6).split('-');
  final start = int.parse(range[0]), end = int.parse(range[1]) + 1;
  request.response
    ..bufferOutput = false
    ..statusCode = HttpStatus.partialContent
    ..contentLength = end - start;
  if (breakAfter != null && breakAfter < end - start) {
    request.response.add(_data.sublist(start, start + breakAfter));
    await request.response.flush();
    return;
  }
  request.response.add(_data.sublist(start, end));
}

Future<List<int>> _read(Uri uri, int start, int end) async {
  final client = HttpClient();
  try {
    final request = await client.getUrl(uri);
    request.headers.set('range', 'bytes=$start-${end - 1}');
    final response = await request.close();
    return [await for (final chunk in response) ...chunk];
  } finally {
    client.close(force: true);
  }
}

void main() {
  // The binding blocks HTTP by default.
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() => HttpOverrides.global = null);

  HttpClient client() {
    final client = HttpClient();
    addTearDown(() => client.close(force: true));
    return client;
  }

  const credentials = {
    'X-Emby-Token': _secret,
    'X-Emby-Authorization': 'MediaBrowser Token="$_secret"',
    'X-Plex-Token': _secret,
    'Authorization': 'Bearer $_secret',
    'Cookie': 'session=$_secret',
    'X-Anything-Else': _secret,
  };

  Future<List<int>> range(Uri uri, [int start = 0, int? end]) async => [
    await for (final chunk in httpRangeStream(
      client: client(),
      uri: uri,
      start: start,
      end: (end ?? _data.length) - 1,
      timeout: const Duration(seconds: 5),
      headers: credentials,
    ))
      ...chunk,
  ];

  for (final kind in [SourceKind.emby, SourceKind.plex, SourceKind.jellyfin]) {
    for (final cached in [true, false]) {
      test('${kind.name}, cache ${cached ? 'on' : 'off'}: a film on another '
          'host plays, jumps and resumes without the token', () async {
        var breaks = 1;
        final other = await _Server.start(
          (r) => _send(r, breakAfter: breaks-- > 0 ? 50 * 1024 : null),
        );
        final media = await _Server.start(
          (r) => _redirect(r, other.at('/object?sign=1', host: 'localhost')),
        );
        final folder = await Directory.systemTemp.createTemp('opx-redirect-');
        final pool = VideoCachePool(directory: () async => folder);
        final http = SourceHttp(
          SourceConfig(
            id: 'server',
            kind: kind,
            name: '',
            address: '${media.at('')}',
            requestTimeoutSeconds: 5,
          ),
          _secret,
          cachePool: pool,
        );
        addTearDown(() async {
          http.close();
          await pool.close();
          await folder.delete(recursive: true);
        });
        final stream = await http.stream(
          'film/file.mkv',
          contentLength: _data.length,
          cacheVersion: cached ? 'v1' : null,
        );
        addTearDown(stream.release);
        expect(stream.playhead != null, cached);
        expect(
          await _read(stream.uri, 0, 200 * 1024),
          _data.sublist(0, 200 * 1024),
        );
        expect(
          await _read(stream.uri, 500 * 1024, 520 * 1024),
          _data.sublist(500 * 1024, 520 * 1024),
        );
        expect(breaks, lessThan(1), reason: 'A transfer broke off');
        expect(other.requests.length, greaterThan(1));
        expect(other.log, isNot(contains(_secret)));
        expect(other.log.toLowerCase(), isNot(contains('referer')));
        // The server itself still gets it, with every request.
        for (final request in media.requests) {
          expect(request.headers, contains(_secret));
        }
      });
    }
  }

  test('no header of the source reaches another host or port', () async {
    final other = await _Server.start(_send);
    for (final host in ['localhost', '127.0.0.1']) {
      for (final status in [301, 302, 303, 307, 308]) {
        final first = await _Server.start(
          (r) => _redirect(r, other.at('/object', host: host), status),
        );
        expect(await range(first.at('/film?api_key=$_secret')), _data);
      }
    }
    expect(other.requests, hasLength(10));
    expect(other.log, isNot(contains(_secret)));
  });

  test('a redirect on the same server keeps the headers', () async {
    late final _Server server;
    server = await _Server.start(
      (r) => switch (r.uri.path) {
        '/film' => _redirect(r, 'moved/film'),
        '/moved/film' => _redirect(r, server.at('/last')),
        _ => _send(r),
      },
    );
    expect(await range(server.at('/film'), 10, 20), _data.sublist(10, 20));
    expect(server.requests.map((r) => r.uri.path), [
      '/film',
      '/moved/film',
      '/last',
    ]);
    for (final request in server.requests) {
      expect(
        _secret.allMatches(request.headers),
        hasLength(credentials.length),
      );
      expect(request.headers, contains('bytes=10-19'));
    }
  });

  test('the headers do not come back with a redirect to the source', () async {
    late final _Server first, other;
    other = await _Server.start((r) => _redirect(r, first.at('/back')));
    first = await _Server.start(
      (r) => r.uri.path == '/back'
          ? _send(r)
          : _redirect(r, other.at('/', host: 'localhost')),
    );
    expect(await range(first.at('/film')), _data);
    expect(first.requests.last.uri.path, '/back');
    expect(first.requests.last.headers, isNot(contains(_secret)));
  });

  test('only the same scheme, host and port are the same origin', () {
    final film = Uri.parse('https://media.example/film');
    for (final (other, same) in [
      ('https://MEDIA.example:443/other?x=1', true),
      ('http://media.example/film', false),
      ('http://media.example:443/film', false),
      ('https://media.example:8443/film', false),
      ('https://cdn.media.example/film', false),
      ('https://media.example.evil.test/film', false),
    ]) {
      expect(sameOrigin(film, Uri.parse(other)), same, reason: other);
    }
  });

  test('a redirect that leads nowhere fails without the token', () async {
    for (final location in ['', 'file:///etc/passwd', 'http://[', '/film']) {
      final server = await _Server.start((r) => _redirect(r, location));
      Object? failure;
      try {
        await range(server.at('/film'));
      } catch (error) {
        failure = error;
      }
      expect(failure, isA<HttpException>(), reason: location);
      expect('$failure', isNot(contains(_secret)));
      expect(server.requests.length, lessThanOrEqualTo(6));
    }
  });

  test('the text of a redirect is not taken for the film', () async {
    final other = await _Server.start((r) async {
      r.response.statusCode = HttpStatus.forbidden;
      r.response.add(utf8.encode('Expired'));
    });
    final server = await _Server.start(
      (r) => _redirect(r, other.at('/gone', host: 'localhost')),
    );
    await expectLater(
      range(server.at('/film')),
      throwsA(
        isA<RangeStatusException>().having((e) => e.statusCode, 'status', 403),
      ),
    );
  });
}
