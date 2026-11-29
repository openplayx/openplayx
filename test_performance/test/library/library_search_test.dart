import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:openplayx/data/library/library_repository.dart';

void main() {
  test('trigram candidates preserve literal substring semantics, Unicode and title updates', () {
    final repo = LibraryRepository(sqlite3.openInMemory());
    addTearDown(repo.close);
    final titles = [
      '100% Literal quote',
      '中文电影第1部',
      'Mixed Case ÁBCD',
      'x"yz',
      'under_score',
    ];
    for (var i = 0; i < titles.length; i++) {
      repo.insertMedia('$i', titles[i]);
      repo.observeMembership('$i', i);
    }
    for (final query in [
      '100%',
      '中文电影',
      'mixed',
      'ÁBCD',
      'x"y',
      '_',
      '%',
      'not found',
    ]) {
      expect(
        repo.query(search: query).map((r) => r['title']).toSet(),
        titles
            .where((s) => s.toLowerCase().contains(query.toLowerCase()))
            .toSet(),
        reason: query,
      );
    }
    repo.db.execute(
      "UPDATE media SET title='Renamed search target' WHERE id='0'",
    );
    expect(repo.query(search: '100%'), isEmpty);
    expect(repo.query(search: 'search target'), hasLength(1));
  });
}
