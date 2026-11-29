import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/metadata/metadata_queue_runner.dart';
import 'package:openplayx/core/capabilities/metadata_capability.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../../test/support/library_test_helpers.dart';
import '../../../test/metadata/metadata_background_test.dart' show TestArtwork, TestMetadataProvider;
import '../../../test/metadata/metadata_page_test.dart' show OfflineSources;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test(
    'incremental reconcile touches changed inputs and cancels removed members',
    () async {
      final library = LibraryService(sqlite3.openInMemory());
      final sources = OfflineSources();
      final runner = MetadataQueueRunner(
        library,
        sources,
        registry: MetadataRegistry()..register('tmdb', TestMetadataProvider()),
        artwork: TestArtwork(sources),
      );
      addTearDown(() async {
        await runner.dispose();
        library.close();
      });
      String add(String name) {
        final id = library.register(
          SourceEntry(
            ResourceRef('@local', '/$name.mkv'),
            '$name.mkv',
            isFolder: false,
          ),
        );
        addToLibrary(library, id);
        return id;
      }

      final old = add('Film.2014');
      await runner.reconcile();
      library.db.execute(
        "UPDATE metadata_queue SET input_key='untouched' WHERE media_id=?",
        [old],
      );
      final fresh = add('Other.2015');
      await runner.reconcile(full: false);
      expect(runner.queue.item(old)!['input_key'], 'untouched');
      expect(runner.queue.item(fresh)!['input_key'], isNotEmpty);
      library.db.execute(
        "UPDATE resources SET name='Renamed.mkv' WHERE media_id=?",
        [old],
      );
      await runner.reconcile(full: false);
      expect(runner.queue.item(old)!['input_key'], isNot('untouched'));
      library.db.execute('DELETE FROM memberships WHERE media_id=?', [fresh]);
      await runner.reconcile(full: false);
      expect(runner.queue.item(fresh)!['state'], 'cancelled');
      expect(library.db.select('SELECT * FROM metadata_dirty'), isEmpty);
    },
  );
}
