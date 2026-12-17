import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'external_service_registry.dart';
import '../tools/tool_registry.dart';

enum OfficialProvider {
  tvmaze(
    'TVmaze',
    'https://api.tvmaze.com',
    'show_search',
    'Search TV shows by title and look up the first match’s next episode. '
        'Credit TVmaze with the source URL when presenting results.',
  ),
  anilist(
    'AniList',
    'https://graphql.anilist.co',
    'anime_search',
    'Search public anime metadata and upcoming air times by title.',
  ),
  tavily(
    'Tavily',
    'https://api.tavily.com',
    'web_search',
    'Search the web with the user’s Tavily account. Returns titles, URLs and excerpts.',
  );

  const OfficialProvider(this.label, this.origin, this.tool, this.description);
  final String label;
  final String origin;
  final String tool;
  final String description;

  String get id =>
      this == tavily ? WebSearchMode.customServiceId : 'official-$name';
  String get enableTool => 'official_enable_$name';
  bool get isPublic => this == tvmaze || this == anilist;
  bool get needsKey => this == tavily;

  static final tavilyKeyPage = Uri.https('app.tavily.com', '/home');

  static OfficialProvider? forService(String id) =>
      values.where((provider) => provider.id == id).firstOrNull;

  ExternalService connection({bool verified = true}) => ExternalService(
    id: id,
    name: label,
    baseUrl: origin,
    endpoint: origin,
    serverName: name,
    serverTitle: label,
    available: true,
    checkedAt: verified ? DateTime.now() : null,
    tools: [tool],
    toolDefs: [
      {
        'name': tool,
        'description': description,
        'annotations': {'readOnlyHint': true},
        'inputSchema': {
          'type': 'object',
          'properties': {
            'query': const ToolField(
              'string',
              minLength: 1,
              maxLength: 300,
            ).schema,
          },
          'required': ['query'],
          'additionalProperties': false,
        },
      },
    ],
  );
}

/// Each request has a fixed destination. Model input supplies search terms only.
class OfficialProviderClient {
  OfficialProviderClient({
    HttpClient Function()? http,
    this.timeout = const Duration(seconds: 10),
  }) : _http = http ?? HttpClient.new;

  final HttpClient Function() _http;
  final Duration timeout;
  static const _maxResponse = 1024 * 1024;

  Future<Map<String, dynamic>> search(
    OfficialProvider provider,
    String query, {
    String key = '',
  }) async {
    if (query.trim().isEmpty) throw const ToolFailure('invalidArguments');
    if (provider.needsKey && key.isEmpty) {
      throw const ToolFailure('external_token_missing');
    }
    final base = Uri.parse(provider.origin);
    final result = switch (provider) {
      OfficialProvider.tvmaze => await _request(
        base.replace(path: '/search/shows', queryParameters: {'q': query}),
      ),
      OfficialProvider.anilist => await _request(
        base,
        payload: {
          'query': _animeSearch,
          'variables': {'query': query},
        },
      ),
      OfficialProvider.tavily => await _request(
        base.replace(path: '/search'),
        key: key,
        payload: {'query': query, 'max_results': 5},
      ),
    };
    final results = switch (provider) {
      OfficialProvider.tvmaze when result is List => await _tvShows(
        base,
        result,
      ),
      OfficialProvider.anilist when result is Map => _anime(result),
      OfficialProvider.tavily when result is Map && result['results'] is List =>
        [
          for (final row
              in (result['results'] as List<dynamic>)
                  .whereType<Map<dynamic, dynamic>>()
                  .take(5))
            {
              'title': row['title'],
              'url': row['url'],
              'excerpt': _clip(row['content']),
            },
        ],
      _ => throw const ToolFailure('external_invalid_response'),
    };
    return {'provider': provider.label, 'results': results};
  }

  Future<void> verify(OfficialProvider provider, String key) =>
      search(provider, switch (provider) {
        OfficialProvider.tvmaze => 'Doctor Who',
        OfficialProvider.anilist => 'Cowboy Bebop',
        OfficialProvider.tavily => 'OpenPlayX',
      }, key: key);

  Future<List<Map<String, dynamic>>> _tvShows(
    Uri base,
    List<dynamic> rows,
  ) async {
    final shows = [
      for (final row in rows.take(5))
        if (row is Map && row['show'] is Map) row['show'] as Map,
    ];
    // Resolve the next episode only for the first match. TVmaze supplies a
    // link, but use only its numeric episode ID against the fixed API origin.
    final nextLink = shows.firstOrNull?['_links'];
    final nextEpisode = nextLink is Map ? nextLink['nextepisode'] : null;
    final href = nextEpisode is Map ? nextEpisode['href'] : null;
    final episodeId = href is String
        ? RegExp(r'/episodes/(\d+)$').firstMatch(href)?.group(1)
        : null;
    Map<String, dynamic>? next;
    if (episodeId != null) {
      try {
        final episode = await _request(
          base.replace(path: '/episodes/$episodeId'),
        );
        if (episode is Map) {
          next = {
            'title': episode['name'],
            'season': episode['season'],
            'episode': episode['number'],
            'airs_at': episode['airstamp'],
            'url': episode['url'],
          };
        }
      } on ToolFailure {
        // A stale episode link must not discard the show matches.
      }
    }
    return [
      for (final (index, show) in shows.indexed)
        {
          'title': show['name'],
          'url': show['url'],
          'premiered': show['premiered'],
          'status': show['status'],
          if (index == 0 && next != null) 'next_episode': next,
        },
    ];
  }

  static List<dynamic> _anime(Map<dynamic, dynamic> result) {
    final data = result['data'];
    final page = data is Map ? data['Page'] : null;
    final media = page is Map ? page['media'] : null;
    if (media is! List) throw const ToolFailure('external_invalid_response');
    return media.take(5).toList();
  }

  static String _clip(Object? value) {
    final text = value is String ? value : '';
    return text.length > 1000 ? text.substring(0, 1000) : text;
  }

  Future<dynamic> _request(
    Uri url, {
    Map<String, dynamic>? payload,
    String key = '',
  }) async {
    final client = _http();
    try {
      return await (() async {
        final request = await client.openUrl(
          payload == null ? 'GET' : 'POST',
          url,
        );
        request.followRedirects = false;
        request.headers.set(HttpHeaders.acceptHeader, 'application/json');
        if (key.isNotEmpty) {
          request.headers.set(HttpHeaders.authorizationHeader, 'Bearer $key');
        }
        if (payload != null) {
          request.headers.contentType = ContentType.json;
          request.write(jsonEncode(payload));
        }
        final response = await request.close();
        switch (response.statusCode) {
          case 200:
            break;
          case 401 || 403:
            throw const ToolFailure('external_unauthorized');
          case 429 || 432 || 433:
            throw const ToolFailure('quota_exceeded');
          default:
            throw const ToolFailure('external_provider_error');
        }
        final bytes = BytesBuilder(copy: false);
        await for (final chunk in response) {
          if (bytes.length + chunk.length > _maxResponse) {
            throw const ToolFailure('external_response_too_large');
          }
          bytes.add(chunk);
        }
        return jsonDecode(utf8.decode(bytes.takeBytes()));
      })().timeout(timeout);
    } on TimeoutException {
      throw const ToolFailure('external_timeout');
    } on IOException {
      throw const ToolFailure('external_unreachable');
    } on FormatException {
      throw const ToolFailure('external_invalid_response');
    } finally {
      client.close(force: true);
    }
  }

  static const _animeSearch = '''
query AnimeSearch(\$query: String!) {
  Page(page: 1, perPage: 5) {
    media(search: \$query, type: ANIME, sort: SEARCH_MATCH) {
      title { romaji english native }
      seasonYear
      status
      episodes
      siteUrl
      nextAiringEpisode { episode airingAt }
    }
  }
}
''';
}
