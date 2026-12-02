import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/core/capabilities/metadata_capability.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/capabilities/metadata/providers/tmdb_metadata_plugin.dart';

void main() {
  test('TMDB projects certificates, credits, image variants and external identities and caches searches', () async {
    var searches = 0;
    final plugin = TmdbMetadataPlugin((path, query) async {
      if (path == '/configuration') {
        return {
          'images': {
            'secure_base_url': 'https://image.tmdb.org/t/p/',
            for (final type in [
              'poster',
              'backdrop',
              'profile',
              'logo',
              'still',
            ])
              '${type}_sizes': ['original'],
          },
        };
      }
      if (path.startsWith('/search/')) {
        searches++;
        return {
          'total_pages': 2,
          'results': [
            {'id': 1, 'title': 'Film', 'name': 'Series'},
          ],
        };
      }
      if (path.endsWith('/alternative_titles')) {
        return {
          'titles': [
            {'title': ' Alternate '},
          ],
          'results': [
            {'title': 'Alternate series'},
          ],
        };
      }
      return {
        'id': path.contains('/season/') ? 10 : 1,
        'title': 'Film',
        'name': 'Series',
        'release_date': '2020-02-01',
        'genres': [
          {'name': 'Drama'},
        ],
        'production_countries': [
          {'iso_3166_1': 'US'},
        ],
        'belongs_to_collection': {'id': 9, 'name': 'Collection'},
        'release_dates': {
          'results': [
            {
              'iso_3166_1': 'US',
              'release_dates': [
                {'certification': ' PG-13 '},
              ],
            },
          ],
        },
        'content_ratings': {
          'results': [
            {'iso_3166_1': 'US', 'rating': 'TV-14'},
          ],
        },
        'credits': {
          'cast': [
            {
              'name': 'Actor',
              'character': 'Detective',
              'profile_path': '/actor.jpg',
            },
          ],
          'crew': [
            {
              'name': 'Director',
              'job': 'Director',
              'profile_path': '/director.jpg',
            },
          ],
        },
        'vote_average': 8.5,
        'vote_count': 200,
        'images': {
          for (final type in ['posters', 'backdrops', 'logos'])
            type: [
              {
                'file_path': '/$type.png',
                'iso_639_1': 'en',
                'width': 500,
                'height': 750,
              },
            ],
        },
        'external_ids': {'imdb_id': 'tt123', 'tvdb_id': 456},
        'seasons': [
          {'id': 10, 'season_number': 1, 'name': 'Season 1'},
        ],
        'episodes': [
          {
            'id': 20,
            'season_number': 1,
            'episode_number': 2,
            'name': 'Episode 2',
          },
        ],
      };
    });
    addTearDown(plugin.dispose);
    final context = CallContext.forInstance('tmdb');
    expect(plugin.manifest.capabilities, ['metadata.lookup']);
    final search = MetadataRequest(
      action: MetadataAction.search,
      kind: MediaKind.movie,
      query: 'Film',
    );
    expect((await plugin.lookup(search, context)).nextPage, 2);
    await plugin.lookup(search, context);
    expect(searches, 1);
    final movie = (await plugin.lookup(
      MetadataRequest(
        action: MetadataAction.details,
        kind: MediaKind.movie,
        ref: const MetadataRef('tmdb', MediaKind.movie, '1'),
      ),
      context,
    )).records.single;
    expect(movie.fields['certification'], 'PG-13');
    expect(movie.fields['genres'], ['Drama']);
    expect(movie.fields['collection'], {'id': '9', 'name': 'Collection'});
    expect(movie.fields['directorProfiles'], {
      'Director': 'https://image.tmdb.org/t/p/original/director.jpg',
    });
    expect(movie.artwork.map((a) => a.type).toSet(), {
      'poster',
      'backdrop',
      'logo',
    });
    expect(movie.externalIds.map((r) => r.provider), contains('imdb'));
    final series = MetadataRequest(
      action: MetadataAction.children,
      kind: MediaKind.series,
      ref: const MetadataRef('tmdb', MediaKind.series, '1'),
    );
    expect(
      (await plugin.lookup(series, context)).records.single.ref.kind,
      MediaKind.season,
    );
    final season = MetadataRequest(
      action: MetadataAction.children,
      kind: MediaKind.season,
      ref: const MetadataRef(
        'tmdb',
        MediaKind.season,
        '10',
        seriesId: '1',
        season: 1,
      ),
    );
    expect(
      (await plugin.lookup(season, context)).records.single.ref.episode,
      2,
    );
    for (var i = 0; i < 101; i++) {
      await plugin.lookup(
        MetadataRequest(
          action: MetadataAction.search,
          kind: MediaKind.movie,
          query: 'Film $i',
        ),
        context,
      );
    }
    for (var i = 1; i <= 201; i++) {
      await plugin.lookup(
        MetadataRequest(
          action: MetadataAction.alternativeTitles,
          kind: MediaKind.movie,
          ref: MetadataRef('tmdb', MediaKind.movie, '$i'),
        ),
        context,
      );
    }
    for (final request in [
      MetadataRequest(
        action: MetadataAction.details,
        kind: MediaKind.movie,
        attachment: const ResourceRef('files', '/film.nfo'),
      ),
      MetadataRequest(
        action: MetadataAction.search,
        kind: MediaKind.episode,
        query: 'Episode',
      ),
      MetadataRequest(
        action: MetadataAction.details,
        kind: MediaKind.movie,
        ref: const MetadataRef('tmdb', MediaKind.movie, 'invalid'),
      ),
    ]) {
      await expectLater(
        plugin.lookup(request, context),
        throwsA(isA<PluginException>()),
      );
    }
  });
}
