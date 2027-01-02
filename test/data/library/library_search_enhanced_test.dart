import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/core/capabilities/metadata_capability.dart';
import 'package:openplayx/data/library/library_database.dart';
import 'package:openplayx/data/library/library_search_index.dart';
import 'package:openplayx/data/library/library_search_text.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../support/library_test_helpers.dart';

void main() {
  group('LibrarySearchText unit tests', () {
    test('normalizes fullwidth, case, diacritics, T2S, and punctuation', () {
      expect(
        LibrarySearchText.normalize('Ｉｎｔｅｒｓｔｅｌｌａｒ　（２０１４）'),
        'interstellar 2014',
      );
      expect(LibrarySearchText.normalize('ÉTÉ · Amélie — Café'), 'ete amelie cafe');
      expect(LibrarySearchText.normalize('星際穿越：終極版'), '星际穿越 终极版');
      expect(LibrarySearchText.normalize('權力的遊戲'), '权力的游戏');
      expect(LibrarySearchText.normalize('Привет Мир!'), 'привет мир');
    });

    test('parses year and season/episode markers while preserving standalone queries', () {
      final withYear = ParsedSearchQuery.parse('星际穿越 2014');
      expect(withYear.year, 2014);
      expect(withYear.norm, '星际穿越');

      final onlyYear = ParsedSearchQuery.parse('2001');
      expect(onlyYear.year, isNull);
      expect(onlyYear.norm, '2001');

      final withSE = ParsedSearchQuery.parse('权力的游戏 S01E02');
      expect(withSE.season, 1);
      expect(withSE.episode, 2);
      expect(withSE.norm, '权力的游戏');

      final withZhSE = ParsedSearchQuery.parse('权力的游戏 第一季第二集');
      expect(withZhSE.season, 1);
      expect(withZhSE.episode, 2);
      expect(withZhSE.norm, '权力的游戏');
    });

    test('builds pinyin full and initials including polyphones and ü/v/u', () {
      final interstellar = LibrarySearchText.buildIndex('星际穿越');
      expect(interstellar.normTitle, '星际穿越');
      expect(interstellar.pinyinFull, contains('xingjichuanyue'));
      expect(interstellar.pinyinInitials, contains('xjcy'));

      final chungking = LibrarySearchText.buildIndex('重庆森林');
      expect(chungking.pinyinFull, contains('chongqingsenlin'));
      expect(chungking.pinyinFull, contains('zhongqingsenlin'));
      expect(chungking.pinyinInitials, contains('cqsl'));
      expect(chungking.pinyinInitials, contains('zqsl'));

      final greenBook = LibrarySearchText.buildIndex('绿皮书');
      expect(greenBook.pinyinFull, contains('lvpishu'));
      expect(greenBook.pinyinFull, contains('lupishu'));
    });

    test('computes Damerau-Levenshtein distance with early exit', () {
      expect(LibrarySearchText.damerauLevenshtein('interstelar', 'interstellar'), 1);
      expect(LibrarySearchText.damerauLevenshtein('interstllar', 'interstellar'), 1);
      expect(LibrarySearchText.damerauLevenshtein('matirx', 'matrix'), 1);
      expect(LibrarySearchText.damerauLevenshtein('incepton', 'inception'), 1);
      expect(
        LibrarySearchText.damerauLevenshtein('abcdef', 'zzzzzz', maxDistance: 2),
        greaterThan(2),
      );
    });
  });

  group('LibraryRepository enhanced search integration', () {
    late LibraryService service;

    setUp(() {
      service = LibraryService(sqlite3.openInMemory(), startSync: false);
    });

    tearDown(() {
      service.close();
    });

    String addTitle(String title, {int? year}) {
      final id = service.register(
        SourceEntry(ResourceRef('s', '/$title.mp4'), title, isFolder: false),
      );
      addToLibrary(service, id);
      if (year != null) {
        service.db.execute(
          'UPDATE library_display SET year=? WHERE media_id=?',
          [year, id],
        );
      }
      return id;
    }

    List<Object?> searchTitles(String q) => [
      for (final row in service.repository.query(search: q)) row['title'],
    ];

    test('supports pinyin initials, full pinyin, mixed pinyin, and polyphones', () {
      addTitle('星际穿越');
      addTitle('重庆森林');
      addTitle('长安三万里');
      addTitle('乐队的夏天');
      addTitle('绿皮书');
      addTitle('复仇者联盟4');

      // Initials & full pinyin
      expect(searchTitles('xjcy'), ['星际穿越']);
      expect(searchTitles('XJCY'), ['星际穿越']);
      expect(searchTitles('xj'), ['星际穿越']);
      expect(searchTitles('xingji'), ['星际穿越']);
      expect(searchTitles('chuanyue'), ['星际穿越']);
      expect(searchTitles('xingjichuanyue'), ['星际穿越']);

      // Mixed full + initials
      expect(searchTitles('xingjicy'), ['星际穿越']);
      expect(searchTitles('xjchuanyue'), ['星际穿越']);
      expect(searchTitles('xjch'), ['星际穿越']);

      // Polyphones
      expect(searchTitles('chongqing'), ['重庆森林']);
      expect(searchTitles('cqsl'), ['重庆森林']);
      expect(searchTitles('zhongqing'), ['重庆森林']);
      expect(searchTitles('zqsl'), ['重庆森林']);
      expect(searchTitles('changan'), ['长安三万里']);
      expect(searchTitles('caswl'), ['长安三万里']);
      expect(searchTitles('yuedui'), ['乐队的夏天']);
      expect(searchTitles('yd'), ['乐队的夏天']);

      // ü -> v / u
      expect(searchTitles('lvpishu'), ['绿皮书']);
      expect(searchTitles('lupishu'), ['绿皮书']);

      // Mixed Chinese + digits
      expect(searchTitles('fczlm4'), ['复仇者联盟4']);
    });

    test('supports Traditional <-> Simplified Chinese interoperability', () {
      addTitle('星际穿越');
      addTitle('權力的遊戲');
      addTitle('进击的巨人');

      // Traditional query finds Simplified title
      expect(searchTitles('星際穿越'), ['星际穿越']);
      expect(searchTitles('進擊的巨人'), ['进击的巨人']);

      // Simplified query finds Traditional title
      expect(searchTitles('权力的游戏'), ['權力的遊戲']);
      expect(searchTitles('qldyx'), ['權力的遊戲']);
    });

    test('supports diacritics, fullwidth, punctuation, and English typo tolerance', () {
      addTitle('Interstellar');
      addTitle('Inception');
      addTitle('The Matrix');
      addTitle('Amélie');
      addTitle('Spider-Man: No Way Home');

      // Diacritics & fullwidth & punctuation
      expect(searchTitles('amelie'), ['Amélie']);
      expect(searchTitles('AMÉLIE'), ['Amélie']);
      expect(searchTitles('Ｉｎｃｅｐｔｉｏｎ'), ['Inception']);
      expect(searchTitles('spider man'), ['Spider-Man: No Way Home']);
      expect(searchTitles('spiderman'), ['Spider-Man: No Way Home']);

      // English typo tolerance (1-2 edit distance on longer words)
      expect(searchTitles('interstelar'), ['Interstellar']);
      expect(searchTitles('interstllar'), ['Interstellar']);
      expect(searchTitles('incepton'), ['Inception']);
      expect(searchTitles('matirx'), ['The Matrix']);

      // Unrelated query returns empty
      expect(searchTitles('zzzzzzzz'), isEmpty);
    });

    test('supports year and season/episode extraction in queries', () {
      addTitle('星际穿越', year: 2014);
      addTitle('权力的游戏', year: 2011);
      addTitle('2001太空漫游', year: 1968);

      expect(searchTitles('星际穿越 2014'), ['星际穿越']);
      expect(searchTitles('xingji 2014'), ['星际穿越']);
      expect(searchTitles('星际穿越 2020'), isEmpty);
      expect(searchTitles('权力的游戏 S01E02'), ['权力的游戏']);
      expect(searchTitles('权力的游戏 第一季第二集'), ['权力的游戏']);
      expect(searchTitles('2001'), ['2001太空漫游']);
    });

    test('automatically backfills search index for legacy databases', () {
      addTitle('星际穿越');
      addTitle('Interstellar');

      // Simulate an older database before library_search_terms / library_search_v2 existed.
      service.db.execute('DROP TRIGGER IF EXISTS library_search_v2_insert');
      service.db.execute('DROP TRIGGER IF EXISTS library_search_v2_delete');
      service.db.execute('DROP TRIGGER IF EXISTS library_search_v2_update');
      service.db.execute('DROP TRIGGER IF EXISTS library_search_terms_media_delete');
      service.db.execute('DROP TRIGGER IF EXISTS library_search_terms_media_update');
      service.db.execute('DROP TABLE IF EXISTS library_search_v2');
      service.db.execute('DROP TABLE IF EXISTS library_search_terms');

      // Re-initializing should automatically backfill all existing media rows.
      LibraryDatabase.initialize(service.db);

      final count =
          service.db.select('SELECT COUNT(*) AS n FROM library_search_terms').single['n']
              as int;
      expect(count, 2);
      expect(searchTitles('xjcy'), ['星际穿越']);
      expect(searchTitles('星際穿越'), ['星际穿越']);
      expect(searchTitles('interstelar'), ['Interstellar']);
    });

    test('keeps search results accurate after direct SQL title update or delete', () {
      final id = addTitle('旧片名');
      expect(searchTitles('jpm'), ['旧片名']);

      // Direct SQL update bypasses Dart upsert; trigger invalidates old index row
      // and query fallback still finds the updated title immediately.
      service.db.execute('UPDATE media SET title=? WHERE id=?', ['星际穿越', id]);
      expect(searchTitles('jpm'), isEmpty);
      expect(searchTitles('xjcy'), ['星际穿越']);
      expect(searchTitles('xingji'), ['星际穿越']);

      // Deleting a media row cleans up its search index row via trigger.
      service.repository.insertMedia('temp-del', '临时删除测试');
      expect(
        service.db.select(
          'SELECT * FROM library_search_terms WHERE media_id=?',
          ['temp-del'],
        ),
        hasLength(1),
      );
      service.db.execute('DELETE FROM media WHERE id=?', ['temp-del']);
      expect(
        service.db.select(
          'SELECT * FROM library_search_terms WHERE media_id=?',
          ['temp-del'],
        ),
        isEmpty,
      );
    });

    void identify(
      String media,
      String title,
      String? original, {
      String id = '1',
      MediaKind kind = MediaKind.movie,
    }) => service.transaction(
      () => service.metadata.apply(
        media,
        MetadataRecord(
          ref: MetadataRef('tmdb', kind, id),
          fields: {
            'title': title,
            'originalTitle': ?original,
            'kind': kind.name,
          },
        ),
        sourceKey: 'tmdb',
        authority: 100,
        expectedRevision: service.metadata.revision(media),
        operationId: 'identify-$media-$title-$original',
        select: true,
      ),
    );

    // OPENP-507.
    test('finds a translated title by its original title', () {
      identify(addTitle('Sintel.2010'), '寻龙记', 'Sintel');
      identify(addTitle('a'), '你的名字。', '君の名は。', id: '2');
      identify(addTitle('b'), '天使爱美丽', "Le Fabuleux Destin d'Amélie", id: '3');
      identify(addTitle('c'), '潜行者', 'Сталкер', id: '4');
      identify(addTitle('d'), '卧虎藏龙', '臥虎藏龍', id: '5');

      for (final (query, title) in [
        ('寻龙记', '寻龙记'),
        ('尋龍記', '寻龙记'),
        ('xunlongji', '寻龙记'),
        ('xlj', '寻龙记'),
        ('xunlj', '寻龙记'),
        ('Sintel', '寻龙记'),
        ('SINT', '寻龙记'),
        ('si', '寻龙记'),
        ('sintle', '寻龙记'),
        ('sintel 寻龙', '寻龙记'),
        ('君の名は', '你的名字。'),
        ('の名', '你的名字。'),
        ('amelie', '天使爱美丽'),
        ('AMÉLIE destin', '天使爱美丽'),
        ('amleie', '天使爱美丽'),
        ('СТАЛКЕР', '潜行者'),
        ('臥虎藏龍', '卧虎藏龙'),
        ('wohu', '卧虎藏龙'),
      ]) {
        expect(searchTitles(query), [title], reason: query);
      }
      // Nothing matches across the end of one title and the start of the other.
      expect(searchTitles('记sintel'), isEmpty);
    });

    test('shows two files of a film once, and a series by its original name', () {
      for (final file in ['one', 'two']) {
        identify(addTitle(file), '寻龙记', 'Sintel');
      }
      expect(service.repository.query(search: 'sintel'), hasLength(1));

      final episode = addTitle('Dark.S01E01');
      service.transaction(
        () => service.metadata.attachHierarchy(episode, [
          (
            scope: 'series',
            record: MetadataRecord(
              ref: const MetadataRef('tmdb', MediaKind.series, '7'),
              fields: const {
                'title': '暗黑',
                'originalTitle': 'Babylon Berlin',
                'kind': 'series',
              },
            ),
          ),
        ], operationId: 'hierarchy'),
      );
      expect(searchTitles('babylon'), ['暗黑']);
      expect(searchTitles('暗黑'), ['暗黑']);
    });

    test('follows a changed original title without leaving the old one', () {
      final media = addTitle('film');
      identify(media, '寻龙记', 'Sintel');
      identify(media, '寻龙记', 'Durian');
      expect(searchTitles('durian'), ['寻龙记']);
      expect(searchTitles('sintel'), isEmpty);
      expect(
        service.db.select(
          "SELECT 1 FROM library_search_v2 WHERE library_search_v2 MATCH 'sintel'",
        ),
        isEmpty,
      );
    });

    test('indexes original titles of films scanned before this version', () {
      identify(addTitle('film'), '寻龙记', 'Sintel');
      addTitle('Inception');
      // What the former version wrote: the current title only.
      service.db.execute(
        "UPDATE library_search_terms SET norm_title='寻龙记',"
        "pinyin_full='xunlongji',pinyin_initials='xlj' WHERE source_title='寻龙记'",
      );
      service.db.execute(
        "UPDATE library_search_terms SET norm_title='inception' "
        "WHERE source_title='Inception'",
      );
      expect(searchTitles('sintel'), isEmpty);
      LibraryDatabase.initialize(service.db);
      // A search of its own: results of the former one may be cached.
      expect(searchTitles('sinte'), ['寻龙记']);
      expect(searchTitles('xunlongji'), ['寻龙记']);
      expect(searchTitles('inception'), ['Inception']);
      // Opening the library again has nothing left to do.
      expect(LibrarySearchIndex.syncMissing(service.db), 0);
    });

    test('stays fast on a large library (5,000 items)', () {
      service.repository.insertFileSource('fs-perf', 's', '/', 'Perf');
      service.transaction(() {
        for (var i = 0; i < 4997; i++) {
          final id = 'perf-$i';
          final title = i.isEven ? '测试电影第$i部' : 'Sample Movie Title $i';
          service.repository.insertMedia(id, title);
          service.repository.insertResource('r-$i', id, 's', '/$i.mp4', '$i.mp4');
          service.repository.observeResource('fs-perf', 'r-$i', 'b1');
          service.db.execute(
            'INSERT OR IGNORE INTO memberships(media_id,added_at) VALUES (?,?)',
            [id, i],
          );
        }
      });
      addTitle('星际穿越', year: 2014);
      addTitle('重庆森林', year: 1994);
      addTitle('Interstellar', year: 2014);

      final sw = Stopwatch()..start();
      expect(searchTitles('xjcy'), ['星际穿越']);
      expect(searchTitles('xingji'), ['星际穿越']);
      expect(searchTitles('星際穿越'), ['星际穿越']);
      expect(searchTitles('cqsl'), ['重庆森林']);
      expect(searchTitles('interstellar'), ['Interstellar']);
      final indexedMs = sw.elapsedMilliseconds;

      sw.reset();
      expect(searchTitles('interstelar'), ['Interstellar']);
      expect(searchTitles('xingjicy'), ['星际穿越']);
      final fuzzyMs = sw.elapsedMilliseconds;

      // Indexed queries should be well under 500ms total; fuzzy fallback well under 1500ms.
      expect(indexedMs, lessThan(500));
      expect(fuzzyMs, lessThan(1500));
    });
  });
}
