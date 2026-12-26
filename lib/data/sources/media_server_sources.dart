import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data';

import '../remote_access/remote_transport.dart';

import '../../core/models/media_age_rating.dart';
import '../../core/capabilities/source_capability.dart';
import '../../core/capabilities/media_chapter.dart';
import '../../core/capabilities/media_preview_capability.dart';
import '../../core/capabilities/metadata_capability.dart';
import 'file_sources.dart';
import 'source_config.dart';
import 'source_schema.dart';
import 'stream_gateway.dart';
import '../../l10n/l10n.dart';

Future<Object?> _decodeLargeMediaJson(String text) =>
    Isolate.run(() => jsonDecode(text));

/// Host-owned authenticated network boundary. URLs from a server response must
/// stay on the configured origin and inside its base path before adding secrets.
class SourceHttp {
  SourceHttp(this.config, String token)
    : _headers = config.kind == SourceKind.plex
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
            ..maxConnectionsPerHost = config.maxConcurrentRequests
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

  late final HttpClient _client = _directClient(config.maxConcurrentRequests);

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
        request.headers.contentType = ContentType.json;
        request.write(jsonEncode(body));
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
            _ => 'networkUnavailable',
          },
          switch (response.statusCode) {
            401 => appStrings.errSignInFailed,
            403 => appStrings.errPathDenied,
            _ => appStrings.errMediaServerHttp(response.statusCode),
          },
          retryable: response.statusCode >= 500,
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
  }) async {
    final connection = await _connect();
    HttpClientRequest? opened;
    var completed = false;
    try {
      final request = await connection.client.getUrl(
        uri(path, query, connection.address),
      );
      opened = request;
      request.followRedirects = false;
      _headers.forEach(request.headers.set);
      final response = await request.close().timeout(
        Duration(seconds: config.requestTimeoutSeconds),
        onTimeout: () {
          request.abort();
          throw TimeoutException('Artwork response timed out');
        },
      );
      if (response.statusCode != 200 ||
          ![
            'image/jpeg',
            'image/png',
            'image/webp',
          ].contains(response.headers.contentType?.mimeType)) {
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
        if (bytes.length + chunk.length > maxBytes) {
          throw PluginException('quotaExceeded', appStrings.errImageTooLarge);
        }
        bytes.addAll(chunk);
      }
      completed = true;
      return bytes;
    } finally {
      if (!completed) opened?.abort();
      connection.close();
    }
  }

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
  Future<void>? _sparing;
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

  Future<void> _prepareSpare() => _sparing ??= () async {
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
  }().whenComplete(() => _sparing = null);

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
  }) async {
    final spare = _spare;
    _spare = null;
    if (!_cold && _playbackScoped) {
      unawaited(_prepareSpare().catchError((Object _) {}));
    }
    final connection = spare != null && !spare._closed
        ? spare
        : await _connect(playback: true);
    try {
      final stream = await StreamGateway.http(
        uri(path, query, connection.address),
        _headers,
        filename: filename,
        sharedClient: connection.client,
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
        SourceWarmupCapability {
  JellyfinPlugin(this.config, this.http);

  @override
  Future<void> warmUp() => http.warmUp('/System/Info/Public');

  @override
  Future<void> coolDown() => http.coolDown();
  static const _fields =
      'MediaSourceCount,ParentId,Overview,Genres,ProviderIds,OriginalTitle';
  final _metadata = <String, ({SourceMediaInfo info, DateTime at})>{};
  final _browsePending = <String, Future<BrowseResult>>{};
  final _lookupPending = <String, Future<SourceMediaInfo?>>{};
  bool _closed = false;

  SourceMediaInfo? _remember(Map<String, dynamic> item) {
    final info = _jellyfinInfo(item);
    if (info != null && !_closed) {
      _metadata.remove(info.id);
      _metadata[info.id] = (info: info, at: DateTime.now());
      while (_metadata.length > 400) {
        _metadata.remove(_metadata.keys.first);
      }
    }
    return info;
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

  SourceEntry _entry(Map<String, dynamic> item) {
    final versions =
        (item['MediaSourceCount'] as int? ?? 0) > 1 ||
        (item['MediaSources'] as List? ?? []).length > 1;
    return SourceEntry(
      ResourceRef(
        config.id,
        versions ? 'versions:${item['Id']}' : item['Id'] as String,
      ),
      item['Name'] as String? ?? appStrings.untitled,
      media: _remember(item),
      isFolder: item['IsFolder'] == true || versions,
    );
  }

  static bool _listed(Map<String, dynamic> item) =>
      item['IsFolder'] == true ||
      item['MediaType'] == 'Video' ||
      item['MediaType'] == 'Audio';

  @override
  Future<List<SourceEntry>> recent(int limit, CallContext context) async {
    checkOwnership(config.id, null, context);
    final items = await http.jsonList(
      'Users/${Uri.encodeComponent(config.userId)}/Items/Latest',
      {
        'Limit': '$limit',
        'Fields': _fields,
        'IncludeItemTypes': 'Movie,Series,Episode,Video,MusicVideo',
      },
    );
    return items
        .cast<Map<String, dynamic>>()
        .where(_listed)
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

  // Native engines decode these directly; the fallback has a bounded,
  // progressive HTTP profile so a playlist cannot escape the credential proxy.
  static Map<String, dynamic> _profile(bool fallback) => {
    'Name': 'OpenPlayX native',
    'MaxStreamingBitrate': 200000000,
    'MaxStaticBitrate': 200000000,
    'DirectPlayProfiles': [
      {
        'Type': 'Video',
        'Container': 'mp4,mkv,webm,avi,mov,ts,m2ts',
        'VideoCodec': fallback
            ? 'h264'
            : 'h264,hevc,vvc,av1,vp8,vp9,mpeg2video,mpeg4,vc1',
        'AudioCodec': fallback
            ? 'aac'
            : 'aac,ac3,eac3,dts,truehd,flac,opus,vorbis,mp3',
      },
      {'Type': 'Audio', 'Container': 'mp3,flac,ogg,opus,m4a,aac,wav'},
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
    ],
  };

  Future<PlayableStream> _playback(
    String id,
    String sourceId, {
    bool fallback = false,
    MediaPreviews? previews,
    List<MediaChapter> chapters = const [],
  }) async {
    final info = await http.request(
      'Items/$id/PlaybackInfo',
      body: {
        'UserId': config.userId,
        'MediaSourceId': sourceId,
        'EnableDirectPlay': !fallback,
        'EnableDirectStream': true,
        'EnableTranscoding': true,
        'AllowVideoStreamCopy': true,
        'AllowAudioStreamCopy': true,
        'DeviceProfile': _profile(fallback),
      },
    ) as Map<String, dynamic>;
    final sources = (info['MediaSources'] as List? ?? [])
        .cast<Map<String, dynamic>>();
    final source = sources.where((s) => s['Id'] == sourceId).firstOrNull;
    if (source == null || info['ErrorCode'] != null) {
      throw PluginException('notFound', appStrings.errNoPlayableVersion);
    }
    final sessionId = info['PlaySessionId'] as String?;
    // The server keeps the resume point and played state from these reports.
    // Ticks are 100 ns; an unreported position leaves the server's untouched.
    int? positionTicks;
    var started = false;
    Map<String, dynamic> state() => {
      'ItemId': id,
      'MediaSourceId': sourceId,
      'PlaySessionId': sessionId,
      'PositionTicks': ?positionTicks,
    };
    Future<void> stop() async {
      if (sessionId == null) return;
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
      if (!started) {
        started = true;
        await http.request('Sessions/Playing', body: body);
      }
      await http.request('Sessions/Playing/Progress', body: body);
    }

    PlayableStream? stream;
    try {
      var method = 'DirectPlay';
      if (!fallback && source['SupportsDirectPlay'] == true) {
        stream = await http.stream(
          'Videos/$id/stream',
          query: {
            'Static': 'true',
            'MediaSourceId': sourceId,
            'PlaySessionId': ?sessionId,
          },
          filename: 'media.${source['Container'] ?? 'bin'}',
        );
      } else {
        final raw = source['TranscodingUrl'] as String?;
        if (source['SupportsTranscoding'] != true ||
            raw == null ||
            source['TranscodingSubProtocol'] != 'http') {
          throw PluginException(
            'invalidInput',
            appStrings.errNoPlayableVersion,
          );
        }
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
        final query = Map<String, String>.from(url.queryParameters)
          ..removeWhere(
            (k, _) => {'apikey', 'api_key', 'token'}.contains(k.toLowerCase()),
          );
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
        stream = await http.stream(path, query: query, filename: 'media.ts');
      }
      final opened = stream;
      late final PlayableStream handle;
      handle = PlayableStream(
        opened.uri,
        playbackMethod: method,
        fallback: !fallback && method == 'DirectPlay'
            ? () => _playback(
                id,
                sourceId,
                fallback: true,
                previews: previews,
                chapters: chapters,
              )
            : null,
        progress: progress,
        previews: previews,
        chapters: chapters,
        release: () async {
          try {
            await opened.release();
          } finally {
            _playbackStreams.remove(handle);
            await stop();
          }
        },
      );
      _playbackStreams.add(handle);
      return handle;
    } catch (_) {
      await stream?.release();
      try {
        await stop();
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
    ]);
    return _browsePending[key] ??= _browse(request).whenComplete(() {
      unawaited(_browsePending.remove(key));
    });
  }

  Future<BrowseResult> _browse(BrowseRequest request) async {
    if (request.node?.id.startsWith('versions:') == true) {
      final id = request.node!.id.substring(9);
      final item = await http.json(
        'Users/${Uri.encodeComponent(config.userId)}/Items/${Uri.encodeComponent(id)}',
      );
      final sources = (item['MediaSources'] as List? ?? [])
          .cast<Map<String, dynamic>>();
      return pageEntries(
        sources
            .map(
              (source) => SourceEntry(
                ResourceRef(config.id, 'version:$id:${source['Id']}'),
                source['Name'] as String? ?? '${source['Id']}',
                isFolder: false,
                media: _remember(item),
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
        'EnableUserData': 'false',
        'ImageTypeLimit': '1',
        'Fields': _fields,
        'SortBy': 'SortName',
        'SortOrder': 'Ascending',
      },
    );
    final raw = result['Items'] as List? ?? [];
    final entries = raw
        .take(limit)
        .cast<Map<String, dynamic>>()
        .where(_listed)
        .map(_entry)
        .toList();
    final count = raw.take(limit).length;
    final next = request.offset + count;
    return BrowseResult(
      entries,
      nextOffset:
          count > 0 &&
              (raw.length > limit ||
                  next < (result['TotalRecordCount'] as int? ?? next))
          ? next
          : null,
    );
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

  @override
  Future<PlayableStream> resolve(
    ResolveRequest request,
    CallContext context,
  ) async {
    checkOwnership(config.id, request.resource, context);
    final selection = request.resource.id.startsWith('version:')
        ? request.resource.id.split(':')
        : null;
    final id = Uri.encodeComponent(
      selection == null ? request.resource.id : selection[1],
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
        ? (sources.length == 1 ? sources.single : null)
        : sources.where((s) => s['Id'] == selection[2]).firstOrNull;
    if (selected == null) {
      throw PluginException('invalidInput', appStrings.errReselectVersion);
    }
    if (config.kind == SourceKind.jellyfin && item['MediaType'] == 'Video') {
      final sourceId = selected['Id'] as String;
      return _playback(
        id,
        sourceId,
        previews: _previews(item, sourceId),
        chapters: _chapters(item, sourceId),
      );
    }
    final stream = await http.stream(
      '${item['MediaType'] == 'Audio' ? 'Audio' : 'Videos'}/$id/stream',
      query: {'Static': 'true', 'MediaSourceId': selected['Id'] as String},
      filename: 'media.${selected['Container'] ?? item['Container'] ?? 'bin'}',
    );
    return PlayableStream(
      stream.uri,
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
    return http.attachment(
      'Items/${Uri.encodeComponent(parts[2])}/Images/${parts[1] == 'poster' ? 'Primary' : 'Backdrop'}/0',
      maxBytes: maxBytes,
      query: {
        'MaxWidth': parts[1] == 'poster' ? '780' : '1920',
        'Quality': '85',
      },
    );
  }

  @override
  Future<void> dispose() async {
    _closed = true;
    _metadata.clear();
    try {
      await Future.wait(_playbackStreams.toList().map((s) => s.release()));
    } finally {
      http.close();
    }
  }
}

class PlexPlugin
    implements
        Plugin,
        SourceCapability,
        SearchCapability,
        RecentCapability,
        MetadataCapability,
        SourceAttachmentCapability,
        SourceWarmupCapability {
  PlexPlugin(this.config, this.http);

  @override
  Future<void> warmUp() => http.warmUp('/identity');

  @override
  Future<void> coolDown() => http.coolDown();

  SourceEntry _entry(Map<String, dynamic> item, {bool root = false}) {
    final folder =
        root || !['movie', 'episode', 'track', 'clip'].contains(item['type']);
    final key = root
        ? '/library/sections/${Uri.encodeComponent('${item['key']}')}/all'
        : folder
        ? "${'${item['key']}'.replaceFirst(RegExp(r'/children$'), '')}/children"
        : '${item['key']}';
    final multiple =
        !folder &&
        (item['Media'] as List? ?? []).fold<int>(
              0,
              (n, m) => n + (m['Part'] as List? ?? []).length,
            ) >
            1;
    return SourceEntry(
      ResourceRef(config.id, multiple ? 'versions:$key' : key),
      item['title'] as String? ?? appStrings.untitled,
      isFolder: folder || multiple,
      media: root ? null : _plexInfo(item),
    );
  }

  @override
  Future<List<SourceEntry>> recent(int limit, CallContext context) async {
    checkOwnership(config.id, null, context);
    final json = await http.json('/library/recentlyAdded', {
      'X-Plex-Container-Start': '0',
      'X-Plex-Container-Size': '$limit',
    });
    final items = (json['MediaContainer']['Metadata'] as List? ?? [])
        .cast<Map<String, dynamic>>();
    return items.map(_entry).toList();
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
    if (request.node?.id.startsWith('versions:') == true) {
      final json = await http.json(request.node!.id.substring(9));
      final parts = _parts(json);
      final metadata = (json['MediaContainer']['Metadata'] as List)
          .cast<Map<String, dynamic>>()
          .first;
      return pageEntries(
        parts.indexed
            .map(
              (pair) => SourceEntry(
                ResourceRef(config.id, 'part:${pair.$2['key']}'),
                appStrings.plexPartLabel(
                  pair.$1 + 1,
                  '${pair.$2['container'] ?? appStrings.plexPartMedia}',
                ),
                isFolder: false,
                media: _plexInfo(metadata),
              ),
            )
            .toList(),
        request,
      );
    }
    final root = request.node == null && request.search == null;
    final path = request.search != null
        ? '/library/all'
        : request.node?.id ?? '/library/sections';
    final json = await http.json(path, {
      if (request.search != null) 'title': request.search!,
      'X-Plex-Container-Start': '${request.offset}',
      'X-Plex-Container-Size': '${request.limit}',
    });
    final container = json['MediaContainer'] as Map<String, dynamic>;
    final items = (container[root ? 'Directory' : 'Metadata'] as List? ?? [])
        .cast<Map<String, dynamic>>();
    final entries = items.map((item) => _entry(item, root: root)).toList();
    final next = request.offset + items.length;
    final total =
        container['totalSize'] as int? ?? container['size'] as int? ?? next;
    return BrowseResult(
      entries,
      nextOffset: items.isNotEmpty && next < total ? next : null,
    );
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

  @override
  Future<PlayableStream> resolve(
    ResolveRequest request,
    CallContext context,
  ) async {
    checkOwnership(config.id, request.resource, context);
    if (request.resource.id.startsWith('part:')) {
      return http.stream(request.resource.id.substring(5));
    }
    final json = await http.json(request.resource.id);
    final parts = _parts(json);
    if (parts.isEmpty) {
      throw PluginException('notFound', appStrings.errNoPlayableFile);
    }
    if (parts.length > 1) {
      throw PluginException('unsupported', appStrings.errMultiPartUnsupported);
    }
    final opened = await http.stream(parts.single['key'] as String);
    final metadata = json['MediaContainer']['Metadata'] as List;
    final ratingKey = metadata.length == 1
        ? (metadata.single as Map)['ratingKey']?.toString()
        : null;
    if (ratingKey == null) return opened;
    // Plex keeps the resume point from timeline reports and marks the item
    // watched when it is scrobbled.
    var position = Duration.zero, duration = Duration.zero;
    var reported = false, scrobbled = false;
    Future<void> timeline(String state) => http.request(
      '/:/timeline',
      method: 'GET',
      query: {
        'ratingKey': ratingKey,
        'key': '/library/metadata/$ratingKey',
        'state': state,
        'time': '${position.inMilliseconds}',
        'duration': '${duration.inMilliseconds}',
      },
    );
    return PlayableStream(
      opened.uri,
      progress: (at, length, {required paused, required completed}) async {
        position = at;
        duration = length;
        reported = true;
        await timeline(paused ? 'paused' : 'playing');
        if (completed && !scrobbled) {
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
          if (reported) {
            try {
              await timeline('stopped');
            } catch (_) {}
          }
        }
      },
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
    final info = items.length == 1
        ? _plexInfo(items.single as Map<String, dynamic>)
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
    return http.attachment(
      'library/metadata/${Uri.encodeComponent(parts[2])}/${parts[1] == 'poster' ? 'thumb' : 'art'}',
      maxBytes: maxBytes,
    );
  }

  @override
  Future<void> dispose() async => http.close();
}

SourceMediaInfo? _jellyfinInfo(Map<String, dynamic> item) {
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
      if ((item['ImageTags'] as Map?)?.containsKey('Primary') == true) 'poster',
      if ((item['BackdropImageTags'] as List?)?.isNotEmpty == true) 'backdrop',
    ],
    metadata: {
      if (item['Overview'] != null) 'overview': item['Overview'],
      if (item['OriginalTitle'] != null) 'originalTitle': item['OriginalTitle'],
      if (item['Genres'] != null) 'genres': item['Genres'],
      'certification': ?MediaAgeRating.clean(item['OfficialRating']),
    },
    externalIds: {
      for (final e in (item['ProviderIds'] as Map? ?? {}).entries)
        e.key.toString().toLowerCase(): e.value.toString(),
    },
    year: item['ProductionYear'] as int?,
    season: item['ParentIndexNumber'] as int?,
    episode: item['IndexNumber'] as int?,
  );
}

SourceMediaInfo? _plexInfo(Map<String, dynamic> item) {
  final id = item['ratingKey']?.toString();
  if (id == null) return null;
  return SourceMediaInfo(
    id: id,
    title: item['title'] as String? ?? appStrings.untitled,
    kind: switch (item['type']) {
      'movie' => 'movie',
      'show' => 'series',
      'season' => 'season',
      'episode' => 'episode',
      'track' => 'audio',
      _ => 'video',
    },
    parentId: item['parentRatingKey']?.toString(),
    artworkTypes: [
      if (item['thumb'] != null) 'poster',
      if (item['art'] != null) 'backdrop',
    ],
    metadata: {
      if (item['summary'] != null) 'overview': item['summary'],
      if (item['originalTitle'] != null) 'originalTitle': item['originalTitle'],
      'certification': ?MediaAgeRating.clean(item['contentRating']),
    },
    externalIds: {
      for (final g in item['Guid'] as List? ?? [])
        if (g['id'] is String && (g['id'] as String).contains('://'))
          (g['id'] as String).split('://').first: (g['id'] as String)
              .split('://')
              .last,
    },
    year: item['year'] as int?,
    season: item['parentIndex'] as int?,
    episode: item['index'] as int?,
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
      !RegExp(r'^artwork:(poster|backdrop):[A-Za-z0-9_-]{1,128}$')
          .hasMatch(ref.id)) {
    throw PluginException(
      'permissionDenied',
      appStrings.errArtworkNotThisServer,
    );
  }
  return ref.id.split(':');
}
