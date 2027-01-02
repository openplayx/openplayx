import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data';

import '../analytics/failure_reason.dart';
import '../remote_access/remote_transport.dart';

import '../../core/models/media_age_rating.dart';
import '../../core/models/country_names.dart';
import '../../core/capabilities/source_capability.dart';
import '../../core/capabilities/media_chapter.dart';
import '../../core/capabilities/media_preview_capability.dart';
import '../../core/capabilities/metadata_capability.dart';
import '../../core/diagnostics/playback_startup.dart';
import '../../core/capabilities/source_subtitle.dart';
import 'file_sources.dart';
import 'media_server_subtitles.dart';
import 'mp4_index_preparation.dart';
import 'playback_warmup.dart';
import 'source_config.dart';
import 'source_schema.dart';
import 'stream_gateway.dart';
import 'stream_range_reader.dart';
import 'video_cache_pool.dart';
import 'video_read_ahead.dart';
import '../../l10n/l10n.dart';

Future<Object?> _decodeLargeMediaJson(String text) =>
    Isolate.run(() => jsonDecode(text));

/// Host-owned authenticated network boundary. URLs from a server response must
/// stay on the configured origin and inside its base path before adding secrets.
class SourceHttp {
  SourceHttp(
    this.config,
    String token, {
    String cacheNamespace = 'local',
    VideoCachePool? cachePool,
  }) : _diskScope = '$cacheNamespace/${config.kind.name}/${config.id}',
       _videoCache = cachePool ?? VideoCachePool.shared,
       _headers = config.kind == SourceKind.plex
          ? {
              'X-Plex-Token': token,
              'X-Plex-Client-Identifier': 'openplayx-${config.id}',
              'Accept': 'application/json',
            }
          : {
              // Jellyfin reads Authorization, Emby reads X-Emby-*.
              'Authorization':
                  'MediaBrowser Client="OpenPlayX", Device="OpenPlayX", DeviceId="${config.id}", Version="1", Token="$token"',
              if (config.kind == SourceKind.emby) ...{
                'X-Emby-Authorization':
                    'MediaBrowser Client="OpenPlayX", Device="OpenPlayX", DeviceId="${config.id}", Version="1", Token="$token"',
                'X-Emby-Token': token,
              },
              'Accept': 'application/json',
            };
  final SourceConfig config;
  final String _diskScope;
  final VideoCachePool _videoCache;
  final Map<String, String> _headers;
  bool _closed = false;
  final _connections = <_SourceHttpConnection>{};
  Future<_SourceHttpConnection> _connect({
    bool playback = false,
    bool preview = false,
  }) async {
    if (_closed) {
      throw PluginException('cancelled', appStrings.errConnectionClosed);
    }
    // While warm, API calls share one Relay route and HTTP client, so they
    // reuse its session, tunnel and keep-alive connections.
    final warm = _warmBase;
    if (!playback && warm != null && !warm._closed) {
      return _SourceHttpConnection(warm.client, warm.address, () {});
    }
    final remote = config.remoteAccess == null
        ? null
        : await RemoteTransport.acquire(
            playback && config.remoteAccess?.managedSession != null
                ? config.copyWith(
                    remoteAccess: config.remoteAccess!.forPlaybackSession(),
                  )
                : config,
          );
    final client = remote == null
        ? (preview ? _previewClient ??= _directClient(1) : _client)
        : (HttpClient()
            ..connectionTimeout = Duration(
              seconds: config.requestTimeoutSeconds,
            )
            ..maxConnectionsPerHost = sourceHttpConnections(config)
            // A new connection over a Relay costs several round trips.
            ..idleTimeout = const Duration(seconds: 60));
    remote?.configure(client);
    late final _SourceHttpConnection connection;
    connection = _SourceHttpConnection(
      client,
      remote?.address ?? Uri.parse(config.address),
      () {
        if (remote != null) client.close(force: true);
        remote?.close();
        _connections.remove(connection);
      },
    );
    if (_closed) {
      connection.close();
      throw PluginException('cancelled', appStrings.errConnectionClosed);
    }
    _connections.add(connection);
    return connection;
  }

  // Keep headroom above maxConcurrentRequests so foreground playback probes
  // and streams are not blocked behind slow background library scans.
  late final HttpClient _client = _directClient(sourceHttpConnections(config));

  /// Playback of a direct source uses [_client] as well, where a thumbnail
  /// could keep it waiting for a free connection.
  HttpClient? _previewClient;

  HttpClient _directClient(int connections) => HttpClient()
    ..connectionTimeout = Duration(seconds: config.requestTimeoutSeconds)
    ..maxConnectionsPerHost = connections;
  Uri uri(String path, [Map<String, String> query = const {}, Uri? endpoint]) {
    final base = endpoint ?? Uri.parse(config.address);
    if (path
        .split('/')
        .any(
          (s) =>
              Uri.decodeComponent(s) == '..' || Uri.decodeComponent(s) == '.',
        )) {
      throw PluginException(
        'permissionDenied',
        appStrings.errUnsafeResourceUrl,
      );
    }
    final relative = Uri.parse(path);
    if (relative.hasScheme ||
        relative.hasAuthority ||
        relative.hasQuery ||
        relative.hasFragment ||
        relative.pathSegments.any(
          (s) => s == '..' || s == '.' || s.contains('\\'),
        )) {
      throw PluginException(
        'permissionDenied',
        appStrings.errUnsafeResourceUrl,
      );
    }
    final prefix = base.path.replaceFirst(RegExp(r'/+$'), '');
    return base.replace(
      path: '$prefix/${relative.path.replaceFirst(RegExp(r'^/+'), '')}',
      queryParameters: query.isEmpty ? null : query,
    );
  }

  Future<Map<String, dynamic>> json(
    String path, [
    Map<String, String> query = const {},
  ]) async => await _decode(path, query) as Map<String, dynamic>;

  Future<List<dynamic>> jsonList(
    String path, [
    Map<String, String> query = const {},
  ]) async => await _decode(path, query) as List<dynamic>;

  Future<Object?> request(
    String path, {
    String method = 'POST',
    Map<String, String> query = const {},
    Map<String, dynamic>? body,
  }) => _decode(path, query, method: method, body: body);

  Future<Object?> _decode(
    String path,
    Map<String, String> query, {
    String method = 'GET',
    Map<String, dynamic>? body,
  }) async {
    final connection = await _connect();
    try {
      final request = await connection.client.openUrl(
        method,
        uri(path, query, connection.address),
      );
      request.followRedirects = false;
      _headers.forEach(request.headers.set);
      if (body != null) {
        final bytes = utf8.encode(jsonEncode(body));
        request.headers.contentType = ContentType.json;
        // Emby takes a body of unknown length for an empty one.
        request.contentLength = bytes.length;
        request.add(bytes);
      }
      final response = await request.close().timeout(
        Duration(seconds: config.requestTimeoutSeconds),
        onTimeout: () {
          request.abort();
          throw TimeoutException('Media server request timed out');
        },
      );
      if (response.statusCode < 200 || response.statusCode >= 300) {
        await response.drain<void>();
        throw PluginException(
          switch (response.statusCode) {
            401 => 'authRequired',
            403 => 'permissionDenied',
            404 => 'notFound',
            429 || 503 => 'rateLimited',
            _ => 'networkUnavailable',
          },
          switch (response.statusCode) {
            401 => appStrings.errSignInFailed,
            403 => appStrings.errPathDenied,
            404 => appStrings.errFileNotFound,
            _ => appStrings.errMediaServerHttp(response.statusCode),
          },
          retryable: response.statusCode >= 500 || response.statusCode == 429,
          reason: switch (response.statusCode) {
            401 || 403 || 404 => null,
            final status => httpFailureReason(status),
          },
        );
      }
      final text = await utf8.decoder
          .bind(response)
          .timeout(Duration(seconds: config.requestTimeoutSeconds))
          .join();
      if (text.isEmpty) return null;
      return config.kind.mediaBrowser && text.length >= 64 * 1024
          ? await _decodeLargeMediaJson(text)
          : jsonDecode(text);
    } finally {
      connection.close();
    }
  }

  Future<List<int>> attachment(
    String path, {
    required int maxBytes,
    Map<String, String> query = const {},
    bool subtitle = false,
    Future<void>? cancelled,
  }) async {
    final connection = await _connect();
    HttpClientRequest? opened;
    var completed = false, stopped = false;
    void checkWanted() {
      if (!stopped) return;
      throw PluginException('cancelled', appStrings.errConnectionClosed);
    }

    if (cancelled != null) {
      unawaited(
        cancelled.then((_) {
          stopped = true;
          if (!completed) opened?.abort();
        }),
      );
    }
    try {
      final request = await connection.client.getUrl(
        uri(path, query, connection.address),
      );
      opened = request;
      checkWanted();
      request.followRedirects = false;
      _headers.forEach(request.headers.set);
      final response = await request.close().timeout(
        Duration(seconds: config.requestTimeoutSeconds),
        onTimeout: () {
          request.abort();
          throw TimeoutException('Artwork response timed out');
        },
      );
      final type = response.headers.contentType?.mimeType;
      if (subtitle && response.statusCode != 200) {
        await response.listen(null).cancel();
        throw PluginException(
          response.statusCode == 401 ? 'authRequired' : 'notFound',
          appStrings.errAttachmentNotFound,
        );
      }
      if (!subtitle &&
          (response.statusCode != 200 ||
              !const {
                'image/jpeg',
                'image/png',
                'image/webp',
              }.contains(type))) {
        await response.listen(null).cancel();
        throw PluginException(
          'invalidArtwork',
          appStrings.errServerArtworkUnavailable,
        );
      }
      if (response.contentLength > maxBytes) {
        await response.listen(null).cancel();
        throw PluginException('quotaExceeded', appStrings.errImageTooLarge);
      }
      final bytes = <int>[];
      await for (final chunk in response.timeout(
        Duration(seconds: config.requestTimeoutSeconds),
      )) {
        checkWanted();
        if (bytes.length + chunk.length > maxBytes) {
          throw PluginException('quotaExceeded', appStrings.errImageTooLarge);
        }
        bytes.addAll(chunk);
      }
      completed = true;
      // Plex sends every subtitle as `text/html`, so only the content tells a
      // page of the server or of a proxy before it.
      if (subtitle && _isWebPage(bytes)) {
        throw PluginException('notFound', appStrings.errAttachmentNotFound);
      }
      return bytes;
    } finally {
      if (!completed) opened?.abort();
      connection.close();
    }
  }

  static bool _isWebPage(List<int> bytes) => RegExp(
    r'^\W*(!doctype\s+html|html[\s>])',
    caseSensitive: false,
  ).hasMatch(latin1.decode(bytes.take(256).toList()));

  /// A subtitle that the server keeps beside the media.
  Future<List<int>> subtitle(String path, Future<void> cancelled) => attachment(
    path,
    maxBytes: maxSourceSubtitleBytes,
    subtitle: true,
    cancelled: cancelled,
  );

  /// A sheet of thumbnails, over the same route and with the same headers as
  /// every other request. Completing [cancelled] ends it at any stage.
  Future<Uint8List> previewSheet(
    String path, {
    required Map<String, String> query,
    required int maxBytes,
    required Future<void> cancelled,
  }) {
    final limit = Duration(seconds: config.requestTimeoutSeconds);
    PluginException stopped() =>
        PluginException('cancelled', appStrings.errConnectionClosed);
    var stop = false;
    void Function()? abortRequest;
    // A request without an answer yet is aborted; the answer itself ends with
    // its subscription, see below.
    final cancel = cancelled.then<Uint8List>((_) {
      stop = true;
      abortRequest?.call();
      throw stopped();
    });
    Future<Uint8List> load() async {
      final connection = await _connect(preview: true);
      try {
        if (stop) throw stopped();
        final opened = await connection.client.getUrl(
          uri(path, query, connection.address),
        );
        abortRequest = opened.abort;
        if (stop) {
          opened.abort();
          throw stopped();
        }
        opened.followRedirects = false;
        _headers.forEach(opened.headers.set);
        final response = await opened.close().timeout(
          limit,
          onTimeout: () {
            opened.abort();
            throw TimeoutException('Preview response timed out');
          },
        );
        if (stop ||
            response.statusCode != 200 ||
            response.contentLength > maxBytes ||
            response.headers.contentType?.primaryType != 'image') {
          await response.listen(null).cancel();
          throw stop
              ? stopped()
              : PluginException(
                  'invalidArtwork',
                  appStrings.errServerArtworkUnavailable,
                );
        }
        final bytes = BytesBuilder(copy: false);
        final done = Completer<Uint8List>();
        void fail(Object error) {
          if (!done.isCompleted) done.completeError(error);
        }

        late final StreamSubscription<List<int>> body;
        body = response
            .timeout(limit)
            .listen(
              (chunk) {
                bytes.add(chunk);
                if (bytes.length <= maxBytes) return;
                fail(
                  PluginException('quotaExceeded', appStrings.errImageTooLarge),
                );
              },
              onError: fail,
              onDone: () {
                if (!done.isCompleted) done.complete(bytes.takeBytes());
              },
              cancelOnError: true,
            );
        unawaited(cancelled.then((_) => fail(stopped())));
        try {
          return await done.future;
        } finally {
          // Closes the connection of an answer that was not read to its end.
          unawaited(body.cancel());
        }
      } finally {
        connection.close();
      }
    }

    return Future.any([load(), cancel]);
  }

  // Warm-up over a Relay (see SourceWarmupCapability): the shared route for
  // API calls and one spare playback route, each with an open HTTP
  // connection, pinged every 10 s while the App is in the foreground.
  bool _cold = true;
  _SourceHttpConnection? _warmBase, _spare;
  final _warmup = PlaybackWarmup();
  Timer? _keepAlive;
  String? _pingPath;

  bool get _playbackScoped =>
      config.remoteAccess?.managedSession != null &&
      !config.remoteAccess!.managedSession!.containsKey('playbackKey');

  /// One cheap request on [connection]: opens (or keeps) its TCP/TLS
  /// connection. Any HTTP answer counts.
  Future<void> _ping(_SourceHttpConnection connection) async {
    final request = await connection.client.getUrl(
      uri(_pingPath!, const {}, connection.address),
    );
    request.followRedirects = false;
    _headers.forEach(request.headers.set);
    final response = await request.close().timeout(
      Duration(seconds: config.requestTimeoutSeconds),
      onTimeout: () {
        request.abort();
        throw TimeoutException('Media server ping timed out');
      },
    );
    await response.drain<void>();
  }

  Future<void> warmUp(String pingPath) async {
    if (config.remoteAccess == null || _closed) return;
    _cold = false;
    _pingPath = pingPath;
    _keepAlive ??= Timer.periodic(const Duration(seconds: 10), (_) {
      for (final c in [_warmBase, _spare]) {
        if (c == null || c._closed) continue;
        unawaited(
          _ping(c).catchError((Object _) {
            // A route that stopped answering is replaced, not handed out.
            if (identical(_spare, c)) {
              _spare = null;
              c.close();
              if (!_cold) unawaited(_prepareSpare().catchError((Object _) {}));
            } else if (identical(_warmBase, c)) {
              _warmBase = null;
              c.close();
            }
          }),
        );
      }
    });
    Future<void> base() async {
      var warm = _warmBase;
      if (warm == null || warm._closed) {
        warm = await _connect();
        if (_cold || _warmBase != null) {
          warm.close();
          return;
        }
        _warmBase = warm;
      }
      try {
        await _ping(warm);
      } catch (_) {
        if (identical(_warmBase, warm)) _warmBase = null;
        warm.close();
        rethrow;
      }
    }

    await Future.wait([
      base().catchError((Object _) {}),
      if (_playbackScoped) _prepareSpare().catchError((Object _) {}),
    ]);
  }

  Future<void> _prepareSpare() => _warmup.run(() async {
    if (_cold || _spare != null) return;
    final spare = await _connect(playback: true);
    try {
      await _ping(spare);
    } catch (_) {
      spare.close();
      rethrow;
    }
    if (_cold || _spare != null) {
      spare.close();
      return;
    }
    _spare = spare;
  });

  Future<void> coolDown() async {
    _cold = true;
    _keepAlive?.cancel();
    _keepAlive = null;
    _spare?.close();
    _spare = null;
    _warmBase?.close();
    _warmBase = null;
  }

  Future<PlayableStream> stream(
    String path, {
    Map<String, String> query = const {},
    String? filename,
    int? contentLength,
    Object? cacheVersion,
  }) async {
    var warmUse = 'ready';
    if (_spare == null) {
      warmUse = await _warmup.join() && _spare != null ? 'joined' : 'none';
    }
    final spare = _spare;
    _spare = null;
    if (_playbackScoped) {
      PlaybackStartup.current?.context({
        'warm_connection': spare?._closed == true ? 'stale' : warmUse,
      });
    }
    if (!_cold && _playbackScoped) {
      unawaited(_prepareSpare().catchError((Object _) {}));
    }
    final connection = spare != null && !spare._closed
        ? spare
        : await _connect(playback: true);
    try {
      final targetUri = uri(path, query, connection.address);
      if (contentLength != null && contentLength > 0) {
        final cached = await openCachedVideoStream(
          cacheFile: await _cacheFile(path, query, contentLength, cacheVersion),
          config: config,
          length: contentLength,
          filename: filename,
          startup: PlaybackStartup.current,
          openSource: () =>
              Future.value(_ranges(connection, targetUri, contentLength)),
        );
        return PlayableStream(
          cached.uri,
          playhead: cached.playhead,
          release: () async {
            try {
              await cached.release();
            } finally {
              connection.close();
            }
          },
        );
      }
      final stream = await StreamGateway.http(
        targetUri,
        _headers,
        filename: filename,
        sharedClient: connection.client,
        // A gateway may hand the film over from a cloud drive.
        followRedirects: true,
      );
      return PlayableStream(
        stream.uri,
        release: () async {
          try {
            await stream.release();
          } finally {
            connection.close();
          }
        },
      );
    } catch (_) {
      connection.close();
      rethrow;
    }
  }

  /// Where the original file at [path] is cached; null without the cache or
  /// a version of the file.
  Future<VideoCacheFile?> _cacheFile(
    String path,
    Map<String, String> query,
    int length,
    Object? version,
  ) async {
    if (!_videoCache.enabled || version == null) return null;
    final cachePath = query['MediaSourceId'] != null
        ? '$path#${query['MediaSourceId']}'
        : path;
    try {
      return await _videoCache.file(
        scope: _diskScope,
        path: cachePath,
        version: [cachePath, version, length],
        length: length,
      );
    } catch (_) {
      return null;
    }
  }

  RandomAccessFile _ranges(
    _SourceHttpConnection connection,
    Uri uri,
    int length,
  ) => httpRangeRandomAccessFile(
    client: connection.client,
    uri: uri,
    length: length,
    timeout: Duration(seconds: config.requestTimeoutSeconds),
    headers: _headers,
  );

  /// On this network the index arrives at once anyway.
  bool get preparesPlayback =>
      videoRouteForConfig(config) != VideoSourceRoute.lan;

  /// Reads the index of the MP4 that [stream] would open with the same
  /// arguments. Takes the connection of the API, not the one kept for playback.
  Future<void> prepareIndex(
    String path, {
    Map<String, String> query = const {},
    required int? contentLength,
    required Object? cacheVersion,
    required PlaybackPreparationCancellation cancellation,
  }) async {
    if (contentLength == null || contentLength <= 0) return;
    final disk = await _cacheFile(path, query, contentLength, cacheVersion);
    if (disk == null || cancellation.cancelled) return;
    final connection = await _connect();
    try {
      await prepareMp4Index(
        cacheFile: disk,
        open: () async => _ranges(
          connection,
          uri(path, query, connection.address),
          contentLength,
        ),
        cancellation: cancellation,
      );
    } finally {
      connection.close();
    }
  }

  /// Like [stream], for a playlist and the parts below its folder.
  Future<PlayableStream> hls(String path, Map<String, String> query) async {
    final connection = await _connect(playback: true);
    try {
      final stream = await StreamGateway.hls(
        uri(path, query, connection.address),
        _headers,
        client: connection.client,
      );
      return PlayableStream(
        stream.uri,
        release: () async {
          try {
            await stream.release();
          } finally {
            connection.close();
          }
        },
      );
    } catch (_) {
      connection.close();
      rethrow;
    }
  }

  void close() {
    unawaited(coolDown());
    _closed = true;
    for (final connection in _connections.toList()) {
      connection.close();
    }
    _client.close(force: true);
    _previewClient?.close(force: true);
  }
}

/// Servers name the format `mp4` or list all of its family, such as
/// `mov,mp4,m4a,3gp,3g2,mj2`.
bool _isMp4(Object? container) => '$container'
    .toLowerCase()
    .split(',')
    .any(const {'mp4', 'm4v', 'mov'}.contains);

class _SourceHttpConnection {
  _SourceHttpConnection(this.client, this.address, this._release);
  final HttpClient client;
  final Uri address;
  final void Function() _release;
  bool _closed = false;
  void close() {
    if (!_closed) {
      _closed = true;
      _release();
    }
  }
}

/// Jellyfin and Emby (same MediaBrowser API).
class JellyfinPlugin
    implements
        Plugin,
        SourceCapability,
        SearchCapability,
        RecentCapability,
        MetadataCapability,
        SourceAttachmentCapability,
        SourceWatchStateCapability,
        SourceWarmupCapability,
        SourcePlaybackPreparationCapability {
  JellyfinPlugin(this.config, this.http, {Duration? collectionsWait})
    : _collectionsWait =
          collectionsWait ??
          Duration(milliseconds: config.requestTimeoutSeconds * 500);

  /// The longest a scan page may take for the collections of its movies, half
  /// of what the whole page may take.
  final Duration _collectionsWait;

  @override
  Future<void> warmUp() => http.warmUp('/System/Info/Public');

  @override
  Future<void> coolDown() => http.coolDown();
  static const _fields =
      'MediaSourceCount,MediaSources,ParentId,Overview,Genres,ProviderIds,'
      'OriginalTitle,'
      'OfficialRating,PremiereDate,RunTimeTicks,CommunityRating,CriticRating,'
      'ProductionLocations,People,Taglines';

  /// [_fields] for a list. Emby leaves the year and all versions but one out
  /// unless asked; Jellyfin always sends them and does not know the names.
  String get _listFields => config.kind == SourceKind.emby
      ? '$_fields,ProductionYear,AlternateMediaSources'
      : _fields;

  /// Emby describes extras and further parts without their file unless asked.
  Map<String, String> get _fileFields => {
    if (config.kind == SourceKind.emby) 'Fields': 'MediaSources',
  };
  static const _collectionsTtl = Duration(minutes: 2);
  static const _collectionsPageSize = 200;
  static const _maxBoxSets = 500;
  final _metadata = <String, ({SourceMediaInfo info, DateTime at})>{};
  final _browsePending = <String, Future<BrowseResult>>{};
  final _lookupPending = <String, Future<SourceMediaInfo?>>{};
  Map<String, Map<String, String>>? _movieCollections;
  DateTime? _movieCollectionsAt;
  Future<Map<String, Map<String, String>>>? _movieCollectionsPending;

  /// Movies of a running scan, by the folder they were listed in, that went
  /// out before their collections were known.
  final _withoutCollections = <String?, List<Map<String, dynamic>>>{};

  /// Series the server found no metadata for, see [_unscraped].
  final _unscrapedSeries = <String>{};
  bool _closed = false;

  @override
  Future<void> setWatched(
    List<ResourceRef> resources,
    bool watched,
    CallContext context,
  ) async {
    final ids = <String>{};
    for (final ref in resources) {
      checkOwnership(config.id, ref, context);
      ids.add(ref.id.startsWith('version:') ? ref.id.split(':')[1] : ref.id);
    }
    for (final id in ids) {
      await http.request(
        'Users/${Uri.encodeComponent(config.userId)}/PlayedItems/${Uri.encodeComponent(id)}',
        method: watched ? 'POST' : 'DELETE',
      );
    }
  }

  /// Waits for the collections while the page that began with [elapsed] has
  /// time left. A large server needs longer to list them than one page may
  /// take; loading goes on and later pages find the result. False when they
  /// are not known yet.
  Future<bool> _awaitMovieCollections(Stopwatch elapsed) async {
    final loading = _ensureMovieCollections();
    final left = _collectionsWait - elapsed.elapsed;
    try {
      await loading.timeout(left.isNegative ? Duration.zero : left);
      return true;
    } on TimeoutException {
      return _movieCollections != null;
    }
  }

  Future<Map<String, Map<String, String>>> _ensureMovieCollections() {
    final cached = _movieCollections;
    final at = _movieCollectionsAt;
    if (cached != null &&
        at != null &&
        DateTime.now().difference(at) < _collectionsTtl) {
      return Future.value(cached);
    }
    return _movieCollectionsPending ??= _loadMovieCollections().whenComplete(
      () => _movieCollectionsPending = null,
    );
  }

  Future<Map<String, Map<String, String>>> _loadMovieCollections() async {
    try {
      final boxSets = <({String itemId, String collectionId, String name})>[];
      var offset = 0;
      while (boxSets.length < _maxBoxSets) {
        final result = await http.json(
          'Users/${Uri.encodeComponent(config.userId)}/Items',
          {
            'IncludeItemTypes': 'BoxSet',
            'Recursive': 'true',
            'StartIndex': '$offset',
            'Limit': '${_collectionsPageSize + 1}',
            'EnableTotalRecordCount': 'false',
            'EnableUserData': 'false',
            'ImageTypeLimit': '0',
            'Fields': 'ProviderIds',
            'SortBy': 'SortName',
            'SortOrder': 'Ascending',
          },
        );
        final raw = result['Items'] as List? ?? const [];
        final page = raw
            .take(_collectionsPageSize)
            .whereType<Map<String, dynamic>>();
        var count = 0;
        for (final item in page) {
          count++;
          if (item['Type'] != 'BoxSet') continue;
          final id = item['Id'];
          final name = item['Name'];
          if (id is String &&
              id.isNotEmpty &&
              name is String &&
              name.trim().isNotEmpty) {
            String? tmdbId;
            if (item['ProviderIds'] case final Map<dynamic, dynamic> providers) {
              for (final entry in providers.entries) {
                if (entry.key.toString().toLowerCase() == 'tmdb') {
                  final candidate = entry.value?.toString().trim();
                  if (candidate != null &&
                      RegExp(r'^[1-9]\d{0,11}$').hasMatch(candidate)) {
                    tmdbId = candidate;
                  }
                  break;
                }
              }
            }
            boxSets.add((
              itemId: id,
              collectionId: tmdbId ?? 'server:${config.id}:boxset:$id',
              name: name.trim(),
            ));
            if (boxSets.length >= _maxBoxSets) break;
          }
        }
        if (count == 0 || raw.length <= _collectionsPageSize) break;
        offset += count;
      }

      // A few at a time: one after the other takes minutes for hundreds of
      // collections, all at once would keep the server from everything else.
      final members = List.filled(boxSets.length, const <String>[]);
      var nextBoxSet = 0;
      Future<List<String>> moviesOf(String boxSet) async {
        final movies = <String>[];
        var childOffset = 0;
        while (true) {
          final children = await http.json(
            'Users/${Uri.encodeComponent(config.userId)}/Items',
            {
              'ParentId': boxSet,
              'IncludeItemTypes': 'Movie',
              'StartIndex': '$childOffset',
              'Limit': '${_collectionsPageSize + 1}',
              'EnableTotalRecordCount': 'false',
              'EnableUserData': 'false',
              'ImageTypeLimit': '0',
              'Fields': config.kind == SourceKind.emby
                  ? 'MediaSources,AlternateMediaSources'
                  : 'MediaSources',
            },
          );
          final raw = children['Items'] as List? ?? const [];
          final page = raw
              .take(_collectionsPageSize)
              .whereType<Map<String, dynamic>>();
          var count = 0;
          for (final item in page) {
            count++;
            if (item['Type'] != 'Movie') continue;
            final movieId = item['Id'];
            if (movieId is String && movieId.isNotEmpty) movies.add(movieId);
            // Every version is an item of its own on Emby, and a collection
            // may name another one than the folder of the movie does.
            for (final source in item['MediaSources'] as List? ?? const []) {
              if (source case {'ItemId': final String version}
                  when version.isNotEmpty && version != movieId) {
                movies.add(version);
              }
            }
          }
          if (count == 0 || raw.length <= _collectionsPageSize) break;
          childOffset += count;
        }
        return movies;
      }

      Future<void> work() async {
        while (nextBoxSet < boxSets.length && !_closed) {
          final index = nextBoxSet++;
          members[index] = await moviesOf(boxSets[index].itemId);
        }
      }

      await Future.wait([
        for (var i = 0; i < config.maxConcurrentRequests.clamp(1, 4); i++)
          work(),
      ]);
      final map = <String, Map<String, String>>{};
      for (final (index, boxSet) in boxSets.indexed) {
        for (final movie in members[index]) {
          map.putIfAbsent(
            movie,
            () => {'id': boxSet.collectionId, 'name': boxSet.name},
          );
        }
      }
      if (!_closed) {
        _movieCollections = map;
        _movieCollectionsAt = DateTime.now();
      }
      return map;
    } catch (_) {
      // Not asked again for every page of the scan.
      _movieCollectionsAt = DateTime.now();
      return _movieCollections ??= const {};
    }
  }

  SourceMediaInfo? _remember(
    Map<String, dynamic> item, {
    Map<String, String>? collection,
  }) {
    final resolvedCollection =
        collection ??
        (item['Type'] == 'Movie' ? (_movieCollections?[item['Id']]) : null);
    final info = _jellyfinInfo(
      item,
      sourceId: config.id,
      collection: resolvedCollection,
      hasMetadata: !_unscraped(item),
    );
    if (info != null && !_closed) {
      _metadata.remove(info.id);
      _metadata[info.id] = (info: info, at: DateTime.now());
      while (_metadata.length > 400) {
        _metadata.remove(_metadata.keys.first);
      }
    }
    return info;
  }

  /// Whether the server found nothing about [item], so that the App should
  /// look for it as it does for a file. Only when it says so about every
  /// field: a title with anything the user or a provider filled in stays as
  /// the server shows it. Without metadata Jellyfin and Emby still take the
  /// name and year from the file and may cut a picture out of the video.
  bool _unscraped(Map<String, dynamic> item) {
    final type = item['Type'];
    if (type == 'Season' || type == 'Episode') {
      // Many episodes of a known series lack a description of their own.
      if (!_unscrapedSeries.contains(item['SeriesId'])) return false;
    } else if (type != 'Movie' && type != 'Series') {
      return false;
    }
    bool blank(Object? value) =>
        value == null ||
        value is String && value.trim().isEmpty ||
        value is num && value <= 0 ||
        value is Iterable && value.isEmpty ||
        value is Map && value.isEmpty;
    final unscraped =
        // Sent empty; missing means that nobody asked for it.
        item['ProviderIds'] is Map &&
        const [
          'ProviderIds',
          'Overview',
          'Genres',
          'OfficialRating',
          'CommunityRating',
          'CriticRating',
          'PremiereDate',
          'ProductionLocations',
          'People',
          'Taglines',
          'BackdropImageTags',
        ].every((field) => blank(item[field])) &&
        (item['ImageTags'] as Map?)?.containsKey('Logo') != true;
    final id = item['Id'];
    if (type == 'Series' && id is String) {
      unscraped ? _unscrapedSeries.add(id) : _unscrapedSeries.remove(id);
    }
    return unscraped;
  }

  Future<SourceMediaInfo?> _lookup(String id) async {
    final cached = _metadata[id];
    if (cached != null &&
        DateTime.now().difference(cached.at) < const Duration(seconds: 30)) {
      return cached.info;
    }
    return _lookupPending[id] ??=
        (() async {
          final item = await http.json(
            'Users/${Uri.encodeComponent(config.userId)}/Items/${Uri.encodeComponent(id)}',
          );
          return _remember(item);
        })().whenComplete(() {
          unawaited(_lookupPending.remove(id));
        });
  }

  /// What [item] is. An episode names its series, but only the series itself
  /// has the ID that catalogs list its episodes under.
  Future<SourceWork?> _work(Map<String, dynamic> item) async {
    final info = _jellyfinInfo(item);
    if (info == null) return null;
    final seriesId = item['SeriesId'];
    return _sourceWork(
      info,
      seriesTitle: item['SeriesName'],
      series: () async => seriesId is String && seriesId.isNotEmpty
          ? await _lookup(seriesId)
          : null,
    );
  }

  static const _extrasPrefix = 'extras:';
  static const _partsPrefix = 'parts:';

  bool get _isJellyfinOrEmby =>
      config.kind == SourceKind.jellyfin || config.kind == SourceKind.emby;

  List<String> _relatedNodes(Map<String, dynamic> item, BrowseRequest request) {
    if (!request.forLibraryScan ||
        !_isJellyfinOrEmby ||
        item['Type'] != 'Movie') {
      return const [];
    }
    final id = item['Id'];
    return [
      if ((item['SpecialFeatureCount'] as int? ?? 0) > 0) '$_extrasPrefix$id',
      if ((item['PartCount'] as int? ?? 0) > 1) '$_partsPrefix$id',
    ];
  }

  /// Whether [source] is the file of the item [id] itself and not of another
  /// version, which only Emby tells. Such a file goes by the ID of the item,
  /// as it does without other versions: the library keeps it, and with it the
  /// progress, when a version is added or found later.
  static bool _isOwnFile(Map<String, dynamic> source, Object? id) =>
      source['ItemId'] is String && source['ItemId'] == id;

  static String? _fileNameFromPath(Object? path) => path is String
      ? path
            .replaceAll('\\', '/')
            .split('/')
            .where((segment) => segment.isNotEmpty)
            .lastOrNull
      : null;

  SourceEntry _entry(
    Map<String, dynamic> item, {
    List<String> relatedScanNodes = const [],
    bool groupVersions = true,
    SourceMediaInfo? media,
  }) {
    final sources = (item['MediaSources'] as List? ?? const [])
        .cast<Map<String, dynamic>>();
    final versions =
        (item['MediaSourceCount'] as int? ?? 0) > 1 || sources.length > 1;
    if (groupVersions && versions) {
      return SourceEntry(
        ResourceRef(config.id, 'versions:${item['Id']}'),
        item['Name'] as String? ?? appStrings.untitled,
        media: media ?? _remember(item),
        isFolder: true,
        relatedScanNodes: relatedScanNodes,
      );
    }
    // A single file keeps its real file name and size from the media source,
    // so quality tags inside the name survive as they do on file sources.
    final source = sources.length == 1 ? sources.single : null;
    final fileName = _fileNameFromPath(
      source?['Path'] ?? (media == null ? null : item['Path']),
    );
    return SourceEntry(
      ResourceRef(config.id, item['Id'] as String),
      fileName ?? item['Name'] as String? ?? appStrings.untitled,
      media: media ?? _remember(item),
      isFolder: item['IsFolder'] == true,
      size: source?['Size'] is num ? (source?['Size'] as num).toInt() : null,
      relatedScanNodes: relatedScanNodes,
    );
  }

  static const _nonVideoCollections = {'music', 'photos', 'books'};
  static const _nonVideoTypes = {
    'Audio',
    'Photo',
    'PhotoAlbum',
    'Book',
    'AudioBook',
  };

  static bool _listed(
    Map<String, dynamic> item, {
    bool forLibraryScan = false,
  }) {
    if (forLibraryScan) {
      if (item['MediaType'] == 'Audio' ||
          _nonVideoTypes.contains(item['Type'])) {
        return false;
      }
      final collectionType = (item['CollectionType'] as String?)?.toLowerCase();
      if (collectionType != null &&
          _nonVideoCollections.contains(collectionType)) {
        return false;
      }
    }
    return item['IsFolder'] == true ||
        item['MediaType'] == 'Video' ||
        (!forLibraryScan && item['MediaType'] == 'Audio');
  }

  @override
  Future<List<SourceEntry>> recent(int limit, CallContext context) async {
    checkOwnership(config.id, null, context);
    final items = await http.jsonList(
      'Users/${Uri.encodeComponent(config.userId)}/Items/Latest',
      {
        'Limit': '$limit',
        'Fields': _listFields,
        'IncludeItemTypes': 'Movie,Series,Episode,Video,MusicVideo',
      },
    );
    return items
        .cast<Map<String, dynamic>>()
        .where((item) => _listed(item, forLibraryScan: true))
        .map(_entry)
        .toList();
  }

  final SourceConfig config;
  final SourceHttp http;
  final _playbackStreams = <PlayableStream>{};

  /// Largest file of one Trickplay sheet.
  static const _maxPreviewBytes = 8 * 1024 * 1024;

  /// Thumbnails narrower than this look coarse.
  static const _previewWidth = 240;

  /// The chapters in the answer about [item]. They are those of the item
  /// itself, so they say nothing about a version from another file.
  static List<MediaChapter> _chapters(
    Map<String, dynamic> item,
    String sourceId,
  ) {
    // Emby may name the item's own version `mediasource_<id>`.
    String plain(Object? id) => '$id'
        .toLowerCase()
        .replaceFirst('mediasource_', '')
        .replaceAll('-', '');
    final chapters = item['Chapters'], sources = item['MediaSources'];
    if (chapters is! List ||
        sources is List &&
            sources.length > 1 &&
            plain(item['Id']) != plain(sourceId)) {
      return const [];
    }
    return [
      for (final chapter in chapters.take(MediaChapter.maxCount))
        if (chapter case {'StartPositionTicks': final int ticks})
          // Emby also marks where intros and credits are.
          if ((chapter['MarkerType'] ?? 'Chapter') == 'Chapter')
            MediaChapter(
              Duration(microseconds: ticks ~/ 10),
              chapter['Name'] is String ? chapter['Name'] as String : null,
            ),
    ];
  }

  /// The Trickplay sheets that the server generated for one version of
  /// [item], null without them: they are optional, and new in Jellyfin 10.9.
  /// `GET Users/{user}/Items/{id}` lists them by version and width.
  MediaPreviews? _previews(Map<String, dynamic> item, String sourceId) {
    final versions = item['Trickplay'];
    final widths = versions is Map ? versions[sourceId] : null;
    if (widths is! Map) return null;
    MediaPreviewGrid? best;
    for (final info in widths.values) {
      if (info is! Map) continue;
      final grid = MediaPreviewGrid.fromJson({
        'width': info['Width'],
        'height': info['Height'],
        'columns': info['TileWidth'],
        'rows': info['TileHeight'],
        'count': info['ThumbnailCount'],
        'interval': info['Interval'],
      });
      // The smallest that is not coarse, else the largest.
      if (grid != null &&
          (best == null ||
              (best.width < _previewWidth
                  ? grid.width > best.width
                  : grid.width >= _previewWidth && grid.width < best.width))) {
        best = grid;
      }
    }
    if (best == null) return null;
    final grid = best;
    return MediaPreviews(
      id: '${config.id}/${item['Id']}/$sourceId/${grid.width}',
      grid: grid,
      // A version is an item of its own. Servers before 12 look only at the
      // item in the path, so it names the version, not the title.
      load: (sheet, cancelled) => http.previewSheet(
        'Videos/${Uri.encodeComponent(sourceId)}/Trickplay/${grid.width}/$sheet.jpg',
        query: {'MediaSourceId': sourceId},
        maxBytes: _maxPreviewBytes,
        cancelled: cancelled,
      ),
    );
  }

  // Native engines decode these directly; the fallback asks for progressive
  // HTTP first and also accepts HLS through the credential-stripping proxy.
  static Map<String, dynamic> _profile(bool fallback) => {
    'Name': 'OpenPlayX native',
    'MaxStreamingBitrate': 200000000,
    'MaxStaticBitrate': 200000000,
    'DirectPlayProfiles': [
      {
        'Type': 'Video',
        'Container': 'mp4,mkv,webm,avi,mov,ts,mpegts,m2ts,mts,m4v,mpg,mpeg,vob,flv,wmv,asf,3gp',
        'VideoCodec': fallback
            ? 'h264'
            : 'h264,hevc,vvc,av1,vp8,vp9,mpeg2video,mpeg4,vc1',
        'AudioCodec': fallback ? 'aac' : 'aac,ac3,eac3,dts,truehd,flac,opus,vorbis,mp3,mp2,alac,pcm_s16le,pcm_s24le',
      },
      {'Type': 'Audio', 'Container': 'mp3,flac,ogg,opus,m4a,aac,wav'},
    ],
    'SubtitleProfiles': [
      for (final format in const [
        'srt',
        'subrip',
        'ass',
        'ssa',
        'vtt',
        'webvtt',
        'pgssub',
        'dvdsub',
        'dvbsub',
        'mov_text',
        'ttml',
        'smi',
        'sub',
      ]) ...[
        {'Format': format, 'Method': 'Embed'},
        {'Format': format, 'Method': 'External'},
      ],
    ],
    'TranscodingProfiles': [
      {
        'Type': 'Video',
        'Container': 'ts',
        'VideoCodec': 'h264',
        'AudioCodec': 'aac',
        'Protocol': 'http',
        'Context': 'Streaming',
      },
      {
        'Type': 'Video',
        'Container': 'ts',
        'VideoCodec': 'h264',
        'AudioCodec': 'aac',
        'Protocol': 'hls',
        'Context': 'Streaming',
      },
    ],
  };

  /// Reports of one playback to the server.
  ({
    String? id,
    PlaybackProgressReport progress,
    Future<void> Function({bool converted}) stop,
  })
  _session(String id, String sourceId, String? sessionId) {
    // The server keeps the resume point and played state from these reports.
    // Ticks are 100 ns.
    int? positionTicks;
    var started = false;
    Future<void> sending = Future.value();
    Map<String, dynamic> state() => {
      'ItemId': id,
      'MediaSourceId': sourceId,
      'PlaySessionId': sessionId,
      'PositionTicks': ?positionTicks,
    };
    Future<void> stop({bool converted = false}) async {
      if (sessionId == null) return;
      if (!started) {
        // A stop without a position counts as watched to the end. Ending the
        // conversion alone leaves the watch state as it is.
        if (!converted) return;
        try {
          await http.request(
            'Videos/ActiveEncodings',
            method: 'DELETE',
            query: {'deviceId': config.id, 'playSessionId': sessionId},
          );
        } catch (_) {
          // The server ends it by itself when nobody reads it any more.
        }
        return;
      }
      // A report that arrives after the stop would open the session again.
      await sending.timeout(const Duration(seconds: 2), onTimeout: () {});
      await http.request('Sessions/Playing/Stopped', body: state());
    }

    Future<void> progress(
      Duration position,
      Duration duration, {
      required bool paused,
      required bool completed,
    }) async {
      if (sessionId == null) return;
      positionTicks = (completed ? duration : position).inMicroseconds * 10;
      final body = {...state(), 'IsPaused': paused, 'CanSeek': true};
      final first = !started;
      started = true;
      final sent = sending.then((_) async {
        if (first) await http.request('Sessions/Playing', body: body);
        await http.request('Sessions/Playing/Progress', body: body);
      });
      sending = sent.catchError((Object _) {});
      await sent;
    }

    return (id: sessionId, progress: progress, stop: stop);
  }

  /// Path and query of a transcoding [raw] address on this server, without
  /// the credentials in it.
  ({String path, Map<String, String> query}) _transcodingAddress(String raw) {
    final url = Uri.parse(raw);
    final base = Uri.parse(config.address);
    final prefix = base.path.replaceFirst(RegExp(r'/+$'), '');
    if (url.hasFragment ||
        url.userInfo.isNotEmpty ||
        ((url.hasScheme || url.hasAuthority) &&
            (url.scheme != base.scheme ||
                url.host != base.host ||
                url.port != base.port ||
                !url.path.startsWith('$prefix/')))) {
      throw PluginException(
        'permissionDenied',
        appStrings.errUnsafeResourceUrl,
      );
    }
    var path = url.path;
    if (prefix.isNotEmpty && path.startsWith('$prefix/')) {
      path = path.substring(prefix.length);
    }
    return (
      path: path,
      query: Map<String, String>.from(url.queryParameters)
        ..removeWhere(
          (k, _) => {'apikey', 'api_key', 'token'}.contains(k.toLowerCase()),
        ),
    );
  }

  /// The server converts the video of [item] to H.264 with at most [lines]
  /// lines. Unlike the progressive stream of [_playback] the playlist covers
  /// the whole media, so that it can be sought.
  Future<PlayableStream> _lighter(
    String id,
    Map<String, dynamic> item,
    String sourceId,
    int lines,
  ) async {
    final bitrate = lines > 720 ? 10000000 : 5000000;
    Map<String, dynamic> atMost(String property, int value) => {
      'Condition': 'LessThanEqual',
      'Property': property,
      'Value': '$value',
      'IsRequired': false,
    };
    final info = await http.request(
      'Items/$id/PlaybackInfo',
      body: {
        'UserId': config.userId,
        'MediaSourceId': sourceId,
        'MaxStreamingBitrate': bitrate,
        'EnableDirectPlay': false,
        'EnableDirectStream': false,
        'EnableTranscoding': true,
        'AllowVideoStreamCopy': false,
        'AllowAudioStreamCopy': true,
        'DeviceProfile': {
          'Name': 'OpenPlayX native',
          'MaxStreamingBitrate': bitrate,
          'DirectPlayProfiles': <Object>[],
          'TranscodingProfiles': [
            {
              'Type': 'Video',
              'Container': 'ts',
              'VideoCodec': 'h264',
              'AudioCodec': 'aac',
              'Protocol': 'hls',
              'Context': 'Streaming',
              'MaxAudioChannels': '6',
            },
          ],
          'CodecProfiles': [
            {
              'Type': 'Video',
              'Codec': 'h264',
              'Conditions': [
                atMost('Width', (lines * 16 / 9).round()),
                atMost('Height', lines),
              ],
            },
          ],
        },
      },
    ) as Map<String, dynamic>;
    final source = (info['MediaSources'] as List? ?? [])
        .cast<Map<String, dynamic>>()
        .where((s) => s['Id'] == sourceId)
        .firstOrNull;
    final session = _session(id, sourceId, info['PlaySessionId'] as String?);
    PlayableStream? stream;
    try {
      final raw = source?['TranscodingUrl'] as String?;
      if (info['ErrorCode'] != null ||
          source?['SupportsTranscoding'] != true ||
          raw == null ||
          source!['TranscodingSubProtocol'] != 'hls') {
        throw PluginException('unsupported', appStrings.errNoPlayableVersion);
      }
      final (:path, :query) = _transcodingAddress(raw);
      final opened = stream = await http.hls(path, query);
      late final PlayableStream handle;
      handle = PlayableStream(
        opened.uri,
        playbackMethod: 'Transcode',
        progress: session.progress,
        previews: _previews(item, sourceId),
        chapters: _chapters(item, sourceId),
        watchState: _jellyfinWatchState(item),
        work: () => _work(item),
        subtitles: (_) async => mediaBrowserSubtitles(
          id,
          source,
          converted: true,
          read: http.subtitle,
        ),
        release: () async {
          try {
            await opened.release();
          } finally {
            _playbackStreams.remove(handle);
            await session.stop(converted: true);
          }
        },
      );
      _playbackStreams.add(handle);
      return handle;
    } catch (_) {
      await stream?.release();
      try {
        await session.stop(converted: true);
      } catch (_) {
        /* Preserve the negotiation error. */
      }
      rethrow;
    }
  }

  Future<PlayableStream> _playback(
    String id,
    String sourceId, {
    bool fallback = false,
    Map<String, dynamic>? item,
    MediaPreviews? previews,
    List<MediaChapter> chapters = const [],
  }) async {
    final info = await http.request(
      'Items/$id/PlaybackInfo',
      body: {
        'UserId': config.userId,
        'MediaSourceId': sourceId,
        'EnableDirectPlay': !fallback,
        // Emby offers the unplayable original once more where it may.
        'EnableDirectStream': !fallback,
        'EnableTranscoding': true,
        'AllowVideoStreamCopy': true,
        'AllowAudioStreamCopy': true,
        'DeviceProfile': _profile(fallback),
      },
    ) as Map<String, dynamic>;
    final errorCode = info['ErrorCode'] as String?;
    if (errorCode != null) {
      throw switch (errorCode) {
        'NotAllowed' => PluginException(
          'permissionDenied',
          appStrings.errPathDenied,
        ),
        'RateLimitExceeded' => PluginException(
          'rateLimited',
          appStrings.errCannotConnectService,
          retryable: true,
        ),
        'NoCompatibleStream' => PluginException(
          'unsupported',
          appStrings.errNoPlayableVersion,
        ),
        _ => PluginException(
          'unsupported',
          appStrings.errNoPlayableVersion,
          reason: 'server_error',
        ),
      };
    }
    final sources = (info['MediaSources'] as List? ?? [])
        .cast<Map<String, dynamic>>();
    final source =
        sources.where((s) => s['Id'] == sourceId).firstOrNull ??
        (sources.length == 1 ? sources.single : null);
    if (source == null) {
      throw PluginException('notFound', appStrings.errNoPlayableVersion);
    }
    final resolvedSourceId = (source['Id'] as String?)?.isNotEmpty == true
        ? source['Id'] as String
        : sourceId;
    final session = _session(
      id,
      resolvedSourceId,
      info['PlaySessionId'] as String?,
    );
    final sessionId = session.id;
    PlayableStream? stream;
    var method = 'DirectPlay';
    try {
      if (!fallback && source['SupportsDirectPlay'] == true) {
        stream = await http.stream(
          'Videos/$id/stream',
          query: {
            'Static': 'true',
            'MediaSourceId': resolvedSourceId,
            'PlaySessionId': ?sessionId,
          },
          filename: 'media.${source['Container'] ?? 'bin'}',
          contentLength: (source['Size'] as num?)?.toInt(),
          cacheVersion: source['ETag'] ?? item?['Etag'],
        );
      } else {
        final raw = source['TranscodingUrl'] as String?;
        final protocol = source['TranscodingSubProtocol'] as String?;
        if (source['SupportsTranscoding'] != true ||
            raw == null ||
            (protocol != 'http' && protocol != 'hls')) {
          throw PluginException('unsupported', appStrings.errNoPlayableVersion);
        }
        final (:path, :query) = _transcodingAddress(raw);
        final tracks = (source['MediaStreams'] as List? ?? [])
            .cast<Map<String, dynamic>>();
        bool copies(String type) {
          final track = tracks.where((s) => s['Type'] == type).firstOrNull;
          final output = query['${type}Codec']?.split(',') ?? [];
          return output.contains('copy') ||
              (track == null && type == 'Audio') ||
              (track?['Codec'] != null && output.contains(track!['Codec']));
        }

        // Jellyfin's progressive URL names the output codec even when its
        // encoder selects stream copy. Only container errors allow that
        // inference; bitrate/profile/range changes still require transcoding.
        final reasons = (query['TranscodeReasons'] ?? '')
            .split(',')
            .where((r) => r.isNotEmpty);
        method =
            protocol == 'http' &&
                copies('Video') &&
                copies('Audio') &&
                reasons.every(
                  {
                    'ContainerNotSupported',
                    'VideoCodecTagNotSupported',
                    'DirectPlayError',
                  }.contains,
                )
            ? 'Remux'
            : 'Transcode';
        stream = protocol == 'hls'
            ? await http.hls(path, query)
            : await http.stream(path, query: query, filename: 'media.ts');
      }
      final opened = stream;
      late final PlayableStream handle;
      handle = PlayableStream(
        opened.uri,
        playbackMethod: method,
        playhead: opened.playhead,
        fallback: !fallback && method == 'DirectPlay'
            ? () => _playback(
                id,
                sourceId,
                fallback: true,
                item: item,
                previews: previews,
                chapters: chapters,
              )
            : null,
        lighter: item == null
            ? null
            : (lines) => _lighter(id, item, sourceId, lines),
        progress: session.progress,
        previews: previews,
        chapters: chapters,
        watchState: item == null ? null : _jellyfinWatchState(item),
        work: item == null ? null : () => _work(item),
        subtitles: (_) async => mediaBrowserSubtitles(
          id,
          source,
          converted: method != 'DirectPlay',
          read: http.subtitle,
        ),
        release: () async {
          try {
            await opened.release();
          } finally {
            _playbackStreams.remove(handle);
            await session.stop(converted: method != 'DirectPlay');
          }
        },
      );
      _playbackStreams.add(handle);
      return handle;
    } catch (_) {
      await stream?.release();
      try {
        await session.stop(converted: method != 'DirectPlay');
      } catch (_) {
        /* Preserve the negotiation error. */
      }
      rethrow;
    }
  }

  @override
  PluginManifest get manifest => SourceSchemas.forKind(config.kind);
  @override
  Future<BrowseResult> browse(
    BrowseRequest request,
    CallContext context,
  ) async {
    checkOwnership(config.id, request.node, context);
    final key = jsonEncode([
      request.node?.id,
      request.search,
      request.offset,
      request.limit,
      request.forLibraryScan,
    ]);
    return _browsePending[key] ??= _browse(request).whenComplete(() {
      unawaited(_browsePending.remove(key));
    });
  }

  Future<BrowseResult> _browse(BrowseRequest request) async {
    final node = request.node?.id;
    final elapsed = Stopwatch()..start();
    if (request.forLibraryScan &&
        _isJellyfinOrEmby &&
        node != null &&
        node.startsWith(_partsPrefix)) {
      final parent = node.substring(_partsPrefix.length);
      final response = await http.json(
        'Videos/${Uri.encodeComponent(parent)}/AdditionalParts',
        {'userId': config.userId, ..._fileFields},
      );
      final parts = (response['Items'] as List)
          .whereType<Map<String, dynamic>>()
          .where(
            (item) =>
                item['Id'] is String &&
                item['Id'] != parent &&
                item['IsFolder'] != true &&
                item['MediaType'] == 'Video',
          );
      return pageEntries(
        [
          for (final (index, part) in parts.indexed)
            _entry(
              part,
              groupVersions: false,
              media: SourceMediaInfo(
                id: part['Id'] as String,
                title: part['Name'] as String? ?? appStrings.untitled,
                kind: SourceMediaInfo.moviePartKind,
                parentId: parent,
                episode: index + 2,
                watchState: _jellyfinWatchState(part),
              ),
            ),
        ],
        request,
        sorted: true,
      );
    }
    if (request.forLibraryScan &&
        _isJellyfinOrEmby &&
        node != null &&
        node.startsWith(_extrasPrefix)) {
      final parent = node.substring(_extrasPrefix.length);
      final items = await http.jsonList(
        'Users/${Uri.encodeComponent(config.userId)}/Items/${Uri.encodeComponent(parent)}/SpecialFeatures',
        _fileFields,
      );
      return pageEntries([
        for (final item in items.whereType<Map<String, dynamic>>())
          if (item['Id'] case final String id
              when id.isNotEmpty &&
                  id != parent &&
                  item['IsFolder'] != true &&
                  item['MediaType'] == 'Video')
            _entry({
              ...item,
              'Type': 'Video',
              'ParentId': parent,
            }, groupVersions: false),
      ], request);
    }
    if (request.node?.id.startsWith('versions:') == true) {
      final id = request.node!.id.substring(9);
      final item = await http.json(
        'Users/${Uri.encodeComponent(config.userId)}/Items/${Uri.encodeComponent(id)}',
      );
      if (request.forLibraryScan && item['Type'] == 'Movie') {
        await _awaitMovieCollections(elapsed);
      }
      final sources = (item['MediaSources'] as List? ?? [])
          .cast<Map<String, dynamic>>();
      return pageEntries(
        sources
            .map(
              (source) => SourceEntry(
                ResourceRef(
                  config.id,
                  _isOwnFile(source, id) ? id : 'version:$id:${source['Id']}',
                ),
                _fileNameFromPath(source['Path']) ??
                    source['Name'] as String? ??
                    '${source['Id']}',
                isFolder: false,
                media: _remember(item),
                size: source['Size'] is num
                    ? (source['Size'] as num).toInt()
                    : null,
                relatedScanNodes: _relatedNodes(item, request),
              ),
            )
            .toList(),
        request,
      );
    }
    // A lookahead item detects the last page without a full-library COUNT.
    final limit = request.limit.clamp(1, 200);
    final result = await http.json(
      'Users/${Uri.encodeComponent(config.userId)}/Items',
      {
        if (request.node != null) 'ParentId': request.node!.id,
        if (request.search != null) ...{
          'SearchTerm': request.search!,
          'Recursive': 'true',
        },
        'StartIndex': '${request.offset}',
        'Limit': '${limit + 1}',
        'EnableTotalRecordCount': 'false',
        'EnableUserData': '${request.forLibraryScan}',
        'ImageTypeLimit': '1',
        'Fields': [
          _listFields,
          if (request.forLibraryScan && _isJellyfinOrEmby)
            'SpecialFeatureCount,PartCount',
          // Emby leaves the date out of a list unless asked. Without it a
          // newer position on the server cannot be told from an older one.
          if (request.forLibraryScan && config.kind == SourceKind.emby)
            'UserDataLastPlayedDate',
        ].join(','),
        'SortBy': 'SortName',
        'SortOrder': 'Ascending',
      },
    );
    final raw = result['Items'] as List? ?? [];
    final pageItems = raw.take(limit).cast<Map<String, dynamic>>().toList();
    final count = pageItems.length;
    final next = request.offset + count;
    final more =
        count > 0 &&
        (raw.length > limit ||
            next < (result['TotalRecordCount'] as int? ?? next));
    if (request.forLibraryScan) {
      if (request.offset == 0) _withoutCollections.remove(node);
      final movies = pageItems
          .where((item) => item['Type'] == 'Movie')
          .toList();
      final late = _withoutCollections[node] ?? const [];
      if (movies.isNotEmpty || late.isNotEmpty) {
        if (await _awaitMovieCollections(elapsed)) {
          _withoutCollections.remove(node);
          // Listed once more with what is known now; the library updates them.
          pageItems.addAll(
            late.where((i) => _movieCollections?.containsKey(i['Id']) == true),
          );
        } else if (more) {
          _withoutCollections[node] = [...late, ...movies];
        } else {
          _withoutCollections.remove(node);
        }
      }
    }
    final entries = pageItems
        .where((item) => _listed(item, forLibraryScan: request.forLibraryScan))
        .map(
          (item) =>
              _entry(item, relatedScanNodes: _relatedNodes(item, request)),
        )
        .toList();
    return BrowseResult(entries, nextOffset: more ? next : null);
  }

  @override
  Future<BrowseResult> search(
    String query,
    BrowseRequest page,
    CallContext context,
  ) => browse(
    BrowseRequest(search: query, offset: page.offset, limit: page.limit),
    context,
  );

  /// The item behind [resource] and the file of it that plays.
  Future<
    ({String id, Map<String, dynamic> item, Map<String, dynamic> selected})
  >
  _select(ResourceRef resource) async {
    final selection = resource.id.startsWith('version:')
        ? resource.id.split(':')
        : null;
    final id = Uri.encodeComponent(
      selection == null ? resource.id : selection[1],
    );
    final item = await http.json(
      'Users/${Uri.encodeComponent(config.userId)}/Items/$id',
    );
    if (item['IsFolder'] == true ||
        !['Video', 'Audio'].contains(item['MediaType'])) {
      throw PluginException('invalidInput', appStrings.errChooseVideoOrAudio);
    }
    final sources = (item['MediaSources'] as List? ?? [])
        .cast<Map<String, dynamic>>();
    if (sources.isEmpty) {
      throw PluginException('notFound', appStrings.errNoPlayableVersion);
    }
    final selected = selection == null
        ? sources.where((s) => _isOwnFile(s, item['Id'])).firstOrNull ??
              sources.firstWhere(
                (s) => s['Id'] is String && (s['Id'] as String).isNotEmpty,
                orElse: () => sources.first,
              )
        : sources.where((s) => s['Id'] == selection[2]).firstOrNull;
    if (selected == null) {
      throw PluginException('invalidInput', appStrings.errReselectVersion);
    }
    return (id: id, item: item, selected: selected);
  }

  @override
  bool get preparesPlayback => http.preparesPlayback;

  @override
  Future<void> preparePlayback(
    ResourceRef resource,
    CallContext context,
    PlaybackPreparationCancellation cancellation,
  ) async {
    checkOwnership(config.id, resource, context);
    if (!preparesPlayback || cancellation.cancelled) return;
    final (:id, :item, :selected) = await _select(resource);
    if (item['MediaType'] != 'Video' || !_isMp4(selected['Container'])) return;
    // As [_playback] opens the original.
    await http.prepareIndex(
      'Videos/$id/stream',
      query: {'Static': 'true', 'MediaSourceId': '${selected['Id']}'},
      contentLength: (selected['Size'] as num?)?.toInt(),
      cacheVersion: selected['ETag'] ?? item['Etag'],
      cancellation: cancellation,
    );
  }

  @override
  Future<PlayableStream> resolve(
    ResolveRequest request,
    CallContext context,
  ) async {
    checkOwnership(config.id, request.resource, context);
    final (:id, :item, :selected) = await _select(request.resource);
    if ((config.kind == SourceKind.jellyfin ||
            config.kind == SourceKind.emby) &&
        item['MediaType'] == 'Video') {
      final sourceId = selected['Id'] as String;
      return _playback(
        id,
        sourceId,
        item: item,
        previews: _previews(item, sourceId),
        chapters: _chapters(item, sourceId),
      );
    }
    final stream = await http.stream(
      '${item['MediaType'] == 'Audio' ? 'Audio' : 'Videos'}/$id/stream',
      query: {'Static': 'true', 'MediaSourceId': selected['Id'] as String},
      filename: 'media.${selected['Container'] ?? item['Container'] ?? 'bin'}',
      contentLength: (selected['Size'] as num?)?.toInt(),
      cacheVersion: selected['ETag'] ?? item['Etag'],
    );
    return PlayableStream(
      stream.uri,
      playhead: stream.playhead,
      lighter: item['MediaType'] != 'Video'
          ? null
          : (lines) => _lighter(id, item, '${selected['Id']}', lines),
      chapters: _chapters(item, '${selected['Id']}'),
      release: stream.release,
    );
  }

  @override
  Set<MetadataAction> get actions => {MetadataAction.details};
  @override
  Future<MetadataResult> lookup(
    MetadataRequest request,
    CallContext context,
  ) async {
    checkMetadataRequest(config.id, request, context);
    final info = await _lookup(request.ref!.id);
    if (info == null ||
        info.id != request.ref!.id ||
        info.kind != request.kind.name) {
      throw PluginException(
        'invalidMetadata',
        appStrings.errServerIdentityMismatch,
      );
    }
    return MetadataResult([metadataFromSource(info, config.id)]);
  }

  @override
  Future<List<int>> readAttachment(
    ResourceRef ref,
    CallContext context, {
    required int maxBytes,
  }) async {
    final parts = checkServerArtwork(config.id, ref, context, maxBytes);
    final kind = parts[1];
    final imageType = switch (kind) {
      'poster' || 'thumbnail' => 'Primary',
      'logo' => 'Logo',
      _ => 'Backdrop',
    };
    return http.attachment(
      'Items/${Uri.encodeComponent(parts[2])}/Images/$imageType/0',
      maxBytes: maxBytes,
      query: {
        'MaxWidth': switch (kind) {
          'poster' || 'thumbnail' => '780',
          'logo' => '800',
          _ => '1920',
        },
        if (kind != 'logo') 'Quality': '85',
      },
    );
  }

  @override
  Future<void> dispose() async {
    _closed = true;
    _metadata.clear();
    _movieCollections = null;
    _movieCollectionsAt = null;
    _withoutCollections.clear();
    _unscrapedSeries.clear();
    try {
      await Future.wait(_playbackStreams.toList().map((s) => s.release()));
    } finally {
      http.close();
    }
  }
}

/// What Plex is told about one item. Streams of it share this while one takes
/// over from another: "stopped" ends every conversion of the item for this
/// device, also the one that plays by then.
class _PlexWatching {
  int streams = 0;
  var position = Duration.zero, duration = Duration.zero;
  bool reported = false;
}

class PlexPlugin
    implements
        Plugin,
        SourceCapability,
        SearchCapability,
        RecentCapability,
        MetadataCapability,
        SourceAttachmentCapability,
        SourceWatchStateCapability,
        SourceWarmupCapability,
        SourcePlaybackPreparationCapability {
  PlexPlugin(this.config, this.http);

  @override
  Future<void> setWatched(
    List<ResourceRef> resources,
    bool watched,
    CallContext context,
  ) async {
    final keys = <String>{};
    for (final ref in resources) {
      checkOwnership(config.id, ref, context);
      final key = RegExp(r'^(?:part:([^:/]+):|/library/metadata/([^/]+)$)')
          .firstMatch(ref.id);
      if ((key?.group(1) ?? key?.group(2)) case final id?) keys.add(id);
    }
    for (final key in keys) {
      await http.request(
        watched ? '/:/scrobble' : '/:/unscrobble',
        method: 'GET',
        query: {'key': key, 'identifier': 'com.plexapp.plugins.library'},
      );
    }
  }

  @override
  Future<void> warmUp() => http.warmUp('/identity');

  @override
  Future<void> coolDown() => http.coolDown();

  static const _extrasPrefix = 'extras:';
  static const _partsPrefix = 'parts:';

  final _logoPaths = <String, String>{};
  final _partItems = <String, Map<String, dynamic>>{};
  final _personThumbPaths = <String, String>{};

  void _rememberPlexItem(Map<String, dynamic> item) {
    final id = item['ratingKey']?.toString();
    if (id == null || id.isEmpty) return;
    final logo = _plexClearLogo(item);
    if (logo != null) {
      _logoPaths.remove(id);
      _logoPaths[id] = logo;
      while (_logoPaths.length > 400) {
        _logoPaths.remove(_logoPaths.keys.first);
      }
    }
    for (final key in const ['Role', 'Director']) {
      for (final p
          in (item[key] as List? ?? const []).whereType<Map<dynamic, dynamic>>()) {
        final pid = _plexPersonId(p);
        final thumb = p['thumb'];
        if (pid != null && thumb is String && thumb.trim().startsWith('/')) {
          final artKey = 'person-$pid';
          _personThumbPaths.remove(artKey);
          _personThumbPaths[artKey] = thumb.trim();
          while (_personThumbPaths.length > 800) {
            _personThumbPaths.remove(_personThumbPaths.keys.first);
          }
        }
      }
    }
    final mediaList = (item['Media'] as List? ?? const [])
        .whereType<Map<String, dynamic>>()
        .toList();
    if (mediaList.length == 1 &&
        ((mediaList.single['Part'] as List?)?.length ?? 0) > 1) {
      _partItems.remove(id);
      _partItems[id] = item;
      while (_partItems.length > 100) {
        _partItems.remove(_partItems.keys.first);
      }
    }
  }

  static bool _isExcludedFromVideoScan(
    Map<String, dynamic> item, {
    bool root = false,
  }) {
    final type = item['type'];
    if (root) return type == 'artist' || type == 'photo';
    return type == 'track' ||
        type == 'album' ||
        type == 'artist' ||
        type == 'photo' ||
        type == 'photoalbum';
  }

  static bool _isVirtualAllLeaves(Map<String, dynamic> item) =>
      item['ratingKey'] == null &&
      (item['key'] as String? ?? '').endsWith('/allLeaves');

  SourceEntry _entry(
    Map<String, dynamic> item, {
    bool root = false,
    bool forLibraryScan = false,
    bool hasExtras = false,
  }) {
    if (!root) _rememberPlexItem(item);
    final folder =
        root || !['movie', 'episode', 'track', 'clip'].contains(item['type']);
    final key = root
        ? '/library/sections/${Uri.encodeComponent('${item['key']}')}/all'
        : folder
        ? "${'${item['key']}'.replaceFirst(RegExp(r'/children$'), '')}/children"
        : '${item['key']}';
    final mediaList = (item['Media'] as List? ?? const [])
        .whereType<Map<String, dynamic>>()
        .toList();
    final ratingKey = item['ratingKey']?.toString();
    final singleMediaParts = mediaList.length == 1
        ? (mediaList.single['Part'] as List? ?? const [])
              .whereType<Map<String, dynamic>>()
              .toList()
        : const <Map<String, dynamic>>[];
    final isMultipartMovie =
        !folder &&
        forLibraryScan &&
        item['type'] == 'movie' &&
        ratingKey != null &&
        ratingKey.isNotEmpty &&
        singleMediaParts.length > 1;
    final multiple =
        !folder &&
        !isMultipartMovie &&
        mediaList.fold<int>(
              0,
              (n, m) => n + (m['Part'] as List? ?? const []).length,
            ) >
            1;
    final relatedScanNodes = <String>[
      if (hasExtras) '$_extrasPrefix$ratingKey',
      if (isMultipartMovie) '$_partsPrefix$ratingKey',
    ];
    if (isMultipartMovie) {
      final firstPart = singleMediaParts.first;
      final partKey = firstPart['key'] as String?;
      final refId = partKey != null && partKey.isNotEmpty
          ? 'part:$ratingKey:0:0:$partKey'
          : key;
      return SourceEntry(
        ResourceRef(config.id, refId),
        JellyfinPlugin._fileNameFromPath(firstPart['file']) ??
            item['title'] as String? ??
            appStrings.untitled,
        isFolder: false,
        media: _plexInfo(item, sourceId: config.id),
        size: firstPart['size'] is num
            ? (firstPart['size'] as num).toInt()
            : null,
        relatedScanNodes: relatedScanNodes,
      );
    }
    final singlePart = !folder && !multiple && singleMediaParts.length == 1
        ? singleMediaParts.single
        : null;
    return SourceEntry(
      ResourceRef(config.id, multiple ? 'versions:$key' : key),
      JellyfinPlugin._fileNameFromPath(singlePart?['file']) ??
          item['title'] as String? ??
          appStrings.untitled,
      isFolder: folder || multiple,
      media: root ? null : _plexInfo(item, sourceId: config.id),
      size: singlePart?['size'] is num
          ? (singlePart!['size'] as num).toInt()
          : null,
      relatedScanNodes: relatedScanNodes,
    );
  }

  @override
  Future<List<SourceEntry>> recent(int limit, CallContext context) async {
    checkOwnership(config.id, null, context);
    final json = await http.json('/library/recentlyAdded', {
      'X-Plex-Container-Start': '0',
      'X-Plex-Container-Size': '$limit',
      'includeGuids': '1',
    });
    final items = (json['MediaContainer']['Metadata'] as List? ?? [])
        .cast<Map<String, dynamic>>();
    return items
        .where((item) => !_isExcludedFromVideoScan(item))
        .map((item) => _entry(item, forLibraryScan: true))
        .toList();
  }

  final SourceConfig config;
  final SourceHttp http;
  @override
  PluginManifest get manifest => SourceSchemas.forKind(SourceKind.plex);
  @override
  Future<BrowseResult> browse(
    BrowseRequest request,
    CallContext context,
  ) async {
    checkOwnership(config.id, request.node, context);
    if (request.node?.id.startsWith(_extrasPrefix) == true) {
      final parent = request.node!.id.substring(_extrasPrefix.length);
      final json = await http.json(
        '/library/metadata/${Uri.encodeComponent(parent)}',
        {'includeExtras': '1'},
      );
      final metadata = (json['MediaContainer']['Metadata'] as List? ?? const [])
          .whereType<Map<String, dynamic>>()
          .firstOrNull;
      final entries = <SourceEntry>[];
      for (final (extra, part) in _extraFiles(metadata)) {
        final extraKey = extra['ratingKey'].toString();
        final partKey = part['key'] as String;
        final fileName =
            JellyfinPlugin._fileNameFromPath(part['file']) ??
            extra['title'] as String? ??
            appStrings.untitled;
        entries.add(
          SourceEntry(
            ResourceRef(config.id, 'part:$extraKey:0:0:$partKey'),
            fileName,
            isFolder: false,
            size: part['size'] is num ? (part['size'] as num).toInt() : null,
            media: SourceMediaInfo(
              id: extraKey,
              kind: 'video',
              title: extra['title'] as String? ?? fileName,
              parentId: parent,
              watchState: _plexWatchState(extra),
            ),
          ),
        );
      }
      return pageEntries(entries, request);
    }
    if (request.node?.id.startsWith(_partsPrefix) == true) {
      final parent = request.node!.id.substring(_partsPrefix.length);
      final metadata =
          _partItems[parent] ??
          ((await http.json(
                        '/library/metadata/${Uri.encodeComponent(parent)}',
                      ))['MediaContainer']['Metadata']
                      as List? ??
                  const [])
              .whereType<Map<String, dynamic>>()
              .firstOrNull;
      final mediaList = (metadata?['Media'] as List? ?? const [])
          .whereType<Map<String, dynamic>>()
          .toList();
      final parts = mediaList.length == 1
          ? (mediaList.single['Part'] as List? ?? const [])
                .whereType<Map<String, dynamic>>()
                .toList()
          : const <Map<String, dynamic>>[];
      final entries = <SourceEntry>[];
      for (var pIdx = 1; pIdx < parts.length; pIdx++) {
        final part = parts[pIdx];
        final partKey = part['key'] as String?;
        if (partKey == null || partKey.isEmpty) continue;
        final fileName =
            JellyfinPlugin._fileNameFromPath(part['file']) ??
            appStrings.plexPartLabel(
              pIdx + 1,
              '${part['container'] ?? appStrings.plexPartMedia}',
            );
        entries.add(
          SourceEntry(
            ResourceRef(config.id, 'part:$parent:0:$pIdx:$partKey'),
            fileName,
            isFolder: false,
            size: part['size'] is num ? (part['size'] as num).toInt() : null,
            media: SourceMediaInfo(
              id: '$parent:part:${pIdx + 1}',
              kind: SourceMediaInfo.moviePartKind,
              title: fileName,
              parentId: parent,
              episode: pIdx + 1,
              watchState: _plexWatchState(metadata!)?.withoutPosition,
            ),
          ),
        );
      }
      return pageEntries(entries, request);
    }
    if (request.node?.id.startsWith('versions:') == true) {
      final json = await http.json(request.node!.id.substring(9), {
        'includeGuids': '1',
      });
      final metadata = (json['MediaContainer']['Metadata'] as List)
          .cast<Map<String, dynamic>>()
          .first;
      _rememberPlexItem(metadata);
      final ratingKey = metadata['ratingKey']?.toString();
      final mediaInfo = _plexInfo(metadata, sourceId: config.id);
      final entries = <SourceEntry>[];
      var displayIndex = 0;
      final mediaList = (metadata['Media'] as List? ?? const [])
          .cast<Map<String, dynamic>>();
      for (var mIdx = 0; mIdx < mediaList.length; mIdx++) {
        final parts = (mediaList[mIdx]['Part'] as List? ?? const [])
            .cast<Map<String, dynamic>>();
        for (var pIdx = 0; pIdx < parts.length; pIdx++) {
          final part = parts[pIdx];
          final partKey = part['key'] as String;
          final refId = ratingKey != null && ratingKey.isNotEmpty
              ? 'part:$ratingKey:$mIdx:$pIdx:$partKey'
              : 'part:$partKey';
          entries.add(
            SourceEntry(
              ResourceRef(config.id, refId),
              JellyfinPlugin._fileNameFromPath(part['file']) ??
                  appStrings.plexPartLabel(
                    ++displayIndex,
                    '${part['container'] ?? appStrings.plexPartMedia}',
                  ),
              isFolder: false,
              media: mediaInfo,
              size: part['size'] is num ? (part['size'] as num).toInt() : null,
            ),
          );
        }
      }
      return pageEntries(entries, request);
    }
    final root = request.node == null && request.search == null;
    final path = request.search != null
        ? '/library/all'
        : request.node?.id ?? '/library/sections';
    final json = await http.json(path, {
      if (request.search != null) 'title': request.search!,
      if (!root) 'includeGuids': '1',
      'X-Plex-Container-Start': '${request.offset}',
      'X-Plex-Container-Size': '${request.limit}',
    });
    final container = json['MediaContainer'] as Map<String, dynamic>;
    final items = (container[root ? 'Directory' : 'Metadata'] as List? ?? [])
        .cast<Map<String, dynamic>>();
    final withExtras = !root && request.forLibraryScan
        ? await _withExtras(items)
        : const <String>{};
    final entries = items
        .where(
          (item) =>
              (root || !_isVirtualAllLeaves(item)) &&
              (!request.forLibraryScan ||
                  !_isExcludedFromVideoScan(item, root: root)),
        )
        .map(
          (item) => _entry(
            item,
            root: root,
            forLibraryScan: request.forLibraryScan,
            hasExtras: withExtras.contains('${item['ratingKey']}'),
          ),
        )
        .toList();
    final next = request.offset + items.length;
    final total =
        container['totalSize'] as int? ?? container['size'] as int? ?? next;
    return BrowseResult(
      entries,
      nextOffset: items.isNotEmpty && next < total ? next : null,
    );
  }

  /// The rating keys of the movies among [items] that have extras. Plex leaves
  /// that out of every listing, also when asked for it, and tells it only with
  /// the details, which it gives for a whole page at once.
  Future<Set<String>> _withExtras(List<Map<String, dynamic>> items) async {
    final movies = {
      for (final item in items)
        if (item['type'] == 'movie')
          if (item['ratingKey']?.toString() case final id? when id.isNotEmpty)
            Uri.encodeComponent(id),
    };
    if (movies.isEmpty) return const {};
    final details = await http.json(
      '/library/metadata/${movies.join(',')}',
      const {
        'includeExtras': '1',
        'excludeElements':
            'Stream,Role,Director,Writer,Producer,Genre,Country,Guid,Image,'
            'Rating',
      },
    );
    return {
      for (final item in _items(details))
        if (_extraFiles(item).isNotEmpty) '${item['ratingKey']}',
    };
  }

  /// The extras of [item] with the file of each. Trailers that Plex streams
  /// from the internet are not files of the library.
  static List<(Map<String, dynamic> extra, Map<String, dynamic> part)>
  _extraFiles(Map<String, dynamic>? item) => [
    for (final extra
        in ((item?['Extras'] as Map?)?['Metadata'] as List? ?? const [])
            .whereType<Map<String, dynamic>>())
      if ('${extra['ratingKey'] ?? ''}'.isNotEmpty)
        if (((extra['Media'] as List?)?.firstOrNull as Map?)?['Part']
            case [final Map<String, dynamic> part, ...]
            when '${part['key']}'.startsWith('/library/parts/'))
          (extra, part),
  ];

  @override
  Future<BrowseResult> search(
    String query,
    BrowseRequest page,
    CallContext context,
  ) => browse(
    BrowseRequest(search: query, offset: page.offset, limit: page.limit),
    context,
  );

  @override
  Future<PlayableStream> resolve(
    ResolveRequest request,
    CallContext context,
  ) async {
    checkOwnership(config.id, request.resource, context);
    if (request.resource.id.startsWith('part:')) {
      final rest = request.resource.id.substring(5);
      final match = _partReference.firstMatch(rest);
      if (match == null) {
        return http.stream(rest);
      }
      final ratingKey = match.group(1)!;
      final (:item, :part, :mediaIndex, :partIndex) = await _listedPart(match);
      final file = _PlexFile.of(item, mediaIndex, partIndex);
      final opened = await _openPart(part);
      return _wrapPlexStream(
        opened,
        ratingKey: ratingKey,
        mediaIndex: mediaIndex,
        partIndex: partIndex,
        file: file,
        playbackMethod: 'DirectPlay',
        fallback: () => _transcode(
          ratingKey,
          file: file,
          mediaIndex: mediaIndex,
          partIndex: partIndex,
        ),
        lighter: (lines) => _transcode(
          ratingKey,
          file: file,
          maxLines: lines,
          mediaIndex: mediaIndex,
          partIndex: partIndex,
        ),
      );
    }
    final json = await http.json(request.resource.id, _playbackQuery);
    final parts = _parts(json);
    if (parts.isEmpty) {
      throw PluginException('notFound', appStrings.errNoPlayableFile);
    }
    if (parts.length > 1) {
      throw PluginException('unsupported', appStrings.errMultiPartUnsupported);
    }
    final opened = await _openPart(parts.single);
    final metadata = _items(json);
    final ratingKey = metadata.length == 1
        ? metadata.single['ratingKey']?.toString()
        : null;
    if (ratingKey == null) return opened;
    final file = _PlexFile.of(metadata.single, 0, 0);
    return _wrapPlexStream(
      opened,
      ratingKey: ratingKey,
      file: file,
      playbackMethod: 'DirectPlay',
      fallback: () => _transcode(ratingKey, file: file),
      lighter: (lines) => _transcode(ratingKey, file: file, maxLines: lines),
    );
  }

  @override
  bool get preparesPlayback => http.preparesPlayback;

  @override
  Future<void> preparePlayback(
    ResourceRef resource,
    CallContext context,
    PlaybackPreparationCancellation cancellation,
  ) async {
    checkOwnership(config.id, resource, context);
    if (!preparesPlayback || cancellation.cancelled) return;
    final Map<String, dynamic> part;
    if (resource.id.startsWith('part:')) {
      final match = _partReference.firstMatch(resource.id.substring(5));
      if (match == null) return;
      part = (await _listedPart(match)).part;
    } else {
      final parts = _parts(await http.json(resource.id, _playbackQuery));
      if (parts.length != 1) return;
      part = parts.single;
    }
    if (!_isMp4(part['container'])) return;
    // As [_openPart] opens it.
    await http.prepareIndex(
      part['key'] as String,
      contentLength: (part['size'] as num?)?.toInt(),
      cacheVersion: _partVersion(part),
      cancellation: cancellation,
    );
  }

  /// `<item>:<version>:<part>:<key of the part>` after `part:`.
  static final _partReference = RegExp(r'^([^:]+):(\d+):(\d+):(/.*)$');

  /// The file that [reference] names, and its item.
  Future<
    ({
      Map<String, dynamic> item,
      Map<String, dynamic> part,
      int mediaIndex,
      int partIndex,
    })
  >
  _listedPart(RegExpMatch reference) async {
    final item = _items(
      await http.json(
        '/library/metadata/${Uri.encodeComponent(reference.group(1)!)}',
        _playbackQuery,
      ),
    ).firstOrNull;
    // The versions may be in another order than when they were listed.
    final (:part, :mediaIndex, :partIndex) = _findPart(
      item,
      reference.group(4)!,
      int.parse(reference.group(2)!),
      int.parse(reference.group(3)!),
    );
    return (
      item: item!,
      part: part,
      mediaIndex: mediaIndex,
      partIndex: partIndex,
    );
  }

  /// Chapters are left out unless asked for, and so is whether the files are
  /// still where Plex found them.
  static const _playbackQuery = {'includeChapters': '1', 'checkFiles': '1'};

  static List<Map<String, dynamic>> _items(Map<String, dynamic> json) =>
      ((json['MediaContainer'] as Map?)?['Metadata'] as List? ?? const [])
          .whereType<Map<String, dynamic>>()
          .toList();

  /// The file at [partKey] of [item]: where it was listed, else wherever it is
  /// now. The key contains the time of the file, so a replaced one is gone.
  static ({Map<String, dynamic> part, int mediaIndex, int partIndex}) _findPart(
    Map<String, dynamic>? item,
    String partKey,
    int mediaIndex,
    int partIndex,
  ) {
    ({Map<String, dynamic> part, int mediaIndex, int partIndex})? found;
    for (final (m, media)
        in (item?['Media'] as List? ?? const [])
            .whereType<Map<String, dynamic>>()
            .indexed) {
      for (final (p, part)
          in (media['Part'] as List? ?? const [])
              .whereType<Map<String, dynamic>>()
              .indexed) {
        if (part['key'] != partKey) continue;
        if (found == null || m == mediaIndex && p == partIndex) {
          found = (part: part, mediaIndex: m, partIndex: p);
        }
      }
    }
    return found ??
        (throw PluginException('notFound', appStrings.errFileNotFound));
  }

  /// What [item] is, see [JellyfinPlugin._work].
  Future<SourceWork?> _work(Map<String, dynamic> item) async {
    final info = _plexInfo(item);
    if (info == null) return null;
    final seriesKey = item['grandparentRatingKey']?.toString() ?? '';
    return _sourceWork(
      info,
      seriesTitle: item['grandparentTitle'],
      series: () async {
        if (seriesKey.isEmpty) return null;
        final series = _items(
          await http.json(
            '/library/metadata/${Uri.encodeComponent(seriesKey)}',
            const {'includeGuids': '1'},
          ),
        ).firstOrNull;
        return series == null ? null : _plexInfo(series);
      },
    );
  }

  /// Opens a file with its size, for the cache and for reading ahead.
  Future<PlayableStream> _openPart(Map<String, dynamic> part) {
    bool no(Object? value) => value == false || value == 0 || value == '0';
    if (no(part['exists']) || no(part['accessible'])) {
      throw PluginException('notFound', appStrings.errFileNotFound);
    }
    return http.stream(
      part['key'] as String,
      contentLength: (part['size'] as num?)?.toInt(),
      cacheVersion: _partVersion(part),
    );
  }

  static Object? _partVersion(Map<String, dynamic> part) =>
      part['id'] ?? part['file'];

  int _transcodeSeq = 0;

  /// By rating key, while streams of the item are open.
  final _watching = <String, _PlexWatching>{};

  PlayableStream _wrapPlexStream(
    PlayableStream opened, {
    required String ratingKey,
    required _PlexFile file,
    required String playbackMethod,
    Future<PlayableStream> Function()? fallback,
    Future<PlayableStream> Function(int maxLines)? lighter,
    Future<void> Function()? onStop,
    int mediaIndex = 0,
    int partIndex = 0,
  }) {
    // Plex keeps the resume point from timeline reports and marks the item
    // watched when it is scrobbled.
    final watching = _watching[ratingKey] ??= _PlexWatching();
    watching.streams++;
    var scrobbled = false;
    Future<void> timeline(String state) => http.request(
      '/:/timeline',
      method: 'GET',
      query: {
        'ratingKey': ratingKey,
        'key': '/library/metadata/$ratingKey',
        'state': state,
        'time': '${watching.position.inMilliseconds}',
        'duration': '${watching.duration.inMilliseconds}',
      },
    );
    return PlayableStream(
      opened.uri,
      playbackMethod: playbackMethod,
      playhead: opened.playhead,
      fallback: fallback,
      lighter: lighter,
      subtitles: (_) async => plexSubtitles(
        await http.json('/library/metadata/$ratingKey'),
        mediaIndex: mediaIndex,
        partIndex: partIndex,
        read: http.subtitle,
      ),
      chapters: file.chapters,
      watchState: file.watchState,
      work: () => _work(file.item),
      progress: (at, length, {required paused, required completed}) async {
        if (file.timed) {
          watching
            ..position = file.before + at
            ..duration = file.total ?? length
            ..reported = true;
          await timeline(paused ? 'paused' : 'playing');
        }
        if (completed && file.last && !scrobbled) {
          scrobbled = true;
          await http.request(
            '/:/scrobble',
            method: 'GET',
            query: {
              'key': ratingKey,
              'identifier': 'com.plexapp.plugins.library',
            },
          );
        }
      },
      release: () async {
        try {
          await opened.release();
        } finally {
          if (onStop != null) {
            try {
              await onStop();
            } catch (_) {}
          }
          if (--watching.streams == 0) _watching.remove(ratingKey);
          if (watching.reported && watching.streams == 0) {
            try {
              await timeline('stopped');
            } catch (_) {}
          }
        }
      },
    );
  }

  Future<PlayableStream> _transcode(
    String ratingKey, {
    required _PlexFile file,
    int? maxLines,
    int mediaIndex = 0,
    int partIndex = 0,
  }) async {
    final sessionId =
        'opx-${DateTime.now().microsecondsSinceEpoch}-${++_transcodeSeq}';
    final query = <String, String>{
      'hasMDE': '1',
      'path': '/library/metadata/$ratingKey',
      'mediaIndex': '$mediaIndex',
      'partIndex': '$partIndex',
      'protocol': 'hls',
      'fastSeek': '1',
      'directPlay': '0',
      'directStream': maxLines == null ? '1' : '0',
      'directStreamAudio': '1',
      'videoQuality': '100',
      'maxVideoBitrate': maxLines == null
          ? '20000'
          : (maxLines > 720 ? '10000' : '5000'),
      if (maxLines != null)
        'videoResolution': '${(maxLines * 16 / 9).round()}x$maxLines',
      'session': sessionId,
      'X-Plex-Platform': 'Generic',
      'X-Plex-Product': 'OpenPlayX',
      'X-Plex-Client-Profile-Extra': 'add-transcode-target(type=videoProfile&context=streaming&protocol=hls&container=mpegts&videoCodec=h264&audioCodec=aac)',
    };
    final decision = await http.json(
      'video/:/transcode/universal/decision',
      query,
    );
    final container =
        decision['MediaContainer'] as Map<String, dynamic>? ?? const {};
    final generalCode = (container['generalDecisionCode'] as num?)?.toInt();
    final transcodeCode = (container['transcodeDecisionCode'] as num?)?.toInt();
    if ((generalCode != null && generalCode >= 2000) ||
        (transcodeCode != null && transcodeCode >= 2000)) {
      throw PluginException('unsupported', appStrings.errNoPlayableVersion);
    }
    var method = 'Transcode';
    final metadata = (container['Metadata'] as List? ?? [])
        .cast<Map<String, dynamic>>();
    final media = metadata.isEmpty
        ? const <Map<String, dynamic>>[]
        : (metadata.first['Media'] as List? ?? []).cast<Map<String, dynamic>>();
    final parts = media.isEmpty
        ? const <Map<String, dynamic>>[]
        : (media.first['Part'] as List? ?? []).cast<Map<String, dynamic>>();
    final partDecision = parts.isEmpty
        ? null
        : parts.first['decision'] as String?;
    if (partDecision == 'copy') {
      method = 'Remux';
    }
    final opened = await http.hls(
      'video/:/transcode/universal/start.m3u8',
      query,
    );
    return _wrapPlexStream(
      opened,
      ratingKey: ratingKey,
      mediaIndex: mediaIndex,
      partIndex: partIndex,
      file: file,
      playbackMethod: method,
      onStop: () => http.request(
        'video/:/transcode/universal/stop',
        method: 'GET',
        query: {'session': sessionId},
      ),
    );
  }

  List<Map<String, dynamic>> _parts(Map<String, dynamic> json) {
    final metadata = (json['MediaContainer']['Metadata'] as List)
        .cast<Map<String, dynamic>>();
    final parts = <Map<String, dynamic>>[];
    for (final item in metadata) {
      for (final media in item['Media'] as List? ?? []) {
        parts.addAll(
          (media['Part'] as List? ?? []).cast<Map<String, dynamic>>(),
        );
      }
    }
    return parts;
  }

  @override
  Set<MetadataAction> get actions => {MetadataAction.details};
  @override
  Future<MetadataResult> lookup(
    MetadataRequest request,
    CallContext context,
  ) async {
    checkMetadataRequest(config.id, request, context);
    final result = await http.json(
      'library/metadata/${Uri.encodeComponent(request.ref!.id)}',
    );
    final items = result['MediaContainer']?['Metadata'] as List? ?? [];
    if (items.length == 1) {
      _rememberPlexItem(items.single as Map<String, dynamic>);
    }
    final info = items.length == 1
        ? _plexInfo(items.single as Map<String, dynamic>, sourceId: config.id)
        : null;
    if (info == null ||
        info.id != request.ref!.id ||
        info.kind != request.kind.name) {
      throw PluginException(
        'invalidMetadata',
        appStrings.errServerIdentityMismatch,
      );
    }
    return MetadataResult([metadataFromSource(info, config.id)]);
  }

  @override
  Future<List<int>> readAttachment(
    ResourceRef ref,
    CallContext context, {
    required int maxBytes,
  }) async {
    final parts = checkServerArtwork(config.id, ref, context, maxBytes);
    final id = parts[2];
    if (parts[1] == 'logo') {
      var logoUrl = _logoPaths[id];
      if (logoUrl == null) {
        final result = await http.json(
          'library/metadata/${Uri.encodeComponent(id)}',
        );
        final items = result['MediaContainer']?['Metadata'] as List? ?? [];
        if (items.length == 1) {
          _rememberPlexItem(items.single as Map<String, dynamic>);
          logoUrl = _logoPaths[id];
        }
      }
      if (logoUrl == null || logoUrl.isEmpty) {
        throw PluginException('notFound', appStrings.errNoPlayableFile);
      }
      return http.attachment(logoUrl, maxBytes: maxBytes);
    }
    if (parts[1] == 'poster' && id.startsWith('person-')) {
      final thumbPath = _personThumbPaths[id];
      if (thumbPath == null || thumbPath.isEmpty) {
        throw PluginException('notFound', appStrings.errNoPlayableFile);
      }
      return http.attachment(thumbPath, maxBytes: maxBytes);
    }
    final imageKind = parts[1] == 'poster' || parts[1] == 'thumbnail'
        ? 'thumb'
        : 'art';
    return http.attachment(
      'library/metadata/${Uri.encodeComponent(id)}/$imageKind',
      maxBytes: maxBytes,
    );
  }

  @override
  Future<void> dispose() async {
    _logoPaths.clear();
    _partItems.clear();
    _personThumbPaths.clear();
    http.close();
  }
}

/// How far the user of the connection watched [item] on Jellyfin or Emby.
SourceWatchState? _jellyfinWatchState(Map<String, dynamic> item) {
  final data = item['UserData'];
  if (data is! Map || item['IsFolder'] == true) return null;
  Duration time(Object? ticks) =>
      Duration(microseconds: ticks is num ? ticks.toInt() ~/ 10 : 0);
  return _watchState(
    position: time(data['PlaybackPositionTicks']),
    duration: time(item['RunTimeTicks']),
    played: data['Played'] == true,
    at: DateTime.tryParse('${data['LastPlayedDate']}'),
  );
}

/// The same from the attributes that Plex adds to an item. The position runs
/// through all files of it.
SourceWatchState? _plexWatchState(Map<String, dynamic> item) {
  const kinds = {null, 'movie', 'episode', 'clip', 'video'};
  if (!kinds.contains(item['type'])) return null;
  Duration time(Object? value) =>
      Duration(milliseconds: value is num ? value.toInt() : 0);
  final at = item['lastViewedAt'];
  return _watchState(
    position: time(item['viewOffset']),
    duration: time(item['duration']),
    played: item['viewCount'] is num && (item['viewCount'] as num) > 0,
    at: at is num && at > 0
        ? DateTime.fromMillisecondsSinceEpoch(at.toInt() * 1000)
        : null,
  );
}

SourceWatchState? _watchState({
  required Duration position,
  required Duration duration,
  required bool played,
  DateTime? at,
}) {
  if (position.isNegative || position >= duration) position = Duration.zero;
  return played || position > Duration.zero
      ? SourceWatchState(
          position: position,
          duration: duration,
          played: played,
          at: at,
        )
      : null;
}

/// One file of a Plex item. Plex has a single timeline for all files that make
/// up a movie, the player one for each.
class _PlexFile {
  const _PlexFile({
    required this.item,
    this.before = Duration.zero,
    this.total,
    this.last = true,
    this.timed = true,
    this.chapters = const [],
    this.watchState,
  });

  factory _PlexFile.of(
    Map<String, dynamic> item,
    int mediaIndex,
    int partIndex,
  ) {
    final media = (item['Media'] as List? ?? const [])
        .whereType<Map<String, dynamic>>()
        .toList();
    final parts = mediaIndex < media.length
        ? (media[mediaIndex]['Part'] as List? ?? const [])
              .whereType<Map<String, dynamic>>()
              .toList()
        : const <Map<String, dynamic>>[];
    final state = _plexWatchState(item);
    if (parts.length < 2) {
      return _PlexFile(
        item: item,
        watchState: state,
        // They are those of the item, so they say nothing about a version
        // from another file.
        chapters: [
          if (media.length == 1)
            for (final chapter
                in (item['Chapter'] as List? ?? const []).take(
                  MediaChapter.maxCount,
                ))
              if (chapter case {'startTimeOffset': final num start})
                MediaChapter(
                  Duration(milliseconds: start.toInt()),
                  chapter['tag'] is String ? chapter['tag'] as String : null,
                ),
        ],
      );
    }
    final lengths = [
      for (final part in parts)
        Duration(
          milliseconds: part['duration'] is num
              ? (part['duration'] as num).toInt()
              : 0,
        ),
    ];
    final last = partIndex == parts.length - 1;
    if (lengths.any((length) => length <= Duration.zero)) {
      return _PlexFile(
        item: item,
        last: last,
        timed: false,
        watchState: state?.withoutPosition,
      );
    }
    Duration sum(Iterable<Duration> lengths) =>
        lengths.fold(Duration.zero, (a, b) => a + b);
    final before = sum(lengths.take(partIndex));
    return _PlexFile(
      item: item,
      before: before,
      total: sum(lengths),
      last: last,
      watchState: state == null
          ? null
          : _watchState(
              position: state.position - before,
              duration: lengths[partIndex],
              played: state.completed,
              at: state.at,
            ),
    );
  }

  final Map<String, dynamic> item;

  /// How much of the item comes before this file.
  final Duration before;

  /// Length of the whole item, null when this file is all of it.
  final Duration? total;

  /// The item ends with this file.
  final bool last;

  /// Whether a position in this file is known to be one of the item.
  final bool timed;
  final List<MediaChapter> chapters;
  final SourceWatchState? watchState;
}

/// What an item is that the server describes as [info]. Without an answer
/// about its [series], an episode still has the title and the numbers.
Future<SourceWork?> _sourceWork(
  SourceMediaInfo info, {
  required Object? seriesTitle,
  required Future<SourceMediaInfo?> Function() series,
}) async {
  int? tmdb(SourceMediaInfo? of) => int.tryParse(
    of?.externalIds['tmdb'] ?? of?.externalIds['themoviedb'] ?? '',
  );
  if (info.kind == 'movie') return SourceWork(tmdbId: tmdb(info));
  if (info.kind != 'episode') return null;
  SourceMediaInfo? show;
  try {
    show = await series();
  } catch (_) {
    // The title finds it, too.
  }
  final title = (seriesTitle is String ? seriesTitle : show?.title)?.trim();
  return SourceWork(
    tmdbId: tmdb(info),
    seriesTmdbId: tmdb(show),
    seriesTitle: title == null || title.isEmpty ? null : title,
    season: info.season,
    episode: info.episode,
  );
}

SourceMediaInfo? _jellyfinInfo(
  Map<String, dynamic> item, {
  String? sourceId,
  Map<String, String>? collection,
  bool hasMetadata = true,
}) {
  if (item['Id'] == null ||
      ![
        'Movie',
        'Series',
        'Season',
        'Episode',
        'Audio',
        'Video',
        'MusicVideo',
      ].contains(item['Type'])) {
    return null;
  }
  final premiere = item['PremiereDate'];
  final airDate = premiere is String && premiere.length >= 10
      ? premiere.substring(0, 10)
      : null;
  final ticks = item['RunTimeTicks'];
  final runtime = ticks is num && ticks >= 600000000
      ? (ticks / 600000000).round()
      : null;
  final countries = [
    for (final c in item['ProductionLocations'] as List? ?? const [])
      // Media servers report full country names; normalize them to the ISO
      // codes the poster wall and detail view expect.
      if (c is String && c.trim().isNotEmpty) countryCode(c),
  ];
  String? personProfile(Map<dynamic, dynamic> p) {
    if (sourceId == null) return null;
    final pid = p['Id'];
    final tag = p['PrimaryImageTag'];
    if (pid is String && pid.isNotEmpty && tag is String && tag.isNotEmpty) {
      return 'source-artwork:$sourceId:artwork:poster:$pid';
    }
    return null;
  }

  final people = (item['People'] as List? ?? const [])
      .whereType<Map<dynamic, dynamic>>();
  final cast = <Map<String, dynamic>>[
    for (final p in people)
      if (p['Type'] == 'Actor' &&
          p['Name'] is String &&
          (p['Name'] as String).trim().isNotEmpty)
        {
          'name': (p['Name'] as String).trim(),
          if (p['Role'] is String && (p['Role'] as String).trim().isNotEmpty)
            'role': (p['Role'] as String).trim(),
          'profile': ?personProfile(p),
        },
  ];
  final directors = <String>[];
  final directorProfiles = <String, String>{};
  for (final p in people) {
    if (p['Type'] == 'Director' &&
        p['Name'] is String &&
        (p['Name'] as String).trim().isNotEmpty) {
      final name = (p['Name'] as String).trim();
      directors.add(name);
      final profile = personProfile(p);
      if (profile != null) directorProfiles[name] = profile;
    }
  }
  final communityRating = item['CommunityRating'];
  final ratings = <String, dynamic>{
    if (communityRating is num && communityRating > 0)
      'server': {'value': communityRating.toDouble(), 'max': 10},
  };
  final overview = item['Overview'] is String
      ? (item['Overview'] as String).trim()
      : null;
  final originalTitle = item['OriginalTitle'] is String
      ? (item['OriginalTitle'] as String).trim()
      : null;
  final genres = [
    for (final g in item['Genres'] as List? ?? const [])
      if (g is String && g.trim().isNotEmpty) g.trim(),
  ];
  return SourceMediaInfo(
    id: item['Id'] as String,
    title: item['Name'] as String? ?? appStrings.untitled,
    kind: switch (item['Type']) {
      'Movie' => 'movie',
      'Series' => 'series',
      'Season' => 'season',
      'Episode' => 'episode',
      'Audio' => 'audio',
      _ => 'video',
    },
    parentId: item['ParentId'] as String?,
    artworkTypes: [
      if ((item['ImageTags'] as Map?)?.containsKey('Primary') == true)
        item['Type'] == 'Episode' ? 'thumbnail' : 'poster',
      if ((item['BackdropImageTags'] as List?)?.isNotEmpty == true) 'backdrop',
      if ((item['ImageTags'] as Map?)?.containsKey('Logo') == true) 'logo',
    ],
    metadata: {
      if (overview != null && overview.isNotEmpty) 'overview': overview,
      if (originalTitle != null && originalTitle.isNotEmpty)
        'originalTitle': originalTitle,
      if (genres.isNotEmpty) 'genres': genres,
      'airDate': ?airDate,
      'runtime': ?runtime,
      if (countries.isNotEmpty) 'countries': countries,
      if (cast.isNotEmpty) 'cast': cast.take(100).toList(),
      if (directors.isNotEmpty) 'directors': directors,
      if (directorProfiles.isNotEmpty) 'directorProfiles': directorProfiles,
      'collection': ?collection,
      if (ratings.isNotEmpty) 'ratings': ratings,
      'certification': ?MediaAgeRating.clean(item['OfficialRating']),
    },
    externalIds: {
      for (final e in (item['ProviderIds'] as Map? ?? {}).entries)
        e.key.toString().toLowerCase(): e.value.toString(),
    },
    year: item['ProductionYear'] as int?,
    season: item['ParentIndexNumber'] as int?,
    episode: item['IndexNumber'] as int?,
    hasMetadata: hasMetadata,
    watchState: _jellyfinWatchState(item),
  );
}

String? _plexClearLogo(Map<String, dynamic> item) {
  for (final image
      in (item['Image'] as List? ?? const []).whereType<Map<dynamic, dynamic>>()) {
    if (image['type'] == 'clearLogo' &&
        image['url'] is String &&
        (image['url'] as String).trim().isNotEmpty) {
      return (image['url'] as String).trim();
    }
  }
  return null;
}

String? _plexPersonId(Map<dynamic, dynamic> person) {
  final raw = person['id']?.toString().trim();
  if (raw != null && RegExp(r'^[A-Za-z0-9_-]{1,100}$').hasMatch(raw)) {
    return raw;
  }
  return null;
}

String? _plexPersonProfile(Map<dynamic, dynamic> person, {String? sourceId}) {
  final thumb = person['thumb'];
  if (thumb is String) {
    final trimmed = thumb.trim();
    if (trimmed.startsWith('http://') || trimmed.startsWith('https://')) {
      return trimmed;
    }
    if (trimmed.startsWith('/') && sourceId != null) {
      final pid = _plexPersonId(person);
      if (pid != null) {
        return 'source-artwork:$sourceId:artwork:poster:person-$pid';
      }
    }
  }
  return null;
}

bool _isUnscrapedPlexItem(Map<String, dynamic> item) {
  final guid = (item['guid'] as String? ?? '').trim().toLowerCase();
  final isNoneAgent = guid.startsWith('com.plexapp.agents.none://');
  final isLocalAgent = guid.startsWith('local://');
  if (!isNoneAgent && !isLocalAgent) {
    return false;
  }
  final hasExternal = (item['Guid'] as List? ?? const []).isNotEmpty;
  if (hasExternal) return false;
  // `com.plexapp.agents.none` explicitly means Plex used no metadata agent;
  // embedded container comment tags (summary) must not lock raw filenames.
  if (isNoneAgent) return true;
  final hasOverview =
      item['summary'] is String &&
      (item['summary'] as String).trim().isNotEmpty;
  final hasRating =
      (item['audienceRating'] is num && (item['audienceRating'] as num) > 0) ||
      (item['rating'] is num && (item['rating'] as num) > 0);
  final hasGenres = (item['Genre'] as List? ?? const []).isNotEmpty;
  final hasPeople =
      (item['Role'] as List? ?? const []).isNotEmpty ||
      (item['Director'] as List? ?? const []).isNotEmpty;
  return !hasOverview && !hasRating && !hasGenres && !hasPeople;
}

SourceMediaInfo? _plexInfo(Map<String, dynamic> item, {String? sourceId}) {
  final id = item['ratingKey']?.toString();
  if (id == null) return null;
  final kind = switch (item['type']) {
    'movie' => 'movie',
    'show' => 'series',
    'season' => 'season',
    'episode' => 'episode',
    'track' => 'audio',
    _ => 'video',
  };
  final media = (item['Media'] as List? ?? const [])
      .whereType<Map<dynamic, dynamic>>();
  // A position in a movie of several files says little about the first one.
  final watchState =
      media.any((m) => ((m['Part'] as List?)?.length ?? 0) > 1)
      ? _plexWatchState(item)?.withoutPosition
      : _plexWatchState(item);
  if (_isUnscrapedPlexItem(item)) {
    return SourceMediaInfo(
      id: id,
      title: item['title'] as String? ?? appStrings.untitled,
      kind: kind,
      parentId: item['parentRatingKey']?.toString(),
      season: item['parentIndex'] as int?,
      episode: item['index'] as int?,
      hasMetadata: false,
      watchState: watchState,
    );
  }
  final air = item['originallyAvailableAt'];
  final airDate = air is String && air.length >= 10
      ? air.substring(0, 10)
      : null;
  final durationMs = item['duration'];
  final runtime = durationMs is num && durationMs >= 60000
      ? (durationMs / 60000).round()
      : null;
  final genres = [
    for (final g in item['Genre'] as List? ?? const [])
      if (g is Map<dynamic, dynamic> &&
          g['tag'] is String &&
          (g['tag'] as String).trim().isNotEmpty)
        (g['tag'] as String).trim(),
  ];
  final countries = [
    for (final c in item['Country'] as List? ?? const [])
      if (c is Map &&
          c['tag'] is String &&
          (c['tag'] as String).trim().isNotEmpty)
        (c['tag'] as String).trim(),
  ];
  final cast = <Map<String, dynamic>>[
    for (final r in item['Role'] as List? ?? const [])
      if (r is Map &&
          r['tag'] is String &&
          (r['tag'] as String).trim().isNotEmpty)
        {
          'name': (r['tag'] as String).trim(),
          if (r['role'] is String && (r['role'] as String).trim().isNotEmpty)
            'role': (r['role'] as String).trim(),
          'profile': ?_plexPersonProfile(r, sourceId: sourceId),
        },
  ];
  final directors = <String>[];
  final directorProfiles = <String, String>{};
  for (final d in item['Director'] as List? ?? const []) {
    if (d is Map &&
        d['tag'] is String &&
        (d['tag'] as String).trim().isNotEmpty) {
      final name = (d['tag'] as String).trim();
      directors.add(name);
      final profile = _plexPersonProfile(d, sourceId: sourceId);
      if (profile != null) directorProfiles[name] = profile;
    }
  }
  final collections = (item['Collection'] as List? ?? const [])
      .whereType<Map<dynamic, dynamic>>();
  final firstCollection = collections
      .where(
        (c) => c['tag'] is String && (c['tag'] as String).trim().isNotEmpty,
      )
      .firstOrNull;
  final collectionRawId = firstCollection == null
      ? null
      : '${firstCollection['id'] ?? firstCollection['tag']}'.trim();
  final score = item['audienceRating'] ?? item['rating'];
  final ratings = <String, dynamic>{
    if (score is num && score > 0)
      'server': {'value': score.toDouble(), 'max': 10},
  };
  final overview = item['summary'] is String
      ? (item['summary'] as String).trim()
      : null;
  final originalTitle = item['originalTitle'] is String
      ? (item['originalTitle'] as String).trim()
      : null;
  return SourceMediaInfo(
    id: id,
    title: item['title'] as String? ?? appStrings.untitled,
    kind: kind,
    parentId: item['parentRatingKey']?.toString(),
    artworkTypes: [
      if (item['thumb'] != null)
        item['type'] == 'episode' ? 'thumbnail' : 'poster',
      if (item['art'] != null) 'backdrop',
      if (_plexClearLogo(item) != null) 'logo',
    ],
    metadata: {
      if (overview != null && overview.isNotEmpty) 'overview': overview,
      if (originalTitle != null && originalTitle.isNotEmpty)
        'originalTitle': originalTitle,
      if (genres.isNotEmpty) 'genres': genres,
      'airDate': ?airDate,
      'runtime': ?runtime,
      if (countries.isNotEmpty) 'countries': countries,
      if (cast.isNotEmpty) 'cast': cast.take(100).toList(),
      if (directors.isNotEmpty) 'directors': directors,
      if (directorProfiles.isNotEmpty) 'directorProfiles': directorProfiles,
      if (firstCollection != null &&
          collectionRawId != null &&
          collectionRawId.isNotEmpty)
        'collection': {
          'id': sourceId != null
              ? 'server:$sourceId:collection:$collectionRawId'
              : collectionRawId,
          'name': (firstCollection['tag'] as String).trim(),
        },
      if (ratings.isNotEmpty) 'ratings': ratings,
      'certification': ?MediaAgeRating.clean(item['contentRating']),
    },
    externalIds: {
      for (final g in item['Guid'] as List? ?? [])
        if (g['id'] is String && (g['id'] as String).contains('://'))
          (g['id'] as String).split('://').first.toLowerCase():
              (g['id'] as String).split('://').last,
    },
    year: item['year'] as int?,
    season: item['parentIndex'] as int?,
    episode: item['index'] as int?,
    watchState: watchState,
  );
}

void checkMetadataRequest(
  String instance,
  MetadataRequest request,
  CallContext context,
) {
  if (context.instanceId != instance ||
      request.action != MetadataAction.details ||
      request.ref?.provider != 'server:$instance' ||
      !RegExp(r'^[A-Za-z0-9_-]{1,128}$').hasMatch(request.ref!.id)) {
    throw PluginException(
      'permissionDenied',
      appStrings.errMetadataNotThisServer,
    );
  }
}

List<String> checkServerArtwork(
  String instance,
  ResourceRef ref,
  CallContext context,
  int maxBytes,
) {
  checkOwnership(instance, ref, context);
  if (maxBytes < 1 ||
      maxBytes > 20 * 1024 * 1024 ||
      !RegExp(
        r'^artwork:(poster|backdrop|logo|thumbnail):[A-Za-z0-9_-]{1,128}$',
      ).hasMatch(ref.id)) {
    throw PluginException(
      'permissionDenied',
      appStrings.errArtworkNotThisServer,
    );
  }
  return ref.id.split(':');
}
