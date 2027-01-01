import 'dart:async';
import 'dart:collection';
import 'dart:convert';
import 'dart:io';

import '../../core/capabilities/source_capability.dart';
import '../../data/configuration/server_environment.dart';
import '../../l10n/l10n.dart';
import 'opensubtitles_credentials.dart';

class OpenSubtitlesResult {
  const OpenSubtitlesResult({
    required this.subtitleId,
    required this.fileId,
    required this.fileName,
    required this.release,
    required this.language,
    this.downloadCount = 0,
    this.hearingImpaired = false,
    this.hd = false,
    this.fps,
    this.fromTrusted = false,
    this.aiTranslated = false,
    this.machineTranslated = false,
    this.featureTitle,
    this.parentTitle,
    this.featureYear,
    this.seasonNumber,
    this.episodeNumber,
    this.uploaderName,
  });

  final String subtitleId;
  final int fileId;
  final String fileName;
  final String release;
  final String language;
  final int downloadCount;
  final bool hearingImpaired;
  final bool hd;
  final double? fps;
  final bool fromTrusted;
  final bool aiTranslated;
  final bool machineTranslated;
  final String? featureTitle;

  /// Title of the series when the result is for an episode.
  final String? parentTitle;
  final int? featureYear;
  final int? seasonNumber;
  final int? episodeNumber;
  final String? uploaderName;

  String get displayTitle {
    if (release.trim().isNotEmpty) return release.trim();
    if (fileName.trim().isNotEmpty) return fileName.trim();
    if (featureTitle != null && featureTitle!.trim().isNotEmpty) {
      return featureTitle!.trim();
    }
    return 'Subtitle #$fileId';
  }

  static OpenSubtitlesResult? fromJson(Map<String, dynamic> raw) {
    final attrs = raw['attributes'];
    if (attrs is! Map) return null;
    final files = attrs['files'];
    if (files is! List || files.isEmpty) return null;
    final first = files.first;
    if (first is! Map) return null;
    final fileId = (first['file_id'] as num?)?.toInt();
    if (fileId == null || fileId <= 0) return null;
    final feature = attrs['feature_details'];
    final uploader = attrs['uploader'];
    return OpenSubtitlesResult(
      subtitleId: '${attrs['subtitle_id'] ?? raw['id'] ?? fileId}',
      fileId: fileId,
      fileName: '${first['file_name'] ?? ''}'.trim(),
      release: '${attrs['release'] ?? ''}'.trim(),
      language: '${attrs['language'] ?? ''}'.trim(),
      downloadCount:
          (attrs['download_count'] as num?)?.toInt() ??
          (attrs['new_download_count'] as num?)?.toInt() ??
          0,
      hearingImpaired: attrs['hearing_impaired'] == true,
      hd: attrs['hd'] == true,
      fps: (attrs['fps'] as num?)?.toDouble(),
      fromTrusted: attrs['from_trusted'] == true,
      aiTranslated: attrs['ai_translated'] == true,
      machineTranslated: attrs['machine_translated'] == true,
      featureTitle: feature is Map ? feature['title']?.toString() : null,
      parentTitle: feature is Map ? feature['parent_title']?.toString() : null,
      featureYear: feature is Map ? (feature['year'] as num?)?.toInt() : null,
      seasonNumber: feature is Map
          ? (feature['season_number'] as num?)?.toInt()
          : null,
      episodeNumber: feature is Map
          ? (feature['episode_number'] as num?)?.toInt()
          : null,
      uploaderName: uploader is Map ? uploader['name']?.toString() : null,
    );
  }
}

class OpenSubtitlesDownload {
  const OpenSubtitlesDownload({
    required this.link,
    required this.fileName,
    this.remaining,
    this.resetTime,
    this.message,
  });

  final Uri link;
  final String fileName;
  final int? remaining;
  final String? resetTime;
  final String? message;
}

/// Scoped transport for OpenSubtitles.com REST API v1.
/// Supports both the OpenPlayX platform proxy (`/v1/opensubtitles/*`) and
/// direct calls (`https://api.opensubtitles.com/api/v1/*`) with a user API key.
class OpenSubtitlesTransport {
  OpenSubtitlesTransport(
    this._apiKey, {
    HttpClient? client,
    Uri? directBase,
  }) : _platform = false,
       _directBase = directBase ?? Uri.https('api.opensubtitles.com', '/api/v1'),
       platformOrigin = null,
       _client = client ?? (HttpClient()..maxConnectionsPerHost = 2);

  OpenSubtitlesTransport.platform({
    HttpClient? client,
    this.platformOrigin,
  }) : _apiKey = '',
       _platform = true,
       _directBase = Uri.https('api.opensubtitles.com', '/api/v1'),
       _client = client ?? (HttpClient()..maxConnectionsPerHost = 2);

  factory OpenSubtitlesTransport.fromConfig(
    OpenSubtitlesConfig config, {
    HttpClient? client,
  }) => config.usePlatform
      ? OpenSubtitlesTransport.platform(client: client)
      : OpenSubtitlesTransport(config.apiKey, client: client);

  static const userAgent = 'OpenPlayX v0.1.0';
  static const _maxJsonBytes = 4 * 1024 * 1024;
  static const _maxSubtitleBytes = 10 * 1024 * 1024;

  final bool _platform;
  final String _apiKey;
  final Uri _directBase;
  final Uri? platformOrigin;
  final HttpClient _client;
  bool _closed = false;

  Uri _endpoint(String path, [Map<String, String>? query]) {
    final sorted = query == null || query.isEmpty
        ? null
        : SplayTreeMap<String, String>.from(query);
    if (_platform) {
      final origin = platformOrigin ?? ServerEnvironment.origin;
      return origin.replace(
        path: '/v1/opensubtitles$path',
        queryParameters: sorted,
      );
    }
    final basePath = _directBase.path.endsWith('/')
        ? _directBase.path.substring(0, _directBase.path.length - 1)
        : _directBase.path;
    return _directBase.replace(
      path: '$basePath$path',
      queryParameters: sorted,
    );
  }

  void _applyHeaders(HttpClientRequest request, {bool jsonBody = false}) {
    request.headers.set('Accept', 'application/json');
    request.headers.set('User-Agent', userAgent);
    if (jsonBody) {
      request.headers.set('Content-Type', 'application/json');
    }
    if (!_platform) {
      request.headers.set('Api-Key', _apiKey);
    }
  }

  Future<Map<String, dynamic>> _requestJson(
    String method,
    Uri uri, {
    Map<String, dynamic>? body,
  }) async {
    if (!_platform && _apiKey.trim().isEmpty) {
      throw PluginException(
        'authRequired',
        appStrings.errOpenSubtitlesKeyRequired,
      );
    }
    for (var attempt = 0; attempt < 2; attempt++) {
      if (_closed) {
        throw PluginException('cancelled', appStrings.errQueryCancelled);
      }
      HttpClientRequest? activeRequest;
      try {
        final result = await (() async {
          Future<(int, HttpHeaders, List<int>)> send(Uri target) async {
            final req = method == 'POST'
                ? await _client.postUrl(target)
                : await _client.getUrl(target);
            activeRequest = req;
            req.followRedirects = false;
            _applyHeaders(req, jsonBody: body != null);
            if (body != null) {
              req.add(utf8.encode(jsonEncode(body)));
            }
            final res = await req.close();
            final bytes = <int>[];
            await for (final chunk in res) {
              if (bytes.length + chunk.length > _maxJsonBytes) {
                throw PluginException(
                  'quotaExceeded',
                  appStrings.errOpenSubtitlesUnavailable,
                );
              }
              bytes.addAll(chunk);
            }
            return (res.statusCode, res.headers, bytes);
          }

          var (status, headers, bytes) = await send(uri);
          // OpenSubtitles.com may 301 to a canonical query order/case.
          if (method == 'GET' &&
              (status == 301 || status == 308) &&
              headers.value('location') != null) {
            final loc = Uri.tryParse(headers.value('location')!);
            if (loc != null) {
              final resolved = uri.resolveUri(loc);
              // The key goes along: not in the clear, nor to another port.
              if (resolved.isScheme(uri.scheme) &&
                  resolved.host == uri.host &&
                  resolved.port == uri.port &&
                  resolved.path.startsWith('/api/v1/subtitles')) {
                (status, headers, bytes) = await send(resolved);
              }
            }
          }
          return (status, headers.value('retry-after'), bytes);
        })().timeout(
          const Duration(seconds: 20),
          onTimeout: () {
            activeRequest?.abort();
            throw TimeoutException('opensubtitles');
          },
        );

        final (status, retryAfter, bytes) = result;
        Map<String, dynamic>? parsedError;
        if (bytes.isNotEmpty) {
          try {
            final decoded = jsonDecode(utf8.decode(bytes));
            if (decoded is Map<String, dynamic>) parsedError = decoded;
          } catch (_) {
            // Ignore non-JSON error bodies.
          }
        }
        final errorCode = (parsedError?['error'] is Map)
            ? (parsedError!['error'] as Map)['code']?.toString()
            : null;

        if (status == 401 || status == 403) {
          throw PluginException('authRequired', appStrings.errOpenSubtitlesAuth);
        }
        // A platform 404 without this code means the server has no such endpoint,
        // which falls through to the unavailable error below.
        if (status == 404 &&
            (!_platform || errorCode == 'opensubtitles_not_found')) {
          throw PluginException('notFound', appStrings.errOpenSubtitlesNotFound);
        }
        if (status == 406 || errorCode == 'opensubtitles_quota_exceeded') {
          throw PluginException(
            'quotaExceeded',
            appStrings.errOpenSubtitlesQuotaExceeded,
          );
        }
        if (status == 429 || status >= 500) {
          final delay = int.tryParse(retryAfter ?? '') ?? (1 << attempt);
          if (attempt < 1 && delay <= 5) {
            await Future<void>.delayed(Duration(seconds: delay.clamp(1, 5)));
            continue;
          }
          throw PluginException(
            status == 429 ? 'rateLimited' : 'networkUnavailable',
            status == 429
                ? appStrings.errOpenSubtitlesRateLimited
                : appStrings.errOpenSubtitlesUnavailable,
            retryable: true,
          );
        }
        if (status != 200 || parsedError == null) {
          throw PluginException(
            'providerError',
            appStrings.errOpenSubtitlesUnavailable,
          );
        }
        return parsedError;
      } on PluginException {
        rethrow;
      } on FormatException {
        throw PluginException(
          'invalidMetadata',
          appStrings.errOpenSubtitlesUnavailable,
        );
      } catch (_) {
        if (_closed) {
          throw PluginException('cancelled', appStrings.errQueryCancelled);
        }
        if (attempt == 1) {
          throw PluginException(
            'networkUnavailable',
            appStrings.errOpenSubtitlesUnavailable,
            retryable: true,
          );
        }
        await Future<void>.delayed(const Duration(seconds: 1));
      }
    }
    throw StateError('unreachable');
  }

  /// Verifies that the configured API key is accepted by OpenSubtitles.com.
  Future<void> verify() async {
    await search(tmdbId: 550, languages: 'en');
  }

  Future<List<OpenSubtitlesResult>> search({
    String? query,
    int? tmdbId,
    int? parentTmdbId,
    int? imdbId,
    int? seasonNumber,
    int? episodeNumber,
    int? year,
    String? languages,
    String? type,
    int page = 1,
  }) async {
    final params = <String, String>{};
    if (query != null && query.trim().isNotEmpty) {
      params['query'] = query.trim().toLowerCase();
    }
    if (tmdbId != null && tmdbId > 0) {
      params['tmdb_id'] = '$tmdbId';
    }
    if (parentTmdbId != null && parentTmdbId > 0) {
      params['parent_tmdb_id'] = '$parentTmdbId';
    }
    if (imdbId != null && imdbId > 0) {
      params['imdb_id'] = '$imdbId';
    }
    if (seasonNumber != null && seasonNumber >= 0) {
      params['season_number'] = '$seasonNumber';
    }
    if (episodeNumber != null && episodeNumber >= 0) {
      params['episode_number'] = '$episodeNumber';
    }
    if (year != null && year >= 1888 && year <= 2999) {
      params['year'] = '$year';
    }
    if (languages != null && languages.trim().isNotEmpty) {
      params['languages'] = languages.trim().toLowerCase();
    }
    if (type != null && type.trim().isNotEmpty) {
      params['type'] = type.trim().toLowerCase();
    }
    if (page > 1) {
      params['page'] = '$page';
    }
    final json = await _requestJson('GET', _endpoint('/subtitles', params));
    final data = json['data'];
    if (data is! List) return const [];
    return [
      for (final item in data)
        if (item is Map<String, dynamic>) ?OpenSubtitlesResult.fromJson(item),
    ];
  }

  Future<OpenSubtitlesDownload> requestDownload(
    int fileId, {
    String? subFormat,
  }) async {
    final payload = <String, dynamic>{
      'file_id': fileId,
      'sub_format': ?(subFormat != null && subFormat.isNotEmpty ? subFormat : null),
    };
    final json = await _requestJson(
      'POST',
      _endpoint('/download'),
      body: payload,
    );
    final rawLink = json['link']?.toString() ?? '';
    final link = Uri.tryParse(rawLink);
    if (link == null || !link.hasScheme || !link.hasAuthority) {
      throw PluginException(
        'providerError',
        appStrings.errOpenSubtitlesUnavailable,
      );
    }
    return OpenSubtitlesDownload(
      link: link,
      fileName: json['file_name']?.toString().trim() ?? 'subtitle_$fileId.srt',
      remaining: (json['remaining'] as num?)?.toInt(),
      resetTime: json['reset_time']?.toString(),
      message: json['message']?.toString(),
    );
  }

  /// Downloads the raw subtitle bytes referenced by [download].
  Future<List<int>> downloadBytes(OpenSubtitlesDownload download) async {
    if (_closed) {
      throw PluginException('cancelled', appStrings.errQueryCancelled);
    }
    final req = await _client.getUrl(download.link);
    req.followRedirects = true;
    req.maxRedirects = 5;
    req.headers.set('User-Agent', userAgent);
    final res = await req.close().timeout(const Duration(seconds: 25));
    if (res.statusCode < 200 || res.statusCode >= 300) {
      throw PluginException(
        'networkUnavailable',
        appStrings.errOpenSubtitlesUnavailable,
        retryable: true,
      );
    }
    final bytes = <int>[];
    await for (final chunk in res.timeout(const Duration(seconds: 25))) {
      if (bytes.length + chunk.length > _maxSubtitleBytes) {
        throw PluginException(
          'quotaExceeded',
          appStrings.errOpenSubtitlesUnavailable,
        );
      }
      bytes.addAll(chunk);
    }
    return bytes;
  }

  /// Downloads the subtitle file referenced by [download] into a local file
  /// and returns its `file://` URI suitable for `SubtitleController.addFile`.
  Future<Uri> downloadToFile(
    OpenSubtitlesDownload download, {
    Directory? targetDir,
  }) async {
    final bytes = await downloadBytes(download);
    final dir =
        targetDir ??
        Directory('${Directory.systemTemp.path}/openplayx_opensubtitles');
    await dir.create(recursive: true);
    final safeName = sanitizeFileName(download.fileName);
    final file = File('${dir.path}/$safeName');
    await file.writeAsBytes(bytes, flush: true);
    return file.uri;
  }

  static String sanitizeFileName(String raw) {
    final base = raw
        .replaceAll(RegExp(r'[/\\:*?"<>|\x00-\x1f]'), '_')
        .trim();
    final name = base.isEmpty ? 'subtitle.srt' : base;
    final lower = name.toLowerCase();
    if (lower.endsWith('.srt') ||
        lower.endsWith('.vtt') ||
        lower.endsWith('.ass') ||
        lower.endsWith('.ssa') ||
        lower.endsWith('.sub')) {
      return name;
    }
    return '$name.srt';
  }

  void close() {
    _closed = true;
    _client.close(force: true);
  }
}
