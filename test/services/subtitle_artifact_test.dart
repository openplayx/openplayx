import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:openplayx/capabilities/media_processing/media_processing_service.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';

void main() {
  test(
    'subtitle pages preserve Unicode and cannot read other artifact types',
    () async {
      final dir = Directory.systemTemp.createTempSync('opx_subtitle_text_');
      final db = sqlite3.openInMemory();
      final service = MediaProcessingService(
        db: db,
        sources: SourceManager(),
        root: Future.value(dir),
      );
      try {
        final file = File('${dir.path}/captions.srt')
          ..writeAsStringSync('${'a' * 15999}😀tail');
        for (final (id, kind) in [
          ('subtitle', 'subtitle'),
          ('audio', 'audio'),
        ]) {
          db.execute('INSERT INTO media_artifacts VALUES (?,?,?,?,?,?,?)', [
            id,
            'test-task',
            kind,
            file.path,
            'captions',
            file.lengthSync(),
            0,
          ]);
        }
        final first = await service.subtitleText('subtitle');
        expect(first['text'], 'a' * 15999);
        final second = await service.subtitleText(
          'subtitle',
          offset: first['next_offset'] as int,
        );
        expect(second['text'], '😀tail');
        expect(second.containsKey('next_offset'), isFalse);
        expect(
          () => service.subtitleText('audio'),
          throwsA(isA<MediaException>()),
        );
        await file.delete();
        expect(
          () => service.subtitleText('subtitle'),
          throwsA(
            isA<MediaException>().having(
              (e) => e.code,
              'code',
              MediaErrorCode.inputUnavailable,
            ),
          ),
        );
      } finally {
        service.dispose();
        db.close();
        dir.deleteSync(recursive: true);
      }
    },
  );
}
