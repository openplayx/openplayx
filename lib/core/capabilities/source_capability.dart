import 'dart:io';

import '../diagnostics/playback_startup.dart';

import '../../l10n/l10n.dart';

import 'config_schema.dart';
import 'media_chapter.dart';
import 'media_preview_capability.dart';

/// The first implemented slice of the plugin SDK. Only supported capabilities
/// are registered; no string-based invocation or optional stub methods.
abstract interface class Plugin {
  PluginManifest get manifest;
  Future<void> dispose();
}

class PluginManifest {
  const PluginManifest(
    this.id,
    this.name, {
    required this.browseExperience,
    this.version = '1.0.0',
    this.configSchema,
    this.capabilities = const ['source.browse', 'source.resolve'],
  });
  final String version;
  final PluginConfigSchema? configSchema;
  final String id;
  final String name;
  final String browseExperience;
  final List<String> capabilities;
}

class CallContext {
  const CallContext._(this.instanceId);
  final String instanceId;
  static CallContext forInstance(String instanceId) =>
      CallContext._(instanceId);
}

class ResourceRef {
  const ResourceRef(this.instanceId, this.id);
  final String instanceId;
  final String id;
}

class SourceEntry {
  const SourceEntry(
    this.ref,
    this.name, {
    required this.isFolder,
    this.media,
    this.size,
    this.isDisc = false,
  });
  final SourceMediaInfo? media;
  final ResourceRef ref;
  final String name;
  final bool isFolder;
  final bool isDisc;

  /// File size in bytes, when the source lists it.
  final int? size;
}

/// Provider-owned stable content identity; titles never serve as identity keys.
class SourceMediaInfo {
  const SourceMediaInfo({
    required this.id,
    required this.title,
    this.kind = 'video',
    this.parentId,
    this.year,
    this.season,
    this.episode,
    this.metadata = const {},
    this.externalIds = const {},
    this.artworkTypes = const [],
  });
  final String id;
  final String title;
  final String kind;
  final String? parentId;
  final int? year;
  final int? season;
  final int? episode;
  final Map<String, dynamic> metadata;
  final Map<String, String> externalIds;
  final List<String> artworkTypes;
}

class BrowseRequest {
  const BrowseRequest({
    this.node,
    this.offset = 0,
    this.limit = 100,
    this.search,
  });
  final ResourceRef? node;
  final String? search;
  final int offset;
  final int limit;
}

class BrowseResult {
  const BrowseResult(this.entries, {this.nextOffset});
  final List<SourceEntry> entries;
  final int? nextOffset;
}

class ResolveRequest {
  const ResolveRequest(this.resource, {this.startup});
  final ResourceRef resource;
  final PlaybackStartup? startup;
}

/// A session-owned handle. URI contains no remote credentials and is never
/// persisted. Release only after the playback backend has stopped using it.
/// Reports the viewer's position back to a source that keeps its own watch
/// state, such as a media server.
typedef PlaybackProgressReport = Future<void> Function(
  Duration position,
  Duration duration, {
  required bool paused,
  required bool completed,
});

class PlayableStream {
  PlayableStream(
    this.uri, {
    Future<void> Function()? release,
    this.fallback,
    this.playbackMethod,
    this.progress,
    this.startup,
    this.previews,
    this.chapters = const [],
  })
    // Public named argument describes the resource lifecycle.
    // ignore: prefer_initializing_formals
    : _release = release;
  final Uri uri;
  PlaybackStartup? startup;

  /// One controlled server-side retry, after stopping the current backend.
  final Future<PlayableStream> Function()? fallback;
  final String? playbackMethod;
  final PlaybackProgressReport? progress;

  /// Thumbnails for the timeline, when the source has them. They belong to
  /// this handle and must not be used after its release.
  final MediaPreviews? previews;

  /// As the source lists them, in any order and unchecked.
  final List<MediaChapter> chapters;
  final Future<void> Function()? _release;
  bool _released = false;
  bool _retried = false;
  bool get canRetry => !_released && !_retried && fallback != null;
  Future<PlayableStream?> retry({bool releaseCurrent = false}) async {
    if (_released || _retried || fallback == null) return null;
    _retried = true;
    if (releaseCurrent) await release();
    return fallback!();
  }

  /// Passes the position to [progress]. A failed report never affects
  /// playback; the next report or the release carries the position again.
  Future<void> report(
    Duration position,
    Duration duration, {
    bool paused = false,
    bool completed = false,
  }) async {
    if (_released || progress == null) return;
    try {
      await progress!(position, duration, paused: paused, completed: completed);
    } catch (_) {}
  }

  Future<void> release() async {
    if (_released) return;
    _released = true;
    startup?.cancelIfUnclaimed();
    await _release?.call();
  }
}

abstract interface class SourceCapability {
  Future<BrowseResult> browse(BrowseRequest request, CallContext context);
  Future<PlayableStream> resolve(ResolveRequest request, CallContext context);
}

class PluginException implements Exception {
  const PluginException(this.code, this.message, {this.retryable = false});
  final String code;
  final String message;
  final bool retryable;
  @override
  String toString() => message;
}

/// Bounded attachment access, separate from playable URLs. The host verifies
/// instance ownership, configured scope and allowed file types on every call.
abstract interface class SourceAttachmentCapability {
  Future<List<int>> readAttachment(
    ResourceRef ref,
    CallContext context, {
    required int maxBytes,
  });
}

/// Cooperative cancellation also aborts an in-flight destination socket.
class SourceWriteCancellation {
  bool _cancelled = false;
  final _listeners = <void Function()>{};
  void check() {
    if (_cancelled) {
      throw PluginException('cancelled', appStrings.errTransferCancelled);
    }
  }

  void Function() listen(void Function() listener) {
    if (_cancelled) {
      listener();
    } else {
      _listeners.add(listener);
    }
    return () => _listeners.remove(listener);
  }

  void cancel() {
    if (_cancelled) return;
    _cancelled = true;
    for (final listener in _listeners.toList()) {
      listener();
    }
    _listeners.clear();
  }
}

/// Writes only new files, without replacing an existing destination. Legacy
/// SMB callers use the OpenPlayX folder in the reference file's share. New
/// callers can select a source-relative folder without an existing file.
abstract interface class SourceWriteCapability {
  static const folderName = 'OpenPlayX';

  Future<SourceEntry> writeNewFile(
    ResourceRef near,
    String name,
    File source,
    CallContext context, {
    String? folder,
    SourceWriteCancellation? cancellation,
  });

  /// Writes into a folder relative to the configured source root. An empty
  /// folder selects the root; null selects OpenPlayX/Downloads.
  /// Consumers must apply backpressure and reject a mismatched length.
  Future<SourceEntry> writeNewStream(
    Stream<List<int>> stream,
    int length,
    String name,
    CallContext context, {
    String? folder,
    SourceWriteCancellation? cancellation,
  });
}

/// Newest additions on a media server, for its shelf in the library.
/// Sources whose first request is slow to set up (a remote SMB session over a
/// Relay: playback session, tunnel, TCP/TLS, SMB login) prepare it while the
/// App is in the foreground, so browsing and playback start at once.
abstract interface class SourceWarmupCapability {
  /// Opens and keeps alive the connections a first request would need.
  Future<void> warmUp();

  /// Releases what [warmUp] prepared and is not in use (App in background).
  Future<void> coolDown();
}

/// Optional, bounded preparation for one visible detail-page resource.
abstract interface class SourcePlaybackPreparationCapability {
  Future<void> preparePlayback(
    ResourceRef resource,
    CallContext context,
    PlaybackPreparationCancellation cancellation,
  );
}

class PlaybackPreparationCancellation {
  PlaybackPreparationCancellation({this.wanted});
  final bool Function()? wanted;
  bool _cancelled = false;
  bool get cancelled => _cancelled || wanted?.call() == false;
  final _listeners = <void Function()>[];

  void Function() listen(void Function() listener) {
    if (cancelled) {
      listener();
    } else {
      _listeners.add(listener);
    }
    return () => _listeners.remove(listener);
  }

  void cancel() {
    if (_cancelled) return;
    _cancelled = true;
    for (final listener in _listeners.toList()) {
      listener();
    }
    _listeners.clear();
  }
}

abstract interface class RecentCapability {
  Future<List<SourceEntry>> recent(int limit, CallContext context);
}

/// Explicit search contract; a browse-only source is never advertised as search.
abstract interface class SearchCapability {
  Future<BrowseResult> search(
    String query,
    BrowseRequest page,
    CallContext context,
  );
}

/// Stable-ID file providers expose parents without deriving them from paths.
abstract interface class SourceHierarchyCapability {
  Future<ResourceRef?> parent(ResourceRef ref, CallContext context);
}
