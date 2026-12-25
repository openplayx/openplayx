import 'dart:convert';
import 'dart:io';

import 'package:openplayx_ffmpeg/openplayx_ffmpeg.dart';
import 'package:openplayx_media/openplayx_media.dart';
import 'package:video_player/video_player.dart';

import '../../media_processing/media_processing_service.dart';

/// Uses the existing FFmpeg bridge to provide selectable text captions when
/// the Tizen or webOS video plugin does not expose its subtitle tracks.
class TizenSubtitles {
  TizenSubtitles(this.uri);

  static const _maxCaptionBytes = 8 * 1024 * 1024;
  static const _textCodecs = {'subrip', 'webvtt', 'mov_text', 'ass', 'ssa'};

  final Uri uri;
  final _files = <int, File>{};
  final _cached = <int, ClosedCaptionFile>{};
  Future<MediaProbe?>? _probe;
  MediaJob? _job;
  int _externalId = -2;
  int? _selected;
  bool _disposed = false;

  static MediaProcessor get _processor =>
      MediaProcessingService.sharedProcessor;

  String? get _input => switch (uri) {
    Uri(scheme: 'file') => uri.toFilePath(),
    Uri(scheme: 'http', host: '127.0.0.1' || 'localhost') when uri.hasPort =>
      uri.toString(),
    _ => null,
  };

  Future<MediaProbe?> _readProbe() async {
    final input = _input;
    if (input == null || !_processor.available) return null;
    try {
      return await _processor.probe(input, timeout: const Duration(seconds: 5));
    } on MediaException {
      return null;
    }
  }

  Future<List<PlayerSubtitleTrack>> tracks() async {
    final probe = await (_probe ??= _readProbe());
    if (_disposed) return const [];
    return [
      for (final stream in (probe?.subtitles ?? const <MediaStreamInfo>[]))
        if (stream.decodable && _textCodecs.contains(stream.codec))
          PlayerSubtitleTrack(
            id: stream.index,
            name: stream.title.isNotEmpty
                ? stream.title
                : (stream.language.isNotEmpty ? stream.language : stream.codec),
            language: stream.language.isEmpty ? null : stream.language,
            isDefault: stream.isDefault,
            isForced: stream.isForced,
            isSelected: _selected == stream.index,
          ),
      for (final entry in _files.entries)
        PlayerSubtitleTrack(
          id: entry.key,
          name: entry.value.uri.pathSegments.last,
          isSelected: _selected == entry.key,
        ),
    ];
  }

  Future<void> select(int id, VideoPlayerController controller) async {
    final file = _files[id];
    final captions =
        _cached[id] ??
        (file != null ? await _readFile(file) : await _extract(id));
    if (_disposed) return;
    _cached[id] = captions;
    await controller.setClosedCaptionFile(Future.value(captions));
    _selected = id;
  }

  Future<void> add(Uri uri, VideoPlayerController controller) async {
    final file = File.fromUri(uri);
    final prior = _files.entries
        .where((entry) => entry.value.path == file.path)
        .firstOrNull;
    final id = prior?.key ?? _externalId--;
    _files[id] = file;
    try {
      await select(id, controller);
    } catch (_) {
      if (prior == null) _files.remove(id);
      rethrow;
    }
  }

  Future<void> disable(VideoPlayerController controller) async {
    await controller.setClosedCaptionFile(null);
    _selected = null;
  }

  Future<ClosedCaptionFile> _extract(int id) async {
    final input = _input;
    final probe = await (_probe ??= _readProbe());
    final stream = probe?.stream(id);
    if (_disposed ||
        input == null ||
        probe == null ||
        stream == null ||
        !stream.isSubtitle ||
        !stream.decodable ||
        !_textCodecs.contains(stream.codec)) {
      throw const MediaException(MediaErrorCode.inputUnsupported);
    }
    // Convert ASS/SSA to plain timed text for the Flutter caption renderer.
    // Other text formats use the shared subtitle export plan.
    final plan = switch (stream.codec) {
      'ass' || 'ssa' => const MediaPlan(
        MediaPreset.subtitleExtract,
        'srt',
        {
          'operation': 'transcode',
          'format': 'srt',
          'subtitle_mode': 'encode',
          'subtitle_codec': 'subrip',
        },
        expects: {'subtitle'},
      ),
      _ => MediaPlanner.plan(
        MediaPreset.subtitleExtract,
        probe,
        await _processor.capabilities(),
        PlanRequest(subtitleStream: id),
      ),
    };
    final directory = await Directory.systemTemp.createTemp('opx-tv-sub-');
    try {
      if (_disposed) throw const MediaException(MediaErrorCode.cancelled);
      final output = File('${directory.path}/caption.${plan.extension}');
      final job = _job = _processor.submit(
        MediaPlan(plan.preset, plan.extension, {
          ...plan.values,
          'subtitle_stream': id,
          'timeout_ms': 30000,
        }, expects: plan.expects),
        input: input,
        output: output.path,
      );
      final result = await job.done;
      if (identical(_job, job)) _job = null;
      if (!result.succeeded) {
        throw MediaException(result.error ?? MediaErrorCode.nativeFailure);
      }
      return await _readFile(output);
    } finally {
      await directory.delete(recursive: true);
    }
  }

  static Future<ClosedCaptionFile> _readFile(File file) async {
    if (await file.length() > _maxCaptionBytes) {
      throw const MediaException(MediaErrorCode.inputUnsupported);
    }
    final text = utf8.decode(await file.readAsBytes(), allowMalformed: true);
    return switch (file.path.split('.').last.toLowerCase()) {
      'srt' => SubRipCaptionFile(text),
      'vtt' => WebVTTCaptionFile(text),
      _ => throw const MediaException(MediaErrorCode.inputUnsupported),
    };
  }

  void dispose() {
    _disposed = true;
    _job?.cancel();
    _cached.clear();
    _files.clear();
  }
}
