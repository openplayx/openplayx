import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx_ffmpeg/openplayx_ffmpeg.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:openplayx/capabilities/media_processing/media_processing_service.dart';
import 'package:openplayx/capabilities/media_processing/season_skip_service.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';

import '../support/fake_media_processor.dart';

class _FingerprintMedia extends MediaProcessingService {
  _FingerprintMedia(Database database, this.directory)
    : super(
        db: database,
        sources: SourceManager(),
        root: Future.value(directory),
      );
  final Directory directory;
  final states = <String, Map<String, dynamic>>{};
  final artifacts = <String, String>{};
  int submitted = 0, deleted = 0, cancelled = 0;
  bool hold = false, fail = false;
  int durationMs = 120000;

  /// The fingerprint of a file, by its path and where it starts.
  List<int> Function(String path, int startMs)? words;
  Object? probeFailure;
  @override
  Future<MediaProbe> probe(ResourceRef ref) async {
    if (probeFailure != null) throw probeFailure!;
    return fakeMediaProbe(durationUs: durationMs * 1000);
  }

  @override
  Future<Map<String, dynamic>> submit({
    required ResourceRef ref,
    required String resourceName,
    required String presetId,
    required int presetRevision,
    required MediaOperation operation,
    PlanRequest request = const PlanRequest(),
    String? attemptOf,
  }) async {
    expect(presetId, MediaPreset.audioFingerprint.id);
    final id = 'fingerprint-${++submitted}';
    final random = Random(123);
    final content =
        words?.call(ref.id, request.start?.inMilliseconds ?? 0) ??
        List.generate(200, (_) => random.nextInt(1 << 32));
    final bytes = ByteData(content.length * 4);
    for (final (i, word) in content.indexed) {
      bytes.setUint32(i * 4, word, Endian.little);
    }
    final file = File('${directory.path}/$id.chroma')
      ..writeAsBytesSync(bytes.buffer.asUint8List());
    artifacts[id] = file.path;
    states[id] = {
      'task_id': id,
      'status': hold
          ? 'running'
          : fail
          ? 'failed'
          : 'succeeded',
      'artifact': {'artifact_ref': id},
    };
    return states[id]!;
  }

  @override
  Map<String, dynamic>? task(String id) => states[id];
  @override
  String? artifactPath(String artifactId) => artifacts[artifactId];
  @override
  Future<void> deleteArtifact(String artifactId) async {
    deleted++;
    await File(artifacts.remove(artifactId)!).delete();
  }

  @override
  Future<Map<String, dynamic>> cancel(String id) async {
    cancelled++;
    return states[id]!..['status'] = 'cancelled';
  }
}

Future<Map<String, dynamic>> _finished(
  SeasonSkipService service,
  String id,
) async {
  for (var i = 0; i < 300; i++) {
    final task = service.task(id)!;
    if (!['running', 'cancelling'].contains(task['status'])) return task;
    await Future<void>.delayed(const Duration(milliseconds: 10));
  }
  fail('Season batch did not finish');
}

void main() {
  late Directory directory;
  late Database database;
  late _FingerprintMedia media;
  late SeasonSkipService service;
  late List<(ResourceRef, String)> episodes;
  setUp(() {
    directory = Directory.systemTemp.createTempSync('opx_skip_workflow_');
    database = sqlite3.openInMemory();
    media = _FingerprintMedia(database, directory);
    service = SeasonSkipService.of(media);
    episodes = List.generate(2, (i) {
      final file = File('${directory.path}/episode-$i.mkv')
        ..writeAsBytesSync([i]);
      return (ResourceRef('@local', file.path), 'Episode $i');
    });
  });
  tearDown(() {
    media.dispose();
    database.close();
    directory.deleteSync(recursive: true);
  });
  test('detects intervals, removes artifacts, reuses unchanged fingerprints and preserves corrections', () async {
    final id = service.start(episodes)['task_id'] as String;
    final task = await _finished(service, id);
    expect(task['status'], 'succeeded');
    expect(task['completed_episodes'], 2);
    expect(task['matches'], 4);
    expect(media.submitted, 4);
    expect(media.deleted, 4);
    expect(
      (await service.segments(episodes.first.$1)).map((s) => s.kind),
      containsAll(['intro', 'outro']),
    );
    await service.correct(
      episodes.first.$1,
      const SkipSegment('intro', 3000, 18000, 1),
    );
    final cached = service.start(episodes)['task_id'] as String;
    expect((await _finished(service, cached))['status'], 'succeeded');
    expect(media.submitted, 4);
    final intro = (await service.segments(episodes.first.$1))
        .singleWhere((s) => s.kind == 'intro');
    expect(intro.corrected, isTrue);
    expect(intro.startMs, 3000);
    expect((await service.cancel(cached))!['status'], 'succeeded');
    expect(service.task('absent'), isNull);
    expect(await service.cancel('absent'), isNull);
  });
  test(
    'finds the titles behind a logo that every episode opens with',
    () async {
      List<int> noise(int seed, int n) {
        final random = Random(seed);
        return List.generate(n, (_) => random.nextInt(1 << 32));
      }

      media.durationMs = 1200000;
      // 12 s of sound and 20 s of silence, then titles after a cold open.
      media.words = (path, startMs) {
        final episode = path.codeUnitAt(path.length - 5) - 48;
        if (startMs > 0) return noise(100 + episode, 400);
        return [
          ...noise(1, 94),
          ...List.filled(160, 0x256df977),
          ...noise(10 + episode, 300 + 50 * episode),
          ...noise(2, 320),
          ...noise(20 + episode, 200),
        ];
      };
      final id = service.start(episodes)['task_id'] as String;
      expect((await _finished(service, id))['matches'], 2);
      for (final (i, episode) in episodes.indexed) {
        final intro = (await service.segments(episode.$1)).single;
        expect(intro.kind, 'intro');
        expect(intro.startMs, closeTo((554 + 50 * i) * 123.8, 200));
        expect(intro.endMs - intro.startMs, closeTo(320 * 123.8 + 1600, 200));
      }
    },
  );
  test(
    'cancellation reaches the extraction and rejects an overlapping batch',
    () async {
      media.hold = true;
      final id = service.start(episodes)['task_id'] as String;
      for (var i = 0; i < 100 && media.submitted == 0; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 5));
      }
      expect(media.submitted, 1);
      expect(() => service.start(episodes), throwsA(isA<MediaException>()));
      expect((await service.cancel(id))!['status'], 'cancelling');
      expect((await _finished(service, id))['status'], 'cancelled');
      expect(media.cancelled, 1);
    },
  );
  test(
    'failed extraction and failed probing produce terminal error states',
    () async {
      media.fail = true;
      final failed = await _finished(
        service,
        service.start(episodes)['task_id'] as String,
      );
      expect(failed['status'], 'failed');
      expect(failed['error_code'], 'fingerprint_extraction_failed');
      media.probeFailure = StateError('probe failed');
      final probe = await _finished(
        service,
        service.start(episodes)['task_id'] as String,
      );
      expect(probe['status'], 'failed');
      expect(probe['error_code'], 'nativeFailure');
    },
  );
  test(
    'short clips finish without extracting or inventing a skip interval',
    () async {
      media.durationMs = 10000;
      final result = await _finished(
        service,
        service.start(episodes)['task_id'] as String,
      );
      expect(result['status'], 'succeeded');
      expect(result['matches'], 0);
      expect(media.submitted, 0);
      expect(await service.segments(episodes.first.$1), isEmpty);
    },
  );
  test('invalid season selections are rejected before any extraction', () {
    for (final selection in [
      <(ResourceRef, String)>[],
      [episodes.first],
      [episodes.first, episodes.first],
      List.generate(
        25,
        (i) => (ResourceRef('@local', 'episode-$i'), 'Episode $i'),
      ),
    ]) {
      expect(
        () => service.start(selection),
        throwsA(
          isA<MediaException>().having(
            (e) => e.reason,
            'reason',
            'choose_2_to_24_distinct_episodes',
          ),
        ),
      );
    }
    expect(media.submitted, 0);
  });
}
