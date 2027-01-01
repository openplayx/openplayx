import 'dart:io';
import 'dart:async';

import '../../core/diagnostics/playback_startup.dart';
import '../../data/analytics/failure_reason.dart';
import '../../data/analytics/playback_startup_reporting.dart';
import '../../data/remote_access/remote_transport.dart';
import '../../data/sources/sibling_subtitles.dart';
import '../../data/sources/stream_range_reader.dart' show openingWantedKey;

import '../../core/capabilities/source_capability.dart';
import '../sources/source_manager.dart';

/// Opens a resource for the player, see [PlaybackLauncher.select].
typedef MediaSelector = Future<SourceSelection?> Function(
  ResourceRef ref,
  String name, {
  SourceEntry? entry,
  bool startFromBeginning,
  bool Function()? wanted,
});

/// How a media server delivers [stream]; null for other sources.
String? playbackMethodName(PlayableStream stream) =>
    switch (stream.playbackMethod) {
      'DirectPlay' => 'direct_play',
      'Remux' => 'remux',
      'Transcode' => 'transcode',
      _ => null,
    };

/// A local file to play is gone.
class MediaUnavailable implements Exception {
  const MediaUnavailable(this.ref);
  final ResourceRef ref;
  @override
  String toString() => 'MediaUnavailable(${ref.id})';
}

/// The one way to turn a resource into something the player can open: a
/// file opened directly (`@local`) is checked and played as is, anything
/// else is resolved by its source. Home shelves, the detail page, the
/// sources browser, continue watching and the assistant all use it.
class PlaybackLauncher {
  const PlaybackLauncher(
    this.sources, {
    this.startupFactory = createPlaybackStartup,
  });
  final PlaybackStartup Function() startupFactory;
  final SourceManager sources;

  /// Opens a playable stream for [ref]. Throws [MediaUnavailable] for a
  /// missing local file, or what the source throws.
  Future<PlayableStream> open(
    ResourceRef ref, {
    PlaybackStartup? startup,
    bool Function()? wanted,
  }) async {
    if (ref.instanceId == '@local') {
      if (!await File(ref.id).exists()) throw MediaUnavailable(ref);
      final uri = Uri.file(ref.id);
      return PlayableStream(uri, subtitles: localSubtitles(uri));
    }
    return runZoned(
      () => sources.resolve(ref),
      zoneValues: {
        PlaybackStartup.zoneKey: startup,
        openingWantedKey: wanted,
      },
    );
  }

  /// A selection for the player, or null when [wanted] says the caller no
  /// longer wants it once the stream is open (the stream is released then).
  Future<SourceSelection?> select(
    ResourceRef ref,
    String name, {
    SourceEntry? entry,
    bool startFromBeginning = false,
    bool Function()? wanted,
  }) async {
    final startup = startupFactory();
    try {
      var config = sources.configs
          .where((c) => c.id == ref.instanceId)
          .firstOrNull;
      startup.context({
        'source_type': ref.instanceId == '@local'
            ? 'local'
            : config?.kind.name ?? 'unknown',
        'connector_source': config?.remote?.connectorId != null,
        'remote_source': config?.remote != null,
        'startup_stage': 'source_resolution',
      });
      final stream = await open(ref, startup: startup, wanted: wanted);
      stream.startup = startup;
      startup.mark('resolve_ms');
      startup.context({'playback_method': ?playbackMethodName(stream)});
      config = sources.configs.where((c) => c.id == ref.instanceId).firstOrNull;
      startup.context({
        'source_type': ref.instanceId == '@local'
            ? 'local'
            : config?.kind.name ?? 'unknown',
        'connector_source': config?.remote?.connectorId != null,
        'remote_source': config?.remote != null,
      });
      final route = RemoteTransport.selectedPaths[ref.instanceId];
      final recordedRoute = startup.properties['route'];
      startup.context({
        'route': ref.instanceId == '@local' || config?.kind.name == 'local'
            ? 'local'
            : recordedRoute is String && recordedRoute != 'unknown'
            ? recordedRoute
            : route == null
            ? (config != null && config.remoteAccess == null
                  ? 'direct'
                  : 'unknown')
            : route.$1
            ? 'direct'
            : 'relay',
      });
      if (wanted != null && !wanted()) {
        startup.finish('cancelled');
        await stream.release();
        return null;
      }
      return SourceSelection(
        name,
        stream,
        ref: ref,
        entry: entry,
        startFromBeginning: startFromBeginning,
      );
    } catch (error) {
      if (error is PluginException &&
          error.code == 'cancelled' &&
          wanted?.call() == false) {
        startup.finish('cancelled');
        return null;
      }
      if (startup.pending) {
        startup.context({
          'error_category': error is MediaUnavailable
              ? 'not_found'
              : openFailureCategory(error),
          'failure_reason': ?(error is MediaUnavailable
              ? 'file_missing'
              : failureReason(error)),
        });
      }
      startup.finish('failed');
      rethrow;
    }
  }
}
