// A server that limits requests (HTTP 429, 503) just when a film is opened:
// the source waits as it does during the playback (OPENP-408).
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/playback/playback_launcher.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/configuration/source_configuration_service.dart';
import 'package:openplayx/data/sources/cloud_oauth.dart';
import 'package:openplayx/data/sources/onedrive_source.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/data/sources/video_cache_pool.dart';
import 'package:sqlite3/sqlite3.dart';

import 'cloud_sources_test.dart' show Client, Response;

final _film = List.generate(300 * 1024, (i) => i % 251);
const _ref = ResourceRef('s', '/media/film.mp4');

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  // The binding answers every request with 400; these talk to real servers.
  HttpOverrides.global = null;
  late HttpServer server;
  late SourceManager sources;

  /// Requests for the film as "method range", and how many are refused first.
  final asked = <String>[];
  late int refusals;
  late String? wait;
  late int status;

  setUp(() async {
    asked.clear();
    refusals = 1;
    wait = null;
    status = HttpStatus.tooManyRequests;
    server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    addTearDown(() => server.close(force: true));
    server.listen((request) async {
      final response = request.response;
      try {
        final body = await utf8.decoder.bind(request).join();
        if (request.uri.path == '/desc.xml') {
          response.write(
            '<root xmlns="urn:schemas-upnp-org:device-1-0"><device>'
            '<serviceList><service><serviceType>'
            'urn:schemas-upnp-org:service:ContentDirectory:1</serviceType>'
            '<controlURL>/control</controlURL></service></serviceList>'
            '</device></root>',
          );
        } else if (body.contains('BrowseMetadata')) {
          final item = const HtmlEscape().convert(
            '<DIDL-Lite xmlns:dc="http://purl.org/dc/elements/1.1/">'
            '<item id="film"><dc:title>film.mp4</dc:title>'
            '<res protocolInfo="http-get:*:video/mp4:*" '
            'size="${_film.length}">http://127.0.0.1:${server.port}'
            '/media/film.mp4</res></item></DIDL-Lite>',
          );
          response.write(
            '<s:Envelope xmlns:s="http://schemas.xmlsoap.org/soap/envelope/">'
            '<s:Body><u:BrowseResponse '
            'xmlns:u="urn:schemas-upnp-org:service:ContentDirectory:1">'
            '<Result>$item</Result><NumberReturned>1</NumberReturned>'
            '<TotalMatches>1</TotalMatches></u:BrowseResponse></s:Body>'
            '</s:Envelope>',
          );
        } else {
          final range = request.headers.value('range');
          asked.add('${request.method} $range');
          if (refusals > 0) {
            refusals--;
            response.statusCode = status;
            if (wait != null) response.headers.set('retry-after', wait!);
          } else {
            final bounds = RegExp(r'(\d+)-(\d*)').firstMatch(range ?? '0-')!;
            final start = int.parse(bounds[1]!);
            final end = bounds[2]!.isEmpty
                ? _film.length
                : int.parse(bounds[2]!) + 1;
            response.headers
              ..set('accept-ranges', 'bytes')
              ..set('etag', '"v1"');
            if (range != null) {
              response.statusCode = HttpStatus.partialContent;
              response.headers.set(
                'content-range',
                'bytes $start-${end - 1}/${_film.length}',
              );
            }
            response.contentLength = end - start;
            if (request.method != 'HEAD') {
              response.add(_film.sublist(start, end));
            }
          }
        }
        await response.close();
      } catch (_) {
        // The App gave this connection up.
      }
    });
    final directory = await Directory.systemTemp.createTemp('opx-limited-');
    addTearDown(() => directory.delete(recursive: true));
    final pool = VideoCachePool(
      directory: () async => directory,
      limitBytes: 64 * 1024 * 1024,
    );
    addTearDown(pool.close);
    final service = SourceConfigurationService(sqlite3.openInMemory());
    addTearDown(service.close);
    sources = SourceManager(configuration: service, videoCache: pool);
    addTearDown(sources.dispose);
  });

  Future<void> save(SourceKind kind, {int timeout = 30}) => sources.save(
    SourceConfig(
      id: 's',
      kind: kind,
      name: 's',
      address:
          'http://127.0.0.1:${server.port}'
          '${kind == SourceKind.dlna ? '/desc.xml' : '/media'}',
      requestTimeoutSeconds: timeout,
    ),
    '',
  );

  ResourceRef ref(SourceKind kind) =>
      kind == SourceKind.dlna ? const ResourceRef('s', 'i:film') : _ref;

  final limited = throwsA(
    isA<PluginException>().having((e) => e.code, 'code', 'rateLimited'),
  );

  for (final kind in [SourceKind.webdav, SourceKind.s3, SourceKind.dlna]) {
    group(kind.name, () {
      // DLNA asks with HEAD and, when that is refused, with GET.
      final each = kind == SourceKind.dlna ? 2 : 1;

      test('waits as long as the server asks', () async {
        await save(kind);
        refusals = each;
        wait = '1';
        final clock = Stopwatch()..start();
        final stream = await sources.resolve(ref(kind));
        addTearDown(stream.release);
        expect(clock.elapsed, greaterThan(const Duration(milliseconds: 900)));
        expect(asked, hasLength(each + 1));
        // With the cache and its read-ahead, as without the limit.
        expect(stream.playhead, isNotNull);
      });

      test('503 without a wait is asked again', () async {
        await save(kind);
        refusals = each;
        status = HttpStatus.serviceUnavailable;
        final stream = await sources.resolve(ref(kind));
        addTearDown(stream.release);
        expect(asked, hasLength(each + 1));
      });

      test('a lasting limit is reported as such', () async {
        await save(kind);
        refusals = 1000;
        await expectLater(sources.resolve(ref(kind)), limited);
        expect(asked, hasLength(4 * each));
      });

      test('a longer wait than there is time for is not begun', () async {
        await save(kind, timeout: 10);
        refusals = 1000;
        wait = '8';
        final clock = Stopwatch()..start();
        await expectLater(sources.resolve(ref(kind)), limited);
        expect(clock.elapsed, lessThan(const Duration(seconds: 2)));
        expect(asked, hasLength(each));
      });

      test('the wait ends when the viewer leaves', () async {
        await save(kind);
        refusals = 1000;
        wait = '10';
        var wanted = true;
        final clock = Stopwatch()..start();
        final selection = PlaybackLauncher(sources)
            .select(ref(kind), 'film.mp4', wanted: () => wanted);
        await Future<void>.delayed(const Duration(milliseconds: 500));
        expect(asked, hasLength(each));
        wanted = false;
        expect(await selection, isNull);
        expect(clock.elapsed, lessThan(const Duration(seconds: 2)));
        expect(asked, hasLength(each));
      });
    });
  }

  test(
    'nothing more is asked when the viewer leaves at the very end',
    () async {
      await save(SourceKind.s3);
      refusals = 1000;
      // The first wait takes 200 ms, and is looked at every 100 ms.
      final clock = Stopwatch();
      final selection = await PlaybackLauncher(sources).select(
        _ref,
        'film.mp4',
        wanted: () {
          clock.start();
          return clock.elapsed < const Duration(milliseconds: 150);
        },
      );
      expect(selection, isNull);
      expect(asked, hasLength(1));
    },
  );

  test('a listing does not wait', () async {
    await save(SourceKind.s3);
    refusals = 1000;
    await expectLater(
      sources.browse(
        's',
        const BrowseRequest(node: ResourceRef('s', '/media')),
      ),
      limited,
    );
    expect(asked, hasLength(1));
  });

  for (final kind in SourceKind.values.where((kind) => kind.oauth)) {
    group(kind.name, () {
      final reads = <DateTime>[];
      late int refused;
      late String? after;

      setUp(() async {
        reads.clear();
        refused = 1;
        after = null;
        Response content() {
          reads.add(DateTime.now());
          if (reads.length <= refused) {
            return Response(
              429,
              {'error': 'limited'},
              headers: {'retry-after': ?after},
            );
          }
          return Response(
            206,
            [1],
            raw: true,
            headers: {
              'content-range': 'bytes 0-0/${_film.length}',
              'etag': '"v1"',
            },
          );
        }

        HttpOverrides.global = _Overrides((request) {
          final uri = request.uri as Uri;
          if (uri.host == 'content.test' ||
              uri.queryParameters['alt'] == 'media') {
            return content();
          }
          if (uri.path.endsWith('/get_temporary_link')) {
            return Response(200, {'link': 'https://content.test/film'});
          }
          if (uri.path.endsWith('/me/drive')) {
            return Response(200, {'id': 'D', 'driveType': 'personal'});
          }
          if (uri.path.endsWith('/about')) {
            return Response(200, {
              'user': {'permissionId': 'U', 'emailAddress': 'u'},
            });
          }
          final root =
              uri.path.endsWith('/root') ||
              uri.path.endsWith('/ROOT') ||
              kind == SourceKind.dropbox && '${request.body}'.contains('""');
          return Response(200, {
            'id': root
                ? 'ROOT'
                : kind == SourceKind.dropbox
                ? 'id:FILM'
                : 'FILM',
            '.tag': root ? 'folder' : 'file',
            'name': root ? 'root' : 'film.mp4',
            'path_lower': root ? '' : '/film.mp4',
            'mimeType': root
                ? 'application/vnd.google-apps.folder'
                : 'video/mp4',
            'trashed': false,
            if (root) 'folder': const <String, Object?>{},
            if (!root) ...{
              'size': kind == SourceKind.googledrive
                  ? '${_film.length}'
                  : _film.length,
              'parents': ['ROOT'],
              'parentReference': {'driveId': 'D', 'id': 'ROOT'},
              '@microsoft.graph.downloadUrl': 'https://content.test/film',
            },
          });
        });
        addTearDown(() => HttpOverrides.global = null);
        await sources.save(
          SourceConfig(
            id: 's',
            kind: kind,
            name: 's',
            address: '${kind.name}://account',
          ),
          CloudTokens(
            'access',
            'refresh',
            DateTime.now().add(const Duration(hours: 1)),
          ).encode(),
        );
      });

      final film = ResourceRef('s', switch (kind) {
        SourceKind.onedrive => OneDriveSource.identity('D', 'FILM'),
        SourceKind.dropbox => 'id:FILM',
        _ => 'FILM',
      });

      test('waits as long as the service asks', () async {
        after = '1';
        final stream = await sources.resolve(film);
        addTearDown(stream.release);
        expect(reads, hasLength(2));
        expect(
          reads.last.difference(reads.first),
          greaterThan(const Duration(milliseconds: 900)),
        );
        expect(stream.playhead, isNotNull);
      });

      test('a lasting limit is reported as such', () async {
        refused = 1000;
        await expectLater(sources.resolve(film), limited);
        expect(reads, hasLength(4));
      });

      test('a longer wait than there is time for is not begun', () async {
        refused = 1000;
        after = '20';
        await expectLater(sources.resolve(film), limited);
        expect(reads, hasLength(1));
      });
    });
  }
}

class _Overrides extends HttpOverrides {
  _Overrides(this.answer);
  final Response Function(dynamic request) answer;
  @override
  HttpClient createHttpClient(SecurityContext? context) => Client(answer);
}
