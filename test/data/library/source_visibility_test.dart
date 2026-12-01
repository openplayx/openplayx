import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:openplayx/data/library/source_visibility.dart';
import 'package:openplayx/data/sync/sync_store.dart';

void main() {
  test('Space folder policy handles roots, literal paths and independent sources', () {
    final library = sqlite3.openInMemory(), config = sqlite3.openInMemory();
    addTearDown(library.close);
    addTearDown(config.close);
    final store = SyncStore(config);
    store.put('space', 'source_binding', 'nas', {
      'source_uid': 'shared-nas',
      'root': '/Media',
    });
    store.put('other-space', 'source_binding', 'nas', {
      'source_uid': 'other-nas',
    });
    store.put('other-space', 'config', 'source:other-nas', {
      'values': {'scan_enabled': false},
    });
    library.execute('CREATE TABLE resources(id TEXT,source TEXT,item TEXT)');
    for (final row in [
      ['hidden', 'nas', "/Media/movie/私密😀_%'s/film.mp4"],
      ['boundary', 'nas', "/Media/movie/私密😀_%'s-other/film.mp4"],
      ['outside-root', 'nas', '/Media/TV/film.mp4'],
      ['other-source', 'other', "/Media/movie/私密😀_%'s/film.mp4"],
    ]) {
      library.execute('INSERT INTO resources VALUES (?,?,?)', row);
    }
    void rules(Map<String, dynamic> values) =>
        store.put('space', 'config', 'source:shared-nas', {'values': values});
    Set<String> visible([String? owner = 'space']) => library
        .select(
          'SELECT r.id FROM resources r WHERE ${SourceVisibility.predicate(config, owner, 'r')}',
        )
        .map((r) => r['id'] as String)
        .toSet();
    rules({
      'scan_roots': ['movie'],
      'scan_exclusions': ["movie/私密😀_%'s"],
    });
    expect(visible(), {'boundary', 'other-source'});
    rules({'scan_enabled': false});
    expect(visible(), {'other-source'});
    rules({
      'scan_exclusions': [''],
    });
    expect(visible(), {'other-source'});
    rules({});
    expect(visible(), {'hidden', 'boundary', 'outside-root', 'other-source'});
    expect(visible(null), visible());
  });
}
