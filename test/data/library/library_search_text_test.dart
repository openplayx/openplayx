import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/data/library/library_search_index.dart';
import 'package:openplayx/data/library/library_search_text.dart';
import 'package:sqlite3/sqlite3.dart';

bool _matches(String title, String query, {int? year, bool fuzzy = false}) {
  final entry = LibrarySearchText.buildIndex(title);
  return LibrarySearchText.matches(
    rawTitle: title,
    normTitle: entry.normTitle,
    pinyinFull: entry.pinyinFull,
    pinyinInitials: entry.pinyinInitials,
    mediaYear: year,
    query: ParsedSearchQuery.parse(query),
    allowFuzzy: fuzzy,
  );
}

void main() {
  test('normalizes width, case, accents, punctuation and Chinese script', () {
    expect(LibrarySearchText.normalize('ＡＢＣ：Amélie'), 'abc amelie');
    expect(
      LibrarySearchText.normalize('星際穿越'),
      LibrarySearchText.normalize('星际穿越'),
    );
  });

  test('finds a title by script variant, pinyin and initials', () {
    for (final query in ['星际', '星際穿越', 'xingji', 'xjcy']) {
      expect(_matches('星际穿越', query), isTrue, reason: query);
    }
    expect(_matches('星际穿越', '盗梦空间'), isFalse);
  });

  test('tolerates a typo only in the fuzzy pass', () {
    expect(_matches('Interstellar', 'interstelar'), isFalse);
    expect(_matches('Interstellar', 'interstelar', fuzzy: true), isTrue);
    expect(_matches('Inception', 'interstelar', fuzzy: true), isFalse);
  });

  test('reads year, season and episode hints beside a title', () {
    final episode = ParsedSearchQuery.parse('Friends S01E02');
    expect((episode.season, episode.episode), (1, 2));
    expect(episode.norm, 'friends');
    final chinese = ParsedSearchQuery.parse('老友记第十二季第3集');
    expect((chinese.season, chinese.episode), (12, 3));
    expect(ParsedSearchQuery.parse('dune 2021').year, 2021);
    expect(ParsedSearchQuery.parse('1917').year, isNull);
    expect(_matches('Dune', 'dune 2021', year: 2021), isTrue);
    expect(_matches('Dune', 'dune 2021', year: 1984), isFalse);
  });

  test('the index follows renamed, added and deleted media', () {
    final db = sqlite3.openInMemory();
    addTearDown(db.dispose);
    db.execute('CREATE TABLE media (id TEXT PRIMARY KEY, title TEXT NOT NULL)');
    db.execute(
      'CREATE TABLE metadata_projection (media_id TEXT PRIMARY KEY, fields TEXT NOT NULL)',
    );
    db.execute("INSERT INTO media VALUES ('1','星际穿越')");
    LibrarySearchIndex.initialize(db);
    int hits(String term) => db.select(
      'SELECT 1 FROM library_search_v2 WHERE library_search_v2 MATCH ?',
      ['"$term"'],
    ).length;
    expect(hits('xingji'), 1);

    db.execute("UPDATE media SET title='盗梦空间' WHERE id='1'");
    expect(LibrarySearchIndex.isComplete(db), isFalse);
    expect(LibrarySearchIndex.syncMissing(db), 1);
    expect((hits('xingji'), hits('daomeng')), (0, 1));

    db.execute("DELETE FROM media WHERE id='1'");
    expect(hits('daomeng'), 0);
    LibrarySearchIndex.initialize(db); // reopening is safe
    expect(LibrarySearchIndex.isComplete(db), isTrue);
  });
}
