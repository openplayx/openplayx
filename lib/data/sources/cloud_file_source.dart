import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';

import '../analytics/failure_reason.dart';
import '../../core/capabilities/source_capability.dart';
import '../../l10n/l10n.dart';
import 'cloud_oauth.dart';
import 'file_sources.dart';
import 'mp4_index_preparation.dart';
import 'natural_compare.dart';
import 'network_file_sources.dart' show readCapped;
import 'source_config.dart';
import 'source_schema.dart';
import 'stream_gateway.dart';
import 'stream_range_reader.dart';
import 'video_cache_pool.dart';

class CloudFile {
  const CloudFile(
    this.id,
    this.name, {
    required this.folder,
    this.parent,
    this.size,
    this.path,
  });
  final String id;
  final String name;
  final bool folder;
  final String? parent;
  final int? size;

  /// Where the file is, for a drive that names its folders by path.
  final String? path;
}

/// The part of one folder that has been read, in the order it is shown.
class _Listing {
  final loaded = DateTime.now();
  DateTime used = DateTime.now();
  final entries = <SourceEntry>[];
  String? cursor;
  bool complete = false;
  int pages = 0;

  /// Reads of one folder follow each other, so no page is asked for twice.
  Future<void> _turn = Future.value();
  Future<void> inTurn(Future<void> Function() action) {
    final run = _turn.then((_) => action());
    _turn = run.catchError((Object _) {});
    return run;
  }
}

/// The two API adapters share only transport, paging and playback lifecycle.
abstract class CloudFileSource
    implements
        Plugin,
        SourceCapability,
        SourceAttachmentCapability,
        SourceHierarchyCapability,
        SourcePlaybackPreparationCapability {
  CloudFileSource(
    this.config,
    this.session, {
    HttpClient? client,
    this.ownsSession = true,
    String cacheNamespace = 'local',
    VideoCachePool? cachePool,
  }) : client = client ?? HttpClient(),
       _diskScope = '$cacheNamespace/${config.kind.name}/${config.id}',
       _videoCache = cachePool ?? VideoCachePool.shared {
    this.client.connectionTimeout = timeout;
    session.closeListeners.add(_onSessionClose);
    if (session.isClosed) _onSessionClose();
  }
  final SourceConfig config;
  final CloudTokenSession session;
  final bool ownsSession;
  final String _diskScope;
  final VideoCachePool _videoCache;
  void _onSessionClose() {
    unawaited(dispose());
  }

  final HttpClient client;
  final _cancel = Completer<void>();
  bool get closed => _cancel.isCompleted;
  Duration get timeout => Duration(seconds: config.requestTimeoutSeconds);
  String get apiHost;
  Future<CloudFile> root();
  Future<CloudFile> metadata(String id);
  Future<(List<CloudFile>, String?)> children(String id, String? cursor);
  Future<Uri> download(String id);

  /// The signed-in account, compared across devices sharing a connection.
  Future<String?> get accountId async => null;

  /// Human-readable signed-in account label (email or display name), if known.
  Future<String?> get accountName async => null;

  /// How long an answer about a file, its folders or a folder's content serves
  /// the requests that follow. Opening a folder, scanning and looking for NFO
  /// files and posters ask about the same few folders again and again. What
  /// left the selected root is refused after this time at the latest; another
  /// account or root is another instance and starts with nothing.
  @protected
  @visibleForTesting
  Duration reuseTime = const Duration(minutes: 1);

  /// Providers keep a content link valid for an hour or longer.
  static const _linkTime = Duration(minutes: 10);

  /// Reading on in a folder continues the listing it began with.
  static const _pagingTime = Duration(minutes: 10);

  /// Pages read ahead of the request to put a folder in order. A larger folder
  /// is in order within each such part, instead of being read to its end first.
  static const _sortedPages = 5;
  static const _sortingTime = Duration(seconds: 3);
  static const _maxListings = 32, _maxListedEntries = 50000;

  final _items = <String, (DateTime, Future<CloudFile>)>{};
  final _links = <String, (DateTime, Future<Uri>)>{};
  final _listings = <String, _Listing>{};

  /// What the NFO files of shows and seasons say: each of their episodes asks.
  final _showFiles = <String, (DateTime, Future<List<int>>)>{};
  static const _showFileNames = {'tvshow.nfo', 'season.nfo'};
  String? _rootId;

  @protected
  static bool within(DateTime time, Duration limit) {
    final age = DateTime.now().difference(time);
    return !age.isNegative && age < limit;
  }

  /// Keeps [value] as the newest of at most [limit]; a failure is not kept.
  static Future<T> _remember<T>(
    Map<String, (DateTime, Future<T>)> kept,
    String key,
    Future<T> value,
    int limit,
  ) {
    kept.remove(key);
    kept[key] = (DateTime.now(), value);
    if (kept.length > limit) kept.remove(kept.keys.first);
    unawaited(
      value.then<void>(
        (_) {},
        onError: (Object _) {
          if (identical(kept[key]?.$2, value)) kept.remove(key);
        },
      ),
    );
    return value;
  }

  /// [metadata] of [id], from the last [reuseTime] unless [fresh].
  @protected
  Future<CloudFile> item(String id, {bool fresh = false}) {
    final known = _items[id];
    if (!fresh && known != null && within(known.$1, reuseTime)) {
      return known.$2;
    }
    return _remember(_items, id, metadata(id), 20000);
  }

  /// An answer that also described [file].
  @protected
  void rememberItem(CloudFile file) =>
      _remember(_items, file.id, Future.value(file), 20000);

  /// Where to read [id], from [download] unless a recent link is known.
  Future<Uri> _link(String id) {
    final known = _links[id];
    if (known != null && within(known.$1, _linkTime)) return known.$2;
    return _remember(_links, id, download(id), 64);
  }

  /// A link that came with another answer about [id].
  @protected
  void rememberLink(String id, Uri link) =>
      _remember(_links, id, Future.value(link), 64);

  /// How long one open stream relies on its last ancestry check. Players send
  /// many range requests while starting; checking each one again costs several
  /// API round trips and made cloud playback take about 9 s to start.
  @visibleForTesting
  Duration streamCheckInterval = const Duration(minutes: 1);

  @override
  PluginManifest get manifest => SourceSchemas.forKind(config.kind);

  void checkOpen() {
    if (closed) {
      throw PluginException('cancelled', appStrings.errInstanceChanged);
    }
  }

  Future<void> delay(Duration value) async {
    final complete = Completer<void>();
    final timer = Timer(value, complete.complete);
    try {
      await Future.any([complete.future, _cancel.future]);
      checkOpen();
    } finally {
      timer.cancel();
    }
  }

  /// The error for a refused request, from its status and the start of [body].
  @protected
  PluginException failure(int status, String body) => switch (status) {
    401 => PluginException('authRequired', appStrings.cloudReauthorize),
    403 => PluginException('permissionDenied', appStrings.errPathDenied),
    404 => PluginException('notFound', appStrings.errFileNotFound),
    429 || 503 => PluginException(
      'rateLimited',
      appStrings.errSourceBusy,
      retryable: true,
    ),
    _ => PluginException(
      'networkUnavailable',
      appStrings.errSourceUnreachable,
      retryable: status >= 500,
      reason: httpFailureReason(status),
    ),
  };

  Future<String> _errorBody(HttpClientResponse response) async {
    try {
      return utf8.decode(
        await readCapped(response.timeout(timeout), 64 * 1024),
        allowMalformed: true,
      );
    } catch (_) {
      return '';
    }
  }

  /// API requests never follow redirects with bearer credentials. Next-page
  /// URLs must stay on the provider's exact HTTPS API origin.
  Future<Map<String, dynamic>> api(
    Uri uri, {
    Map<String, dynamic>? body,
    bool post = false,
  }) async {
    if (uri.scheme != 'https' ||
        uri.host != apiHost ||
        uri.port != 443 ||
        uri.userInfo.isNotEmpty) {
      throw PluginException('permissionDenied', appStrings.errPathOutsideRoot);
    }
    var refreshed = false;
    var waited = Duration.zero;
    for (var retry = 0; ; retry++) {
      checkOpen();
      final token = await session.access();
      checkOpen();
      final request = await client
          .openUrl(post ? 'POST' : 'GET', uri)
          .timeout(timeout);
      request.followRedirects = false;
      request.headers.set('Authorization', 'Bearer $token');
      if (post) {
        request.headers.contentType = ContentType.json;
        request.write(jsonEncode(body));
      }
      final response = await request.close().timeout(timeout);
      if (response.statusCode == 401 && !refreshed) {
        await response.drain<void>();
        await session.access(force: true, rejectedToken: token);
        refreshed = true;
        continue;
      }
      if (response.statusCode < 200 || response.statusCode >= 300) {
        final error = failure(response.statusCode, await _errorBody(response));
        if (error.code != 'rateLimited' || !error.retryable || retry >= 3) {
          throw error;
        }
        final wait =
            rangeStatusFailure(response, 0).retryAfter ??
            Duration(seconds: 1 << retry);
        // Never retry earlier than Retry-After. A long backoff belongs to a
        // later user retry, rather than an operation outliving its deadline.
        waited += wait.isNegative ? Duration.zero : wait;
        if (waited > timeout ~/ 2) throw error;
        await delay(wait.isNegative ? Duration.zero : wait);
        continue;
      }
      final bytes = await readCapped(
        response.timeout(timeout),
        16 * 1024 * 1024,
      );
      checkOpen();
      if (bytes.isEmpty) return {};
      return jsonDecode(utf8.decode(bytes)) as Map<String, dynamic>;
    }
  }

  /// Re-evaluates ancestry on each operation, including restored library refs,
  /// from answers of the last [reuseTime]; [fresh] asks again. Files moved
  /// outside the selected root stop being accessible once those have aged; an
  /// open stream notices within [streamCheckInterval].
  Future<CloudFile> checked(String? id, {bool fresh = false}) async {
    if (fresh) _items.remove(_rootId);
    final selected = await root();
    _rootId = selected.id;
    if (id == null || id == selected.id) return selected;
    final found =
        await inside(selected, id, fresh: fresh) ??
        // It may have been moved into the root a moment ago.
        (fresh ? null : await inside(selected, id, fresh: true));
    if (found != null) return found;
    throw PluginException('permissionDenied', appStrings.errPathOutsideRoot);
  }

  /// The file [id] when it is somewhere below [selected], otherwise null.
  @protected
  Future<CloudFile?> inside(
    CloudFile selected,
    String id, {
    required bool fresh,
  }) async {
    final found = await item(id, fresh: fresh);
    var current = found;
    final seen = <String>{};
    for (var depth = 0; depth < 256 && seen.add(current.id); depth++) {
      if (current.id == selected.id) return found;
      final parent = current.parent;
      if (parent == null) break;
      current = parent == selected.id
          ? selected
          : await item(parent, fresh: fresh);
    }
    return null;
  }

  @override
  Future<ResourceRef?> parent(ResourceRef ref, CallContext context) async {
    checkOwnership(config.id, ref, context);
    final file = await checked(ref.id);
    if (file.id == (await root()).id || file.parent == null) return null;
    return ResourceRef(config.id, file.parent!);
  }

  @override
  Future<List<String>> folderNames(
    ResourceRef? folder,
    CallContext context,
  ) async {
    checkOwnership(config.id, folder, context);
    final selected = await root();
    var current = await checked(folder?.id);
    final names = <String>[];
    while (current.id != selected.id && names.length < 256) {
      names.insert(0, current.name);
      final up = await parent(ResourceRef(config.id, current.id), context);
      if (up == null) break;
      current = up.id == selected.id ? selected : await item(up.id);
    }
    if (config.cloudRootId.isNotEmpty) names.insert(0, selected.name);
    return names;
  }

  @override
  Future<BrowseResult> browse(
    BrowseRequest request,
    CallContext context,
  ) async {
    checkOwnership(config.id, request.node, context);
    if (request.offset < 0 ||
        request.limit < 1 ||
        request.limit > 200 ||
        request.search != null) {
      throw PluginException('invalidInput', appStrings.errInvalidPaging);
    }
    final folder = await checked(request.node?.id);
    if (!folder.folder) {
      throw PluginException('invalidInput', appStrings.errChooseFolder);
    }
    final known = _listings[folder.id];
    final _Listing listing;
    if (known != null &&
        (request.offset > 0
            ? within(known.used, _pagingTime)
            : request.allowRecent && within(known.loaded, reuseTime))) {
      listing = known;
    } else {
      listing = _keepListing(folder.id);
    }
    listing.used = DateTime.now();
    final end = request.offset + request.limit;
    try {
      await listing.inTurn(() async {
        while (!listing.complete && listing.entries.length < end) {
          await _readOn(folder.id, listing, end, sort: request.limit > 1);
        }
      });
    } catch (_) {
      if (listing.entries.isEmpty && identical(_listings[folder.id], listing)) {
        _listings.remove(folder.id);
      }
      _items.remove(folder.id);
      rethrow;
    }
    final entries = listing.entries.skip(request.offset).take(request.limit);
    return BrowseResult(
      List.unmodifiable(entries),
      nextOffset: end < listing.entries.length || !listing.complete
          ? end
          : null,
    );
  }

  _Listing _keepListing(String folder) {
    _listings.remove(folder);
    var total = _listings.values.fold(0, (n, l) => n + l.entries.length);
    while (_listings.length >= _maxListings ||
        (_listings.isNotEmpty && total > _maxListedEntries)) {
      total -= _listings.remove(_listings.keys.first)!.entries.length;
    }
    return _listings[folder] = _Listing();
  }

  /// Reads until [listing] has [wanted] entries. With [sort] it reads up to
  /// [_sortedPages], as the API has no order with folders first.
  Future<void> _readOn(
    String folder,
    _Listing listing,
    int wanted, {
    required bool sort,
  }) async {
    final part = <SourceEntry>[];
    bool enough() => listing.entries.length + part.length >= wanted;
    final time = Stopwatch()..start();
    try {
      for (var page = 1; ; page++) {
        if (++listing.pages > 10000) {
          throw PluginException('quotaExceeded', appStrings.errScanPageLimit);
        }
        final (files, next) = await children(folder, listing.cursor);
        checkOpen();
        if (next != null && next == listing.cursor) {
          throw PluginException('invalidInput', appStrings.errInvalidPaging);
        }
        listing.cursor = next;
        listing.complete = next == null;
        for (final file in files) {
          final found = CloudFile(
            file.id,
            file.name,
            folder: file.folder,
            parent: folder,
            size: file.size,
            path: file.path,
          );
          rememberItem(found);
          _showFiles.remove(file.id);
          part.add(
            SourceEntry(
              ResourceRef(config.id, file.id),
              file.name,
              isFolder: file.folder,
              size: file.folder ? null : file.size,
            ),
          );
        }
        if (listing.complete) return;
        if (enough() &&
            (!sort || page >= _sortedPages || time.elapsed > _sortingTime)) {
          return;
        }
      }
    } catch (_) {
      // Reading ahead only serves the order: show what is there. The page that
      // failed is asked for again when it is needed.
      if (closed || part.isEmpty || !enough()) rethrow;
    } finally {
      // Google Drive and OneDrive can hold several files of one name.
      part.sort((a, b) {
        final order = compareEntries(a, b);
        return order != 0 ? order : a.ref.id.compareTo(b.ref.id);
      });
      listing.entries.addAll(part);
    }
  }

  /// Signed links never leave this object. Every local GET/HEAD uses a recent
  /// link and can retry once with a fresh one when it has expired. A bearer
  /// header goes only to the provider's API origin, never to a CDN it
  /// redirects to. The caller judges any other status.
  Future<HttpClientResponse> content(
    String method,
    String id, {
    String? range,
  }) async {
    String? rejected;
    for (var attempt = 0; attempt < 2; attempt++) {
      final link = _link(id);
      var uri = await link;
      for (var hop = 0; hop < 6; hop++) {
        checkOpen();
        if (uri.scheme != 'https' ||
            uri.userInfo.isNotEmpty ||
            uri.host.isEmpty) {
          throw PluginException(
            'permissionDenied',
            appStrings.errInvalidServerAddress,
          );
        }
        final token = uri.host == apiHost && uri.port == 443
            ? await session.access(
                force: rejected != null,
                rejectedToken: rejected,
              )
            : null;
        checkOpen();
        final request = await client.openUrl(method, uri).timeout(timeout);
        request.followRedirects = false;
        if (token != null) {
          request.headers.set('Authorization', 'Bearer $token');
        }
        if (range != null) request.headers.set('Range', range);
        final response = await request.close().timeout(
          timeout,
          onTimeout: () {
            request.abort();
            throw TimeoutException('Cloud content', timeout);
          },
        );
        if (response.isRedirect) {
          final location = response.headers.value('location');
          await response.drain<void>();
          if (location == null) break;
          uri = uri.resolve(location);
          continue;
        }
        final status = response.statusCode;
        if (token != null && status == 403) {
          // The API says why, unlike a link that has expired.
          throw RateLimitedException.from(
            failure(status, await _errorBody(response)),
            response,
          );
        }
        if ((status == 401 || status == 403 || status == 410) && attempt == 0) {
          rejected = token;
          if (token == null && identical(_links[id]?.$2, link)) {
            _links.remove(id);
          }
          await discardResponse(response);
          break;
        }
        return response;
      }
    }
    throw PluginException(
      'networkUnavailable',
      appStrings.errSourceUnreachable,
    );
  }

  @override
  bool get preparesPlayback => true;

  @override
  Future<void> preparePlayback(
    ResourceRef resource,
    CallContext context,
    PlaybackPreparationCancellation cancellation,
  ) async {
    checkOwnership(config.id, resource, context);
    final file = await checked(resource.id);
    if (file.folder || !hasMp4Index(file.name) || cancellation.cancelled) {
      return;
    }
    final media = await _media(file);
    final disk = media?.disk;
    if (media == null || disk == null) return;
    await prepareMp4Index(
      cacheFile: disk,
      open: () async => media.open(),
      cancellation: cancellation,
    );
  }

  @override
  Future<PlayableStream> resolve(
    ResolveRequest request,
    CallContext context,
  ) async {
    checkOwnership(config.id, request.resource, context);
    final file = await checked(request.resource.id);
    if (file.folder) {
      throw PluginException('invalidInput', appStrings.errChooseFolder);
    }
    final media = await askWhileLimited(() => _media(file), timeout: timeout);
    if (media != null) {
      request.startup?.context({
        'cache_status': media.disk == null ? 'disabled' : 'unknown',
      });
      return openCachedVideoStream(
        cacheFile: media.disk,
        config: config,
        length: media.length,
        filename: file.name,
        startup: request.startup,
        openSource: () async => media.open(),
      );
    }
    // The length is unknown or ranges are not served: pass requests through.
    final recheck = _recheck(file.id);
    return StreamGateway.serve((request) async {
      await recheck();
      final upstream = await content(
        request.method,
        file.id,
        range: request.headers.value('range'),
      );
      request.response.statusCode = upstream.statusCode;
      for (final key in [
        'content-length',
        'content-type',
        'content-range',
        'accept-ranges',
      ]) {
        final value = upstream.headers.value(key);
        if (value != null) request.response.headers.set(key, value);
      }
      await request.response.addStream(upstream.timeout(timeout));
    }, filename: file.name);
  }

  /// Checks [id] again when [streamCheckInterval] has passed. A file moved
  /// outside the selected root stops being served at the next check. A failed
  /// check is not remembered: the next request asks again.
  Future<void> Function() _recheck(String id) {
    final sinceCheck = Stopwatch()..start();
    Future<void>? checking;
    return () async {
      if (sinceCheck.elapsed < streamCheckInterval) return;
      await (checking ??= () async {
        await checked(id, fresh: true);
        sinceCheck.reset();
      }().whenComplete(() => checking = null));
    };
  }

  /// How the bytes of [file] are read, with its place in the video cache when
  /// that is on and the file has a version. Null when the length is unknown or
  /// ranges are not served. A file that cannot be read fails here.
  Future<
    ({
      VideoCacheFile? disk,
      int length,
      List<Object?> version,
      RandomAccessFile Function() open,
    })?
  >
  _media(CloudFile file) async {
    var length = file.size ?? 0;
    VideoCacheFile? disk;
    var version = <Object?>[file.id, length];
    if (_videoCache.enabled || length <= 0) {
      final probe = await _probeRange(file);
      if (probe == null) return null;
      length = probe.length;
      version = [file.id, probe.etag, probe.lastModified, length];
      if (_videoCache.enabled &&
          (probe.etag != null || probe.lastModified != null)) {
        try {
          disk = await _videoCache.file(
            scope: _diskScope,
            path: file.id,
            version: version,
            length: length,
          );
        } catch (_) {}
      }
    } else {
      // Tells now, not in the player, that the file is gone or not allowed.
      await _link(file.id);
    }
    final recheck = _recheck(file.id);
    return (
      disk: disk,
      length: length,
      version: version,
      open: () => StreamRangeRandomAccessFile(
        length: length,
        path: file.id,
        readTimeout: timeout,
        openStream: (start, end) async* {
          await recheck();
          final upstream = await content(
            'GET',
            file.id,
            range: 'bytes=$start-$end',
          );
          try {
            if (upstream.statusCode != HttpStatus.partialContent &&
                !(upstream.statusCode == HttpStatus.ok && start == 0)) {
              throw rangeStatusFailure(upstream, start);
            }
            yield* upstream;
          } finally {
            await discardResponse(upstream);
          }
        },
      ),
    );
  }

  Future<({int length, String? etag, String? lastModified})?> _probeRange(
    CloudFile file,
  ) async {
    final res = await content('GET', file.id, range: 'bytes=0-0');
    final status = res.statusCode;
    if (status != HttpStatus.partialContent) {
      if (status >= 400 && status != 416) {
        throw RateLimitedException.from(
          failure(status, await _errorBody(res)),
          res,
        );
      }
      // The whole file may follow.
      await discardResponse(res);
      return null;
    }
    final contentRange = res.headers.value(HttpHeaders.contentRangeHeader);
    final etag = res.headers.value(HttpHeaders.etagHeader);
    final lastModified = res.headers.value(HttpHeaders.lastModifiedHeader);
    await res.drain<void>().timeout(timeout).catchError((Object _) {});
    int? length;
    if (contentRange != null) {
      final match = RegExp(r'/(\d+)$').firstMatch(contentRange.trim());
      if (match != null) length = int.tryParse(match.group(1)!);
    }
    length ??= file.size;
    if (length == null || length <= 0) return null;
    return (length: length, etag: etag, lastModified: lastModified);
  }

  @override
  Future<List<int>> readAttachment(
    ResourceRef ref,
    CallContext context, {
    required int maxBytes,
  }) async {
    checkOwnership(config.id, ref, context);
    final file = await checked(ref.id);
    validateAttachment(ResourceRef(config.id, file.name), maxBytes);
    if (file.folder || (file.size != null && file.size! > maxBytes)) {
      throw PluginException('quotaExceeded', appStrings.errAttachmentTooLarge);
    }
    Future<List<int>> read() async {
      final response = await content('GET', file.id);
      if (response.statusCode != 200) {
        throw failure(response.statusCode, await _errorBody(response));
      }
      return readCapped(response.timeout(timeout), maxBytes);
    }

    if (!_showFileNames.contains(file.name.toLowerCase())) return read();
    final known = _showFiles[file.id];
    final bytes = await (known != null && within(known.$1, reuseTime)
        ? known.$2
        : _remember(_showFiles, file.id, read(), 16));
    if (bytes.length > maxBytes) {
      throw PluginException('quotaExceeded', appStrings.errAttachmentTooLarge);
    }
    return bytes;
  }

  @override
  Future<void> dispose() async {
    if (closed) return;
    _cancel.complete();
    session.closeListeners.remove(_onSessionClose);
    if (ownsSession) session.close();
    client.close(force: true);
    _items.clear();
    _links.clear();
    _listings.clear();
    _showFiles.clear();
  }
}
