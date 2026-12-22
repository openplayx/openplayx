import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:isolate';
import 'dart:math' as math;

import 'package:crypto/crypto.dart';
import 'package:openplayx_ffmpeg/openplayx_ffmpeg.dart';

import '../../core/capabilities/source_capability.dart';
import 'media_processing_service.dart';

class SkipSegment {
  const SkipSegment(
    this.kind,
    this.startMs,
    this.endMs,
    this.confidence, {
    this.corrected = false,
  });
  factory SkipSegment.fromJson(Map<String, dynamic> j) => SkipSegment(
    j['kind'] as String,
    j['start_ms'] as int,
    j['end_ms'] as int,
    (j['confidence'] as num).toDouble(),
    corrected: j['corrected'] == true,
  );
  final String kind;
  final int startMs, endMs;
  final double confidence;
  final bool corrected;
  Map<String, Object> toJson() => {
    'kind': kind,
    'start_ms': startMs,
    'end_ms': endMs,
    'confidence': confidence,
    'corrected': corrected,
  };
}

/// How far a segment may end after the media, whose length was measured by
/// other means.
const _skipEndSlack = 2000;

/// The interval to offer at [position], or null. Data that cannot be right is
/// never offered, and of overlapping intervals only the one begun last.
SkipSegment? activeSkipSegment(
  Iterable<SkipSegment> segments, {
  required Duration position,
  required Duration duration,
  String? dismissed,
}) {
  final at = position.inMilliseconds, total = duration.inMilliseconds;
  SkipSegment? best;
  for (final s in segments) {
    if (s.kind == dismissed ||
        s.kind != 'intro' && s.kind != 'outro' ||
        s.startMs < 0 ||
        s.endMs <= s.startMs ||
        s.endMs > total + _skipEndSlack ||
        at < s.startMs ||
        at >= math.min(s.endMs, total) ||
        // No intro is half of its media, unless the viewer said so.
        !s.corrected && (s.endMs - s.startMs) * 2 > total) {
      continue;
    }
    if (best == null ||
        s.startMs > best.startMs ||
        s.startMs == best.startMs && s.endMs < best.endMs) {
      best = s;
    }
  }
  if (best == null || best.endMs <= total) return best;
  return SkipSegment(
    best.kind,
    best.startMs,
    total,
    best.confidence,
    corrected: best.corrected,
  );
}

/// Explicit season batches share the processing queue, gateway and cancellation
/// behavior with all other media work. Only local fingerprints are compared.
abstract interface class SkipSegmentStore {
  Stream<ResourceRef> get changes;
  Future<List<SkipSegment>> segments(ResourceRef ref);
  Future<void> correct(ResourceRef ref, SkipSegment segment);
}

class SeasonSkipService implements SkipSegmentStore {
  SeasonSkipService(this.media);
  final MediaProcessingService media;
  final _changes = StreamController<ResourceRef>.broadcast();
  final _writes = <String, Future<void>>{};
  @override
  Stream<ResourceRef> get changes => _changes.stream;
  static final _instances = Expando<SeasonSkipService>();
  static SeasonSkipService of(MediaProcessingService media) =>
      _instances[media] ??= SeasonSkipService(media);
  final _jobs = <String, _SeasonJob>{};
  int _sequence = 0;
  static String _key(ResourceRef ref) => sha256
      .convert(utf8.encode(jsonEncode([ref.instanceId, ref.id])))
      .toString();
  Future<Directory> _directory() async {
    final root = await media.root;
    if (root == null) throw const MediaException(MediaErrorCode.unavailable);
    return Directory('${root.path}/skip_segments').create(recursive: true);
  }

  @override
  Future<List<SkipSegment>> segments(ResourceRef ref) async {
    try {
      final file = File('${(await _directory()).path}/${_key(ref)}.json');
      if (!await file.exists()) return [];
      final data =
          jsonDecode(await file.readAsString()) as Map<String, dynamic>;
      if (data['revision'] != 1) return [];
      if (ref.instanceId == '@local') {
        final stat = await File(ref.id).stat();
        if (data['source_version'] !=
            '${stat.size}:${stat.modified.millisecondsSinceEpoch}') {
          return [];
        }
      }
      return (data['segments'] as List)
          .map((j) => SkipSegment.fromJson(j as Map<String, dynamic>))
          .where((s) => s.startMs >= 0 && s.endMs > s.startMs)
          .toList();
    } on Object {
      return [];
    }
  }

  Future<void> _updateSegments(
    ResourceRef ref,
    List<SkipSegment> Function(List<SkipSegment>) update,
  ) {
    final key = _key(ref);
    final previous = _writes[key] ?? Future<void>.value();
    final writing = previous.catchError((Object _) {}).then((_) async {
      await _persist(ref, update(await segments(ref)));
    });
    _writes[key] = writing;
    return writing.whenComplete(() {
      if (identical(_writes[key], writing)) {
        unawaited(_writes.remove(key));
      }
    });
  }

  Future<void> save(ResourceRef ref, List<SkipSegment> detected) =>
      _updateSegments(
        ref,
        (existing) => [
          for (final s in existing)
            if (s.corrected) s,
          for (final s in detected)
            if (!existing.any((e) => e.corrected && e.kind == s.kind)) s,
        ],
      );

  Future<void> _persist(ResourceRef ref, List<SkipSegment> segments) async {
    final dir = await _directory();
    final stat = ref.instanceId == '@local' ? await File(ref.id).stat() : null;
    final file = File('${dir.path}/${_key(ref)}.json');
    final part = File('${file.path}.part');
    await part.writeAsString(
      jsonEncode({
        'revision': 1,
        'source_version': stat == null
            ? null
            : '${stat.size}:${stat.modified.millisecondsSinceEpoch}',
        'segments': segments.map((s) => s.toJson()).toList(),
      }),
      flush: true,
    );
    await part.rename(file.path);
    _changes.add(ref);
  }

  @override
  Future<void> correct(ResourceRef ref, SkipSegment segment) async {
    if (!{'intro', 'outro'}.contains(segment.kind) ||
        segment.startMs < 0 ||
        segment.endMs <= segment.startMs) {
      throw ArgumentError('Invalid skip interval');
    }
    await _updateSegments(
      ref,
      (existing) => [
        for (final s in existing)
          if (s.kind != segment.kind) s,
        SkipSegment(
          segment.kind,
          segment.startMs,
          segment.endMs,
          1,
          corrected: true,
        ),
      ],
    );
  }

  Map<String, dynamic> start(List<(ResourceRef, String)> episodes) {
    if (episodes.length < 2 ||
        episodes.length > 24 ||
        episodes.map((e) => _key(e.$1)).toSet().length != episodes.length) {
      throw const MediaException(
        MediaErrorCode.invalidArgument,
        'choose_2_to_24_distinct_episodes',
      );
    }
    if (_jobs.values.any((j) => j.state == 'running')) {
      throw const MediaException(
        MediaErrorCode.invalidArgument,
        'season_batch_running',
      );
    }
    // Keep a bounded in-memory history. Fingerprints and intervals are durable.
    if (_jobs.length >= 100) _jobs.remove(_jobs.keys.first);
    final id = 'skip-${DateTime.now().microsecondsSinceEpoch}-${_sequence++}';
    final job = _jobs[id] = _SeasonJob(id);
    unawaited(_run(job, episodes));
    return task(id)!;
  }

  Map<String, dynamic>? task(String id) {
    final job = _jobs[id];
    if (job == null) return null;
    return {
      'task_id': id,
      'status': job.state,
      'completed_episodes': job.completed,
      'total_episodes': job.total,
      'matches': job.matches,
      if (job.error != null) 'error_code': job.error,
    };
  }

  Future<Map<String, dynamic>?> cancel(String id) async {
    final job = _jobs[id];
    if (job == null) return null;
    if (job.state != 'running') return task(id);
    job.cancelled = true;
    job.state = 'cancelling';
    if (job.extraction != null) await media.cancel(job.extraction!);
    return task(id);
  }

  void _check(_SeasonJob job) {
    if (job.cancelled) throw const MediaException(MediaErrorCode.cancelled);
  }

  Future<AudioFingerprint?> _extract(
    _SeasonJob job,
    (ResourceRef, String) episode,
    MediaProbe probe,
    int startMs,
    int endMs,
  ) async {
    if (endMs - startMs < 15000) return null;
    final dir = await _directory();
    final version = episode.$1.instanceId == '@local'
        ? await File(episode.$1.id).stat()
        : null;
    final signature = jsonEncode([
      1,
      probe.durationUs,
      probe.bitRate,
      probe.primaryAudio?.index,
      version?.size,
      version?.modified.millisecondsSinceEpoch,
      startMs,
      endMs,
    ]);
    final cache = File(
      '${dir.path}/${_key(episode.$1)}-$startMs-$endMs.chroma',
    );
    final metadata = File('${cache.path}.version');
    // Remote sources do not expose stable versions: refresh them each batch.
    if (version != null &&
        await cache.exists() &&
        await metadata.exists() &&
        await metadata.readAsString() == signature) {
      return AudioFingerprint.fromBytes(
        await cache.readAsBytes(),
        startMs: startMs,
      );
    }
    final created = await media.submit(
      ref: episode.$1,
      resourceName: episode.$2,
      presetId: MediaPreset.audioFingerprint.id,
      presetRevision: 1,
      operation: MediaOperation.extractAudio,
      request: PlanRequest(
        start: Duration(milliseconds: startMs),
        end: Duration(milliseconds: endMs),
      ),
    );
    final id = job.extraction = created['task_id'] as String;
    while (true) {
      _check(job);
      final task = media.task(id)!;
      final state = task['status'];
      if (state == 'succeeded') {
        final artifact = task['artifact'] as Map<String, dynamic>;
        final artifactId = artifact['artifact_ref'] as String;
        final path = media.artifactPath(artifactId)!;
        final bytes = await File(path).readAsBytes();
        await cache.writeAsBytes(bytes, flush: true);
        await metadata.writeAsString(signature, flush: true);
        await media.deleteArtifact(artifactId);
        job.extraction = null;
        return AudioFingerprint.fromBytes(bytes, startMs: startMs);
      }
      if (['failed', 'cancelled', 'interrupted'].contains(state)) {
        throw const MediaException(
          MediaErrorCode.nativeFailure,
          'fingerprint_extraction_failed',
        );
      }
      await Future<void>.delayed(const Duration(milliseconds: 200));
    }
  }

  Future<void> _run(
    _SeasonJob job,
    List<(ResourceRef, String)> episodes,
  ) async {
    job.total = episodes.length;
    try {
      final fingerprints = <(AudioFingerprint?, AudioFingerprint?, int)>[];
      for (final episode in episodes) {
        _check(job);
        final probe = await media.probe(episode.$1);
        final duration = probe.durationUs ~/ 1000;
        final headEnd = math.min(600000, duration ~/ 2);
        final tailStart = math.max(headEnd, duration - 300000);
        final head = await _extract(job, episode, probe, 0, headEnd);
        final tail = await _extract(job, episode, probe, tailStart, duration);
        fingerprints.add((head, tail, duration));
        job.completed++;
      }
      final results = List.generate(
        episodes.length,
        (_) => <String, SkipSegment>{},
      );
      for (var i = 0; i < fingerprints.length; i++) {
        for (var j = i + 1; j < fingerprints.length; j++) {
          for (final kind in ['intro', 'outro']) {
            _check(job);
            final a = kind == 'intro' ? fingerprints[i].$1 : fingerprints[i].$2;
            final b = kind == 'intro' ? fingerprints[j].$1 : fingerprints[j].$2;
            if (a == null || b == null) continue;
            final match = await Isolate.run(
              () => AudioFingerprintMatcher.match(a, b),
            );
            _check(job);
            if (match == null) continue;
            for (final (index, start, end) in [
              (i, match.startMs, match.endMs),
              (j, match.otherStartMs, match.otherEndMs),
            ]) {
              final clippedEnd = math.min(end, fingerprints[index].$3);
              final old = results[index][kind];
              if (old == null || old.confidence < match.confidence) {
                results[index][kind] = SkipSegment(
                  kind,
                  start,
                  clippedEnd,
                  match.confidence,
                );
              }
            }
          }
        }
      }
      _check(job);
      for (var i = 0; i < episodes.length; i++) {
        _check(job);
        await save(episodes[i].$1, results[i].values.toList());
        job.matches += results[i].length;
      }
      job.state = 'succeeded';
    } on MediaException catch (e) {
      job.state = job.cancelled ? 'cancelled' : 'failed';
      job.error = e.reason ?? e.code.name;
    } on Object {
      job.state = job.cancelled ? 'cancelled' : 'failed';
      job.error = 'nativeFailure';
    }
  }
}

class _SeasonJob {
  _SeasonJob(this.id);
  final String id;
  String state = 'running';
  String? error, extraction;
  bool cancelled = false;
  int completed = 0, total = 0, matches = 0;
}
