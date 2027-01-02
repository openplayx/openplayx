import 'dart:io';

import '../diagnostics/playback_startup.dart';

import '../../l10n/l10n.dart';

import 'config_schema.dart';
import 'media_chapter.dart';
import 'media_preview_capability.dart';
import 'source_subtitle.dart';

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
    this.relatedScanNodes = const [],
    this.sameAs,
  });
  final SourceMediaInfo? media;
  final ResourceRef ref;
  final String name;
  final bool isFolder;
  final bool isDisc;

  /// Additional children to traverse when this entry is added to the library.
  final List<String> relatedScanNodes;

  /// Id of the file that this entry only refers to, when the source lists one
  /// file in several folders. The library keeps that file once.
  final String? sameAs;

  /// File size in bytes, when the source lists it.
  final int? size;
}

/// What a server knows about how far its user watched an item. Null instead of
/// an instance when it knows nothing: neither a position nor a finished view.
class SourceWatchState {
  const SourceWatchState({
    this.position = Duration.zero,
    this.duration = Duration.zero,
    this.played = false,
    this.at,
  });

  /// Where to go on; zero when there is nothing to resume.
  final Duration position;
  final Duration duration;

  /// Watched to the end before, even when [position] tells of another view.
  final bool played;

  /// When it was last watched, if the server says so.
  final DateTime? at;

  /// Watched, and not being watched again.
  bool get completed => played && position == Duration.zero;

  /// The state without a position that belongs to another timeline.
  SourceWatchState? get withoutPosition => played
      ? SourceWatchState(duration: duration, played: true, at: at)
      : null;

  Map<String, Object?> toJson() => {
    'position': position.inMilliseconds,
    'duration': duration.inMilliseconds,
    'played': played,
    'at': at?.millisecondsSinceEpoch,
  };
  static SourceWatchState? fromJson(Object? json) => switch (json) {
    {
      'position': final int position,
      'duration': final int duration,
      'played': final bool played,
    } =>
      SourceWatchState(
        position: Duration(milliseconds: position),
        duration: Duration(milliseconds: duration),
        played: played,
        at: json['at'] is int
            ? DateTime.fromMillisecondsSinceEpoch(json['at'] as int)
            : null,
      ),
    _ => null,
  };
}

/// Provider-owned stable content identity; titles never serve as identity keys.
class SourceMediaInfo {
  static const moviePartKind = 'moviePart';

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
    this.hasMetadata = true,
    this.watchState,
  });
  final String id;
  final String title;
  final String kind;
  final String? parentId;
  final int? year;
  final int? season;

  /// Episode number, or the ordered part number for a movie part.
  final int? episode;
  final Map<String, dynamic> metadata;
  final Map<String, String> externalIds;
  final List<String> artworkTypes;

  /// False when the server knows the item's structure/playback identity but did
  /// not scrape authoritative metadata (e.g. Plex Personal Media / local agent),
  /// so OpenPlayX should scrape it through the same pipeline as file sources.
  final bool hasMetadata;

  /// How far the item was watched on the server, for a library scan.
  final SourceWatchState? watchState;
}

class BrowseRequest {
  const BrowseRequest({
    this.node,
    this.offset = 0,
    this.limit = 100,
    this.search,
    this.forLibraryScan = false,
    this.allowRecent = false,
  });
  final ResourceRef? node;
  final String? search;
  final int offset;
  final int limit;
  final bool forLibraryScan;

  /// The first page may come from a listing that the source read a moment ago.
  /// For lookups around a file; someone who opens or scans a folder expects
  /// its present content.
  final bool allowRecent;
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

/// What a media server knows about the work that a stream plays, to find it in
/// a catalog. It does not need the library to have scanned the server.
class SourceWork {
  const SourceWork({
    this.tmdbId,
    this.seriesTmdbId,
    this.seriesTitle,
    this.season,
    this.episode,
  });

  /// Of the movie or the episode itself.
  final int? tmdbId;
  final int? seriesTmdbId;
  final String? seriesTitle;
  final int? season;
  final int? episode;

  Map<String, Object?> toJson() => {
    'tmdb': tmdbId,
    'series_tmdb': seriesTmdbId,
    'series': seriesTitle,
    'season': season,
    'episode': episode,
  };
  static SourceWork? fromJson(Object? json) => json is! Map
      ? null
      : SourceWork(
          tmdbId: json['tmdb'] as int?,
          seriesTmdbId: json['series_tmdb'] as int?,
          seriesTitle: json['series'] as String?,
          season: json['season'] as int?,
          episode: json['episode'] as int?,
        );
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

/// Where the player is, every few seconds and after a jump, for a stream that
/// prepares what comes next. Unlike [PlaybackProgressReport] it stays on this
/// device.
typedef PlayheadReport = void Function(
  Duration position,
  Duration duration, {
  required bool paused,
});

class PlayableStream {
  PlayableStream(
    this.uri, {
    Future<void> Function()? release,
    this.fallback,
    this.lighter,
    this.playbackMethod,
    this.progress,
    this.playhead,
    this.startup,
    this.previews,
    this.chapters = const [],
    this.watchState,
    this.subtitles,
    this.work,
  })
    // Public named argument describes the resource lifecycle.
    // ignore: prefer_initializing_formals
    : _release = release;
  final Uri uri;
  PlaybackStartup? startup;

  /// One controlled server-side retry, after stopping the current backend.
  final Future<PlayableStream> Function()? fallback;

  /// Another stream of the same media that the source converts to at most
  /// this many lines, for a device that is too slow for the original. Null
  /// when the source cannot. This handle stays usable.
  final Future<PlayableStream> Function(int lines)? lighter;
  final String? playbackMethod;
  final PlaybackProgressReport? progress;
  final PlayheadReport? playhead;

  /// Thumbnails for the timeline, when the source has them. They belong to
  /// this handle and must not be used after its release.
  final MediaPreviews? previews;

  /// As the source lists them, in any order and unchecked.
  final List<MediaChapter> chapters;

  /// How far the source says the media was watched when this was opened.
  final SourceWatchState? watchState;

  /// Lists the subtitles the source keeps beside the media, null when it has
  /// none to offer. Asked for only once the media plays.
  final SourceSubtitleList? subtitles;

  /// Asks the source what this plays, null when it cannot tell. It may take a
  /// request, so it is asked for only when somebody needs it.
  final Future<SourceWork?> Function()? work;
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

  /// This stream with another way to end it, which must end this one too. For
  /// owners of more resources: every other field is kept, except that
  /// [subtitles] replaces an absent list.
  PlayableStream withRelease(
    Future<void> Function() release, {
    SourceSubtitleList? subtitles,
  }) => PlayableStream(
    uri,
    release: release,
    fallback: fallback,
    lighter: lighter,
    playbackMethod: playbackMethod,
    progress: progress,
    playhead: playhead,
    startup: startup,
    previews: previews,
    chapters: chapters,
    watchState: watchState,
    subtitles: this.subtitles ?? subtitles,
    work: work,
  );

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

  /// Passes the position to [playhead].
  void follow(Duration position, Duration duration, {required bool paused}) {
    if (!_released) playhead?.call(position, duration, paused: paused);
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
  const PluginException(
    this.code,
    this.message, {
    this.retryable = false,
    this.reason,
    this.leftover,
  });
  final String code;
  final String message;
  final bool retryable;

  /// The unfinished file a failed write could not remove from the source.
  final String? leftover;

  /// What the code leaves out, from a fixed set: see `failureReason`.
  final String? reason;

  PluginException withLeftover(String? path) => path == null
      ? this
      : PluginException(
          code,
          message,
          retryable: retryable,
          reason: reason,
          leftover: path,
        );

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
  bool get isCancelled => _cancelled;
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

/// Removes the unfinished file [path] that a failed write created itself.
/// Returns the path when it had to stay. [delete] must not rely on the
/// connection of the write: cancelling closes it, and a server may keep the
/// file open for a moment after that.
Future<String?> discardPartialWrite(
  String path,
  Future<void> Function() delete,
) async {
  for (var attempt = 1; ; attempt++) {
    try {
      await delete().timeout(const Duration(seconds: 10));
      return null;
    } catch (_) {
      if (attempt == 3) return path;
      await Future<void>.delayed(const Duration(seconds: 1));
    }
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

/// Takes over that the viewer marked items as watched or unwatched.
abstract interface class SourceWatchStateCapability {
  /// Several of [resources] may be files of one item on the server.
  Future<void> setWatched(
    List<ResourceRef> resources,
    bool watched,
    CallContext context,
  );
}

/// Optional, bounded preparation for one visible detail-page resource.
abstract interface class SourcePlaybackPreparationCapability {
  /// Whether preparing is worth it on the way this source is reached now.
  bool get preparesPlayback;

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

  /// Names of the folders from the connection down to [folder], itself
  /// included. The top of a whole drive has no name worth showing; a folder
  /// chosen as the connection's root does.
  Future<List<String>> folderNames(ResourceRef? folder, CallContext context);
}
