import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/configuration/source_configuration_service.dart';
import 'package:openplayx/data/remote_access/remote_config.dart';
import 'package:openplayx/data/remote_access/remote_transport.dart';
import 'package:openplayx/data/sources/file_sources.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/data/sources/video_cache_pool.dart';
import 'package:sqlite3/sqlite3.dart';

const _index = 100000;

/// What a server says of the film, whose file is in [container].
Map<String, Object> _answer(String path, String container, int length) =>
    switch (path) {
      '/Users/user/Items/film' => {
        'Id': 'film',
        'MediaType': 'Video',
        'Etag': 'of-the-item',
        'MediaSources': [
          {'Id': 'film', 'Container': container, 'Size': length},
        ],
      },
      '/Items/film/PlaybackInfo' => {
        'PlaySessionId': 'session',
        'MediaSources': [
          {
            'Id': 'film',
            'Container': container,
            'Size': length,
            'SupportsDirectPlay': true,
          },
        ],
      },
      '/library/metadata/film' => {
        'MediaContainer': {
          'Metadata': [
            {
              'ratingKey': 'film',
              'type': 'movie',
              'Media': [
                {
                  'Part': [
                    {
                      'id': 7,
                      'key': '/library/parts/7/1/file.$container',
                      'container': container,
                      'size': length,
                    },
                  ],
                },
              ],
            },
          ],
        },
      },
      _ => {},
    };

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  // The binding answers every request with 400; these talk to a real server.
  HttpOverrides.global = null;
  late Directory work;
  late VideoCachePool pool;
  late SourceConfigurationService configuration;
  late SourceManager sources;
  late HttpServer server;
  late Uint8List film;
  late List<String> ranges;
  var container = 'mp4';

  setUp(() async {
    container = 'mp4';
    ranges = [];
    Uint8List atom(String type, int size) => Uint8List(size)
      ..buffer.asByteData().setUint32(0, size)
      ..setRange(4, 8, ascii.encode(type));
    film = Uint8List.fromList([
      ...atom('ftyp', 32),
      ...atom('mdat', 6 * 1024 * 1024),
      ...atom('moov', _index),
    ]);
    server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    server.listen((request) async {
      await request.drain<void>();
      final response = request.response;
      final range = RegExp(r'^bytes=(\d+)-(\d*)$')
          .firstMatch(request.headers.value('range') ?? '');
      if (range == null) {
        response.headers.contentType = ContentType.json;
        response.write(
          jsonEncode(_answer(request.uri.path, container, film.length)),
        );
      } else {
        ranges.add(range[0]!);
        final start = int.parse(range[1]!);
        final end = int.tryParse(range[2]!) ?? film.length - 1;
        response
          ..statusCode = HttpStatus.partialContent
          ..headers.set('content-range', 'bytes $start-$end/${film.length}')
          ..contentLength = end - start + 1
          ..add(Uint8List.sublistView(film, start, end + 1));
      }
      await response.close().catchError((Object _) {});
    });
    work = await Directory.systemTemp.createTemp('opx-index-test-');
    pool = VideoCachePool(
      directory: () async => work,
      limitBytes: 64 * 1024 * 1024,
    );
    configuration = SourceConfigurationService(sqlite3.openInMemory());
    sources = SourceManager(configuration: configuration, videoCache: pool);
  });
  tearDown(() async {
    await sources.dispose();
    RemoteTransport.selectedPaths.remove('x');
    configuration.close();
    await pool.close();
    await server.close(force: true);
    await work.delete(recursive: true);
  });

  Future<bool> prepare(ResourceRef film) =>
      sources.preparePlayback(film, PlaybackPreparationCancellation());

  Future<void> add(SourceKind kind) async {
    await sources.save(
      SourceConfig(
        id: 'x',
        kind: kind,
        name: kind.name,
        address: 'http://127.0.0.1:${server.port}',
        userId: kind == SourceKind.plex ? '' : 'user',
      ),
      'token',
    );
    await sources.warmUp();
    ranges.clear();
  }

  for (final (kind, id) in const [
    (SourceKind.jellyfin, 'film'),
    (SourceKind.jellyfin, 'version:film:film'),
    (SourceKind.emby, 'film'),
    (SourceKind.plex, '/library/metadata/film'),
    (SourceKind.plex, 'part:film:0:0:/library/parts/7/1/file.mp4'),
  ]) {
    test('${kind.name}: the index of $id is read ahead of playback', () async {
      final ref = ResourceRef('x', id);
      await add(kind);
      expect(await prepare(ref), isFalse, reason: 'Nothing to gain here');
      expect(ranges, isEmpty);

      RemoteTransport.selectPath('x', false);
      expect(await prepare(ref), isTrue);
      expect(ranges, isNotEmpty);

      final stream = await sources.resolve(ref);
      addTearDown(stream.release);
      ranges.clear();
      final client = HttpClient();
      addTearDown(() => client.close(force: true));
      final request = await client.getUrl(stream.uri);
      final start = film.length - _index;
      request.headers.set('range', 'bytes=$start-${film.length - 1}');
      final response = await request.close();
      expect(response.statusCode, HttpStatus.partialContent);
      expect(
        await response.expand((part) => part).toList(),
        film.sublist(start),
      );
      expect(ranges, isEmpty, reason: 'The index is on disk');
    });
  }

  for (final (kind, id) in const [
    (SourceKind.jellyfin, 'film'),
    (SourceKind.plex, '/library/metadata/film'),
  ]) {
    test('${kind.name}: other formats are left alone', () async {
      container = 'mkv';
      await add(kind);
      RemoteTransport.selectPath('x', false);
      await prepare(ResourceRef('x', id));
      expect(ranges, isEmpty);
    });
  }

  test('SMB prepares wherever it is not on this network', () {
    SmbPlugin smb(String host, [RemoteAccessConfig? remote]) {
      final plugin = SmbPlugin(
        SourceConfig(
          id: 'x',
          kind: SourceKind.smb,
          name: 'SMB',
          address: 'smb://$host/share',
          remoteAccess: remote,
        ),
        '',
      );
      addTearDown(plugin.dispose);
      return plugin;
    }

    expect(smb('192.168.1.2').preparesPlayback, isFalse);
    expect(smb('nas.example.com').preparesPlayback, isTrue);
    expect(
      smb(
        '192.168.1.2',
        const RemoteAccessConfig(
          proxy: 'smb',
          remotePort: 18000,
          credential: {},
          outbound: {},
        ),
      ).preparesPlayback,
      isTrue,
    );
  });
}
