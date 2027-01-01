import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/core/diagnostics/playback_startup.dart';
import 'package:openplayx/data/configuration/source_configuration_service.dart';
import 'package:openplayx/data/remote_access/remote_config.dart';
import 'package:openplayx/data/remote_access/remote_transport.dart';
import 'package:openplayx/data/sources/network_file_sources.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/data/sources/video_cache_pool.dart';
import 'package:openplayx/l10n/l10n.dart';
import 'package:sqlite3/sqlite3.dart';

const _relay = RemoteAccessConfig(
  proxy: 'dav',
  remotePort: 18000,
  credential: {'uuid': '11111111-1111-4111-8111-111111111111'},
  outbound: {
    'type': 'vless',
    'server': 'relay.test',
    'server_port': 443,
    'tls': {'enabled': true, 'server_name': 'relay.test'},
  },
  managedSession: {'spaceId': 's', 'nodeId': 'n', 'serviceId': 'dav'},
);

Matcher _fails(String code) =>
    throwsA(isA<PluginException>().having((e) => e.code, 'code', code));

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  // The binding answers every request with 400; these talk to real servers.
  HttpOverrides.global = null;
  late VideoCachePool pool;
  late SourceConfigurationService service;
  late SourceManager sources;
  final log = <String>[];

  setUp(() async {
    log.clear();
    final directory = await Directory.systemTemp.createTemp('opx-dav-s3-');
    addTearDown(() => directory.delete(recursive: true));
    pool = VideoCachePool(
      directory: () async => directory,
      limitBytes: 64 * 1024 * 1024,
    );
    addTearDown(pool.close);
    service = SourceConfigurationService(sqlite3.openInMemory());
    addTearDown(service.close);
    sources = SourceManager(configuration: service, videoCache: pool);
    addTearDown(sources.dispose);
  });

  Future<HttpServer> serve(
    FutureOr<void> Function(HttpRequest request) handler,
  ) async {
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    addTearDown(() => server.close(force: true));
    server.listen((request) async {
      log.add('${request.method} ${request.uri}');
      try {
        await handler(request);
        await request.response.close();
      } catch (_) {
        // The client left.
      }
    });
    return server;
  }

  /// Answers [request] for [payload] with ranges.
  void range(HttpRequest request, List<int> payload, {String? etag = '"v"'}) {
    final asked = RegExp(r'bytes=(\d+)-(\d*)')
        .firstMatch(request.headers.value('range') ?? 'bytes=0-')!;
    final start = int.parse(asked[1]!);
    final end = asked[2]!.isEmpty
        ? payload.length - 1
        : int.parse(asked[2]!).clamp(start, payload.length - 1);
    if (etag != null) request.response.headers.set('etag', etag);
    request.response
      ..statusCode = 206
      ..headers.set('content-range', 'bytes $start-$end/${payload.length}')
      ..contentLength = end - start + 1
      ..add(payload.sublist(start, end + 1));
  }

  void add(SourceKind kind, String address, {String username = ''}) =>
      service.save(
        SourceConfig(
          id: 'x',
          kind: kind,
          name: 'X',
          address: address,
          username: username,
        ),
        secret: username.isEmpty ? null : 'secret',
        expectedRevision: 0,
      );

  Future<(int, List<int>)> get(Uri uri, String range) async {
    final client = HttpClient();
    try {
      final request = await client.getUrl(uri);
      request.headers.set('range', range);
      final response = await request.close();
      return (response.statusCode, await response.expand((c) => c).toList());
    } finally {
      client.close(force: true);
    }
  }

  final payload = Uint8List.fromList(List.generate(300000, (i) => i % 251));

  test('playback over a managed Relay keeps reading ahead', () async {
    final server = await serve((r) => range(r, payload));
    final plugin = WebDavPlugin(
      const SourceConfig(
        id: 'x',
        kind: SourceKind.webdav,
        name: 'X',
        address: 'http://remote.invalid/dav',
        remote: SourceRemote(proxy: 'dav'),
        remoteAccess: _relay,
      ),
      '',
      cachePool: pool,
      remoteConnection: (c) async => RemotePathLease(
        Uri.parse(c.address),
        loopbackPort: server.port,
        onClose: () {},
      ),
    );
    addTearDown(plugin.dispose);
    final stream = await plugin.resolve(
      const ResolveRequest(ResourceRef('x', '/dav/a.mkv')),
      CallContext.forInstance('x'),
    );
    addTearDown(stream.release);
    expect(stream.playhead, isNotNull);
  });

  test('a new owner of a stream keeps every field', () async {
    var released = 0;
    final stream = PlayableStream(
      Uri.parse('http://127.0.0.1/a'),
      fallback: () async => throw StateError('unused'),
      lighter: (_) async => throw StateError('unused'),
      playbackMethod: 'DirectPlay',
      progress: (_, _, {required paused, required completed}) async {},
      playhead: (_, _, {required paused}) {},
    );
    final wrapped = stream.withRelease(() async => released++);
    expect(wrapped.uri, stream.uri);
    expect(wrapped.fallback, stream.fallback);
    expect(wrapped.lighter, stream.lighter);
    expect(wrapped.playbackMethod, stream.playbackMethod);
    expect(wrapped.progress, stream.progress);
    expect(wrapped.playhead, stream.playhead);
    expect(wrapped.chapters, stream.chapters);
    await wrapped.release();
    expect(released, 1);
  });

  test(
    'a link to another host is cached and renewed once it expires',
    () async {
      var links = 0, valid = '';
      final credentials = <String?>[];
      final cdn = await serve((r) {
        credentials.add(r.headers.value('authorization'));
        if (r.uri.queryParameters['t'] != valid) {
          r.response.statusCode = 403;
          return;
        }
        range(r, payload);
      });
      final dav = await serve((r) {
        valid = '${++links}';
        r.response
          ..statusCode = 302
          ..headers.set('location', 'http://127.0.0.1:${cdn.port}/f?t=$valid');
      });
      add(SourceKind.webdav, 'http://127.0.0.1:${dav.port}', username: 'me');
      final stream = await sources.resolve(const ResourceRef('x', '/a.mkv'));
      addTearDown(stream.release);
      expect(stream.playhead, isNotNull, reason: 'cached and read ahead');
      final (first, start) = await get(stream.uri, 'bytes=0-999');
      expect(first, 206);
      expect(start, payload.sublist(0, 1000));
      valid = 'expired';
      final (later, middle) = await get(stream.uri, 'bytes=290000-290999');
      expect(later, 206);
      expect(middle, payload.sublist(290000, 291000));
      expect(links, 2);
      // Another link to the same version finds the same cache.
      final requests = log.length;
      final again = await sources.resolve(const ResourceRef('x', '/a.mkv'));
      addTearDown(again.release);
      final resolved = log.length;
      expect(resolved - requests, 2, reason: 'redirect and one byte');
      await get(again.uri, 'bytes=0-999');
      expect(log.length, resolved);
      expect(credentials, everyElement(isNull));
    },
  );

  test('a renewed link to another version of the film is refused', () async {
    for (final (etag, modified, same) in [
      ('"v2"', null, false),
      (null, null, false),
      ('"v2"', 'Thu, 31 Dec 2026 07:00:00 GMT', false),
      // A mirror with tags of its own.
      ('"v2"', 'Wed, 30 Dec 2026 07:00:00 GMT', true),
    ]) {
      var links = 0;
      final cdn = await serve((r) {
        final link = int.parse(r.uri.queryParameters['t']!);
        if (link != links) {
          r.response.statusCode = 403;
          return;
        }
        final first = link == 1;
        final date = first && modified != null
            ? 'Wed, 30 Dec 2026 07:00:00 GMT'
            : modified;
        // Headers first: they are fixed once the body is added.
        if (date != null) r.response.headers.set('last-modified', date);
        range(r, payload, etag: first ? '"v1"' : etag);
      });
      final dav = await serve(
        (r) => r.response
          ..statusCode = 302
          ..headers.set('location', 'http://127.0.0.1:${cdn.port}/f?t=$links'),
      );
      final plugin = WebDavPlugin(
        SourceConfig(
          id: 'x',
          kind: SourceKind.webdav,
          name: 'X',
          address: 'http://127.0.0.1:${dav.port}',
        ),
        '',
        cachePool: pool,
      );
      links = 1;
      final media = (await plugin.locate('/a.mkv'))!;
      final first = await media.open();
      expect(await first.read(1000), payload.sublist(0, 1000));
      await first.close();
      links = 2;
      // A transfer of its own, which meets the expired link.
      final reader = await media.open();
      await reader.setPosition(290000);
      if (same) {
        expect(await reader.read(1000), payload.sublist(290000, 291000));
      } else {
        await expectLater(
          reader.read(1000),
          throwsA(isA<HttpException>()),
          reason: '$etag, $modified',
        );
      }
      await reader.close();
      await plugin.dispose();
    }
  });

  test('a small file is read from another host without credentials', () async {
    final credentials = <String?>[];
    final cdn = await serve((r) {
      credentials.add(r.headers.value('authorization'));
      r.response.write('subtitle');
    });
    final asked = <String?>[];
    final dav = await serve((r) {
      asked.add(r.headers.value('authorization'));
      r.response
        ..statusCode = 302
        ..headers.set('location', 'http://127.0.0.1:${cdn.port}/a.srt?t=1');
    });
    add(SourceKind.webdav, 'http://127.0.0.1:${dav.port}', username: 'me');
    final bytes = await sources.readAttachment(
      const ResourceRef('x', '/a.srt'),
    );
    expect(utf8.decode(bytes), 'subtitle');
    expect(asked, [isNotNull]);
    expect(credentials, [isNull]);
  });

  test('a remote source names the reason for refusing another host', () async {
    final server = await serve(
      (r) => r.response
        ..statusCode = 302
        ..headers.set('location', 'https://cdn.example/f'),
    );
    final plugin = WebDavPlugin(
      const SourceConfig(
        id: 'x',
        kind: SourceKind.webdav,
        name: 'X',
        address: 'http://remote.invalid/dav',
        remote: SourceRemote(proxy: 'dav'),
        remoteAccess: _relay,
      ),
      '',
      cachePool: pool,
      remoteConnection: (c) async => RemotePathLease(
        Uri.parse(c.address),
        loopbackPort: server.port,
        onClose: () {},
      ),
    );
    addTearDown(plugin.dispose);
    await expectLater(
      plugin.locate('/dav/a.mkv'),
      throwsA(
        isA<PluginException>()
            .having((e) => e.code, 'code', 'permissionDenied')
            .having(
              (e) => e.message,
              'message',
              appStrings.errRemoteRedirectElsewhere,
            ),
      ),
    );
  });

  for (final kind in [SourceKind.webdav, SourceKind.s3]) {
    test(
      '${kind.name}: a server without ranges does not send the film first',
      () async {
        final sent = Completer<void>();
        var chunks = 0;
        void end([Object? _]) {
          if (!sent.isCompleted) sent.complete();
        }

        addTearDown(end);
        final server = await serve((r) async {
          r.response.bufferOutput = false;
          unawaited(r.response.done.then(end, onError: end));
          // Far more than the test would wait for.
          while (!sent.isCompleted && chunks < 100000) {
            chunks++;
            r.response.add(Uint8List(64 * 1024));
            await r.response.flush();
            await Future<void>.delayed(const Duration(milliseconds: 1));
          }
        });
        add(kind, 'http://127.0.0.1:${server.port}/b');
        final stream = await sources
            .resolve(const ResourceRef('x', '/b/a.mkv'))
            .timeout(const Duration(seconds: 5));
        await stream.release();
      },
    );

    test('${kind.name}: refusals keep their meaning', () async {
      var status = 0;
      var body = '';
      final server = await serve((r) {
        r.response.statusCode = status;
        r.response.write(body);
      });
      add(kind, 'http://127.0.0.1:${server.port}/b');
      Future<void> refused(int code, String expected) async {
        status = code;
        await expectLater(
          sources.resolve(const ResourceRef('x', '/b/a.mkv')),
          _fails(expected),
          reason: 'play $code',
        );
        await expectLater(
          sources.browse('x', const BrowseRequest()),
          _fails(expected),
          reason: 'browse $code',
        );
      }

      await refused(401, 'authRequired');
      await refused(403, 'permissionDenied');
      await refused(404, 'notFound');
      await refused(429, 'rateLimited');
      await refused(503, 'rateLimited');
      await refused(500, 'networkUnavailable');
      if (kind == SourceKind.s3) {
        body = '<Error><Code>SignatureDoesNotMatch</Code></Error>';
        await refused(403, 'authRequired');
      }
    });
  }

  // What Apache, Nextcloud and others send with a refusal; the HTTP client
  // answers such a challenge by itself.
  for (final scheme in ['Basic', 'Digest']) {
    test('webdav: a refused $scheme sign-in ends at once', () async {
      var nonce = 0;
      final server = await serve((r) {
        r.response
          ..statusCode = 401
          ..headers.set(
            'www-authenticate',
            scheme == 'Basic'
                ? 'Basic realm="files"'
                : 'Digest realm="files", nonce="n${nonce++}", qop="auth"',
          );
      });
      add(
        SourceKind.webdav,
        'http://127.0.0.1:${server.port}/b',
        username: 'me',
      );
      await expectLater(
        sources.browse('x', const BrowseRequest()),
        _fails('authRequired'),
      );
      await expectLater(
        sources.resolve(const ResourceRef('x', '/b/a.mkv')),
        _fails('authRequired'),
      );
      expect(log.length, lessThan(12));
    });
  }

  test('webdav: a Digest server opens, also after it forgot its nonce', () async {
    var nonce = 0;
    final server = await serve((r) async {
      await r.drain<void>();
      final sent = r.headers.value('authorization') ?? '';
      if (!sent.startsWith('Digest') || !sent.contains('nonce="n$nonce"')) {
        r.response
          ..statusCode = 401
          ..headers.set(
            'www-authenticate',
            'Digest realm="files", nonce="n$nonce", qop="auth"',
          );
        return;
      }
      r.response
        ..statusCode = 207
        ..write(
          '<d:multistatus xmlns:d="DAV:"><d:response><d:href>/b/a.mkv</d:href>'
          '<d:propstat><d:prop><d:getcontentlength>5</d:getcontentlength>'
          '</d:prop><d:status>HTTP/1.1 200 OK</d:status></d:propstat>'
          '</d:response></d:multistatus>',
        );
    });
    add(SourceKind.webdav, 'http://127.0.0.1:${server.port}/b', username: 'me');
    for (var round = 0; round < 3; round++) {
      final page = await sources.browse('x', const BrowseRequest());
      expect(page.entries.single.name, 'a.mkv');
      nonce++;
    }
  });

  for (final kind in [SourceKind.webdav, SourceKind.s3]) {
    test('${kind.name}: the start of playback is measured', () async {
      final server = await serve((r) => range(r, payload));
      add(kind, 'http://127.0.0.1:${server.port}/b');
      final startup = PlaybackStartup(emit: (_, _) {});
      addTearDown(() => startup.finish('cancelled'));
      final stream = await runZoned(
        () => sources.resolve(const ResourceRef('x', '/b/a.mkv')),
        zoneValues: {PlaybackStartup.zoneKey: startup},
      );
      addTearDown(stream.release);
      await get(stream.uri, 'bytes=0-999');
      expect(startup.properties['source_read_bytes'], greaterThan(0));
      expect(startup.properties['cache_status'], 'miss');
    });
  }

  String s3Page(int page, {required bool truncated, bool token = true}) =>
      '<ListBucketResult><IsTruncated>$truncated</IsTruncated>'
      '${truncated && token ? '<NextContinuationToken>${page + 1}</NextContinuationToken>' : ''}'
      '<Contents><Key>E${page + 1}.mkv</Key><Size>1</Size></Contents>'
      '</ListBucketResult>';

  test('S3 lists every page of a folder, in natural order', () async {
    final server = await serve((r) {
      final page = int.parse(
        r.uri.queryParameters['continuation-token'] ?? '0',
      );
      r.response.write(s3Page(page, truncated: page < 29));
    });
    add(SourceKind.s3, 'http://127.0.0.1:${server.port}/b');
    final first = await sources.browse('x', const BrowseRequest(limit: 12));
    expect(first.entries.map((e) => e.name), [
      for (var i = 1; i <= 12; i++) 'E$i.mkv',
    ]);
    final requests = log.length;
    final rest = await sources.browse(
      'x',
      const BrowseRequest(offset: 12, limit: 200),
    );
    expect(first.entries.length + rest.entries.length, 30);
    expect(log.length, requests, reason: 'later pages come from memory');
  });

  test('S3 never passes a part of a folder off as the whole', () async {
    var token = false;
    final server = await serve((r) {
      final page = int.parse(
        r.uri.queryParameters['continuation-token'] ?? '0',
      );
      r.response.write(s3Page(page, truncated: true, token: token));
    });
    add(SourceKind.s3, 'http://127.0.0.1:${server.port}/b');
    await expectLater(
      sources.browse('x', const BrowseRequest()),
      _fails('invalidMetadata'),
    );
    token = true;
    final limit = S3Plugin.maxPages;
    S3Plugin.maxPages = 5;
    addTearDown(() => S3Plugin.maxPages = limit);
    await expectLater(
      sources.browse('x', const BrowseRequest()),
      _fails('quotaExceeded'),
    );
  });

  test('S3 signs every read anew', () async {
    final server = await serve((r) => range(r, payload));
    add(SourceKind.s3, 'http://127.0.0.1:${server.port}/b', username: 'key');
    final stream = await sources.resolve(const ResourceRef('x', '/b/a.mkv'));
    addTearDown(stream.release);
    // Signatures name the second.
    await Future<void>.delayed(const Duration(milliseconds: 1100));
    await get(stream.uri, 'bytes=0-999');
    final dates = {
      for (final line in log)
        Uri.parse(line.split(' ').last).queryParameters['X-Amz-Date'],
    };
    expect(dates, hasLength(2));
    expect(dates, isNot(contains(null)));
  });

  String multistatus(Iterable<String> names) =>
      '<d:multistatus xmlns:d="DAV:">'
      '${[for (final n in names) '<d:response><d:href>$n</d:href></d:response>'].join()}'
      '</d:multistatus>';

  test('WebDAV follows the Link of a listing that was cut short', () async {
    final server = await serve((r) async {
      await r.drain<void>();
      final marker = r.uri.queryParameters['mk'];
      r.response.statusCode = 207;
      if (marker != '2') {
        // Jianguoyun encodes the path of its links twice.
        r.response.headers.set(
          'link',
          '<http://127.0.0.1:${r.connectionInfo!.localPort}'
              '/dav/%25E4%25B8%25AD%2520a?mk=${marker == null ? 1 : 2}>; '
              'rel="next"',
        );
      }
      r.response.write(
        multistatus([
          '/dav/%E4%B8%AD%20a/',
          '/dav/%E4%B8%AD%20a/E${marker ?? 0}.mkv',
        ]),
      );
    });
    add(SourceKind.webdav, 'http://127.0.0.1:${server.port}/dav');
    final page = await sources.browse(
      'x',
      const BrowseRequest(node: ResourceRef('x', '/dav/中 a')),
    );
    expect(page.entries.map((e) => e.name), ['E0.mkv', 'E1.mkv', 'E2.mkv']);
    expect(log.map((l) => Uri.parse(l.split(' ').last).path).toSet(), {
      '/dav/%E4%B8%AD%20a/',
    });
  });

  test('WebDAV refuses a next page that repeats or lies elsewhere', () async {
    var link = '<?mk=1>; rel=next';
    final server = await serve((r) async {
      await r.drain<void>();
      r.response
        ..statusCode = 207
        ..headers.set('link', link)
        ..write(multistatus(['/dav/a.mkv']));
    });
    add(SourceKind.webdav, 'http://127.0.0.1:${server.port}/dav');
    await expectLater(
      sources.browse('x', const BrowseRequest()),
      _fails('invalidMetadata'),
    );
    link = '<http://other.invalid/dav?mk=1>; rel="next"';
    await expectLater(
      sources.browse('x', const BrowseRequest()),
      _fails('permissionDenied'),
    );
    link = '</help>; rel="help"';
    expect(
      (await sources.browse('x', const BrowseRequest())).entries,
      hasLength(1),
    );
  });

  test('a large WebDAV listing is complete and sorted', () async {
    final server = await serve((r) async {
      await r.drain<void>();
      r.response
        ..statusCode = 207
        ..write(multistatus([for (var i = 6000; i > 0; i--) '/dav/$i.mkv']));
    });
    add(SourceKind.webdav, 'http://127.0.0.1:${server.port}/dav');
    final page = await sources.browse('x', const BrowseRequest(limit: 200));
    expect(page.entries.first.name, '1.mkv');
    expect(page.entries.last.name, '200.mkv');
    expect(page.nextOffset, 200);
  });

  for (final kind in [SourceKind.webdav, SourceKind.s3]) {
    test(
      '${kind.name}: the index of an MP4 is read ahead of playback',
      () async {
        Uint8List atom(String type, int size) => Uint8List(size)
          ..buffer.asByteData().setUint32(0, size)
          ..setRange(4, 8, ascii.encode(type));
        final film = Uint8List.fromList([
          ...atom('ftyp', 32),
          ...atom('mdat', 6 * 1024 * 1024),
          ...atom('moov', 100000),
        ]);
        final server = await serve((r) => range(r, film));
        add(kind, 'http://127.0.0.1:${server.port}/b');
        const film4 = ResourceRef('x', '/b/a.mp4');
        await sources.warmUp();
        // On this network there is nothing to gain.
        expect(
          await sources.preparePlayback(
            film4,
            PlaybackPreparationCancellation(),
          ),
          isFalse,
        );
        expect(log, isEmpty);

        RemoteTransport.selectedPaths['x'] = (false, DateTime.now());
        addTearDown(() => RemoteTransport.selectedPaths.remove('x'));
        expect(
          await sources.preparePlayback(
            film4,
            PlaybackPreparationCancellation(),
          ),
          isTrue,
        );
        final stream = await sources.resolve(film4);
        addTearDown(stream.release);
        final requests = log.length;
        final start = film.length - 100000;
        final (status, index) = await get(
          stream.uri,
          'bytes=$start-${film.length - 1}',
        );
        expect(status, 206);
        expect(index, film.sublist(start));
        expect(log.length, requests, reason: 'the index is on disk');
      },
    );
  }

  test('leaving the page ends the preparation', () async {
    final asked = Completer<void>();
    final server = await serve((r) async {
      if (r.headers.value('range') == 'bytes=0-0') {
        range(r, payload);
        return;
      }
      // Never sends anything.
      asked.complete();
      await Completer<void>().future;
    });
    add(SourceKind.webdav, 'http://127.0.0.1:${server.port}/b');
    await sources.warmUp();
    RemoteTransport.selectedPaths['x'] = (false, DateTime.now());
    addTearDown(() => RemoteTransport.selectedPaths.remove('x'));
    final cancellation = PlaybackPreparationCancellation();
    final preparing = sources.preparePlayback(
      const ResourceRef('x', '/b/a.mp4'),
      cancellation,
    );
    await asked.future;
    cancellation.cancel();
    await preparing.timeout(const Duration(seconds: 5));
  });
}
