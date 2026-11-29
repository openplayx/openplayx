import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/metadata/metadata_queue_runner.dart';
import 'package:openplayx/core/capabilities/metadata_capability.dart';
import 'package:openplayx/data/metadata/metadata_queue.dart';

import '../../../test/services/library_service_test.dart' show FakeSources;
import '../../../test/metadata/metadata_background_test.dart'
    show TestArtwork, TestMetadataProvider;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('file database initialization, scan batches and metadata reconcile use the writer', () async {
    final root = Directory.systemTemp.createTempSync('writer-test-');
    final library = await LibraryService.openPaths(
      '${root.path}/library.sqlite3',
      '${root.path}/config.sqlite3',
      startSync: false,
    );
    final sources = FakeSources();
    final worker = MetadataQueueRunner(
      library,
      sources,
      registry: MetadataRegistry()..register('tmdb', TestMetadataProvider()),
      artwork: TestArtwork(sources),
    );
    try {
      final scope = library.addFileSource('s');
      await library.scan(scope, sources);
      expect(library.query().single['title'], 'Film.mp4');
      final id = library.query().single['id'] as String;
      await worker.reconcile();
      expect(MetadataQueue(library.db).item(id)!['input_key'], isNotEmpty);
      library.db.execute(
        "UPDATE metadata_queue SET state='completed' WHERE media_id=?",
        [id],
      );
      await library.scan(scope, sources);
      expect(MetadataQueue(library.db).item(id)!['state'], 'completed');
      expect((await library.queryAsync(search: 'ilm')).single['id'], id);
      expect(await library.queryAsync(search: 'l%'), isEmpty);
    } finally {
      await worker.dispose();
      library.close();
    }
  });
}
