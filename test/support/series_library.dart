import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:sqlite3/sqlite3.dart';

import 'library_test_helpers.dart';

/// A library with episodes grouped under seasons the way scraping does it.
class SeriesLibrary {
  SeriesLibrary() {
    service.db.execute("INSERT INTO media(id,title) VALUES ('show','Show')");
  }

  final service = LibraryService(sqlite3.openInMemory(), startSync: false);
  final _seasons = <String>{};

  static ResourceRef ref(
    int episode, {
    int season = 1,
    String source = 'test',
  }) => ResourceRef(source, '/show/s${season}e$episode.mkv');

  /// Adds one file of an episode; returns its media id.
  String add(
    int? episode, {
    int season = 1,
    String source = 'test',
    String kind = 'episode',
    String? title,
    ResourceRef? file,
  }) {
    final ref =
        file ?? SeriesLibrary.ref(episode!, season: season, source: source);
    final media = service.register(
      SourceEntry(
        ref,
        ref.id.split('/').last,
        isFolder: false,
        media: SourceMediaInfo(
          id: ref.id,
          title: title ?? '',
          kind: kind,
          season: season,
          episode: episode,
        ),
      ),
    );
    addToLibrary(service, media);
    final parent = 'season-$season';
    if (_seasons.add(parent)) {
      service.db.execute('INSERT INTO media(id,title) VALUES (?,?)', [
        parent,
        parent,
      ]);
      service.db.execute('INSERT INTO metadata_relations VALUES (?,?)', [
        'show',
        parent,
      ]);
    }
    service.db.execute('INSERT INTO metadata_relations VALUES (?,?)', [
      parent,
      media,
    ]);
    return media;
  }

  /// Season 1 with [count] episodes named "Part n".
  static SeriesLibrary season(int count) {
    final library = SeriesLibrary();
    for (var i = 1; i <= count; i++) {
      library.add(i, title: 'Part $i');
    }
    return library;
  }
}
