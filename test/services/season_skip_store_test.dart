import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:openplayx/capabilities/media_processing/media_processing_service.dart';
import 'package:openplayx/capabilities/media_processing/season_skip_service.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';

void main() {
  test(
    'a concurrent detection update cannot overwrite a manual correction',
    () async {
      final dir = Directory.systemTemp.createTempSync('opx_skip_store_');
      final file = File('${dir.path}/episode')..writeAsBytesSync([1]);
      final ref = ResourceRef('@local', file.path);
      final db = sqlite3.openInMemory();
      final media = MediaProcessingService(
        db: db,
        sources: SourceManager(),
        root: Future.value(dir),
      );
      final store = SeasonSkipService.of(media);
      try {
        await store.save(ref, [const SkipSegment('intro', 0, 20000, .9)]);
        await Future.wait([
          store.correct(ref, const SkipSegment('intro', 2500, 21000, 1)),
          store.save(ref, [
            const SkipSegment('intro', 0, 20000, .99),
            const SkipSegment('outro', 50000, 70000, .95),
          ]),
        ]);
        final result = await store.segments(ref);
        expect(result.singleWhere((s) => s.kind == 'intro').startMs, 2500);
        expect(result.singleWhere((s) => s.kind == 'intro').corrected, isTrue);
        expect(result.singleWhere((s) => s.kind == 'outro').startMs, 50000);
      } finally {
        media.dispose();
        db.close();
        dir.deleteSync(recursive: true);
      }
    },
  );
}
