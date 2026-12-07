import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/core/capabilities/metadata_capability.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:sqlite3/sqlite3.dart';

import '../support/library_test_helpers.dart';

void main() {
  late LibraryService library;
  setUp(() => library = LibraryService(sqlite3.openInMemory()));
  tearDown(() => library.close());

  String addMovie(String file, String title, String externalId, String date) {
    final id = library.register(
      SourceEntry(ResourceRef('s', file), file, isFolder: false),
    );
    addToLibrary(library, id);
    library.transaction(
      () => library.metadata.apply(
        id,
        MetadataRecord(
          ref: MetadataRef('tmdb', MediaKind.movie, externalId),
          fields: {
            'title': title,
            'airDate': date,
            'collection': {'id': '9', 'name': 'Spider-Man'},
          },
        ),
        sourceKey: 'tmdb',
        authority: 100,
        expectedRevision: 0,
        operationId: 'op-$file',
        select: true,
      ),
    );
    return id;
  }

  test('collection groups translated versions and keeps the open movie', () {
    final chinese = addMovie('chinese.mkv', '蜘蛛侠：崭新之日', '100', '2026-07-29');
    final english = addMovie(
      'english.mkv',
      'Spider-Man: Brand New Day',
      '100',
      '2026-07-29',
    );
    final earlier = addMovie(
      'earlier.mkv',
      'Spider-Man: No Way Home',
      '99',
      '2021-12-15',
    );

    expect(library.collectionItems(chinese).map((m) => m.id), [
      earlier,
      chinese,
    ]);
    expect(library.collectionItems(english).map((m) => m.id), [
      earlier,
      english,
    ]);
    expect(library.versionList(chinese), hasLength(2));
    expect(library.versionList(english), hasLength(2));
  });

  test('collection preserves distinct identities even with the same title', () {
    final first = addMovie('first.mkv', 'Spider-Man', '100', '2026-07-29');
    final second = addMovie('second.mkv', 'Spider-Man', '101', '2027-07-29');
    expect(library.collectionItems(first).map((m) => m.id), [first, second]);

    // Correcting identification must immediately split previously grouped files.
    final duplicate = addMovie('duplicate.mkv', '蜘蛛侠', '100', '2026-07-29');
    expect(library.collectionItems(first), hasLength(2));
    library.db.execute(
      'UPDATE metadata_state SET association=? WHERE media_id=?',
      ['{"provider":"tmdb","kind":"movie","id":"102"}', duplicate],
    );
    expect(library.collectionItems(first), hasLength(3));
  });
}
