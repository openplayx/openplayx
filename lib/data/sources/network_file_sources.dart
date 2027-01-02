import 'dart:async';
import 'dart:collection';
import 'dart:convert';
import 'dart:io';
import 'dart:isolate';
import 'dart:math';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:dartssh2/dartssh2.dart';
import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:smb_connect/smb_connect.dart' show SmbReadRamp;
import 'package:xml/xml.dart';

import '../analytics/failure_reason.dart';
import '../../core/capabilities/source_capability.dart';
import '../../core/diagnostics/playback_startup.dart';
import 'file_sources.dart';
import 'mp4_index_preparation.dart';
import 'natural_compare.dart';
import 'playback_warmup.dart';
import 'source_config.dart';
import 'source_schema.dart';
import 'stream_gateway.dart';
import 'stream_range_reader.dart';
import 'video_cache_pool.dart';
import 'video_read_ahead.dart';
import '../remote_access/remote_transport.dart';
import '../../l10n/l10n.dart';

/// Keeps resource paths of a remote file source inside its configured root
/// and access scope. Paths are decoded and absolute ("/share/Movies/a.mkv").
class RemotePaths {
  RemotePaths(this.config);
  final SourceConfig config;
  String get root => config.rootPath;

  String check(String? path, {bool directory = false}) {
    path ??= root;
    // `/films/` is the folder `/films`. Listings compare with and build on the
    // path, so the last slash would hide every file or double in its address.
    if (directory && path.startsWith('/') && path.endsWith('/')) {
      path = path.replaceFirst(RegExp(r'/+$'), '');
      if (path.isEmpty) path = '/';
    }
    if (!path.startsWith('/') ||
        path.contains('\\') ||
        path.split('/').any((s) => s == '..' || s == '.') ||
        (path != root && !path.startsWith(root == '/' ? '/' : '$root/'))) {
      throw PluginException('permissionDenied', appStrings.errPathOutsideRoot);
    }
    if (!config.allows(relative(path), directory: directory)) {
      throw PluginException('permissionDenied', appStrings.errOutsideScope);
    }
    return path;
  }

  String relative(String path) =>
      path == root ? '' : path.substring(root == '/' ? 1 : root.length + 1);

  bool visible(String path, {required bool directory}) =>
      config.allows(relative(path), directory: directory);

  static String join(String parent, String name) =>
      parent == '/' ? '/$name' : '$parent/$name';

  static String name(String path) =>
      path.split('/').lastWhere((s) => s.isNotEmpty, orElse: () => path);
}

class RemoteFile {
  const RemoteFile(this.path, {required this.folder, this.size});
  final String path;
  final bool folder;
  final int? size;
  String get name => RemotePaths.name(path);
}

/// A file that can be read at any position, for playback and for reading its
/// index ahead. [cache] is null when it must not or cannot be kept on disk.
class RemoteMedia {
  const RemoteMedia(this.length, this.cache, this.open);
  final int length;
  final VideoCacheFile? cache;
  final Future<RandomAccessFile> Function() open;
}

/// The disk cache of one version of a file; null when there is none, which
/// must never prevent playback.
Future<VideoCacheFile?> _cacheFile(
  VideoCachePool pool, {
  required String scope,
  required String path,
  required List<Object?> version,
  required int length,
}) async {
  if (!pool.enabled || length <= 0) return null;
  try {
    return await pool.file(
      scope: scope,
      path: path,
      version: version,
      length: length,
    );
  } catch (_) {
    return null;
  }
}

Iterable<XmlElement> xmlElements(XmlNode node, String local) => node.descendants
    .whereType<XmlElement>()
    .where((e) => e.name.local == local);

String? xmlText(XmlNode node, String local) =>
    xmlElements(node, local).firstOrNull?.innerText.trim();

Future<List<int>> readCapped(Stream<List<int>> stream, int maxBytes) async {
  final bytes = <int>[];
  await for (final chunk in stream) {
    if (bytes.length + chunk.length > maxBytes) {
      throw PluginException('quotaExceeded', appStrings.errAttachmentTooLarge);
    }
    bytes.addAll(chunk);
  }
  return bytes;
}

/// Shared browse/resolve/attachment flow for path-addressed remote sources.
/// A directory listing is cached briefly so later pages don't refetch it.
abstract class RemoteFilePlugin
    implements
        Plugin,
        SourceCapability,
        SourceAttachmentCapability,
        SourceWarmupCapability,
        SourcePlaybackPreparationCapability {
  RemoteFilePlugin(this.config) : paths = RemotePaths(config);
  final SourceConfig config;
  final RemotePaths paths;

  /// Visible entries of recent directories, already in order, so that a later
  /// page of a large one neither asks the server nor sorts again.
  final _listings = <String, (DateTime, List<SourceEntry>)>{};

  /// A plugin of the same kind for one playback session over a Relay; null
  /// when the kind does not use the Relay.
  RemoteFilePlugin? playbackPlugin(SourceConfig scoped) => null;

  /// Opens or confirms this plugin's connection (TCP/TLS, login) with one
  /// cheap request; warm-up and keep-alive use it.
  Future<void> warmConnection() async {}

  // Warm-up over a Relay, as for SMB: the plugin's own connection and one
  // spare playback plugin are prepared and kept fresh while the App is in
  // the foreground; a playback takes the spare and another is prepared.
  bool _cold = true;
  RemoteFilePlugin? _spare;
  final _warmup = PlaybackWarmup();
  Timer? _keepAlive;
  static const keepAliveInterval = Duration(seconds: 10);

  bool get _playbackScoped =>
      config.remoteAccess?.managedSession != null &&
      !config.remoteAccess!.managedSession!.containsKey('playbackKey');

  @override
  Future<void> warmUp() async {
    if (config.remoteAccess == null) return;
    _cold = false;
    _keepAlive ??= Timer.periodic(keepAliveInterval, (_) {
      unawaited(warmConnection().catchError((Object _) {}));
      unawaited(_spare?.warmConnection().catchError((Object _) {}));
    });
    await Future.wait([
      warmConnection().catchError((Object _) {}),
      if (_playbackScoped) _prepareSpare().catchError((Object _) {}),
    ]);
  }

  Future<void> _prepareSpare() => _warmup.run(() async {
    if (_cold || _spare != null) return;
    final spare = playbackPlugin(
      config.copyWith(remoteAccess: config.remoteAccess!.forPlaybackSession()),
    );
    if (spare == null) return;
    try {
      await spare.warmConnection();
    } catch (_) {
      await spare.dispose();
      rethrow;
    }
    if (_cold || _spare != null) {
      await spare.dispose();
      return;
    }
    _spare = spare;
  });

  @override
  Future<void> coolDown() async {
    _cold = true;
    _keepAlive?.cancel();
    _keepAlive = null;
    final spare = _spare;
    _spare = null;
    await spare?.dispose();
  }

  Future<PlayableStream> _openOn(
    RemoteFilePlugin dedicated,
    String path,
    PlaybackStartup? startup,
  ) async {
    try {
      final stream = await dedicated.open(
        path,
        RemotePaths.name(path),
        startup: startup,
      );
      return stream.withRelease(() async {
        try {
          await stream.release();
        } finally {
          await dedicated.dispose();
        }
      });
    } catch (_) {
      await dedicated.dispose();
      rethrow;
    }
  }

  Future<List<RemoteFile>> list(String path);

  /// Finds [path] on the server for reads at any position; null when the
  /// server only sends whole files.
  Future<RemoteMedia?> locate(String path);

  Future<PlayableStream> open(
    String path,
    String name, {
    PlaybackStartup? startup,
  }) async => play(
    await locate(path) ??
        (throw PluginException('unsupported', appStrings.errNoPlayableAddress)),
    name,
    startup,
  );

  Future<PlayableStream> play(
    RemoteMedia media,
    String name,
    PlaybackStartup? startup,
  ) {
    final cache = media.cache;
    startup?.context({'cache_status': cache == null ? 'disabled' : 'unknown'});
    return openCachedVideoStream(
      cacheFile: cache,
      config: config,
      length: media.length,
      filename: name,
      startup: startup,
      openSource: media.open,
    );
  }

  /// On this network the index arrives at once anyway.
  @override
  bool get preparesPlayback =>
      videoRouteForConfig(config) != VideoSourceRoute.lan;

  @override
  Future<void> preparePlayback(
    ResourceRef resource,
    CallContext context,
    PlaybackPreparationCancellation cancellation,
  ) async {
    checkOwnership(config.id, resource, context);
    final path = paths.check(resource.id);
    if (!preparesPlayback || !hasMp4Index(path) || cancellation.cancelled) {
      return;
    }
    final media = await locate(path);
    final cache = media?.cache;
    if (media == null || cache == null) return;
    await prepareMp4Index(
      cacheFile: cache,
      open: media.open,
      cancellation: cancellation,
    );
  }

  Future<List<int>> read(String path, int maxBytes);

  @override
  PluginManifest get manifest => SourceSchemas.forKind(config.kind);

  @override
  Future<BrowseResult> browse(
    BrowseRequest request,
    CallContext context,
  ) async {
    checkOwnership(config.id, request.node, context);
    final path = paths.check(request.node?.id, directory: true);
    final cached = _listings[path];
    final List<SourceEntry> entries;
    if (request.offset > 0 &&
        cached != null &&
        DateTime.now().difference(cached.$1) < const Duration(minutes: 1)) {
      entries = cached.$2;
    } else {
      entries = [
        for (final f in await list(path))
          if (f.name != '.' &&
              f.name != '..' &&
              f.path != path &&
              paths.visible(f.path, directory: f.folder))
            SourceEntry(
              ResourceRef(config.id, f.path),
              f.name,
              isFolder: f.folder,
              size: f.folder ? null : f.size,
            ),
      ]..sort(compareEntries);
      _listings.remove(path);
      _listings[path] = (DateTime.now(), entries);
      if (_listings.length > 32) _listings.remove(_listings.keys.first);
    }
    return pageEntries(entries, request, sorted: true);
  }

  @override
  Future<PlayableStream> resolve(
    ResolveRequest request,
    CallContext context,
  ) async {
    checkOwnership(config.id, request.resource, context);
    final path = paths.check(request.resource.id);
    if (_playbackScoped) {
      var warmUse = 'ready';
      if (_spare == null) {
        warmUse = await _warmup.join() && _spare != null ? 'joined' : 'none';
      }
      final spare = _spare;
      _spare = null;
      request.startup?.context({'warm_connection': warmUse});
      if (!_cold) unawaited(_prepareSpare().catchError((Object _) {}));
      if (spare != null) {
        try {
          return await _openOn(spare, path, request.startup);
        } on PluginException catch (e) {
          if (const {
            'notFound',
            'permissionDenied',
            'authRequired',
          }.contains(e.code)) {
            rethrow;
          }
        } catch (_) {
          // The prepared connection went stale: open a new one.
        }
        request.startup?.context({'warm_connection': 'stale'});
      }
      final dedicated = playbackPlugin(
        config.copyWith(
          remoteAccess: config.remoteAccess!.forPlaybackSession(),
        ),
      );
      if (dedicated != null) {
        return _openOn(dedicated, path, request.startup);
      }
    }
    return open(path, RemotePaths.name(path), startup: request.startup);
  }

  @override
  Future<List<int>> readAttachment(
    ResourceRef ref,
    CallContext context, {
    required int maxBytes,
  }) async {
    checkOwnership(config.id, ref, context);
    validateAttachment(ref, maxBytes);
    return read(paths.check(ref.id), maxBytes);
  }

  Duration get timeout => Duration(seconds: config.requestTimeoutSeconds);
}

PluginException _httpFailure(int status, String service) => switch (status) {
  401 => PluginException(
    'authRequired',
    appStrings.errServiceAccessDenied(service, status),
  ),
  403 => PluginException('permissionDenied', appStrings.errPathDenied),
  404 => PluginException('notFound', appStrings.errFileNotFound),
  _ => PluginException(
    status == 429 || status == 503 ? 'rateLimited' : 'networkUnavailable',
    appStrings.errServiceRequestFailed(service, status),
    retryable: status == 429 || status >= 500,
    reason: httpFailureReason(status),
  ),
};

/// Parsing a large directory answer takes long enough to drop frames.
const _largeListing = 256 * 1024;

// ---------------------------------------------------------------- WebDAV --

/// Zone key of the [_DigestAttempt] of the request being sent.
final _digestAttempt = Object();

class _DigestAttempt {
  int answers = 0;
}

class WebDavPlugin extends RemoteFilePlugin with RemoteWriteFiles {
  WebDavPlugin(
    super.config,
    this._password, {
    Future<RemotePathLease> Function(SourceConfig)? remoteConnection,
    String cacheNamespace = 'local',
    VideoCachePool? cachePool,
  }) : _remoteConnection = remoteConnection ?? RemoteTransport.acquire,
       _cacheNamespace = cacheNamespace,
       _diskScope = '$cacheNamespace/webdav/${config.id}',
       _videoCache = cachePool ?? VideoCachePool.shared {
    _client.authenticate = (uri, scheme, realm) async {
      if (config.username.isEmpty || !_sameOrigin(uri)) return false;
      // Every request already carries the Basic sign-in, so a Basic challenge
      // means it was refused. Offering it again would never end.
      if (scheme.toLowerCase() != 'digest') return false;
      // Two answers per request: enough for the first challenge and for a
      // server that forgot its nonce, and a refused password ends.
      final attempt = Zone.current[_digestAttempt] as _DigestAttempt?;
      if (attempt == null || attempt.answers++ >= 2) return false;
      _client.addCredentials(
        _base.replace(path: '/'),
        realm ?? '',
        HttpClientDigestCredentials(config.username, _password),
      );
      return true;
    };
  }
  final String _password;
  final Future<RemotePathLease> Function(SourceConfig) _remoteConnection;
  final String _cacheNamespace;
  final String _diskScope;
  final VideoCachePool _videoCache;
  RemotePathLease? _lease;
  Future<void>? _connecting;
  bool _closed = false;
  Future<void> _ensureTransport() => _connecting ??=
      (() async {
        if (_closed) {
          throw PluginException('cancelled', appStrings.errConnectionClosed);
        }
        if (config.remoteAccess == null) return;
        final lease = await _remoteConnection(config);
        if (_closed) {
          lease.close();
          throw PluginException('cancelled', appStrings.errConnectionClosed);
        }
        _lease = lease;
        lease.configure(_client);
      })().catchError((Object e) {
        _connecting = null;
        throw e;
      });
  late final HttpClient _client = HttpClient()
    ..connectionTimeout = timeout
    // Keep headroom above maxConcurrentRequests so foreground playback probes
    // and streams are not blocked behind slow background PROPFIND scans.
    ..maxConnectionsPerHost = sourceHttpConnections(config)
    // Over a Relay a new connection costs several round trips; keep idle
    // ones longer than the 15 s default (warm-up pings every 10 s).
    ..idleTimeout = Duration(seconds: config.remoteAccess == null ? 15 : 60);
  Uri get _base => _lease?.address ?? Uri.parse(config.address);

  @override
  RemoteFilePlugin? playbackPlugin(SourceConfig scoped) => WebDavPlugin(
    scoped,
    _password,
    remoteConnection: _remoteConnection,
    cacheNamespace: _cacheNamespace,
    cachePool: _videoCache,
  );

  @override
  Future<void> warmConnection() async {
    final response = await _send('OPTIONS', _uri('/'));
    await response.drain<void>();
  }

  Map<String, String> get _headers => {
    if (config.username.isNotEmpty)
      'Authorization':
          'Basic ${base64Encode(utf8.encode('${config.username}:$_password'))}',
  };

  bool _sameOrigin(Uri uri) =>
      uri.scheme == _base.scheme &&
      uri.host == _base.host &&
      uri.port == _base.port;

  Uri _uri(String path, {bool folder = false}) => Uri(
    scheme: _base.scheme,
    host: _base.host,
    port: _base.port,
    pathSegments: [
      ...path.split('/').where((s) => s.isNotEmpty),
      if (folder && path != '/') '',
    ],
  );

  Future<HttpClientResponse> _send(
    String method,
    Uri uri, {
    Map<String, String> headers = const {},
    String? body,
  }) => runZoned(
    () => _sendOnce(method, uri, headers: headers, body: body),
    zoneValues: {_digestAttempt: _DigestAttempt()},
  );

  Future<HttpClientResponse> _sendOnce(
    String method,
    Uri uri, {
    Map<String, String> headers = const {},
    String? body,
  }) async {
    final requestedBase = _base;
    await _ensureTransport();
    if (uri.origin == requestedBase.origin) {
      uri = uri.replace(
        scheme: _base.scheme,
        host: _base.host,
        port: _base.port,
      );
    }
    if (config.remoteAccess != null && !_sameOrigin(uri)) {
      throw PluginException(
        'permissionDenied',
        appStrings.errRemoteOutsideEndpoint,
      );
    }
    final request = await _client.openUrl(method, uri);
    request.followRedirects = false;
    ({
      ...(_sameOrigin(uri) ? _headers : <String, String>{}),
      ...headers,
    }).forEach(request.headers.set);
    if (body != null) {
      // Explicit length: not every WebDAV server accepts a chunked body.
      final bytes = utf8.encode(body);
      request.headers.set(
        HttpHeaders.contentTypeHeader,
        'application/xml; charset=utf-8',
      );
      request.contentLength = bytes.length;
      request.add(bytes);
    }
    return request.close().timeout(
      timeout,
      onTimeout: () {
        request.abort();
        throw TimeoutException('WebDAV');
      },
    );
  }

  static const _propfind =
      '<?xml version="1.0" encoding="utf-8"?>'
      '<d:propfind xmlns:d="DAV:"><d:prop>'
      '<d:resourcetype/><d:getcontentlength/>'
      '</d:prop></d:propfind>';

  @override
  Future<List<RemoteFile>> list(String path) async {
    await _ensureTransport();
    final first = _uri(path, folder: true);
    final files = <String, RemoteFile>{};
    final seen = <String>{};
    for (Uri? uri = first; uri != null;) {
      if (!seen.add('$uri')) {
        throw PluginException('invalidMetadata', appStrings.errCursorStuck);
      }
      final response = await _send(
        'PROPFIND',
        uri,
        headers: {'Depth': '1'},
        body: _propfind,
      );
      if (response.statusCode != 207) {
        await discardResponse(response);
        throw _httpFailure(response.statusCode, 'WebDAV');
      }
      uri = webDavNextPage(response.headers['link'], first);
      if (uri != null && !_sameOrigin(uri)) {
        await discardResponse(response);
        throw PluginException('permissionDenied', appStrings.errPathDenied);
      }
      final text = await utf8.decoder.bind(response).join().timeout(timeout);
      for (final file in await _parseListing(text, path)) {
        files[file.path] = file;
      }
    }
    return files.values.toList();
  }

  /// Asks for [path] where the server keeps it: follows redirects (common for
  /// cloud-drive gateways such as Alist) without passing credentials to
  /// another host. Returns the last answer, its address and what was sent.
  Future<(HttpClientResponse, Uri, Map<String, String>)> _get(
    String path, [
    Map<String, String> extra = const {},
  ]) async {
    await _ensureTransport();
    var uri = _uri(path);
    var headers = _headers;
    for (var hop = 0; hop < 5; hop++) {
      final response = await _send('GET', uri, headers: {...headers, ...extra});
      final location = response.headers.value('location');
      if (!response.isRedirect || location == null) {
        return (response, uri, headers);
      }
      await discardResponse(response);
      uri = uri.resolve(location);
      if (_sameOrigin(uri)) continue;
      if (config.remoteAccess != null) {
        throw PluginException(
          'permissionDenied',
          appStrings.errRemoteRedirectElsewhere,
        );
      }
      headers = const {};
    }
    throw PluginException(
      'networkUnavailable',
      appStrings.errCannotConnectService,
    );
  }

  /// Finds where the server keeps [path] and asks for one byte there.
  Future<_DavTarget> _follow(String path) async {
    final (response, uri, headers) = await _get(path, {'Range': 'bytes=0-0'});
    final status = response.statusCode;
    if (status == HttpStatus.partialContent) {
      await response.drain<void>().catchError((_) {});
    } else {
      // A server without ranges is sending the whole film.
      await discardResponse(response);
    }
    if (status >= 400) {
      throw RateLimitedException.from(_httpFailure(status, 'WebDAV'), response);
    }
    return _DavTarget(
      uri,
      headers,
      // A link to another host is signed anew each time, so the address
      // says nothing about the version.
      elsewhere: !_sameOrigin(uri),
      length: status == HttpStatus.partialContent
          ? _totalLength(response.headers.value(HttpHeaders.contentRangeHeader))
          : null,
      etag: response.headers.value(HttpHeaders.etagHeader),
      modified: response.headers.value(HttpHeaders.lastModifiedHeader),
    );
  }

  Future<RemoteMedia?> _media(String path, _DavTarget found) async {
    final length = found.length;
    if (length == null) return null;
    var target = found;
    Future<void>? following;
    // The link of another host expires, such as during a long pause: ask the
    // WebDAV server for a new one, once for all readers.
    Future<void> follow(_DavTarget refused) async {
      if (!identical(target, refused)) return;
      await (following ??= () async {
        final next = await _follow(path);
        if (next.length != length || !next.sameVersion(found)) {
          throw const RangeStatusException('The file changed at its source');
        }
        target = next;
      }().whenComplete(() => following = null));
    }

    Stream<List<int>> read(_DavTarget from, int start, int end) =>
        httpRangeStream(
          client: _client,
          uri: from.uri,
          start: start,
          end: end,
          timeout: timeout,
          headers: from.headers,
          followRedirects: false,
        );
    return RemoteMedia(
      length,
      // Only with a reliable version, so that a replaced file never serves
      // stale blocks.
      found.etag == null && found.modified == null
          ? null
          : await _cacheFile(
              _videoCache,
              scope: _diskScope,
              path: path,
              version: [
                '${found.elsewhere ? _uri(path) : found.uri}',
                found.etag,
                found.modified,
                length,
              ],
              length: length,
            ),
      () async => StreamRangeRandomAccessFile(
        length: length,
        path: path,
        readTimeout: timeout,
        openStream: (start, end) async* {
          final from = target;
          try {
            await for (final chunk in read(from, start, end)) {
              yield chunk;
            }
            return;
          } on RangeStatusException catch (error) {
            final status = error.statusCode ?? 0;
            final moved = status >= 300 && status < 400;
            final expired =
                from.elsewhere && const {401, 403, 410}.contains(status);
            if (!moved && !expired) rethrow;
          }
          await follow(from);
          yield* read(target, start, end);
        },
      ),
    );
  }

  @override
  Future<RemoteMedia?> locate(String path) async =>
      _media(path, await _follow(path));

  /// Files are served through the loopback gateway, also those without
  /// ranges, which play from the start only.
  @override
  Future<PlayableStream> open(
    String path,
    String name, {
    PlaybackStartup? startup,
  }) async {
    final target = await askWhileLimited(() => _follow(path), timeout: timeout);
    final media = await _media(path, target);
    if (media != null) return play(media, name, startup);
    return StreamGateway.http(
      target.uri,
      target.headers,
      filename: name,
      sharedClient: target.elsewhere ? null : _client,
    );
  }

  @override
  Future<List<int>> read(String path, int maxBytes) async {
    final (response, _, _) = await _get(path);
    if (response.statusCode != 200) {
      await discardResponse(response);
      throw _httpFailure(response.statusCode, 'WebDAV');
    }
    return readCapped(response, maxBytes);
  }

  @override
  Future<SourceEntry> writeNewStream(
    Stream<List<int>> stream,
    int length,
    String name,
    CallContext context, {
    String? folder,
    SourceWriteCancellation? cancellation,
  }) async {
    cancellation?.check();
    await _ensureTransport();
    checkOwnership(config.id, null, context);
    validateWriteName(name);
    final dir = paths.check(writeFolder(paths.root, folder), directory: true);
    paths.check(RemotePaths.join(dir, name));
    var parent = paths.root;
    for (final segment
        in paths.relative(dir).split('/').where((s) => s.isNotEmpty)) {
      parent = RemotePaths.join(parent, segment);
      final response = await _send('MKCOL', _uri(parent, folder: true));
      await response.drain<void>();
      if (response.statusCode != 201 && response.statusCode != 405) {
        throw _httpFailure(response.statusCode, 'WebDAV');
      }
    }
    final tmp = RemotePaths.join(dir, '.openplayx-${writeToken()}.part');
    var owned = false;
    var refused = false;
    void Function()? stop;
    try {
      final request = await _client.putUrl(_uri(tmp));
      request.followRedirects = false;
      stop = cancellation?.listen(() {
        request.abort();
      });
      _headers.forEach(request.headers.set);
      request.headers.set('If-None-Match', '*');
      request.contentLength = length;
      try {
        await request.addStream(
          quietlyCancelled(
            checkedWriteStream(stream, length, cancellation: cancellation),
          ),
        );
        final response = await request.close();
        await response.drain<void>();
        refused = response.statusCode >= 400 && response.statusCode < 500;
        if (response.statusCode != 201) {
          // A successful conditional creation must report Created; 204
          // would mean an existing temporary object may have been replaced.
          throw _httpFailure(response.statusCode, 'WebDAV');
        }
        owned = true;
      } catch (_) {
        request.abort();
        // The random exclusive upload path belongs to this attempt, even
        // when a broken connection prevented reading the PUT response.
        owned = !refused;
        rethrow;
      }
      for (var n = 1; n <= 99; n++) {
        cancellation?.check();
        final target = paths.check(
          RemotePaths.join(dir, numberedWriteName(name, n)),
        );
        final response = await _send(
          'MOVE',
          _uri(tmp),
          headers: {'Destination': _uri(target).toString(), 'Overwrite': 'F'},
        );
        await response.drain<void>();
        if (response.statusCode == 412) continue;
        if (response.statusCode != 201 && response.statusCode != 204) {
          throw _httpFailure(response.statusCode, 'WebDAV');
        }
        owned = false;
        return SourceEntry(
          ResourceRef(config.id, target),
          RemotePaths.name(target),
          isFolder: false,
          size: length,
        );
      }
      throw PluginException('conflict', appStrings.errTransferSameNameLimit);
    } catch (error, stack) {
      if (!owned) rethrow;
      final leftover = await discardPartialWrite(tmp, () async {
        final response = await _send('DELETE', _uri(tmp));
        await response.drain<void>();
        if (response.statusCode >= 300 && response.statusCode != 404) {
          throw _httpFailure(response.statusCode, 'WebDAV');
        }
      });
      Error.throwWithStackTrace(_withLeftover(error, leftover), stack);
    } finally {
      stop?.call();
    }
  }

  @override
  Future<void> dispose() async {
    await coolDown();
    _closed = true;
    _client.close(force: true);
    _lease?.close();
  }
}

/// Where a WebDAV server keeps the bytes of a file.
class _DavTarget {
  const _DavTarget(
    this.uri,
    this.headers, {
    required this.elsewhere,
    required this.length,
    required this.etag,
    required this.modified,
  });
  final Uri uri;
  final Map<String, String> headers;
  final bool elsewhere;

  /// Null when the server does not send ranges.
  final int? length;
  final String? etag, modified;

  /// Whether nothing says that this is another version than [other]. One sign
  /// is enough: mirrors of one host may tag the same file differently.
  bool sameVersion(_DavTarget other) =>
      other.etag == null && other.modified == null ||
      etag != null && etag == other.etag ||
      modified != null && modified == other.modified;
}

/// The length of the whole file in a `Content-Range` such as `bytes 0-0/5`.
int? _totalLength(String? contentRange) {
  final match = RegExp(r'/(\d+)$').firstMatch(contentRange?.trim() ?? '');
  final length = match == null ? null : int.tryParse(match.group(1)!);
  return length == null || length <= 0 ? null : length;
}

/// The next page of a listing of [folder] that the server cut short: `Link`
/// with `rel="next"` (RFC 8288), as Jianguoyun sends it. Its links name the
/// folder encoded twice, so for the same folder only their query counts; see
/// `resolveDavNextPage` in github.com/nutstore/obsidian-nutstore-sync.
Uri? webDavNextPage(List<String>? links, Uri folder) {
  for (final match in RegExp(
    r'<([^>]*)>((?:\s*;\s*[^;,="]+(?:=(?:"[^"]*"|[^",;]*))?)*)',
  ).allMatches((links ?? const []).join(', '))) {
    final next = RegExp(
      r'(?:^|;)\s*rel\s*=\s*(?:"[^"]*\bnext\b[^"]*"|next\b)',
      caseSensitive: false,
    ).hasMatch(match[2]!);
    if (!next) continue;
    final uri = folder.resolve(match[1]!.trim());
    String plain(Uri uri) => uri.pathSegments.where((s) => s != '').join('/');
    var path = plain(uri);
    for (var i = 0; i < 2 && path != plain(folder); i++) {
      try {
        path = Uri.decodeComponent(path);
      } catch (_) {
        break;
      }
    }
    return uri.origin == folder.origin && path == plain(folder) && uri.hasQuery
        ? folder.replace(query: uri.query)
        : uri;
  }
  return null;
}

Future<List<RemoteFile>> _parseListing(String body, String path) =>
    body.length < _largeListing
    ? Future.sync(() => parseWebDavListing(body, path))
    : Isolate.run(() => parseWebDavListing(body, path));

/// Parses a PROPFIND multistatus body into the children of [path].
List<RemoteFile> parseWebDavListing(String body, String path) {
  final document = XmlDocument.parse(body);
  final files = <RemoteFile>[];
  for (final response in xmlElements(document, 'response')) {
    final href = xmlText(response, 'href');
    if (href == null || href.isEmpty) continue;
    final segments = Uri.parse(href).pathSegments.where((s) => s.isNotEmpty);
    final child = '/${segments.join('/')}';
    if (child == path || segments.isEmpty) continue;
    final parent = child.substring(0, child.lastIndexOf('/'));
    if ((parent.isEmpty ? '/' : parent) != path) continue;
    files.add(
      RemoteFile(
        child,
        folder: xmlElements(response, 'collection').isNotEmpty,
        size: int.tryParse(xmlText(response, 'getcontentlength') ?? ''),
      ),
    );
  }
  return files;
}

// ------------------------------------------------------------------- FTP --

class FtpReply {
  const FtpReply(this.code, this.text);
  final int code;
  final String text;
}

/// Minimal passive-mode FTP client (binary transfers, MLSD with LIST
/// fallback, REST for ranged reads).
class FtpConnection {
  FtpConnection._(this._socket, this._lines, this._timeout);
  final Socket _socket;
  final StreamIterator<String> _lines;
  final Duration _timeout;

  static Future<FtpConnection> connect(
    SourceConfig config,
    String password,
  ) async {
    final uri = Uri.parse(config.address);
    final timeout = Duration(seconds: config.requestTimeoutSeconds);
    // ignore: close_sinks — owned by FtpConnection; close() destroys it, also on failure.
    final socket = await Socket.connect(
      uri.host,
      uri.hasPort ? uri.port : 21,
      timeout: timeout,
    );
    // Prevent asynchronous EBADF / ECONNRESET teardown errors from escaping
    // into the root zone when a control socket is destroyed mid-session.
    unawaited(socket.done.catchError((Object _) {}));
    final lines = StreamIterator(
      socket
          .cast<List<int>>()
          .transform(const Utf8Decoder(allowMalformed: true))
          .transform(const LineSplitter()),
    );
    final connection = FtpConnection._(socket, lines, timeout);
    try {
      final greeting = await connection._read();
      if (greeting.code != 220) {
        throw PluginException('networkUnavailable', appStrings.errFtpRefused);
      }
      final anonymous = config.username.isEmpty;
      var reply = await connection.command(
        'USER ${anonymous ? 'anonymous' : config.username}',
      );
      if (reply.code == 331) {
        reply = await connection.command(
          'PASS ${anonymous ? 'anonymous@' : password}',
        );
      }
      // 4xx is a passing condition of the server, except 430: wrong login.
      if (reply.code >= 400 && reply.code < 500 && reply.code != 430) {
        throw SocketException('FTP login postponed (${reply.code})');
      }
      if (reply.code != 230 && reply.code != 202) {
        throw PluginException('authRequired', appStrings.errFtpLogin);
      }
      await connection.command('OPTS UTF8 ON');
      if ((await connection.command('TYPE I')).code != 200) {
        throw PluginException('unsupported', appStrings.errFtpNoBinary);
      }
    } catch (_) {
      connection.close();
      rethrow;
    }
    return connection;
  }

  Future<String> _line() async {
    if (!await _lines.moveNext().timeout(_timeout)) {
      throw const SocketException('FTP control connection closed');
    }
    return _lines.current;
  }

  Future<FtpReply> _read() async {
    final first = await _line();
    final code = int.tryParse(first.length >= 3 ? first.substring(0, 3) : '');
    if (code == null) throw const FormatException('Invalid FTP reply');
    final text = StringBuffer(first.length > 4 ? first.substring(4) : '');
    if (first.length > 3 && first[3] == '-') {
      while (true) {
        final line = await _line();
        if (line.startsWith('$code ')) break;
        text.writeln(line);
      }
    }
    return FtpReply(code, text.toString());
  }

  Future<FtpReply> command(String command) async {
    if (command.contains('\r') || command.contains('\n')) {
      throw PluginException('invalidInput', appStrings.errPathChars);
    }
    _socket.write('$command\r\n');
    final reply = await _read();
    // 421: the server closes this connection (idle timeout, too many users).
    // 425/426: the data connection failed. None of them is about the file.
    if (const {421, 425, 426}.contains(reply.code)) {
      throw SocketException('FTP connection lost (${reply.code})');
    }
    return reply;
  }

  Future<Socket> _passive() async {
    // The advertised address is ignored (NAT); data goes to the same host.
    var reply = await command('EPSV');
    int? port;
    if (reply.code == 229) {
      port = int.tryParse(
        RegExp(r'\|\|\|(\d+)\|').firstMatch(reply.text)?[1] ?? '',
      );
    }
    if (port == null) {
      reply = await command('PASV');
      final numbers = RegExp(r'(\d+),(\d+),(\d+),(\d+),(\d+),(\d+)')
          .firstMatch(reply.text);
      if (reply.code != 227 || numbers == null) {
        throw PluginException('unsupported', appStrings.errFtpNoPassive);
      }
      port = int.parse(numbers[5]!) * 256 + int.parse(numbers[6]!);
    }
    final data = await Socket.connect(
      _socket.remoteAddress,
      port,
      timeout: _timeout,
    );
    unawaited(data.done.catchError((Object _) {}));
    return data;
  }

  Future<List<RemoteFile>> list(String path, {String root = '/'}) async {
    var data = await _passive();
    var reply = await command('MLSD $path');
    var machine = true;
    if (reply.code >= 500 && reply.code != 550) {
      data.destroy();
      data = await _passive();
      reply = await command('LIST $path');
      machine = false;
    }
    if (reply.code != 150 && reply.code != 125) {
      data.destroy();
      throw PluginException(
        reply.code == 550 ? 'notFound' : 'networkUnavailable',
        reply.code == 550
            ? appStrings.errFolderNotFoundOrDenied
            : appStrings.errFtpList,
      );
    }
    final text = await data
        .cast<List<int>>()
        .transform(const Utf8Decoder(allowMalformed: true))
        .join()
        .timeout(_timeout);
    await _read();
    final links = <String>{};
    final files = parseFtpListing(text, path, machine: machine, links: links);
    // For a folder that is closed or gone, vsftpd's LIST reports success with
    // nothing, or with the folder itself. Entering the folder tells.
    if (!machine &&
        (files.isEmpty ||
            files.length == 1 && files.single.name == RemotePaths.name(path)) &&
        (await command('CWD $path')).code == 550) {
      throw PluginException('notFound', appStrings.errFolderNotFoundOrDenied);
    }
    if (links.isEmpty) return files;
    return [
      for (final file in files)
        if (!links.contains(file.path) ||
            // A link named like a video leads to one: asking the server about
            // each would take minutes in a folder made of links.
            matchesScanExtension(file.name, defaultScanExtensions))
          file
        else
          ?await _followLink(file, root),
    ];
  }

  /// What a listed link leads to; null when nothing, or back up its own path.
  Future<RemoteFile?> _followLink(RemoteFile link, String root) async {
    final target = await _folder(link.path);
    if (target != null) {
      return await linkRepeats(root, link.path, target, _folder)
          ? null
          : RemoteFile(link.path, folder: true);
    }
    final reply = await command('SIZE ${link.path}');
    if (reply.code == 550) return null;
    return RemoteFile(
      link.path,
      folder: false,
      size: reply.code == 213 ? int.tryParse(reply.text.trim()) : link.size,
    );
  }

  /// The server's own name of the folder [path]; null when it is not one.
  Future<String?> _folder(String path) async {
    if ((await command('CWD $path')).code != 250) return null;
    final reply = await command('PWD');
    return RegExp('"(.*)"').firstMatch(reply.text)?[1]?.replaceAll('""', '"') ??
        path;
  }

  Future<int?> size(String path) async => (await sizeReply(path)).$1;

  /// The size, and whether the server says that there is no such file.
  Future<(int?, bool missing)> sizeReply(String path) async {
    final reply = await command('SIZE $path');
    return (
      reply.code == 213 ? int.tryParse(reply.text.trim()) : null,
      reply.code == 550,
    );
  }

  /// RFC 3659 `MDTM` modification timestamp for cache versioning; returns null
  /// when the FTP server does not support `MDTM`.
  Future<String?> modifiedTime(String path) async {
    final reply = await command('MDTM $path');
    if (reply.code != 213) return null;
    final text = reply.text.trim();
    return text.isEmpty ? null : text;
  }

  Stream<List<int>> retrieve(String path, int offset) async* {
    final data = await _passive();
    try {
      if (offset > 0 && (await command('REST $offset')).code != 350) {
        throw PluginException('unsupported', appStrings.errFtpNoResume);
      }
      final reply = await command('RETR $path');
      if (reply.code == 550) {
        throw PluginException('notFound', appStrings.errFileNotFound);
      }
      if (reply.code != 150 && reply.code != 125) {
        throw PluginException('networkUnavailable', appStrings.errFtpRead);
      }
      yield* data;
    } finally {
      data.destroy();
    }
  }

  void close() {
    unawaited(_lines.cancel().catchError((Object _) {}));
    _socket.destroy();
  }
}

final _unixList = RegExp(
  r'^([\-dlbcps])\S{9}\S*\s+\d+\s+\S+\s+\S+\s+(\d+)\s+\w{3}\s+\d{1,2}\s+[\d:]{4,5}\s+(.+)$',
);
final _dosList = RegExp(
  r'^\d{2}-\d{2}-\d{2,4}\s+\d{1,2}:\d{2}\s*(?:AM|PM)?\s+(<DIR>|\d+)\s+(.+)$',
  caseSensitive: false,
);

/// Whether the symbolic link [link], which leads to the folder [target],
/// repeats a folder between [root] and itself. Following it, a scan would not
/// end. [resolve] gives a folder's real path; a server that does not tell it
/// is recognized by the repeated name.
Future<bool> linkRepeats(
  String root,
  String link,
  String target,
  Future<String?> Function(String path) resolve,
) async {
  final name = RemotePaths.name(link);
  var parent = link;
  do {
    final slash = parent.lastIndexOf('/');
    parent = slash <= 0 ? '/' : parent.substring(0, slash);
    if (target == link
        ? RemotePaths.name(parent) == name
        : await resolve(parent) == target) {
      return true;
    }
  } while (parent != root && parent != '/');
  return false;
}

/// Parses MLSD facts or a Unix/DOS style LIST into the children of [path].
/// Paths of symbolic links are added to [links].
List<RemoteFile> parseFtpListing(
  String text,
  String path, {
  required bool machine,
  Set<String>? links,
}) {
  final files = <RemoteFile>[];
  for (final line in const LineSplitter().convert(text)) {
    if (line.trim().isEmpty) continue;
    if (machine) {
      final space = line.indexOf(' ');
      if (space < 0) continue;
      final facts = <String, String>{
        for (final fact in line.substring(0, space).split(';'))
          if (fact.contains('='))
            fact.substring(0, fact.indexOf('=')).toLowerCase(): fact.substring(
              fact.indexOf('=') + 1,
            ),
      };
      final name = line.substring(space + 1);
      final type = facts['type']?.toLowerCase();
      if (type == 'cdir' || type == 'pdir' || name.contains('/')) continue;
      // `OS.unix=slink:/target` or `OS.unix=symlink`.
      if (type != null &&
          type.startsWith('os.unix=s') &&
          type.contains('link')) {
        links?.add(RemotePaths.join(path, name));
      }
      files.add(
        RemoteFile(
          RemotePaths.join(path, name),
          folder: type == 'dir',
          size: int.tryParse(facts['size'] ?? ''),
        ),
      );
      continue;
    }
    final unix = _unixList.firstMatch(line);
    if (unix != null) {
      var name = unix[3]!;
      if (unix[1] == 'l') name = name.split(' -> ').first;
      if (name.contains('/')) continue;
      if (unix[1] == 'l') links?.add(RemotePaths.join(path, name));
      files.add(
        RemoteFile(
          RemotePaths.join(path, name),
          folder: unix[1] == 'd',
          size: int.tryParse(unix[2]!),
        ),
      );
      continue;
    }
    final dos = _dosList.firstMatch(line);
    if (dos != null && !dos[2]!.contains('/')) {
      files.add(
        RemoteFile(
          RemotePaths.join(path, dos[2]!),
          folder: dos[1]!.toUpperCase() == '<DIR>',
          size: int.tryParse(dos[1]!),
        ),
      );
    }
  }
  return files;
}

class FtpPlugin extends RemoteFilePlugin {
  FtpPlugin(
    super.config,
    this._password, {
    String cacheNamespace = 'local',
    VideoCachePool? cachePool,
  }) : _cacheNamespace = cacheNamespace,
       _diskScope = '$cacheNamespace/ftp/${config.id}',
       _videoCache = cachePool ?? VideoCachePool.shared;
  final String _password;
  final String _cacheNamespace;
  final String _diskScope;
  final VideoCachePool _videoCache;

  @override
  RemoteFilePlugin? playbackPlugin(SourceConfig scoped) => FtpPlugin(
    scoped,
    _password,
    cacheNamespace: _cacheNamespace,
    cachePool: _videoCache,
  );
  Future<FtpConnection>? _control;
  Future<void> _queue = Future.value();

  /// A failed attempt is not kept: the next request connects again.
  Future<FtpConnection> _openControl() async {
    final pending = _control ??= FtpConnection.connect(config, _password);
    try {
      return await pending;
    } catch (_) {
      if (identical(_control, pending)) _control = null;
      rethrow;
    }
  }

  /// One control connection for listings and SIZE probes, used by one request
  /// at a time. When a reused idle control connection has been closed by the
  /// server, transparently reconnect and retry once instead of failing fast.
  Future<T> _withControl<T>(Future<T> Function(FtpConnection) action) {
    final result = _queue.then((_) async {
      final reused = _control != null;
      final connection = await _openControl();
      try {
        return await action(connection);
      } catch (error) {
        _control = null;
        connection.close();
        final retryable =
            reused &&
            (error is! PluginException || error.code == 'networkUnavailable');
        if (!retryable) rethrow;
        final fresh = await _openControl();
        try {
          return await action(fresh);
        } catch (_) {
          _control = null;
          fresh.close();
          rethrow;
        }
      }
    });
    _queue = result.then((_) {}, onError: (_) {});
    return result;
  }

  @override
  Future<List<RemoteFile>> list(String path) =>
      _withControl((c) => c.list(path, root: paths.root));

  /// Each transfer gets its own connection, so seeking restarts it at the
  /// requested offset.
  Stream<List<int>> _transfer(String path, int start) async* {
    final FtpConnection connection;
    try {
      connection = await FtpConnection.connect(config, _password);
    } on PluginException catch (error) {
      // A server at its connection limit accepts again once it has noticed
      // that the broken transfer is gone.
      if (error.code != 'networkUnavailable') rethrow;
      throw SocketException(error.message);
    }
    try {
      yield* connection.retrieve(path, start);
    } finally {
      connection.close();
    }
  }

  @override
  Future<RemoteMedia> locate(String path) async {
    final (length, mdtm, missing) = await _withControl((c) async {
      final (size, missing) = await c.sizeReply(path);
      final modified = size != null && _videoCache.enabled
          ? await c.modifiedTime(path)
          : null;
      return (size, modified, missing);
    });
    if (missing) {
      throw PluginException('notFound', appStrings.errFileNotFound);
    }
    if (length == null) {
      throw PluginException('unsupported', appStrings.errFtpNoSize);
    }
    return RemoteMedia(
      length,
      mdtm == null
          ? null
          : await _cacheFile(
              _videoCache,
              scope: _diskScope,
              path: path,
              version: [path, length, mdtm],
              length: length,
            ),
      () async => StreamRangeRandomAccessFile(
        length: length,
        path: path,
        readTimeout: timeout,
        // Another transfer costs a login: read over blocks the cache has.
        skipAhead: 2 * 1024 * 1024,
        openStream: (start, _) => _transfer(path, start),
      ),
    );
  }

  @override
  Future<List<int>> read(String path, int maxBytes) async {
    final length = await _withControl((c) => c.size(path));
    if (length != null && length > maxBytes) {
      throw PluginException('quotaExceeded', appStrings.errAttachmentTooLarge);
    }
    final connection = await FtpConnection.connect(config, _password);
    try {
      return await readCapped(
        connection.retrieve(path, 0).timeout(timeout),
        maxBytes,
      );
    } finally {
      connection.close();
    }
  }

  @override
  Future<void> dispose() async {
    final control = _control;
    _control = null;
    if (control != null) {
      try {
        (await control).close();
      } catch (_) {}
    }
  }
}

// ------------------------------------------------------------------ SFTP --

const sftpReadChunk = 32 * 1024, sftpReadsInFlight = 64;

/// What is known about the line of an SSH session. A request cannot be taken
/// back: what is on its way when the player jumps arrives before anything from
/// the new position. So no more is requested ahead than the line delivers in a
/// second, as for SMB (OPENP-477).
@visibleForTesting
class SftpLine {
  SftpLine({Duration Function()? now}) : _now = now ?? _elapsed;
  static final _running = Stopwatch()..start();
  static Duration _elapsed() => _running.elapsed;

  /// Tests have a clock of their own.
  final Duration Function() _now;

  static final _ofSession = Expando<SftpLine>();
  static SftpLine of(SftpClient session) => _ofSession[session] ??= SftpLine();

  final _speed = SmbReadRamp();
  bool _measured = false;
  Duration? _roundTrip;

  /// Bytes requested and not here yet, also those nobody waits for any more.
  int _toCome = 0;

  /// Opening a file moves next to nothing, so it takes one round trip.
  Future<SftpFile> open(SftpClient session, String path) async {
    final start = _now();
    final file = await session.open(path);
    final time = _now() - start, known = _roundTrip;
    if (known == null || time < known) _roundTrip = time;
    return file;
  }

  /// Requests are sent in pairs, as each pair takes a stream of its own.
  static const _pair = 2 * sftpReadChunk;

  Future<List<Uint8List>> _request(
    SftpFile file,
    int offset,
    int length,
  ) async {
    final toCome = _toCome += length;
    final start = _now();
    try {
      final parts = await file
          .read(
            offset: offset,
            length: length,
            chunkSize: sftpReadChunk,
            maxPendingRequests: _pair ~/ sftpReadChunk,
          )
          .toList();
      if (_bytes(parts) == length) {
        _speed.recordTransfer(
          toCome,
          _now() - start,
          roundTrip: _roundTrip ?? Duration.zero,
        );
        _measured = true;
      }
      return parts;
    } finally {
      _toCome -= length;
    }
  }

  static int _bytes(List<Uint8List> parts) =>
      parts.fold(0, (sum, part) => sum + part.length);

  /// Reads [length] bytes of [file] in order. Ends early when the server sends
  /// less than it was asked for.
  Stream<Uint8List> read(SftpFile file, int offset, int length) async* {
    final end = offset + length;
    final ahead = Queue<(int, Future<List<Uint8List>>)>();
    var next = offset;
    while (next < end || ahead.isNotEmpty) {
      while (next < end &&
          ahead.length * _pair < sftpReadChunk * sftpReadsInFlight) {
        final size = min(_pair, end - next);
        // One is always under way. Few are until the first answer tells how
        // fast the line is.
        final allowed = _measured
            ? _speed.allowsAhead(_toCome, size)
            : _toCome + size <= SmbReadRamp.medium;
        if (ahead.isNotEmpty && !allowed) break;
        // The error of one that is given up is of no interest.
        ahead.add((size, _request(file, next, size)..ignore()));
        next += size;
      }
      final (size, answer) = ahead.removeFirst();
      final parts = await answer;
      for (final part in parts) {
        yield part;
      }
      if (_bytes(parts) < size) return;
    }
  }
}

/// Whether the server turned the login down, as opposed to a connection that
/// broke. Some servers hang up on a wrong password instead of refusing it:
/// [answered] tells that the password was sent before the server [closed].
@visibleForTesting
bool sshLoginRefused(
  Object error, {
  required bool answered,
  required bool closed,
}) =>
    error is SSHAuthFailError ||
    error is SSHAuthAbortError &&
        answered &&
        closed &&
        error.reason is! SSHSocketError;

class SftpPlugin extends RemoteFilePlugin with RemoteWriteFiles {
  SftpPlugin(
    super.config,
    this._password, {
    Future<(SSHClient, SftpClient)> Function()? connector,
    String cacheNamespace = 'local',
    VideoCachePool? cachePool,
  }) : _cacheNamespace = cacheNamespace,
       connector = connector ?? debugConnector,
       _diskScope = '$cacheNamespace/sftp/${config.id}',
       _videoCache = cachePool ?? VideoCachePool.shared;
  final Future<(SSHClient, SftpClient)> Function()? connector;

  /// Replaces the SSH login of plugins that the source manager creates.
  @visibleForTesting
  static Future<(SSHClient, SftpClient)> Function()? debugConnector;
  final String _password;
  final String _cacheNamespace;
  final String _diskScope;
  final VideoCachePool _videoCache;
  Future<(SSHClient, SftpClient)>? _session;

  /// When the server last answered. A session that was silent for a while, or
  /// from before a network change, may be dead without a sign: the next use
  /// checks it first, as for SMB.
  DateTime _heard = DateTime.now();
  bool _suspect = false;
  Future<bool>? _probing;
  Duration get _idleBeforeProbe => _atMost(const Duration(seconds: 15), 2);
  Duration get _probeTimeout => _atMost(const Duration(seconds: 3), 4);

  /// Limit of one answer on a session used before, so that a second attempt
  /// still fits in the caller's request timeout.
  Duration get _staleTimeout => _atMost(const Duration(seconds: 8), 3);
  Duration _atMost(Duration value, int parts) =>
      timeout ~/ parts < value ? timeout ~/ parts : value;

  /// The device changed networks or returned to the foreground. A dead session
  /// is dropped at once, so that a playback on it continues on a new one.
  void networkChanged() {
    final session = _session;
    if (session == null) return;
    _suspect = true;
    unawaited(
      session.then((s) async {
        if (!await _answers(s.$2) && identical(_session, session)) {
          _dropSession();
        }
      }, onError: (Object _) {}),
    );
  }

  Future<bool> _answers(SftpClient sftp) => _probing ??= (() async {
    final start = DateTime.now();
    try {
      await sftp.stat('.').timeout(_probeTimeout);
    } on SftpStatusError {
      // An answer all the same.
    } catch (_) {
      // Data of a transfer can hold up the answer on a slow connection.
      return _heard.isAfter(start);
    }
    _heard = DateTime.now();
    _suspect = false;
    return true;
  })().whenComplete(() => _probing = null);

  /// Runs [action] on the shared session. When the session turns out to be
  /// dead it is dropped, and [action] runs once more on a new one. [action]
  /// awaits every answer of the server through the function it receives.
  Future<T> _request<T>(
    Future<T> Function(
      SftpClient sftp,
      Future<R> Function<R>(Future<R> answer) wait,
    )
    action,
  ) async {
    for (var reused = _session != null; ; reused = false) {
      final sftp = await _sftp();
      final session = _session;
      final limit = reused ? _staleTimeout : timeout;
      Future<R> wait<R>(Future<R> answer) async {
        final waited = Stopwatch()..start();
        while (true) {
          try {
            final value = await answer.timeout(limit);
            _heard = DateTime.now();
            return value;
          } on TimeoutException {
            final silent = DateTime.now().difference(_heard) >= limit;
            if (silent || waited.elapsed >= timeout) rethrow;
          }
        }
      }

      try {
        return await action(sftp, wait);
      } on SftpStatusError {
        rethrow;
      } on PluginException {
        rethrow;
      } catch (_) {
        if (identical(_session, session)) _dropSession();
        if (!reused) rethrow;
      }
    }
  }

  @override
  RemoteFilePlugin? playbackPlugin(SourceConfig scoped) => SftpPlugin(
    scoped,
    _password,
    connector: connector,
    cacheNamespace: _cacheNamespace,
    cachePool: _videoCache,
  );

  /// SSH login and the SFTP subsystem, then a STAT of the home directory to
  /// confirm the session answers; a dead session is dropped and reopened.
  @override
  Future<void> warmConnection() async {
    final session = _session;
    if (session != null) {
      try {
        final (ssh, _) = await session;
        if (ssh.isClosed) _dropSession();
      } catch (_) {
        _dropSession();
      }
    }
    try {
      await (await _sftp()).stat('.').timeout(timeout);
    } catch (_) {
      _dropSession();
      rethrow;
    }
  }

  Future<SftpClient> _sftp() async {
    final current = _session;
    if (current != null) {
      try {
        final (ssh, sftp) = await current;
        final silent = DateTime.now().difference(_heard) >= _idleBeforeProbe;
        final dead =
            ssh.isClosed || (_suspect || silent) && !await _answers(sftp);
        if (dead && identical(_session, current)) _dropSession();
      } catch (_) {
        // A failed connection attempt has already been forgotten.
      }
    }
    final session = await (_session ??= _connect().then(
      (session) {
        _heard = DateTime.now();
        _suspect = false;
        return session;
      },
      onError: (Object error, StackTrace stack) {
        _session = null;
        Error.throwWithStackTrace(error, stack);
      },
    ));
    return session.$2;
  }

  Future<(SSHClient, SftpClient)> _connect() async {
    if (connector != null) return connector!();
    final uri = Uri.parse(config.address);
    final host = uri.host, port = uri.hasPort ? uri.port : 22;
    // Through a Connector the SSH stream rides the Relay's loopback port, the
    // way SMB does; each SSH client holds its own path lease until it closes.
    final path = config.remoteAccess == null
        ? null
        : await RemoteTransport.acquire(config);
    Future<SSHSocket> open() => SSHSocket.connect(host, port, timeout: timeout);
    final SSHSocket socket;
    try {
      socket = path == null
          ? await open()
          : await path.runWithTcp(open, logicalHost: host, logicalPort: port);
    } catch (_) {
      path?.close();
      rethrow;
    }
    var hostMismatch = false;
    var answered = false;
    String password() {
      answered = true;
      return _password;
    }

    final client = SSHClient(
      socket,
      username: config.username,
      onVerifyHostKey: config.domain.isEmpty
          ? null
          : (_, fingerprint) {
              hostMismatch = config.domain != utf8.decode(fingerprint);
              return !hostMismatch;
            },
      onPasswordRequest: password,
      onUserInfoRequest: (request) => [
        for (final _ in request.prompts) password(),
      ],
    );
    if (path != null) {
      unawaited(
        client.done
            .then((_) {}, onError: (Object _) {})
            .whenComplete(path.close),
      );
    }
    try {
      await client.authenticated.timeout(timeout);
    } catch (error) {
      final refused = sshLoginRefused(
        error,
        answered: answered,
        closed: client.isClosed,
      );
      client.close();
      if (hostMismatch) {
        throw PluginException(
          'serviceIdentityMismatch',
          appStrings.sourceSftpFingerprintMismatch,
        );
      }
      if (refused) {
        throw PluginException('authRequired', appStrings.errSftpLogin);
      }
      if (error is TimeoutException) rethrow;
      throw const SocketException('SSH connection lost');
    }
    try {
      return (client, await client.sftp().timeout(timeout));
    } catch (error) {
      client.close();
      if (error is TimeoutException) rethrow;
      if (error is! SSHChannelOpenError && error is! SSHChannelRequestError) {
        throw const SocketException('SSH connection lost');
      }
      throw PluginException('unsupported', appStrings.errSftpDisabled);
    }
  }

  /// Network errors keep their kind: the host words them the same for every
  /// source, and playback tries again.
  Object _failure(Object error) => error is SftpStatusError
      ? PluginException(
          error.code == SftpStatusCode.noSuchFile
              ? 'notFound'
              : error.code == SftpStatusCode.permissionDenied
              ? 'permissionDenied'
              : 'networkUnavailable',
          error.code == SftpStatusCode.noSuchFile
              ? appStrings.errFileNotFound
              : error.code == SftpStatusCode.permissionDenied
              ? appStrings.errPathDenied
              : appStrings.errSftpRequest,
        )
      : error is PluginException ||
            error is IOException ||
            error is TimeoutException
      ? error
      : PluginException(
          'networkUnavailable',
          appStrings.errSftpConnect,
          retryable: true,
          reason: 'unreachable',
        );

  @override
  Future<List<RemoteFile>> list(String path) async {
    try {
      return await _request((sftp, wait) async {
        final entries = <SftpName>[];
        final names = StreamIterator(sftp.readdir(path));
        while (await wait(names.moveNext())) {
          entries.addAll(names.current);
        }
        final files = <RemoteFile>[];
        final folders = <String, String>{};
        Future<String> real(String folder) async =>
            folders[folder] ??= await wait(sftp.absolute(folder));
        for (final entry in entries) {
          if (entry.filename == '.' || entry.filename == '..') continue;
          final child = RemotePaths.join(path, entry.filename);
          var attr = entry.attr;
          if (attr.isSymbolicLink) {
            try {
              attr = await wait(sftp.stat(child));
              if (attr.isDirectory &&
                  await linkRepeats(
                    paths.root,
                    child,
                    await real(child),
                    real,
                  )) {
                continue;
              }
            } on SftpStatusError {
              continue; // Dangling link.
            }
          }
          if (!attr.isDirectory && !attr.isFile) continue;
          files.add(
            RemoteFile(child, folder: attr.isDirectory, size: attr.size),
          );
        }
        return files;
      });
    } catch (error) {
      throw _failure(error);
    }
  }

  @override
  Future<RemoteMedia> locate(String path) async {
    final SftpFileAttrs attr;
    try {
      attr = await _request((sftp, wait) => wait(sftp.stat(path)));
    } catch (error) {
      throw _failure(error);
    }
    if (!attr.isFile || attr.size == null) {
      throw PluginException('notFound', appStrings.errSftpPlay);
    }
    final length = attr.size!;
    Future<RandomAccessFile> openSource() async => StreamRangeRandomAccessFile(
      length: length,
      path: path,
      readTimeout: timeout,
      openStream: (start, end) async* {
        final session = await _sftp();
        final line = SftpLine.of(session);
        final file = await line.open(session, path).timeout(timeout);
        _heard = DateTime.now();
        try {
          // 32 KiB x 64 requests = 2 MiB in flight, the SSH channel window:
          // ~70 Mbps over a 230 ms Relay path instead of ~36 with the 16 KiB
          // default. 32 KiB is the read size SFTP servers must support. A slow
          // line gets fewer, see [SftpLine].
          yield* line.read(file, start, end - start + 1).map((bytes) {
            _heard = DateTime.now();
            return bytes;
          });
        } finally {
          // A dead session never answers this.
          unawaited(file.close().catchError((Object _) {}));
        }
      },
    );
    final mtime = attr.modifyTime;
    return RemoteMedia(
      length,
      mtime == null
          ? null
          : await _cacheFile(
              _videoCache,
              scope: _diskScope,
              path: path,
              version: [path, length, mtime],
              length: length,
            ),
      openSource,
    );
  }

  @override
  Future<List<int>> read(String path, int maxBytes) async {
    try {
      return await _request((sftp, wait) async {
        final attr = await wait(sftp.stat(path));
        if ((attr.size ?? 0) > maxBytes) {
          throw PluginException(
            'quotaExceeded',
            appStrings.errAttachmentTooLarge,
          );
        }
        final file = await wait(sftp.open(path));
        try {
          return await file.readBytes(length: attr.size).timeout(timeout);
        } finally {
          unawaited(file.close().catchError((Object _) {}));
        }
      });
    } catch (error) {
      throw _failure(error);
    }
  }

  @override
  Future<SourceEntry> writeNewStream(
    Stream<List<int>> stream,
    int length,
    String name,
    CallContext context, {
    String? folder,
    SourceWriteCancellation? cancellation,
  }) async {
    cancellation?.check();
    checkOwnership(config.id, null, context);
    validateWriteName(name);
    final dir = paths.check(writeFolder(paths.root, folder), directory: true);
    paths.check(RemotePaths.join(dir, name));
    // A dedicated connection lets cancellation/error cleanup close this
    // transfer without affecting playback or browse sessions.
    var (ssh, sftp) = await _connect();
    String? owned;
    // Requests on a closed connection are never answered.
    final aborted = Completer<void>();
    aborted.future.ignore();
    final stop = cancellation?.listen(() {
      ssh.close();
      aborted.completeError(
        PluginException('cancelled', appStrings.errTransferCancelled),
      );
    });
    try {
      var parent = paths.root;
      for (final segment
          in paths.relative(dir).split('/').where((s) => s.isNotEmpty)) {
        parent = RemotePaths.join(parent, segment);
        try {
          final attr = await sftp.stat(parent, followLink: false);
          if (!attr.isDirectory || attr.isSymbolicLink) {
            throw PluginException(
              'permissionDenied',
              appStrings.errDestinationNotDirectory,
            );
          }
        } on SftpStatusError catch (e) {
          if (e.code != SftpStatusCode.noSuchFile) rethrow;
          await sftp.mkdir(parent);
        }
      }
      for (var n = 1; n <= 99; n++) {
        final target = paths.check(
          RemotePaths.join(dir, numberedWriteName(name, n)),
        );
        try {
          // Some servers (rclone) open an existing file in spite of EXCL.
          // Taken for the unfinished one, it would be written to or removed.
          await sftp.stat(target, followLink: false);
          continue;
        } on SftpStatusError catch (error) {
          if (error.code != SftpStatusCode.noSuchFile) throw _failure(error);
        }
        SftpFile file;
        try {
          // EXCL is enforced by the server; stat-then-rename can overwrite
          // on servers with the OpenSSH POSIX rename extension.
          file = await sftp.open(
            target,
            mode:
                SftpFileOpenMode.write |
                SftpFileOpenMode.create |
                SftpFileOpenMode.exclusive,
          );
        } on SftpStatusError catch (error) {
          if (error.code == SftpStatusCode.permissionDenied) {
            throw _failure(error);
          }
          try {
            await sftp.stat(target, followLink: false);
          } catch (_) {
            throw _failure(error);
          }
          continue;
        }
        owned = target;
        try {
          var offset = 0;
          await for (final chunk in checkedWriteStream(
            stream,
            length,
            cancellation: cancellation,
          )) {
            var failures = 0;
            while (true) {
              cancellation?.check();
              try {
                await Future.any([
                  file
                      .writeBytes(Uint8List.fromList(chunk), offset: offset)
                      .timeout(timeout),
                  aborted.future,
                ]);
                break;
              } catch (error) {
                cancellation?.check();
                if (!(error is SocketException ||
                        error is TimeoutException ||
                        error is SSHSocketError ||
                        error is SSHStateError) ||
                    ++failures > 30) {
                  rethrow;
                }
                ssh.close();
                await Future<void>.delayed(const Duration(seconds: 2));
                cancellation?.check();
                while (true) {
                  cancellation?.check();
                  try {
                    (ssh, sftp) = await _connect();
                    break;
                  } catch (_) {
                    if (++failures > 30) rethrow;
                    await Future<void>.delayed(const Duration(seconds: 2));
                  }
                }
                final attr = await sftp.stat(target, followLink: false);
                if (!attr.isFile ||
                    attr.size == null ||
                    attr.size! < offset ||
                    attr.size! > offset + chunk.length) {
                  throw PluginException(
                    'resumeConflict',
                    appStrings.errPartialDestinationChanged,
                  );
                }
                // Rewriting the current chunk at its own offset is
                // idempotent even if the previous acknowledgement was lost.
                file = await sftp.open(target, mode: SftpFileOpenMode.write);
              }
            }
            offset += chunk.length;
          }
        } finally {
          try {
            await Future.any([file.close().timeout(timeout), aborted.future]);
          } catch (_) {}
        }
        cancellation?.check();
        if ((await sftp.stat(target).timeout(timeout)).size != length) {
          throw PluginException(
            'lengthMismatch',
            appStrings.errTransferIncomplete,
          );
        }
        owned = null;
        return SourceEntry(
          ResourceRef(config.id, target),
          RemotePaths.name(target),
          isFolder: false,
          size: length,
        );
      }
      throw PluginException('conflict', appStrings.errTransferSameNameLimit);
    } catch (error, stack) {
      // Creating the folder or writing was refused.
      final failure =
          error is SftpStatusError &&
              error.code == SftpStatusCode.permissionDenied
          ? _failure(error)
          : error;
      final partial = owned;
      if (partial == null) Error.throwWithStackTrace(failure, stack);
      ssh.close();
      final leftover = await discardPartialWrite(partial, () async {
        final (ssh, sftp) = await _connect();
        try {
          try {
            await sftp.remove(partial).timeout(timeout);
          } on SftpStatusError catch (error) {
            if (error.code != SftpStatusCode.noSuchFile) rethrow;
          }
          // Some servers (rclone) store what they got only after they noticed
          // that the connection is gone.
          await Future<void>.delayed(const Duration(seconds: 1));
          try {
            await sftp.stat(partial, followLink: false).timeout(timeout);
          } on SftpStatusError catch (error) {
            if (error.code == SftpStatusCode.noSuchFile) return;
            rethrow;
          }
          throw StateError('The file is still there');
        } finally {
          ssh.close();
        }
      });
      Error.throwWithStackTrace(_withLeftover(failure, leftover), stack);
    } finally {
      stop?.call();
      ssh.close();
    }
  }

  @override
  Future<void> dispose() async {
    await coolDown();
    _dropSession();
  }

  void _dropSession() {
    final session = _session;
    _session = null;
    if (session != null) {
      unawaited(session.then((s) => s.$1.close(), onError: (Object _) {}));
    }
  }
}

// -------------------------------------------------------------------- S3 --

/// AWS Signature Version 4 for S3-compatible services (path-style requests).
class S3Signer {
  const S3Signer({
    required this.accessKey,
    required this.secretKey,
    required this.region,
  });
  final String accessKey;
  final String secretKey;
  final String region;
  static const emptyHash =
      'e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855';

  static String encode(String value, {bool keepSlash = false}) {
    final out = StringBuffer();
    for (final byte in utf8.encode(value)) {
      final c = String.fromCharCode(byte);
      if (RegExp(r'[A-Za-z0-9\-_.~]').hasMatch(c) || (keepSlash && c == '/')) {
        out.write(c);
      } else {
        out.write('%${byte.toRadixString(16).toUpperCase().padLeft(2, '0')}');
      }
    }
    return out.toString();
  }

  static String canonicalQuery(Map<String, String> query) {
    final pairs =
        query.entries.map((e) => (encode(e.key), encode(e.value))).toList()
          ..sort((a, b) => a.$1.compareTo(b.$1));
    return pairs.map((p) => '${p.$1}=${p.$2}').join('&');
  }

  static String hostHeader(Uri base) =>
      base.hasPort &&
          !(base.scheme == 'http' && base.port == 80) &&
          !(base.scheme == 'https' && base.port == 443)
      ? '${base.host}:${base.port}'
      : base.host;

  static String _stamp(DateTime time) {
    final t = time.toUtc();
    String two(int v) => v.toString().padLeft(2, '0');
    return '${t.year}${two(t.month)}${two(t.day)}T'
        '${two(t.hour)}${two(t.minute)}${two(t.second)}Z';
  }

  List<int> _key(String date) {
    List<int> mac(List<int> key, String data) =>
        Hmac(sha256, key).convert(utf8.encode(data)).bytes;
    return mac(
      mac(mac(mac(utf8.encode('AWS4$secretKey'), date), region), 's3'),
      'aws4_request',
    );
  }

  String _signature(String date, String stamp, String scope, String request) {
    final toSign = [
      'AWS4-HMAC-SHA256',
      stamp,
      scope,
      sha256.convert(utf8.encode(request)).toString(),
    ].join('\n');
    return Hmac(sha256, _key(date)).convert(utf8.encode(toSign)).toString();
  }

  /// URL for [decodedPath] with the signature in the query, valid for
  /// [expires] (a playback session doesn't outlive header-signature limits).
  Uri presign(
    Uri base,
    String decodedPath,
    DateTime now, {
    Duration expires = const Duration(hours: 12),
  }) {
    final stamp = _stamp(now);
    final date = stamp.substring(0, 8);
    final scope = '$date/$region/s3/aws4_request';
    final path = encode(decodedPath, keepSlash: true);
    final host = hostHeader(base);
    final query = canonicalQuery({
      'X-Amz-Algorithm': 'AWS4-HMAC-SHA256',
      'X-Amz-Credential': '$accessKey/$scope',
      'X-Amz-Date': stamp,
      'X-Amz-Expires': '${expires.inSeconds}',
      'X-Amz-SignedHeaders': 'host',
    });
    final request = [
      'GET',
      path,
      query,
      'host:$host',
      '',
      'host',
      'UNSIGNED-PAYLOAD',
    ].join('\n');
    final signature = _signature(date, stamp, scope, request);
    return Uri.parse(
      '${base.scheme}://$host$path?$query&X-Amz-Signature=$signature',
    );
  }

  /// Headers for a GET of [decodedPath] with [query] at [now].
  Map<String, String> sign(
    Uri base,
    String decodedPath,
    Map<String, String> query,
    DateTime now,
  ) {
    final stamp = _stamp(now);
    final date = stamp.substring(0, 8);
    final scope = '$date/$region/s3/aws4_request';
    const signed = 'host;x-amz-content-sha256;x-amz-date';
    final request = [
      'GET',
      encode(decodedPath, keepSlash: true),
      canonicalQuery(query),
      'host:${hostHeader(base)}',
      'x-amz-content-sha256:$emptyHash',
      'x-amz-date:$stamp',
      '',
      signed,
      emptyHash,
    ].join('\n');
    final signature = _signature(date, stamp, scope, request);
    return {
      'x-amz-date': stamp,
      'x-amz-content-sha256': emptyHash,
      'Authorization':
          'AWS4-HMAC-SHA256 Credential=$accessKey/$scope, '
          'SignedHeaders=$signed, Signature=$signature',
    };
  }
}

/// Buckets and key prefixes as folders. The address is the endpoint plus an
/// optional bucket and prefix (`https://s3.example.com/bucket/videos`); the
/// region comes from the domain field. Without keys, requests are anonymous.
class S3Plugin extends RemoteFilePlugin {
  S3Plugin(
    super.config,
    String secret, {
    String cacheNamespace = 'local',
    VideoCachePool? cachePool,
  }) : _diskScope = '$cacheNamespace/s3/${config.id}',
       _videoCache = cachePool ?? VideoCachePool.shared,
       _signer = config.username.isEmpty
           ? null
           : S3Signer(
               accessKey: config.username,
               secretKey: secret,
               region: config.domain.trim().isEmpty
                   ? 'us-east-1'
                   : config.domain.trim(),
             );
  final String _diskScope;
  final VideoCachePool _videoCache;
  final S3Signer? _signer;
  late final HttpClient _client = HttpClient()
    ..connectionTimeout = timeout
    // Keep headroom above maxConcurrentRequests so foreground playback probes
    // and streams are not blocked behind slow background PROPFIND scans.
    ..maxConnectionsPerHost = sourceHttpConnections(config);
  Uri get _base => Uri.parse(config.address);

  Uri _url(String decodedPath, [Map<String, String> query = const {}]) =>
      Uri.parse(
        '${_base.scheme}://${S3Signer.hostHeader(_base)}'
        '${S3Signer.encode(decodedPath, keepSlash: true)}'
        '${query.isEmpty ? '' : '?${S3Signer.canonicalQuery(query)}'}',
      );

  Future<HttpClientResponse> _get(
    String decodedPath, [
    Map<String, String> query = const {},
  ]) async {
    final request = await _client.getUrl(_url(decodedPath, query));
    request.followRedirects = false;
    _signer
        ?.sign(_base, decodedPath, query, DateTime.now())
        .forEach(request.headers.set);
    final response = await request.close().timeout(
      timeout,
      onTimeout: () {
        request.abort();
        throw TimeoutException('S3');
      },
    );
    if (response.statusCode != 200) throw await _failure(response);
    return response;
  }

  /// S3 answers a wrong key with 403 as well, and says so in its error code.
  Future<PluginException> _failure(HttpClientResponse response) async {
    final status = response.statusCode;
    if (status == HttpStatus.forbidden) {
      var body = '';
      try {
        body = utf8.decode(
          await readCapped(response, 16 * 1024).timeout(timeout),
        );
      } catch (_) {}
      final code = RegExp(r'<Code>\s*(\w+)\s*</Code>').firstMatch(body)?[1];
      if (const {
        'InvalidAccessKeyId',
        'SignatureDoesNotMatch',
        'InvalidToken',
        'ExpiredToken',
      }.contains(code)) {
        return PluginException(
          'authRequired',
          appStrings.errServiceAccessDenied('S3', status),
        );
      }
    } else {
      await discardResponse(response);
    }
    return _httpFailure(status, 'S3');
  }

  Future<String> _text(
    String path, [
    Map<String, String> query = const {},
  ]) async =>
      utf8.decoder.bind(await _get(path, query)).join().timeout(timeout);

  /// More than anybody browses; one answer holds up to 1000 objects.
  @visibleForTesting
  static int maxPages = 200;

  @override
  Future<List<RemoteFile>> list(String path) async {
    final segments = path.split('/').where((s) => s.isNotEmpty).toList();
    if (segments.isEmpty) {
      final document = XmlDocument.parse(await _text('/'));
      return [
        for (final bucket in xmlElements(document, 'Bucket'))
          if (xmlText(bucket, 'Name') case final name? when name.isNotEmpty)
            RemoteFile('/$name', folder: true),
      ];
    }
    final bucket = segments.first;
    final key = segments.skip(1).join('/');
    final prefix = key.isEmpty ? '' : '$key/';
    final files = <RemoteFile>[];
    final tokens = <String>{};
    String? token;
    for (var page = 0; page < maxPages; page++) {
      final text = await _text('/$bucket', {
        'list-type': '2',
        'delimiter': '/',
        'prefix': prefix,
        'continuation-token': ?token,
      });
      final result = await _parseS3Page(text, path, prefix);
      files.addAll(result.files);
      if (!result.truncated) return files;
      token = result.next;
      // A listing must never look complete when it is not: a scan would take
      // the missing files for deleted ones.
      if (token == null || !tokens.add(token)) {
        throw PluginException('invalidMetadata', appStrings.errCursorStuck);
      }
    }
    throw PluginException('quotaExceeded', appStrings.errScanTooLarge);
  }

  /// Signed for each request, so that a playback outlasts any signature.
  Uri _mediaUrl(String path) =>
      _signer?.presign(_base, path, DateTime.now()) ?? _url(path);

  @override
  Future<RemoteMedia?> locate(String path) async {
    if (path.split('/').where((s) => s.isNotEmpty).length < 2) {
      throw PluginException('invalidInput', appStrings.errChooseFile);
    }
    final request = await _client.getUrl(_mediaUrl(path)).timeout(timeout);
    request.headers.set(HttpHeaders.rangeHeader, 'bytes=0-0');
    final response = await request.close().timeout(
      timeout,
      onTimeout: () {
        request.abort();
        throw TimeoutException('S3');
      },
    );
    if (response.statusCode >= 400) {
      // Nothing to send of an empty object.
      if (response.statusCode == HttpStatus.requestedRangeNotSatisfiable) {
        await discardResponse(response);
        return null;
      }
      throw RateLimitedException.from(await _failure(response), response);
    }
    final length = response.statusCode == HttpStatus.partialContent
        ? _totalLength(response.headers.value(HttpHeaders.contentRangeHeader))
        : null;
    final etag = response.headers.value(HttpHeaders.etagHeader);
    final modified = response.headers.value(HttpHeaders.lastModifiedHeader);
    if (length == null) {
      await discardResponse(response);
      return null;
    }
    await response.drain<void>().catchError((_) {});
    return RemoteMedia(
      length,
      etag == null && modified == null
          ? null
          : await _cacheFile(
              _videoCache,
              scope: _diskScope,
              path: path,
              version: [path, etag, modified, length],
              length: length,
            ),
      () async => StreamRangeRandomAccessFile(
        length: length,
        path: path,
        readTimeout: timeout,
        openStream: (start, end) => httpRangeStream(
          client: _client,
          uri: _mediaUrl(path),
          start: start,
          end: end,
          timeout: timeout,
        ),
      ),
    );
  }

  @override
  Future<PlayableStream> open(
    String path,
    String name, {
    PlaybackStartup? startup,
  }) async {
    final media = await askWhileLimited(() => locate(path), timeout: timeout);
    if (media != null) return play(media, name, startup);
    return StreamGateway.http(
      _mediaUrl(path),
      const {},
      filename: name,
      sharedClient: _client,
    );
  }

  @override
  Future<List<int>> read(String path, int maxBytes) async =>
      readCapped(await _get(path), maxBytes);

  @override
  Future<void> dispose() async => _client.close(force: true);
}

typedef _S3Page = ({List<RemoteFile> files, bool truncated, String? next});

Future<_S3Page> _parseS3Page(String body, String path, String prefix) =>
    body.length < _largeListing
    ? Future.sync(() => _s3Page(body, path, prefix))
    : Isolate.run(() => _s3Page(body, path, prefix));

_S3Page _s3Page(String body, String path, String prefix) {
  final document = XmlDocument.parse(body);
  final files = <RemoteFile>[];
  for (final common in xmlElements(document, 'CommonPrefixes')) {
    final value = xmlText(common, 'Prefix');
    if (value == null || !value.startsWith(prefix)) continue;
    final name = value.substring(prefix.length).replaceAll('/', '');
    if (name.isEmpty) continue;
    files.add(RemoteFile(RemotePaths.join(path, name), folder: true));
  }
  for (final object in xmlElements(document, 'Contents')) {
    final value = xmlText(object, 'Key');
    if (value == null || !value.startsWith(prefix)) continue;
    final name = value.substring(prefix.length);
    if (name.isEmpty || name.contains('/')) continue;
    files.add(
      RemoteFile(
        RemotePaths.join(path, name),
        folder: false,
        size: int.tryParse(xmlText(object, 'Size') ?? ''),
      ),
    );
  }
  final next = xmlText(document, 'NextContinuationToken');
  return (
    files: files,
    truncated: xmlText(document, 'IsTruncated') == 'true',
    next: next == null || next.isEmpty ? null : next,
  );
}

String writeToken() => List.generate(
  24,
  (_) => Random.secure().nextInt(16).toRadixString(16),
).join();

Object _withLeftover(Object error, String? path) => path == null
    ? error
    : error is PluginException
    ? error.withLeftover(path)
    : PluginException(
        'writeFailed',
        appStrings.errTransferIncomplete,
        leftover: path,
      );

/// Cache mode and streaming mode share the same destination policy.
mixin RemoteWriteFiles on RemoteFilePlugin implements SourceWriteCapability {
  @override
  Future<SourceEntry> writeNewFile(
    ResourceRef near,
    String name,
    File source,
    CallContext context, {
    String? folder,
    SourceWriteCancellation? cancellation,
  }) async {
    checkOwnership(config.id, near, context);
    return writeNewStream(
      source.openRead(),
      await source.length(),
      name,
      context,
      // Next to the media as on SMB, not among external downloads.
      folder: folder ?? SourceWriteCapability.folderName,
      cancellation: cancellation,
    );
  }
}
