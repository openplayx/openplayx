import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/sources/media_server_sources.dart';
import 'package:openplayx/data/sources/source_config.dart';

/// A server tells what a stream plays although nothing was listed or scanned
/// before (OPENP-471).
void main() {
  late HttpServer server;
  late List<String> requests;
  late bool seriesGone;

  Map<String, Object?> mediaBrowser(String path) => switch (path) {
    '/Users/user/Items/e2' => {
      'Id': 'e2',
      'Type': 'Episode',
      'MediaType': 'Video',
      'Name': 'Second Part',
      'SeriesName': 'Show',
      'SeriesId': 's',
      'ParentIndexNumber': 1,
      'IndexNumber': 2,
      'ProviderIds': {'Tmdb': '62086'},
      'MediaSources': [
        {'Id': 'e2', 'Container': 'mkv'},
      ],
    },
    '/Users/user/Items/s' => {
      'Id': 's',
      'Type': 'Series',
      'Name': 'Show',
      'ProviderIds': {'Tmdb': '1396'},
    },
    '/Users/user/Items/m' => {
      'Id': 'm',
      'Type': 'Movie',
      'MediaType': 'Video',
      'Name': 'Film',
      'ProviderIds': {'Tmdb': '27205'},
      'MediaSources': [
        {'Id': 'm', 'Container': 'mkv'},
      ],
    },
    _ when path.endsWith('/PlaybackInfo') => {
      'PlaySessionId': 'session',
      'MediaSources': [
        {
          'Id': path.split('/')[2],
          'Container': 'mkv',
          'SupportsDirectPlay': true,
        },
      ],
    },
    _ => const {},
  };

  Map<String, Object?> plex(String path) {
    final item = switch (path) {
      '/library/metadata/e2' => {
        'ratingKey': 'e2',
        'type': 'episode',
        'title': 'Second Part',
        'grandparentTitle': 'Show',
        'grandparentRatingKey': 's',
        'parentIndex': 1,
        'index': 2,
        'Guid': [
          {'id': 'tmdb://62086'},
        ],
      },
      '/library/metadata/s' => {
        'ratingKey': 's',
        'type': 'show',
        'title': 'Show',
        'Guid': [
          {'id': 'imdb://tt0903747'},
          {'id': 'tmdb://1396'},
        ],
      },
      '/library/metadata/m' => {
        'ratingKey': 'm',
        'type': 'movie',
        'title': 'Film',
        'Guid': [
          {'id': 'tmdb://27205'},
        ],
      },
      _ => null,
    };
    return {
      'MediaContainer': {
        'Metadata': [
          if (item != null)
            {
              ...item,
              'Media': [
                {
                  'Part': [
                    {'key': '/library/parts/1/file.mkv'},
                  ],
                },
              ],
            },
        ],
      },
    };
  }

  setUp(() async {
    requests = [];
    seriesGone = false;
    server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    server.listen((r) async {
      final path = r.uri.path;
      requests.add(path);
      r.response.headers.contentType = ContentType.json;
      if (seriesGone && path.endsWith('/s')) {
        r.response.statusCode = 404;
      } else {
        r.response.write(
          jsonEncode(
            path.startsWith('/library/') ? plex(path) : mediaBrowser(path),
          ),
        );
      }
      await r.response.close();
    });
  });
  tearDown(() => server.close(force: true));

  Future<PlayableStream> open(SourceKind kind, String id) async {
    final config = SourceConfig(
      id: 'server',
      kind: kind,
      name: 'Test',
      address: 'http://127.0.0.1:${server.port}',
      userId: 'user',
    );
    final http = SourceHttp(config, 'secret');
    final Plugin plugin = kind == SourceKind.plex
        ? PlexPlugin(config, http)
        : JellyfinPlugin(config, http);
    addTearDown(plugin.dispose);
    final stream = await (plugin as SourceCapability).resolve(
      ResolveRequest(
        ResourceRef(
          'server',
          kind == SourceKind.plex ? '/library/metadata/$id' : id,
        ),
      ),
      CallContext.forInstance('server'),
    );
    addTearDown(stream.release);
    return stream;
  }

  bool askedForSeries() => requests.any((path) => path.endsWith('/s'));

  for (final kind in [SourceKind.jellyfin, SourceKind.emby, SourceKind.plex]) {
    test('${kind.name} tells the series of an episode when asked', () async {
      final stream = await open(kind, 'e2');
      // Starting to play does not wait for it.
      expect(askedForSeries(), isFalse);
      expect((await stream.work!())!.toJson(), {
        'tmdb': 62086,
        'series_tmdb': 1396,
        'series': 'Show',
        'season': 1,
        'episode': 2,
      });
      expect(askedForSeries(), isTrue);
    });

    test('${kind.name} still tells the title without the series', () async {
      seriesGone = true;
      final work = (await (await open(kind, 'e2')).work!())!;
      expect(work.seriesTmdbId, isNull);
      expect((work.seriesTitle, work.season, work.episode), ('Show', 1, 2));
    });

    test('${kind.name} tells the ID of a movie', () async {
      final work = (await (await open(kind, 'm')).work!())!;
      expect(work.tmdbId, 27205);
      expect(work.seriesTitle, isNull);
      expect(askedForSeries(), isFalse);
    });
  }
}
