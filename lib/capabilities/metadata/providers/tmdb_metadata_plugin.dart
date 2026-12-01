import 'dart:async';
import 'dart:convert';
import 'dart:io';

import '../../../core/capabilities/metadata_capability.dart';
import '../../../core/capabilities/source_capability.dart';
import '../../../l10n/l10n.dart';
import '../../../data/configuration/server_environment.dart';

typedef TmdbRequest = Future<Map<String, dynamic>> Function(
  String path,
  Map<String, String> query,
);

/// Scoped host transport. Credentials only enter the Authorization header.
class TmdbTransport {
  TmdbTransport(this._token, {HttpClient? client})
    : _platform = false,
      _client = client ?? (HttpClient()..maxConnectionsPerHost = 2);
  TmdbTransport.platform({HttpClient? client})
    : _token = '',
      _platform = true,
      _client = client ?? (HttpClient()..maxConnectionsPerHost = 2);
  final bool _platform;
  final String _token;
  final HttpClient _client;
  bool _closed = false;
  Future<Map<String, dynamic>> get(
    String path,
    Map<String, String> query,
  ) async {
    if (!_platform && _token.trim().isEmpty) {
      throw PluginException('authRequired', appStrings.errTmdbTokenRequired);
    }
    for (var attempt = 0; attempt < 3; attempt++) {
      if (_closed) {
        throw PluginException('cancelled', appStrings.errQueryCancelled);
      }
      HttpClientRequest? activeRequest;
      try {
        final response =
            await (() async {
              final request = await _client.getUrl(
                _platform
                    ? ServerEnvironment.origin.replace(
                        path: '/v1/tmdb$path',
                        queryParameters: query,
                      )
                    : Uri.https('api.themoviedb.org', '/3$path', query),
              );
              activeRequest = request;
              request.followRedirects = false;
              if (!_platform) {
                request.headers.set('Authorization', 'Bearer $_token');
              }
              request.headers.set('Accept', 'application/json');
              final response = await request.close();
              final bytes = <int>[];
              await for (final chunk in response) {
                if (bytes.length + chunk.length > 4 * 1024 * 1024) {
                  throw PluginException(
                    'quotaExceeded',
                    appStrings.errTmdbResponseTooLarge,
                  );
                }
                bytes.addAll(chunk);
              }
              return (
                response.statusCode,
                response.headers.value('retry-after'),
                bytes,
              );
            })().timeout(
              const Duration(seconds: 20),
              onTimeout: () {
                activeRequest?.abort();
                throw TimeoutException('tmdb');
              },
            );
        final (status, retryAfter, bytes) = response;
        if (status == 401 || status == 403) {
          throw PluginException('authRequired', appStrings.errTmdbAuth);
        }
        if (status == 404) {
          throw PluginException('notFound', appStrings.errTmdbNotFound);
        }
        if (status == 429 || status >= 500) {
          final delay = int.tryParse(retryAfter ?? '') ?? (1 << attempt);
          // Never retry earlier than Retry-After; long waits are returned to UI.
          if (attempt < 2 && delay <= 10) {
            await Future<void>.delayed(Duration(seconds: delay.clamp(1, 10)));
            continue;
          }
          throw PluginException(
            status == 429 ? 'rateLimited' : 'networkUnavailable',
            status == 429
                ? appStrings.errTmdbRateLimited
                : appStrings.errTmdbUnavailable,
            retryable: true,
          );
        }
        if (status != 200) {
          throw PluginException(
            'providerError',
            appStrings.errTmdbRequestFailed,
          );
        }
        return jsonDecode(utf8.decode(bytes)) as Map<String, dynamic>;
      } on PluginException {
        rethrow;
      } on FormatException {
        throw PluginException(
          'invalidMetadata',
          appStrings.errTmdbInvalidResponse,
        );
      } catch (_) {
        if (_closed) {
          throw PluginException('cancelled', appStrings.errQueryCancelled);
        }
        if (attempt == 2) {
          throw PluginException(
            'networkUnavailable',
            appStrings.errTmdbUnreachable,
            retryable: true,
          );
        }
        await Future<void>.delayed(Duration(seconds: 1 << attempt));
      }
    }
    throw StateError('unreachable');
  }

  void close() {
    _closed = true;
    _client.close(force: true);
  }
}

class TmdbMetadataPlugin implements Plugin, MetadataCapability {
  TmdbMetadataPlugin(this.get, {this.onDispose});
  final TmdbRequest get;
  final void Function()? onDispose;
  Map<String, dynamic>? _images;
  final _searchCache = <String, ({DateTime until, MetadataResult result})>{};
  final _aliasCache = <String, List<String>>{};
  Future<void> _loadImageConfig() async {
    if (_images != null) return;
    try {
      final raw = (await get('/configuration', {}))['images'];
      if (raw is Map) _images = Map<String, dynamic>.from(raw);
    } on PluginException {
      /* Text remains usable when image configuration fails. */
    }
  }

  @override
  PluginManifest get manifest => const PluginManifest(
    'metadata.tmdb',
    'TMDB',
    browseExperience: 'none',
    capabilities: ['metadata.lookup'],
  );
  @override
  Set<MetadataAction> get actions => MetadataAction.values.toSet();
  @override
  Future<MetadataResult> lookup(
    MetadataRequest request,
    CallContext context,
  ) async {
    if (request.attachment != null) {
      throw PluginException('invalidInput', appStrings.errTmdbNoAttachments);
    }
    final kind = request.kind;
    final ref = request.ref;
    if (ref != null &&
        (ref.provider != 'tmdb' ||
            !RegExp(r'^\d{1,12}$').hasMatch(ref.id) ||
            ([MediaKind.season, MediaKind.episode].contains(kind) &&
                (ref.season == null ||
                    ref.season! < 0 ||
                    ref.seriesId == null ||
                    !RegExp(r'^\d{1,12}$').hasMatch(ref.seriesId!))) ||
            (kind == MediaKind.episode &&
                (ref.episode == null || ref.episode! < 0)))) {
      throw PluginException('invalidInput', appStrings.errTmdbInvalidIds);
    }
    final isMovie = kind == MediaKind.movie;
    final base = isMovie ? 'movie' : 'tv';
    final query = <String, String>{'language': request.language};
    if (request.action == MetadataAction.search) {
      if (![MediaKind.movie, MediaKind.series].contains(kind)) {
        throw PluginException(
          'invalidInput',
          appStrings.errIdentifySeriesFirst,
        );
      }
      query.addAll({
        'query': request.query!,
        'page': '${request.page}',
        'include_adult': 'false',
      });
      if (request.year != null) {
        query[isMovie ? 'year' : 'first_air_date_year'] = '${request.year}';
      }
      final key = jsonEncode([base, query]);
      final cached = _searchCache[key];
      if (cached != null && cached.until.isAfter(DateTime.now())) {
        return cached.result;
      }
      final j = await get('/search/$base', query);
      await _loadImageConfig();
      final result = MetadataResult(
        [
          for (final item in j['results'] as List? ?? [])
            _record(item as Map<String, dynamic>, kind, request.language),
        ],
        nextPage: request.page < (j['total_pages'] as int? ?? 1)
            ? request.page + 1
            : null,
      );
      if (_searchCache.length >= 100) {
        _searchCache.remove(_searchCache.keys.first);
      }
      _searchCache[key] = (
        until: DateTime.now().add(
          Duration(seconds: result.records.isEmpty ? 15 : 120),
        ),
        result: result,
      );
      return result;
    }
    if (ref == null) {
      throw PluginException('invalidInput', appStrings.errTmdbRefRequired);
    }
    if (request.action == MetadataAction.alternativeTitles) {
      final path = '/$base/${ref.id}/alternative_titles';
      var titles = _aliasCache[path];
      if (titles == null) {
        final j = await get(path, const {});
        // Movies list them under `titles`, series under `results`.
        titles = {
          for (final t in (j[isMovie ? 'titles' : 'results'] as List? ?? []))
            if (t is Map &&
                t['title'] is String &&
                (t['title'] as String).trim().isNotEmpty)
              (t['title'] as String).trim(),
        }.toList();
        if (_aliasCache.length >= 200) {
          _aliasCache.remove(_aliasCache.keys.first);
        }
        _aliasCache[path] = titles;
      }
      return MetadataResult([
        MetadataRecord(ref: ref, fields: {'alternativeTitles': titles}),
      ]);
    }
    var path = '/$base/${ref.seriesId ?? ref.id}';
    if ([MediaKind.season, MediaKind.episode].contains(kind)) {
      path += '/season/${ref.season}';
    }
    if (kind == MediaKind.episode) path += '/episode/${ref.episode}';
    query['append_to_response'] = [
      'credits,images,external_ids',
      if (kind == MediaKind.movie) 'release_dates',
      if (kind == MediaKind.series) 'content_ratings',
    ].join(',');
    query['include_image_language'] =
        '${request.language.split('-').first},en,null';
    final j = await get(path, query);
    // Image CDN and sizes come from Provider configuration, never page constants.
    await _loadImageConfig();
    final record = _record(j, kind, request.language, ref: ref, details: true);
    if (request.action == MetadataAction.children) {
      return MetadataResult(record.children);
    }
    return MetadataResult([record]);
  }

  /// A TMDB image URL built from the Provider's configured CDN and sizes;
  /// null when the path or configuration is unusable.
  String? _imageUrl(Object? file, String type) {
    if (file is! String ||
        _images == null ||
        !RegExp(r'^/[a-zA-Z0-9_.-]+$').hasMatch(file)) {
      return null;
    }
    final base = _images!['secure_base_url'] as String?;
    final sizes =
        (_images![switch (type) {
                  'poster' => 'poster_sizes',
                  'thumbnail' => 'still_sizes',
                  'profile' => 'profile_sizes',
                  'logo' => 'logo_sizes',
                  _ => 'backdrop_sizes',
                }]
                as List?)
            ?.cast<String>() ??
        [];
    if (base == null || sizes.isEmpty) return null;
    final preferred = switch (type) {
      'thumbnail' => ['w300', 'w185', 'w92'],
      'backdrop' => ['w1280', 'w780', 'w300'],
      'profile' => ['w185', 'h632', 'w45'],
      'logo' => ['w500', 'w300', 'w185'],
      _ => ['w500', 'w342', 'w780', 'w185'],
    };
    final size = preferred.where(sizes.contains).firstOrNull ?? sizes.first;
    final uri = Uri.tryParse('$base$size$file');
    if (uri?.scheme != 'https' || uri!.host != 'image.tmdb.org') return null;
    return uri.toString();
  }

  /// Age rating, preferring the US board, then any region that has one.
  static String? _certification(Map<String, dynamic> j) {
    final ratings = <String, String>{};
    for (final r in (j['release_dates'] as Map?)?['results'] as List? ?? []) {
      for (final d in r['release_dates'] as List? ?? []) {
        final value = d['certification'];
        if (value is String && value.trim().isNotEmpty) {
          ratings.putIfAbsent(r['iso_3166_1'] as String, () => value.trim());
        }
      }
    }
    for (final r in (j['content_ratings'] as Map?)?['results'] as List? ?? []) {
      final value = r['rating'];
      if (value is String && value.trim().isNotEmpty) {
        ratings.putIfAbsent(r['iso_3166_1'] as String, () => value.trim());
      }
    }
    final value = ratings['US'] ?? ratings.values.firstOrNull;
    return value == null || value.length > 12 ? null : value;
  }

  MetadataRecord _record(
    Map<String, dynamic> j,
    MediaKind kind,
    String language, {
    MetadataRef? ref,
    bool details = false,
  }) {
    if (j['id'] == null ||
        (j['title'] ?? j['name']) is! String ||
        (j['title'] ?? j['name']).toString().isEmpty ||
        (ref != null && '${j['id']}' != ref.id)) {
      throw PluginException(
        'invalidMetadata',
        appStrings.errTmdbInvalidIdentity,
      );
    }
    ref ??= MetadataRef('tmdb', kind, '${j['id']}');
    final date =
        j[kind == MediaKind.movie
                ? 'release_date'
                : kind == MediaKind.series
                ? 'first_air_date'
                : 'air_date']
            as String?;
    final fields = <String, dynamic>{'kind': kind.name};
    void set(String k, dynamic v) {
      if (v != null && v != '' && v != const <dynamic>[]) fields[k] = v;
    }

    set('title', j['title'] ?? j['name']);
    set('originalTitle', j['original_title'] ?? j['original_name']);
    set('overview', j['overview']);
    set(
      'year',
      date != null && date.length >= 4
          ? int.tryParse(date.substring(0, 4))
          : null,
    );
    set('airDate', date);
    set('season', j['season_number'] ?? ref.season);
    set('episode', j['episode_number'] ?? ref.episode);
    if ((j['genres'] as List?)?.isNotEmpty == true) {
      fields['genres'] = (j['genres'] as List).map((g) => g['name']).toList();
    }
    set('runtime', switch (j['runtime'] ?? j['episode_run_time']) {
      final int minutes when minutes > 0 => minutes,
      [final int minutes, ...] when minutes > 0 => minutes,
      _ => null,
    });
    set('countries', [
      for (final c in j['production_countries'] as List? ?? [])
        if (c is Map && c['iso_3166_1'] is String) c['iso_3166_1'],
      if ((j['production_countries'] as List?)?.isNotEmpty != true)
        for (final c in j['origin_country'] as List? ?? [])
          if (c is String) c,
    ]);
    set('certification', _certification(j));
    // TMDB's daily popularity: lets automatic matching pick a dominant title
    // among same-name, same-year candidates.
    set('popularity', (j['popularity'] as num?)?.toDouble());
    final collection = j['belongs_to_collection'];
    if (collection is Map && collection['id'] != null) {
      fields['collection'] = {
        'id': '${collection['id']}',
        'name': collection['name'],
      };
    }
    final credits = j['credits'] as Map<String, dynamic>?;
    if (credits != null) {
      fields['cast'] = [
        for (final c in (credits['cast'] as List? ?? []).take(100))
          {
            'name': c['name'],
            'role': c['character'],
            'profile': ?_imageUrl(c['profile_path'], 'profile'),
          },
      ];
      final directors = [
        for (final c in credits['crew'] as List? ?? [])
          if (c['job'] == 'Director') c,
      ];
      fields['directors'] = [for (final c in directors) c['name']];
      final profiles = {
        for (final c in directors)
          c['name']: ?_imageUrl(c['profile_path'], 'profile'),
      };
      if (profiles.isNotEmpty) fields['directorProfiles'] = profiles;
    }
    if ((j['vote_count'] as num? ?? 0) > 0) {
      fields['ratings'] = {
        'tmdb': {
          'value': j['vote_average'],
          'max': 10,
          'votes': j['vote_count'],
        },
      };
    }
    final art = <ArtworkDescriptor>[];
    void add(
      String? file,
      String type, {
      String? lang,
      int? width,
      int? height,
    }) {
      final url = _imageUrl(file, type);
      if (url == null) return;
      final uri = Uri.parse(url);
      final id = 'tmdb:$type:$file';
      if (!art.any((a) => a.id == id)) {
        art.add(
          ArtworkDescriptor(
            id: id,
            type: type,
            remote: uri,
            language: lang,
            width: width,
            height: height,
          ),
        );
      }
    }

    add(j['poster_path'] as String?, 'poster');
    add(j['backdrop_path'] as String?, 'backdrop');
    add(j['still_path'] as String?, 'thumbnail');
    final images = j['images'] as Map<String, dynamic>? ?? {};
    for (final entry in {
      'posters': 'poster',
      'backdrops': 'backdrop',
      'stills': 'thumbnail',
      'logos': 'logo',
    }.entries) {
      for (final a in (images[entry.key] as List? ?? []).take(50)) {
        add(
          a['file_path'] as String?,
          entry.value,
          lang: a['iso_639_1'] as String?,
          width: a['width'] as int?,
          height: a['height'] as int?,
        );
      }
    }
    final children = <MetadataRecord>[];
    if (details && kind == MediaKind.series) {
      for (final s
          in (j['seasons'] as List? ?? const <dynamic>[])
              .cast<Map<String, dynamic>>()) {
        children.add(
          _record(
            s,
            MediaKind.season,
            language,
            ref: MetadataRef(
              'tmdb',
              MediaKind.season,
              '${s['id']}',
              seriesId: ref.id,
              season: s['season_number'] as int?,
            ),
          ),
        );
      }
    } else if (details && kind == MediaKind.season) {
      for (final e
          in (j['episodes'] as List? ?? const <dynamic>[])
              .cast<Map<String, dynamic>>()) {
        children.add(
          _record(
            e,
            MediaKind.episode,
            language,
            ref: MetadataRef(
              'tmdb',
              MediaKind.episode,
              '${e['id']}',
              seriesId: ref.seriesId,
              season: ref.season,
              episode: e['episode_number'] as int?,
            ),
          ),
        );
      }
    }
    final external = <MetadataRef>[];
    final ids = j['external_ids'] as Map<String, dynamic>? ?? {};
    for (final entry in {'imdb_id': 'imdb', 'tvdb_id': 'tvdb'}.entries) {
      if (ids[entry.key] != null) {
        external.add(MetadataRef(entry.value, kind, '${ids[entry.key]}'));
      }
    }
    return MetadataRecord(
      ref: ref,
      fields: fields,
      language: language,
      externalIds: external,
      artwork: art,
      children: children,
    );
  }

  @override
  Future<void> dispose() async => onDispose?.call();
}
