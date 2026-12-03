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

File _episode(Directory dir, int season, int episode) {
  const rate = 11025, seconds = 70;
  final bytes = ByteData(44 + rate * seconds * 2);
  void ascii(int offset, String text) {
    for (var i = 0; i < text.length; i++) {
      bytes.setUint8(offset + i, text.codeUnitAt(i));
    }
  }

  ascii(0, 'RIFF');
  ascii(8, 'WAVEfmt ');
  ascii(36, 'data');
  bytes.setUint32(4, bytes.lengthInBytes - 8, Endian.little);
  bytes.setUint32(16, 16, Endian.little);
  bytes.setUint16(20, 1, Endian.little);
  bytes.setUint16(22, 1, Endian.little);
  bytes.setUint32(24, rate, Endian.little);
  bytes.setUint32(28, rate * 2, Endian.little);
  bytes.setUint16(32, 2, Endian.little);
  bytes.setUint16(34, 16, Endian.little);
  bytes.setUint32(40, rate * seconds * 2, Endian.little);
  final themes = List.generate(3, (part) {
    final random = Random(1000 * season + (part == 1 ? episode : part * 70));
    return List.generate(seconds * 4, (_) => 130 + random.nextInt(700));
  });
  final introStart = 4 + episode * 4;
  for (var i = 0; i < rate * seconds; i++) {
    final time = i / rate;
    final part = time >= 50
        ? 2
        : time >= introStart && time < introStart + 22
        ? 0
        : 1;
    final relative = part == 0
        ? time - introStart
        : part == 2
        ? time - 50
        : time;
    final note = (relative * 4).floor();
    final frequency = themes[part][note];
    final envelope = sin(pi * ((relative * 4) % 1)).abs();
    final value =
        (sin(2 * pi * frequency * relative) +
            .4 * sin(4 * pi * frequency * relative)) *
        10000 *
        envelope;
    bytes.setInt16(44 + i * 2, value.round(), Endian.little);
  }
  return File('${dir.path}/s${season}e$episode.wav')
    ..writeAsBytesSync(bytes.buffer.asUint8List());
}

void main() {
  final ext = Platform.isMacOS ? 'dylib' : 'so';
  final lib =
      Platform.environment['OPX_FFMPEG_LIBRARY'] ??
      File('../ffmpeg-package/build/host/libopenplayx_ffmpeg.$ext')
          .absolute
          .path;
  final skip = File(lib).existsSync() ? null : 'Build FFmpeg bridge';

  test(
    'three synthetic seasons detect shifted themes; corrections and cache survive',
    () async {
      final dir = Directory.systemTemp.createTempSync('opx_seasons_');
      final db = sqlite3.openInMemory();
      final media = MediaProcessingService(
        db: db,
        sources: SourceManager(),
        root: Future.value(dir),
        processor: MediaProcessor(
          libraryPath: lib,
          pollInterval: const Duration(milliseconds: 10),
        ),
      );
      final skips = SeasonSkipService.of(media);
      try {
        for (var season = 1; season <= 3; season++) {
          final episodes = [
            for (var e = 0; e < 2; e++)
              (
                ResourceRef('@local', _episode(dir, season, e).path),
                'Episode $e',
              ),
          ];
          final task = skips.start(episodes);
          final id = task['task_id'] as String;
          for (
            var n = 0;
            n < 1000 && skips.task(id)!['status'] == 'running';
            n++
          ) {
            await Future<void>.delayed(const Duration(milliseconds: 20));
          }
          expect(
            skips.task(id)!['status'],
            'succeeded',
            reason: '${skips.task(id)}',
          );
          for (var e = 0; e < 2; e++) {
            final segments = await skips.segments(episodes[e].$1);
            final intro = segments.singleWhere((s) => s.kind == 'intro');
            final outro = segments.singleWhere((s) => s.kind == 'outro');
            expect((intro.startMs - (4 + e * 4) * 1000).abs(), lessThan(4000));
            expect(intro.endMs - intro.startMs, greaterThan(15000));
            expect((outro.startMs - 50000).abs(), lessThan(4000));
            expect(outro.endMs, lessThanOrEqualTo(70000));
          }
          await skips.correct(
            episodes.first.$1,
            const SkipSegment('intro', 4500, 26000, 1),
          );
          final restored = SeasonSkipService(media);
          expect(
            (await restored.segments(episodes.first.$1))
                .singleWhere((s) => s.kind == 'intro')
                .corrected,
            isTrue,
          );
        }
        expect(
          dir
              .listSync(recursive: true)
              .whereType<File>()
              .where((f) => f.path.endsWith('.chroma'))
              .length,
          12,
        );
      } finally {
        media.dispose();
        db.close();
        dir.deleteSync(recursive: true);
      }
    },
    skip: skip,
    timeout: const Timeout(Duration(minutes: 2)),
  );

  test('cancel stops a season batch before it can publish intervals', () async {
    final dir = Directory.systemTemp.createTempSync('opx_cancel_season_');
    final db = sqlite3.openInMemory();
    final media = MediaProcessingService(
      db: db,
      sources: SourceManager(),
      root: Future.value(dir),
      processor: MediaProcessor(libraryPath: lib),
    );
    final skips = SeasonSkipService.of(media);
    final a = ResourceRef('@local', _episode(dir, 1, 0).path);
    final b = ResourceRef('@local', _episode(dir, 1, 1).path);
    try {
      final id = skips.start([(a, 'a'), (b, 'b')])['task_id'] as String;
      await skips.cancel(id);
      for (
        var n = 0;
        n < 200 && skips.task(id)!['status'] == 'cancelling';
        n++
      ) {
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }
      expect(skips.task(id)!['status'], 'cancelled');
      expect(await skips.segments(a), isEmpty);
    } finally {
      media.dispose();
      db.close();
      dir.deleteSync(recursive: true);
    }
  }, skip: skip);
}
