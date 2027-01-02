import 'dart:async';
import 'dart:convert';
import 'dart:io';

import '../../data/artwork/artwork_cache_index.dart';

import 'dart:math';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:crypto/crypto.dart';
import 'package:openplayx_ffmpeg/openplayx_ffmpeg.dart' as processing;

import '../../data/storage/app_directories.dart';

import '../../core/capabilities/metadata_capability.dart';
import '../../core/capabilities/source_capability.dart';
import '../metadata/providers/bangumi_metadata_plugin.dart';
import '../sources/source_manager.dart';
import '../media_processing/media_processing_service.dart';
import '../../l10n/l10n.dart';

/// A view's interest in an image. Releasing it cancels unneeded queued work.
class ArtworkLoad {
  ArtworkLoad._(this.file, this._release);

  /// Adapter for providers whose existing future has no cancellation support.
  ArtworkLoad.unmanaged(this.file);
  final Future<File> file;
  void Function()? _release;
  void release() {
    _release?.call();
    _release = null;
  }
}

class _ArtworkJob {
  _ArtworkJob(this.key, this.artwork) {
    // A view can disappear before FutureBuilder subscribes to its future.
    unawaited(
      done.future.then<void>((_) {}, onError: (Object _, StackTrace _) {}),
    );
  }
  final String key;
  final ArtworkDescriptor artwork;
  final done = Completer<File>();
  int views = 0;
  bool persistent = false, active = false, cancelled = false;
  HttpClientRequest? request;
}

/// Host-controlled, bounded artwork fetching. Cache removal never changes
/// logical artwork selections. No credentials or arbitrary NFO URLs are used.
class ArtworkService {
  ArtworkService(
    this.sources, {
    Directory? directory,
    this.retainedArtwork,
    this.retainedLibraryPath,
    int? cacheQuotaBytes,
  })
    // ignore: prefer_initializing_formals
    : _directory = directory,
       _cacheQuotaOverride = cacheQuotaBytes {
    // Resolve the cache directory early so [cachedFile] can answer
    // synchronously on the first detail page build.
    unawaited(_root().then<void>((_) {}, onError: (Object _) {}));
  }

  /// Logos in display preference: [language] first, then language-neutral,
  /// then English. Other languages are never shown as title art.
  static List<ArtworkDescriptor> orderedLogos(
    Iterable<ArtworkDescriptor> artwork,
    String? language,
  ) {
    final logos = artwork.where((a) => a.type == 'logo').toList();
    final code = language?.split(RegExp('[-_]')).first.toLowerCase();
    final lang = code == null || code.isEmpty ? null : code;
    bool same(ArtworkDescriptor a) =>
        a.language?.split(RegExp('[-_]')).first.toLowerCase() == lang;
    return [
      if (lang != null) ...logos.where(same),
      ...logos.where((a) => a.language == null),
      if (lang != 'en') ...logos.where((a) => a.language == 'en'),
    ];
  }

  // Process-wide: the scrape runner and the pages use separate instances
  // over the same disk cache, and a cache key always names the same bytes.
  static final _opaque = <String, bool>{};
  static final _opaquePending = <String, Future<bool>>{};
  final List<ArtworkDescriptor> Function()? retainedArtwork;
  final int? _cacheQuotaOverride;
  final String? retainedLibraryPath;

  /// The Settings value (shared by every instance over this disk cache)
  /// unless a fixed limit was passed in, e.g. by tests.
  int get cacheQuotaBytes =>
      _cacheQuotaOverride ?? sources.artworkCacheQuotaMb * 1024 * 1024;
  final SourceManager sources;
  Directory? _directory;
  final _pending = <String, _ArtworkJob>{};
  final _queue = <_ArtworkJob>[];
  static const maxQueuedLoads = 64;
  final _client = HttpClient();
  int _active = 0;

  /// Current image work, for diagnostics and reproducible load measurements.
  ({int active, int queued, int pending}) get loadStats =>
      (active: _active, queued: _queue.length, pending: _pending.length);
  bool _closed = false;
  static const maxBytes = 20 * 1024 * 1024;
  static const videoCoverPrefix = 'video-cover-one-fifth:';
  Future<Directory> _root() async =>
      _directory ??= Directory('${(await appCacheDirectory()).path}/artwork');

  /// Background work retains its request until completion.
  Future<File> load(ArtworkDescriptor artwork) =>
      _job(artwork, persistent: true).done.future;

  /// UI requests stop occupying the queue once their last view disappears.
  ArtworkLoad acquire(ArtworkDescriptor artwork) {
    final job = _job(artwork, persistent: false);
    job.views++;
    return ArtworkLoad._(job.done.future, () {
      job.views--;
      if (job.views == 0 && !job.persistent && !job.done.isCompleted) {
        _cancel(job);
      }
    });
  }

  _ArtworkJob _job(ArtworkDescriptor artwork, {required bool persistent}) {
    final key = cacheKey(artwork);
    final existing = _pending[key];
    if (existing != null) {
      existing.persistent |= persistent;
      return existing;
    }
    final job = _ArtworkJob(key, artwork)..persistent = persistent;
    if (_closed) {
      _finish(
        job,
        error: PluginException('cancelled', appStrings.errArtworkCancelled),
      );
      return job;
    }
    if (_pending.length >= maxQueuedLoads + 2) {
      // A visible request can replace queued background prefetch, never a
      // request already shared by another visible view.
      final prefetch = persistent
          ? null
          : _queue.where((j) => j.views == 0).firstOrNull;
      if (prefetch != null) {
        _cancel(prefetch, preempted: true);
      } else {
        _finish(
          job,
          error: PluginException(
            'busy',
            appStrings.errArtworkWait,
            retryable: true,
          ),
        );
        return job;
      }
    }
    _pending[key] = job;
    unawaited(_prepare(job));
    return job;
  }

  Future<void> _prepare(_ArtworkJob job) async {
    try {
      final dir = await _root();
      if (job.cancelled || _closed) return;
      await dir.create(recursive: true);
      final file = File('${dir.path}/${job.key}');
      if (await file.exists()) {
        if (!job.cancelled) _finish(job, file: file);
        return;
      }
      if (job.cancelled || _closed) return;
      if (_queue.length >= maxQueuedLoads) {
        _finish(
          job,
          error: PluginException(
            'busy',
            appStrings.errArtworkWait,
            retryable: true,
          ),
        );
        return;
      }
      _queue.add(job);
      _drain();
    } catch (error, stack) {
      _finish(job, error: error, stack: stack);
    }
  }

  void _drain() {
    while (!_closed && _active < 2 && _queue.isNotEmpty) {
      final job = _queue.where((j) => j.views > 0).firstOrNull ?? _queue.first;
      _queue.remove(job);
      job.active = true;
      _active++;
      unawaited(
        _load(job)
            .then<void>(
              (file) {
                _finish(job, file: file);
              },
              onError: (Object error, StackTrace stack) {
                _finish(job, error: error, stack: stack);
              },
            )
            .whenComplete(() {
              job.active = false;
              _active--;
              _drain();
            }),
      );
    }
  }

  void _finish(
    _ArtworkJob job, {
    File? file,
    Object? error,
    StackTrace? stack,
  }) {
    if (identical(_pending[job.key], job)) _pending.remove(job.key);
    _queue.remove(job);
    if (job.done.isCompleted) return;
    if (error != null) {
      job.done.completeError(error, stack);
    } else {
      job.done.complete(file!);
    }
  }

  void _cancel(_ArtworkJob job, {bool preempted = false}) {
    job.cancelled = true;
    job.request?.abort();
    _finish(
      job,
      error: preempted
          ? PluginException('busy', appStrings.errArtworkWait, retryable: true)
          : PluginException('cancelled', appStrings.errArtworkCancelled),
    );
  }

  void _checkJob(_ArtworkJob job) {
    if (_closed || job.cancelled) {
      job.request?.abort();
      throw PluginException('cancelled', appStrings.errArtworkCancelled);
    }
  }

  /// The cached file when it is already on disk, without waiting.
  File? cachedFile(ArtworkDescriptor artwork) {
    final dir = _directory;
    if (dir == null) return null;
    final file = File('${dir.path}/${cacheKey(artwork)}');
    return file.existsSync() ? file : null;
  }

  /// Whether the image's border is mostly opaque, i.e. it carries its own
  /// background. Title logos should be transparent word marks; user uploads
  /// with a boxed background look like a stray poster. Null until checked.
  bool? knownOpaqueEdges(ArtworkDescriptor artwork) =>
      _opaque[cacheKey(artwork)];

  Future<bool> hasOpaqueEdges(ArtworkDescriptor artwork) {
    final key = cacheKey(artwork);
    final known = _opaque[key];
    if (known != null) return Future.value(known);
    return _opaquePending[key] ??= _checkEdges(artwork)
        .then((v) => _opaque[key] = v)
        // A block body: `=> remove(key)` would return this very future and
        // make whenComplete wait on itself forever.
        .whenComplete(() {
          unawaited(_opaquePending.remove(key));
        });
  }

  Future<bool> _checkEdges(ArtworkDescriptor artwork) async {
    final bytes = await (await load(artwork)).readAsBytes();
    if (bytes.length >= 3 && bytes[0] == 255 && bytes[1] == 216) return true;
    final codec = await ui.instantiateImageCodec(bytes, targetWidth: 64);
    final ui.Image image;
    try {
      image = (await codec.getNextFrame()).image;
    } finally {
      codec.dispose();
    }
    final int w, h;
    final ByteData? data;
    try {
      w = image.width;
      h = image.height;
      data = await image.toByteData(format: ui.ImageByteFormat.rawRgba);
    } finally {
      image.dispose();
    }
    if (data == null || w < 2 || h < 2) return false;
    var opaque = 0, total = 0;
    void sample(int x, int y) {
      total++;
      if (data!.getUint8((y * w + x) * 4 + 3) >= 250) opaque++;
    }

    for (var x = 0; x < w; x++) {
      sample(x, 0);
      sample(x, h - 1);
    }
    for (var y = 1; y < h - 1; y++) {
      sample(0, y);
      sample(w - 1, y);
    }
    return opaque / total > 0.6;
  }

  /// The first logo in [ordered] that downloads and has a transparent
  /// border, or null when none qualifies.
  Future<ArtworkDescriptor?> resolveLogo(
    List<ArtworkDescriptor> ordered,
  ) async {
    for (final logo in ordered) {
      try {
        if (!await hasOpaqueEdges(logo)) return logo;
      } on Object {
        if (_closed) return null;
      }
    }
    return null;
  }

  /// Synchronous [resolveLogo] from what is already known in memory and on
  /// disk. Returns null when async work is still needed; a record with a
  /// null logo when every candidate is known to be unusable.
  ({ArtworkDescriptor? logo, File? file})? cachedLogo(
    List<ArtworkDescriptor> ordered,
  ) {
    for (final logo in ordered) {
      final opaque = _opaque[cacheKey(logo)];
      if (opaque == null) return null;
      if (opaque) continue;
      final file = cachedFile(logo);
      return file == null ? null : (logo: logo, file: file);
    }
    return (logo: null, file: null);
  }

  String cacheKey(ArtworkDescriptor artwork) {
    final revision = sources.configs
        .where((c) => c.id == artwork.source?.instanceId)
        .firstOrNull
        ?.revision;
    return sha256
        .convert(
          utf8.encode(
            jsonEncode([
              artwork.id,
              revision,
              artwork.remote?.toString(),
              artwork.source?.instanceId,
              artwork.source?.id,
            ]),
          ),
        )
        .toString();
  }

  /// Evicts old regenerable files until the cache fits [cacheQuotaBytes];
  /// used right after the limit is lowered. Retained selections are kept
  /// even when they alone exceed the limit.
  Future<void> _cacheOperation(Map<String, Object?> arguments) async {
    final dir = await _root();
    final request = <String, Object?>{
      'directory': dir.path,
      'quota': cacheQuotaBytes,
      'retainedLibrary': retainedLibraryPath,
      'revisions': {
        for (final source in sources.configs) source.id: source.revision,
      },
      ...arguments,
    };
    var result = await runArtworkCacheOperation(request);
    if (result == 'needsRetained') {
      request['retained'] = (retainedArtwork?.call() ?? [])
          .map(cacheKey)
          .toList();
      result = await runArtworkCacheOperation(request);
    }
    if (result == 'quotaExceeded') {
      throw PluginException('quotaExceeded', appStrings.errArtworkQuota);
    }
  }

  Future<void> trim() async {
    try {
      await _cacheOperation({'operation': 'trim', 'reconcile': true});
    } on PluginException catch (e) {
      if (e.code != 'quotaExceeded') rethrow;
    }
  }

  Future<File> _publish(File temporary, File file, int length) async {
    if (_closed) {
      throw PluginException('cancelled', appStrings.errArtworkCancelled);
    }
    await _cacheOperation({
      'operation': 'publish',
      'key': file.uri.pathSegments.last,
      'temporary': temporary.path,
      'length': length,
    });
    return file;
  }

  Future<File> _load(_ArtworkJob job) async {
    _checkJob(job);
    final artwork = job.artwork;
    final dir = await _root();
    final file = File('${dir.path}/${job.key}');
    File? temporary;
    File? webpTemporary;
    try {
      final List<int> bytes;
      if (artwork.id.startsWith(videoCoverPrefix) && artwork.source != null) {
        bytes = await MediaProcessingService.videoCover(
          sources,
          artwork.source!,
        );
      } else if (artwork.source != null) {
        bytes = await sources.readAttachment(
          artwork.source!,
          maxBytes: maxBytes,
        );
      } else {
        final uri = artwork.remote;
        if (uri == null ||
            uri.scheme != 'https' ||
            !const {
              'image.tmdb.org',
              'lain.bgm.tv',
              'i.ytimg.com',
            }.contains(uri.host) ||
            uri.userInfo.isNotEmpty ||
            uri.hasQuery ||
            uri.hasFragment ||
            (uri.hasPort && uri.port != 443)) {
          throw PluginException(
            'permissionDenied',
            appStrings.errArtworkUnauthorized,
          );
        }
        bytes = await (() async {
          final request = await _client.getUrl(uri);
          job.request = request;
          _checkJob(job);
          request.followRedirects = false;
          if (uri.host == 'lain.bgm.tv') {
            request.headers.set(
              'User-Agent',
              BangumiTransport.defaultUserAgent,
            );
          }
          final response = await request.close();
          if (response.statusCode != 200 ||
              ![
                'image/jpeg',
                'image/png',
                'image/webp',
              ].contains(response.headers.contentType?.mimeType) ||
              response.contentLength > maxBytes) {
            await response.listen(null).cancel();
            throw PluginException(
              'invalidArtwork',
              appStrings.errArtworkTypeSize,
            );
          }
          final data = <int>[];
          await for (final chunk in response.timeout(
            const Duration(seconds: 20),
          )) {
            _checkJob(job);
            if (data.length + chunk.length > maxBytes) {
              throw PluginException(
                'quotaExceeded',
                appStrings.errImageTooLarge,
              );
            }
            data.addAll(chunk);
          }
          job.request = null;
          return data;
        })().timeout(const Duration(seconds: 20));
      }
      _checkJob(job);
      if (bytes.isEmpty || bytes.length > maxBytes) {
        throw PluginException(
          'invalidArtwork',
          appStrings.errArtworkEmptyOrLarge,
        );
      }
      final png =
          bytes.length >= 8 &&
          bytes.take(8).join(',') == '137,80,78,71,13,10,26,10';
      final jpeg =
          bytes.length >= 3 &&
          bytes[0] == 255 &&
          bytes[1] == 216 &&
          bytes[2] == 255;
      final webp =
          bytes.length >= 12 &&
          ascii.decode(bytes.take(4).toList(), allowInvalid: true) == 'RIFF' &&
          ascii.decode(bytes.sublist(8, 12), allowInvalid: true) == 'WEBP';
      if (!png && !jpeg && !webp) {
        throw PluginException(
          'invalidArtwork',
          appStrings.errArtworkContentType,
        );
      }
      final buffer = await ui.ImmutableBuffer.fromUint8List(
        Uint8List.fromList(bytes),
      );
      try {
        final descriptor = await ui.ImageDescriptor.encoded(buffer);
        try {
          if (descriptor.width > 12000 ||
              descriptor.height > 12000 ||
              descriptor.width * descriptor.height > 40000000) {
            throw PluginException(
              'quotaExceeded',
              appStrings.errArtworkDecodeSize,
            );
          }
        } finally {
          descriptor.dispose();
        }
      } finally {
        buffer.dispose();
      }
      _checkJob(job);
      temporary = File(
        '${file.path}.${DateTime.now().microsecondsSinceEpoch}-${Random.secure().nextInt(1 << 32)}.tmp',
      );
      await temporary.writeAsBytes(bytes, flush: true);
      _checkJob(job);
      // Existing cache keys remain valid: JPEG entries are decoded as before.
      // Convert newly fetched JPEG posters/stills only when WebP is smaller.
      // PNG logos retain transparency and their original bytes.
      if (jpeg && sources.switches.enabled(MediaProcessingService.providerId)) {
        final engine = MediaProcessingService.sharedProcessor;
        try {
          final caps = await engine.capabilities();
          if (caps.encoders.contains('libwebp')) {
            final probe = await engine.probe(temporary.path);
            final plan = processing.MediaPlanner.plan(
              processing.MediaPreset.imagePreviewWebp,
              probe,
              caps,
              const processing.PlanRequest(time: Duration.zero),
            );
            webpTemporary = File('${temporary.path}.webp');
            final conversion = engine.submit(
              plan,
              input: temporary.path,
              output: webpTemporary.path,
            );
            final result = await conversion.done;
            _checkJob(job);
            if (result.succeeded && (result.bytes ?? maxBytes) < bytes.length) {
              return await _publish(webpTemporary, file, result.bytes!);
            }
          }
        } on processing.MediaException {
          // Processing is optional on platforms without the codec build.
        }
      }
      _checkJob(job);
      _checkJob(job);
      return await _publish(temporary, file, bytes.length);
    } finally {
      job.request?.abort();
      job.request = null;
      if (temporary != null && await temporary.exists()) {
        await temporary.delete();
      }
      if (webpTemporary != null && await webpTemporary.exists()) {
        await webpTemporary.delete();
      }
    }
  }

  /// Wait for currently requested artwork before an explicit trim/report.
  Future<void> waitForIdle() async {
    while (_pending.isNotEmpty || _active > 0) {
      if (_pending.isEmpty) {
        await Future<void>.delayed(const Duration(milliseconds: 10));
        continue;
      }
      await Future.wait([
        for (final job in _pending.values.toList())
          job.done.future.then<void>(
            (_) {},
            onError: (Object _, StackTrace _) {},
          ),
      ]);
    }
  }

  /// Bytes the downloaded artwork currently takes on disk.
  Future<int> cacheBytes() async {
    final dir = await _root();
    if (!await dir.exists()) return 0;
    var total = 0;
    await for (final entry in dir.list(recursive: true, followLinks: false)) {
      if (entry is File) total += await entry.length();
    }
    return total;
  }

  Future<void> clear() async {
    // Caller disables clearing while loads are active. The DB retains choices.
    if (_pending.isNotEmpty || _active > 0) {
      throw PluginException('conflict', appStrings.errArtworkWait);
    }
    await _cacheOperation({'operation': 'clear'});
  }

  void dispose() {
    _closed = true;
    _client.close(force: true);
    for (final job in _pending.values.toList()) {
      _cancel(job);
    }
  }
}
