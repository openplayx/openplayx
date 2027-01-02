import 'dart:convert';

import 'package:sqlite3/sqlite3.dart';

import '../../core/models/media_genres.dart';
import '../../core/capabilities/source_capability.dart';
import '../configuration/configuration_database.dart';
import '../sync/sync_store.dart';
import '../metadata/metadata_repository.dart';
import '../metadata/metadata_queue.dart';
import 'library_database.dart';
import 'library_query_worker.dart';
import 'library_search_index.dart';
import 'library_search_text.dart';
import 'library_version_groups.dart';
import 'library_work_executor.dart';
import 'scan_status.dart';
import 'source_visibility.dart';

/// Library persistence. No source connections, widgets or scan traversal live here.
/// Multi-step business operations use [transaction] to commit atomically.

/// Whether media [x] may be shown: the one rule for the poster wall, episode
/// lists and continue watching. Media with files must have
/// - a file that is not hidden: dot files such as macOS `._movie.mp4`
///   sidecars are dropped by scans, but older scans kept some; and
/// - evidence in an enabled file source: every scan records evidence, so
///   files without it were only played by browsing a source or are left over
///   from a deleted file source.
/// Media without files (metadata series and seasons) pass here and are judged
/// by their episodes in [_visibleContainer]. Needs the `enabled_sources(id)`
/// CTE ([_enabledSourcesCte]).
String _visibleMedia(String x) =>
    """(NOT EXISTS (SELECT 1 FROM resources r WHERE r.media_id=$x)
        OR EXISTS (SELECT 1 FROM resources r JOIN evidence e ON e.resource_id=r.id
          WHERE r.media_id=$x AND substr(r.name,1,1)<>'.' AND e.available=1
          AND r.id NOT IN (SELECT id FROM excluded_resources)
          AND e.file_source_id IN (SELECT id FROM enabled_sources)))""";

/// Browsed files have no scan evidence and can still be played directly.
/// A scanned file is unavailable only when every observation confirms absence.
String _availableResource(String x) =>
    '(NOT EXISTS (SELECT 1 FROM evidence e WHERE e.resource_id=$x) '
    'OR EXISTS (SELECT 1 FROM evidence e WHERE e.resource_id=$x AND e.available=1))';

/// The version group of media [x]: media identified as the same movie or the
/// same episode are versions of one title, shown once; any other media is a
/// group of its own. Follows identification, so correcting a match regroups.
String _versionGroup(String x) => LibraryVersionGroups.key(x);

String _isMoviePart(String media) =>
    "EXISTS (SELECT 1 FROM source_media sm WHERE sm.media_id=$media AND sm.kind='${SourceMediaInfo.moviePartKind}')";

/// The media directly under the media IDs selected by [parents]: grouped by
/// metadata, or by a media server's own hierarchy (Jellyfin, Emby, Plex).
String _childrenOf(String parents) =>
    '''SELECT child_id FROM metadata_relations WHERE parent_id IN ($parents)
      UNION ALL SELECT sc.media_id FROM source_media sp JOIN source_media sc
        ON sc.source=sp.source AND sc.parent_key=sp.source_key WHERE sp.media_id IN ($parents)''';

/// SQL condition for media `m`: false for containers (series, seasons) none
/// of whose descendants passes [_visibleMedia], when
/// - some descendants have files. Disabled or deleted file sources hide
///   their series this way, and a series that metadata grouping built only
///   from hidden sidecars does not show up as a duplicate of the real one; or
/// - the container itself was found by scans (media servers list series and
///   seasons as items), but by no enabled file source.
final _visibleContainer = () {
  final children = _childrenOf('SELECT m.id');
  final descendants = '$children UNION ALL ${_childrenOf(children)}';
  return """(EXISTS (SELECT 1 FROM resources r WHERE r.media_id=m.id AND substr(r.name,1,1)<>'.')
        OR EXISTS (SELECT 1 FROM resources d WHERE d.media_id IN ($descendants) AND ${_visibleMedia('d.media_id')})
        OR (NOT EXISTS (SELECT 1 FROM resources d WHERE d.media_id IN ($descendants))
          AND (NOT EXISTS (SELECT 1 FROM media_evidence me WHERE me.media_id=m.id)
            OR EXISTS (SELECT 1 FROM media_evidence me WHERE me.media_id=m.id AND me.file_source_id IN (SELECT id FROM enabled_sources)))))""";
}();

/// SQL condition for the media bound five times as `?`: a series or season
/// left with no children, files, evidence or server items.
const _emptyContainer =
    '''NOT EXISTS (SELECT 1 FROM metadata_relations WHERE parent_id=?)
  AND NOT EXISTS (SELECT 1 FROM resources WHERE media_id=?)
  AND NOT EXISTS (SELECT 1 FROM media_evidence WHERE media_id=?)
  AND NOT EXISTS (SELECT 1 FROM source_media WHERE media_id=?)
  AND EXISTS (SELECT 1 FROM media WHERE id=?)''';

class LibraryRepository {
  String get _sourceVisibility =>
      SourceVisibility.predicate(configuration, activeAccount, 'r');

  /// Binds enabled scope IDs; Space rules filter indexed resources in the same view.
  String get _enabledSourcesCte =>
      'enabled_sources(id) AS (SELECT value FROM json_each(?)), '
      'excluded_resources(id) AS (SELECT r.id FROM resources r WHERE NOT ($_sourceVisibility))';

  Set<String> Function()? sharedHidden;
  String _visibleMedia(String column) {
    final hidden = sharedHidden?.call() ?? <String>{};
    final excluded = hidden.isEmpty
        ? '1'
        : "$column NOT IN (${hidden.map((v) => "'${v.replaceAll("'", "''")}'").join(',')})";
    return "($excluded AND (NOT EXISTS (SELECT 1 FROM resources r WHERE r.media_id=$column) OR EXISTS (SELECT 1 FROM resources r JOIN evidence e ON e.resource_id=r.id WHERE r.media_id=$column AND substr(r.name,1,1)<>'.' AND e.available=1 AND r.id NOT IN (SELECT id FROM excluded_resources) AND e.file_source_id IN (SELECT id FROM enabled_sources))))";
  }

  LibraryRepository(
    this.db, {
    Database? configuration,
    bool recoverInterrupted = true,
    bool initialize = true,
    void Function()? onChanged,
  }) : configuration = configuration ?? sqlite3.openInMemory() {
    LibraryDatabase.registerFunctions(db);
    if (initialize) {
      ConfigurationDatabase.initialize(this.configuration);
      LibraryDatabase.initialize(db, recoverInterrupted: recoverInterrupted);
    }
    metadata = MetadataRepository(
      db,
      configuration: this.configuration,
      onChanged: onChanged,
    );
  }

  /// Read-only worker connections use the already migrated schema.
  LibraryRepository.reader(this.db, this.configuration) {
    LibraryDatabase.registerFunctions(db);
    metadata = MetadataRepository(db, configuration: configuration);
  }
  List<String>? enabledSnapshot;
  LibraryQueryWorker? _queryWorker;
  LibraryWorkExecutor? _workExecutor;
  LibraryWorkExecutor? get workExecutor => _workExecutor;
  set workExecutor(LibraryWorkExecutor? value) => _workExecutor = value;

  String get databasePath =>
      db.select('PRAGMA database_list').first['file'] as String;

  bool get backgroundQueries =>
      db.select('PRAGMA database_list').first['file'] != '' &&
      configuration.select('PRAGMA database_list').first['file'] != '';

  int get listingRevision =>
      db
              .select(
                "SELECT revision FROM library_revision WHERE domain='listing'",
              )
              .single['revision']
          as int;

  String get listingVisibility => jsonEncode([
    enabledFileSourceIds(),
    (sharedHidden?.call() ?? <String>{}).toList()..sort(),
    activeAccount,
    _sourceVisibility,
  ]);

  int get configurationVersion =>
      configuration.select('PRAGMA data_version').single.values.single as int;

  Future<List<Map<String, Object?>>> queryAsync({
    String? contentType,
    String search = '',
    String? genre,
    int? year,
    int? age,
    int? score,
    bool? watched,
    bool topLevel = false,
    Set<String>? onlyGroups,
    bool includeTotal = true,
    int offset = 0,
    int limit = 40,
  }) async {
    final libraryPath =
        db.select('PRAGMA database_list').first['file'] as String;
    final configPath =
        configuration.select('PRAGMA database_list').first['file'] as String;
    if (libraryPath.isEmpty || configPath.isEmpty) {
      return [
        for (final row in query(
          contentType: contentType,
          search: search,
          genre: genre,
          year: year,
          age: age,
          score: score,
          watched: watched,
          topLevel: topLevel,
          onlyGroups: onlyGroups,
          includeTotal: includeTotal,
          offset: offset,
          limit: limit,
        ))
          Map<String, Object?>.from(row),
      ];
    }
    final worker = _queryWorker ??= LibraryQueryWorker(libraryPath, configPath);
    final capturedAccount = activeAccount;
    final progressOwner = ConfigurationDatabase.progressOwner(configuration);
    final rows = await worker.query({
      'contentType': contentType,
      'search': search,
      'genre': genre,
      'year': year,
      'age': age,
      'score': score,
      'watched': watched,
      'topLevel': topLevel,
      'onlyGroups': onlyGroups?.toList(),
      'includeTotal': includeTotal,
      'offset': offset,
      'limit': limit,
      'enabled': enabledFileSourceIds(),
      'hidden': (sharedHidden?.call() ?? <String>{}).toList(),
    });
    return capturedAccount == activeAccount &&
            (watched == null ||
                progressOwner ==
                    ConfigurationDatabase.progressOwner(configuration))
        ? rows
        : [];
  }

  Future<List<Map<String, Object?>>> homeDataAsync(
    String operation, {
    int offset = 0,
    int limit = 200,
  }) async {
    if (!backgroundQueries) {
      if (operation == 'resume')
        return [
          for (final r in continueWatching(limit, offset))
            Map<String, Object?>.from(r),
        ];
      if (operation == 'facets') return browseFacets();
      return [
        for (final row in fileSources())
          {
            'id': row['id'],
            'count': row['status'] == ScanStatus.scanning
                ? scannedMediaCount(row['id'] as String).first['n']
                : fileSourceMediaCount(row['id'] as String),
          },
      ];
    }
    final worker = _queryWorker ??= LibraryQueryWorker(
      databasePath,
      configuration.select('PRAGMA database_list').first['file'] as String,
    );
    final owner = activeAccount,
        progressOwner = ConfigurationDatabase.progressOwner(configuration);
    final rows = await worker.query({
      'operation': operation,
      'offset': offset,
      'limit': limit,
      'enabled': enabledFileSourceIds(),
      'hidden': (sharedHidden?.call() ?? <String>{}).toList(),
    });
    return owner == activeAccount &&
            progressOwner == ConfigurationDatabase.progressOwner(configuration)
        ? rows
        : [];
  }

  final Database db;

  /// `configuration.sqlite3` (in memory when none is given, e.g. in tests).
  final Database configuration;
  bool Function(String id)? connectionVisible;

  /// Enforce persisted account ownership even before SourceManager finishes
  /// loading. Otherwise the first home frame could expose a signed-out scope.
  bool connectionVisibleToAccount(String id) {
    if (connectionVisible?.call(id) == false) return false;
    final row = configuration.select(
      'SELECT config_json,owner FROM plugin_instance_configs WHERE instance_id=?',
      [id],
    ).firstOrNull;
    if (row == null) return true;
    if (row['owner'] != activeAccount) return false;
    try {
      final config = jsonDecode(row['config_json'] as String) as Map;
      final remote = config['remote'];
      final owner = remote is Map ? remote['accountId'] : null;
      if (owner == null) return true;
      return ConfigurationDatabase.remoteSpaceId(configuration) == owner;
    } catch (_) {
      return false;
    }
  }

  /// The data partition progress and subtitle choices belong to: the
  /// signed-in Space, or [ConfigurationDatabase.localOwner] without one.
  String get activeAccount => ConfigurationDatabase.dataOwner(configuration);

  String get progressRelation {
    final escaped = ConfigurationDatabase.progressOwner(configuration)
        .replaceAll("'", "''");
    return "(SELECT resource_id,session,position,duration,updated_at,completed FROM account_progress WHERE account_id='$escaped')";
  }

  late final MetadataRepository metadata;
  T transaction<T>(T Function() action) =>
      LibraryDatabase.transaction(db, action);
  ({int done, int total}) metadataProgress() => MetadataQueue(db).progress;
  ({int done, int total}) metadataProgressFor(String fileSource) =>
      MetadataQueue(db).progressFor(fileSource);
  int prioritizeMetadata(List<String> ids) => MetadataQueue(db).boost(ids);
  void queueMetadata(String media, {bool refresh = false}) =>
      MetadataQueue.observe(db, media, refresh: refresh);

  final _queryTotals = <String, int>{};
  final _queryCursors = <String, List<Object?>>{};
  final _queryFuzzy = <String, bool>{};

  /// [MediaAgeRating] group of the projected metadata [fields].
  static String _ageGroup(String fields) =>
      "age_group(json_extract($fields,'\$.certification'))";

  /// [MediaScore.groupOf] the score posters show for [fields].
  static String _scoreGroup(String fields) =>
      "score_group(json_extract($fields,'\$.ratings'))";

  /// The `visible` CTE (and those it needs) behind [query], with its
  /// parameters: every visible media matching the filters, versions included.
  (String, List<Object?>) _visibleTitles({
    String search = '',
    ParsedSearchQuery? parsedSearch,
    bool fuzzySearch = false,
    bool searchIndexComplete = true,
    String? source,
    String? contentType,
    String? genre,
    int? year,
    int? age,
    int? score,
    bool? watched,
    bool topLevel = false,
  }) {
    final parsed = search.isEmpty
        ? null
        : (parsedSearch ?? ParsedSearchQuery.parse(search));
    final useEnhancedSearch = parsed != null && !parsed.isEmpty;
    final ftsExpr = useEnhancedSearch && !fuzzySearch && searchIndexComplete
        ? parsed.ftsMatchExpression
        : null;
    final cte =
        '''WITH RECURSIVE $_enabledSourcesCte${watched == null ? '' : ', $_watchedCte'}, visible AS NOT MATERIALIZED (
      SELECT m.media_id AS id,m.title,m.added_at,m.version_group,m.fields AS metadata_fields
      FROM library_display m
      ${useEnhancedSearch ? 'LEFT JOIN library_search_terms st ON st.media_id=m.media_id' : ''}
      WHERE ${search.isEmpty
            ? '1'
            : useEnhancedSearch
            ? 'search_match(m.title,st.norm_title,st.pinyin_full,st.pinyin_initials,m.year,?,?)=1'
            : 'instr(unicode_lower(m.title),?)>0'}
      ${ftsExpr == null ? '' : 'AND m.media_id IN (SELECT t.media_id FROM library_search_v2 JOIN library_search_terms t ON t.rowid=library_search_v2.rowid WHERE library_search_v2 MATCH ?)'}
      AND ${_visibleMedia('m.media_id')}
      AND ${_visibleContainer.replaceAll('m.id', 'm.media_id')}
      ${topLevel ? "AND NOT ${_isMoviePart('m.media_id')}" : ''}
      AND (?<>'' OR ? IS NOT NULL OR ? IS NOT NULL OR NOT EXISTS (SELECT 1 FROM source_media child JOIN source_media parent ON child.source=parent.source AND child.parent_key=parent.source_key JOIN memberships pm ON pm.media_id=parent.media_id WHERE child.media_id=m.media_id))
      AND (?<>'' OR ? IS NOT NULL OR ? IS NOT NULL OR NOT EXISTS (SELECT 1 FROM metadata_relations mr JOIN memberships pm ON pm.media_id=mr.parent_id WHERE mr.child_id=m.media_id))
      AND (? IS NULL OR EXISTS (SELECT 1 FROM source_media sm WHERE sm.media_id=m.media_id AND sm.source=?) OR EXISTS (SELECT 1 FROM resources r JOIN resource_locators l ON l.resource_id=r.id WHERE r.media_id=m.media_id AND l.source=?))
      ${contentType == null ? '' : 'AND m.kind=?'}
      ${year == null ? '' : 'AND m.year=?'}
      ${genre == null ? '' : "AND EXISTS (SELECT 1 FROM json_each(m.fields,'\$.genres') g WHERE unicode_lower(trim(g.value)) IN (SELECT value FROM json_each(?)))"}
      ${age == null ? '' : 'AND ${_ageGroup('m.fields')}=?'}
      ${score == null ? '' : 'AND ${_scoreGroup('m.fields')}=?'}
      ${watched == null ? '' : 'AND ${watched ? '' : 'NOT '}(m.media_id IN (SELECT id FROM played) AND m.media_id NOT IN (SELECT id FROM pending))'})''';
    final parameters = <Object?>[
      jsonEncode(enabledFileSourceIds()),
      if (useEnhancedSearch) ...[
        search,
        fuzzySearch ? 1 : 0,
      ] else if (search.isNotEmpty)
        search.toLowerCase(),
      ?ftsExpr,
      for (var i = 0; i < 2; i++) ...[
        search,
        contentType,
        topLevel ? null : year,
      ],
      source,
      source,
      source,
      ?contentType,
      ?year,
      if (genre != null) jsonEncode(MediaGenres.namesOf(genre).toList()),
      ?age,
      ?score,
    ];
    return (cte, parameters);
  }

  /// `played` and `pending`: titles with a file watched to the end, and
  /// titles with one that is not, each including the seasons and series above
  /// it. A title is watched when it is played and nothing in it is pending.
  /// Watching one version of a movie or an episode covers its other versions.
  String get _watchedCte {
    final group =
        "CASE WHEN ${_isMoviePart('d.media_id')} THEN d.media_id ELSE d.version_group END";
    String withParents(String name, String condition) =>
        '''$name(id) AS (
      SELECT d.media_id FROM library_display d
      WHERE EXISTS (SELECT 1 FROM resources r WHERE r.media_id=d.media_id)
        AND ${_visibleMedia('d.media_id')}
        AND $group $condition (SELECT version_group FROM completed)
      UNION SELECT mr.parent_id FROM $name JOIN metadata_relations mr ON mr.child_id=$name.id
        WHERE mr.parent_id NOT IN (SELECT id FROM multipart_movies)
      UNION SELECT parent.media_id FROM $name JOIN source_media child ON child.media_id=$name.id
        JOIN source_media parent ON parent.source=child.source AND parent.source_key=child.parent_key
        WHERE child.kind='${SourceMediaInfo.moviePartKind}'
           OR parent.media_id NOT IN (SELECT id FROM multipart_movies))''';
    return '''multipart_movies(id) AS MATERIALIZED (
      SELECT parent.media_id FROM source_media part JOIN source_media parent
        ON parent.source=part.source AND parent.source_key=part.parent_key
      WHERE part.kind='${SourceMediaInfo.moviePartKind}' AND ${_visibleMedia('part.media_id')}),
      completed(version_group) AS MATERIALIZED (
      SELECT $group FROM $progressRelation p
      JOIN resources r ON r.id=p.resource_id
      JOIN library_display d ON d.media_id=r.media_id WHERE p.completed=1),
      ${withParents('played', 'IN')},
      ${withParents('pending', 'NOT IN')}''';
  }

  /// Whether [media] passes the watched filter, see [_watchedCte]: everything
  /// shown below it is finished in one of its versions.
  bool isWatched(String media) {
    String finished(String condition) =>
        'EXISTS (SELECT 1 FROM library_display o JOIN resources r ON r.media_id=o.media_id '
        'JOIN $progressRelation p ON p.resource_id=r.id WHERE $condition AND p.completed=1)';
    final rows = db.select(
      '''WITH RECURSIVE $_enabledSourcesCte, multipart_movies(id) AS MATERIALIZED (
      SELECT parent.media_id FROM source_media part JOIN source_media parent
        ON parent.source=part.source AND parent.source_key=part.parent_key
      WHERE part.kind='${SourceMediaInfo.moviePartKind}' AND ${_visibleMedia('part.media_id')}),
      tree(id) AS (SELECT ?
      UNION SELECT mr.child_id FROM tree JOIN metadata_relations mr ON mr.parent_id=tree.id
        WHERE mr.parent_id NOT IN (SELECT id FROM multipart_movies)
      UNION SELECT child.media_id FROM tree JOIN source_media parent ON parent.media_id=tree.id
        JOIN source_media child ON child.source=parent.source AND child.parent_key=parent.source_key
        WHERE child.kind='${SourceMediaInfo.moviePartKind}'
           OR parent.media_id NOT IN (SELECT id FROM multipart_movies))
      SELECT COUNT(*) AS n,SUM(${finished('o.media_id=d.media_id')}
        OR (NOT ${_isMoviePart('d.media_id')}
          AND ${finished("o.version_group=d.version_group AND NOT ${_isMoviePart('o.media_id')}")})) AS finished
      FROM tree JOIN library_display d ON d.media_id=tree.id
      WHERE EXISTS (SELECT 1 FROM resources r WHERE r.media_id=d.media_id)
        AND ${_visibleMedia('d.media_id')}''',
      [jsonEncode(enabledFileSourceIds()), media],
    );
    final row = rows.first;
    return row['n'] != 0 && row['n'] == row['finished'];
  }

  /// Where the file [resource] was found, null when it is unknown.
  ResourceRef? locatorOf(String resource) {
    final row = db.select('SELECT source,item FROM resources WHERE id=?', [
      resource,
    ]).firstOrNull;
    return row == null
        ? null
        : ResourceRef(row['source'] as String, row['item'] as String);
  }

  /// What the library can be browsed by, as `{facet, value, label, count}`
  /// rows; only choices that lead to a title. Counts match [query].
  List<Map<String, Object?>> browseFacets() {
    int total({String? contentType, bool? watched}) =>
        query(
              contentType: contentType,
              watched: watched,
              limit: 1,
            ).firstOrNull?['total']
            as int? ??
        0;
    final genres = <String, Set<String>>{}, years = <int, Set<String>>{};
    final ages = <int, Set<String>>{}, scores = <int, Set<String>>{};
    final labels = <String, String>{};
    final (cte, parameters) = _visibleTitles();
    for (final row in db.select(
      '''$cte SELECT v.version_group,d.year,json_extract(d.fields,'\$.genres') AS genres,
        ${_ageGroup('d.fields')} AS age,${_scoreGroup('d.fields')} AS score
      FROM visible v JOIN library_display d ON d.media_id=v.id''',
      parameters,
    )) {
      final group = row['version_group'] as String;
      if (row['year'] case final int year) (years[year] ??= {}).add(group);
      if (row['age'] case final int age) (ages[age] ??= {}).add(group);
      if (row['score'] case final int score) {
        (scores[score] ??= {}).add(group);
      }
      final raw = row['genres'];
      if (raw is! String || raw.isEmpty) continue;
      for (final name
          in raw.startsWith('[') ? jsonDecode(raw) as List : [raw]) {
        if (name is! String || name.trim().isEmpty) continue;
        final key = MediaGenres.keyOf(name);
        labels[key] ??= name.trim();
        (genres[key] ??= {}).add(group);
      }
    }
    final byCount = genres.entries.toList()
      ..sort((a, b) {
        final order = b.value.length.compareTo(a.value.length);
        return order != 0 ? order : a.key.compareTo(b.key);
      });
    return [
      for (final (value, count) in [
        ('all', total()),
        ('movie', total(contentType: 'movie')),
        ('series', total(contentType: 'series')),
        ('unwatched', total(watched: false)),
      ])
        if (count > 0) {'facet': 'title', 'value': value, 'count': count},
      for (final MapEntry(:key, :value) in byCount)
        {
          'facet': 'genre',
          'value': key,
          'label': labels[key],
          'count': value.length,
        },
      for (final year in years.keys.toList()..sort((a, b) => b.compareTo(a)))
        {'facet': 'year', 'value': year, 'count': years[year]!.length},
      for (final score in scores.keys.toList()..sort((a, b) => b.compareTo(a)))
        {'facet': 'score', 'value': score, 'count': scores[score]!.length},
      for (final age in ages.keys.toList()..sort())
        {'facet': 'age', 'value': age, 'count': ages[age]!.length},
    ];
  }

  /// [genre] is a [MediaGenres] key, [age] a [MediaAgeRating] group and
  /// [score] a [_scoreGroup]. [topLevel] keeps episodes under their
  /// series, which a [year] otherwise lists on their own.
  List<Row> query({
    String search = '',
    String? source,
    String? contentType,
    String? genre,
    int? year,
    int? age,
    int? score,
    bool? watched,
    bool topLevel = false,
    Set<String>? onlyGroups,
    bool includeTotal = true,
    int offset = 0,
    int limit = 40,
  }) {
    final enabled = jsonEncode(enabledFileSourceIds());
    final hidden = sharedHidden?.call() ?? <String>{};
    final revision = db.select(
      'SELECT revision FROM library_revision WHERE domain=?',
      [
        search.isEmpty && genre == null && age == null && score == null
            ? 'listing_structure'
            : 'listing',
      ],
    ).single['revision'];
    final progressRevision = watched == null
        ? null
        : db
              .select(
                "SELECT revision FROM library_revision WHERE domain='progress'",
              )
              .single['revision'];
    final key = jsonEncode([
      revision,
      progressRevision,
      enabled,
      hidden.toList()..sort(),
      activeAccount,
      _sourceVisibility,
      search,
      source,
      contentType,
      genre,
      year,
      age,
      score,
      watched,
      topLevel,
      onlyGroups?.toList(),
    ]);
    final parsedSearch = search.isEmpty
        ? null
        : ParsedSearchQuery.parse(search);
    final searchIndexComplete =
        parsedSearch != null &&
        !parsedSearch.isEmpty &&
        parsedSearch.ftsMatchExpression != null &&
        LibrarySearchIndex.isComplete(db);

    // The representative is the earliest visible matching member of its group.
    // NOT MATERIALIZED lets SQLite use group and sort indexes before LIMIT.
    const representatives =
        "SELECT v.*,1 AS version_rank FROM visible v WHERE NOT EXISTS (SELECT 1 FROM visible earlier WHERE earlier.version_group=v.version_group AND (earlier.added_at<v.added_at OR (earlier.added_at=v.added_at AND earlier.id<v.id)))";

    var useFuzzy = _queryFuzzy[key] ?? false;
    var (cte, parameters) = _visibleTitles(
      search: search,
      parsedSearch: parsedSearch,
      fuzzySearch: useFuzzy,
      searchIndexComplete: searchIndexComplete,
      source: source,
      contentType: contentType,
      genre: genre,
      year: year,
      age: age,
      score: score,
      watched: watched,
      topLevel: topLevel,
    );

    var total = includeTotal ? _queryTotals[key] : 0;
    if (total == null) {
      total =
          db
                  .select(
                    '$cte SELECT COUNT(*) AS n FROM ($representatives)',
                    parameters,
                  )
                  .single['n']
              as int;
      if (total == 0 &&
          !useFuzzy &&
          parsedSearch != null &&
          parsedSearch.supportsFuzzyFallback) {
        useFuzzy = true;
        final fallback = _visibleTitles(
          search: search,
          parsedSearch: parsedSearch,
          fuzzySearch: true,
          searchIndexComplete: searchIndexComplete,
          source: source,
          contentType: contentType,
          genre: genre,
          year: year,
          age: age,
          score: score,
          watched: watched,
          topLevel: topLevel,
        );
        cte = fallback.$1;
        parameters = fallback.$2;
        total =
            db
                    .select(
                      '$cte SELECT COUNT(*) AS n FROM ($representatives)',
                      parameters,
                    )
                    .single['n']
                as int;
      }
      if (_queryTotals.length >= 32) {
        _queryTotals.clear();
        _queryFuzzy.clear();
      }
      _queryTotals[key] = total;
      if (useFuzzy) _queryFuzzy[key] = true;
    }
    final cursor = offset == 0 ? null : _queryCursors['$key:$offset'];
    var rows = db.select(
      '''$cte SELECT page.*,? AS total,
      (SELECT descriptor FROM artwork_selections WHERE media_id=page.id AND type='poster') AS poster_artwork,
      (SELECT descriptor FROM artwork_selections WHERE media_id=page.id AND type='thumbnail') AS thumbnail_artwork,
      (SELECT descriptor FROM artwork_selections WHERE media_id=page.id AND type='backdrop') AS backdrop_artwork
      FROM ($representatives) page
      WHERE 1 ${onlyGroups == null ? '' : 'AND version_group IN (SELECT value FROM json_each(?))'}
      ${cursor == null ? '' : 'AND (added_at<? OR (added_at=? AND id>?))'}
      ORDER BY added_at DESC,id LIMIT ? OFFSET ?''',
      [
        ...parameters,
        total,
        if (onlyGroups != null) jsonEncode(onlyGroups.toList()),
        if (cursor != null) ...[cursor[0], cursor[0], cursor[1]],
        limit,
        cursor == null ? offset : 0,
      ],
    );
    if (!includeTotal &&
        rows.isEmpty &&
        offset == 0 &&
        !useFuzzy &&
        parsedSearch != null &&
        parsedSearch.supportsFuzzyFallback) {
      useFuzzy = true;
      if (_queryFuzzy.length >= 32) _queryFuzzy.clear();
      _queryFuzzy[key] = true;
      final fallback = _visibleTitles(
        search: search,
        parsedSearch: parsedSearch,
        fuzzySearch: true,
        searchIndexComplete: searchIndexComplete,
        source: source,
        contentType: contentType,
        genre: genre,
        year: year,
        age: age,
        score: score,
        watched: watched,
        topLevel: topLevel,
      );
      rows = db.select(
        '''${fallback.$1} SELECT page.*,0 AS total,
        (SELECT descriptor FROM artwork_selections WHERE media_id=page.id AND type='poster') AS poster_artwork,
        (SELECT descriptor FROM artwork_selections WHERE media_id=page.id AND type='thumbnail') AS thumbnail_artwork,
        (SELECT descriptor FROM artwork_selections WHERE media_id=page.id AND type='backdrop') AS backdrop_artwork
        FROM ($representatives) page
        WHERE 1 ${onlyGroups == null ? '' : 'AND version_group IN (SELECT value FROM json_each(?))'}
        ORDER BY added_at DESC,id LIMIT ? OFFSET 0''',
        [
          ...fallback.$2,
          if (onlyGroups != null) jsonEncode(onlyGroups.toList()),
          limit,
        ],
      );
    }
    if (rows.isNotEmpty) {
      if (_queryCursors.length >= 512)
        _queryCursors.remove(_queryCursors.keys.first);
      _queryCursors['$key:${offset + rows.length}'] = [
        rows.last['added_at'],
        rows.last['id'],
      ];
    }
    return rows;
  }

  Set<String> affectedListingIds(Set<String> ids) {
    final result = {...ids};
    var frontier = ids;
    for (var depth = 0; depth < 2 && frontier.isNotEmpty; depth++) {
      final encoded = jsonEncode(frontier.toList());
      final parents = <String>{
        for (final row in db.select(
          'SELECT parent_id AS id FROM metadata_relations WHERE child_id IN (SELECT value FROM json_each(?))',
          [encoded],
        ))
          row['id'] as String,
        for (final row in db.select(
          'SELECT p.media_id AS id FROM source_media c JOIN source_media p ON p.source=c.source AND p.source_key=c.parent_key WHERE c.media_id IN (SELECT value FROM json_each(?))',
          [encoded],
        ))
          row['id'] as String,
      };
      frontier = parents.difference(result);
      result.addAll(frontier);
    }
    return result;
  }

  Set<String> groupKeys(Set<String> ids) => db
      .select(
        "SELECT ${_versionGroup('m.id')} AS version_group FROM media m WHERE m.id IN (SELECT value FROM json_each(?))",
        [jsonEncode(ids.toList())],
      )
      .map((r) => r['version_group'] as String)
      .toSet();

  /// Bounded invalidation lookup. Structural changes require re-filtering and
  /// regrouping; fields/artwork of an existing card can be patched directly.
  ({bool structural, Set<String> ids}) listingChangesSince(int revision) {
    final changes = db.select(
      'SELECT * FROM library_changes WHERE revision>? LIMIT 201',
      [revision],
    );
    return (
      structural:
          changes.length > 200 ||
          changes.any((r) => (r['structural_revision'] as int) > revision),
      ids: changes.map((r) => r['media_id'] as String).toSet(),
    );
  }

  List<Row> tileSnapshots(Set<String> ids) => db.select(
    """SELECT m.media_id AS id,m.title,m.fields AS metadata_fields,
    (SELECT descriptor FROM artwork_selections WHERE media_id=m.media_id AND type='poster') AS poster_artwork,
    (SELECT descriptor FROM artwork_selections WHERE media_id=m.media_id AND type='thumbnail') AS thumbnail_artwork,
    (SELECT descriptor FROM artwork_selections WHERE media_id=m.media_id AND type='backdrop') AS backdrop_artwork
    FROM library_display m WHERE m.media_id IN (SELECT value FROM json_each(?))""",
    [jsonEncode(ids.toList())],
  );

  int get progressRevision =>
      db
              .select(
                "SELECT revision FROM library_revision WHERE domain='progress'",
              )
              .single['revision']
          as int;

  int get dataVersion =>
      db.select('PRAGMA data_version').single.values.single as int;

  /// Only files observed in explicitly shared, currently enabled scopes.
  /// Re-evaluated on every Web request, including existing playback sessions.
  /// The locator must belong to the observing scope's connection, so an
  /// alternative locator cannot bypass account or source visibility.
  List<Row> webResources(
    Set<String> shared, {
    String? resource,
    String search = '',
    int offset = 0,
    int limit = 48,
  }) {
    final folded = search.toLowerCase();
    final enabled = enabledFileSourceIds().toSet();
    final scopes = [
      for (final f in fileSources())
        if (shared.contains(f['id']) && enabled.contains(f['id']))
          {'id': f['id'], 'source': f['source']},
    ];
    if (resource != null) {
      return db.select(
        """WITH shared AS (SELECT json_extract(value,'\$.id') AS id,json_extract(value,'\$.source') AS source FROM json_each(?))
        SELECT r.id,r.media_id,r.name,r.size,l.source,l.item,m.title,1 AS rank
        FROM resources r JOIN media m ON m.id=r.media_id JOIN memberships ms ON ms.media_id=m.id
        JOIN resource_locators l ON l.resource_id=r.id
        WHERE r.id=? AND ($_sourceVisibility) AND substr(r.name,1,1)<>'.'
        AND EXISTS (SELECT 1 FROM evidence e JOIN shared s ON s.id=e.file_source_id AND s.source=l.source WHERE e.resource_id=r.id AND e.available=1)
        AND (?='' OR instr(unicode_lower(m.title),?)>0 OR instr(unicode_lower(r.name),?)>0)
        ORDER BY l.source,l.item LIMIT ? OFFSET ?""",
        [
          jsonEncode(scopes),
          resource,
          folded,
          folded,
          folded,
          limit.clamp(0, 1),
          offset,
        ],
      );
    }
    return db.select(
      '''WITH shared AS (
        SELECT json_extract(value,'\$.id') AS id,
          json_extract(value,'\$.source') AS source FROM json_each(?)
      ), files AS (
        SELECT r.id,r.media_id,r.name,r.size,l.source,l.item,m.title,
          ROW_NUMBER() OVER(PARTITION BY r.id ORDER BY l.source,l.item) AS rank
        FROM resources r JOIN media m ON m.id=r.media_id
        JOIN memberships ms ON ms.media_id=m.id
        JOIN resource_locators l ON l.resource_id=r.id
        WHERE substr(r.name,1,1)<>'.' AND ($_sourceVisibility)
          AND EXISTS (SELECT 1 FROM evidence e JOIN shared s
            ON s.id=e.file_source_id AND s.source=l.source
            WHERE e.resource_id=r.id AND e.available=1)
          AND (? IS NULL OR r.id=?)
          AND (?='' OR instr(unicode_lower(m.title),?)>0 OR instr(unicode_lower(r.name),?)>0)
      ) SELECT * FROM files WHERE rank=1 ORDER BY title,id LIMIT ? OFFSET ?''',
      [
        jsonEncode(scopes),
        resource,
        resource,
        folded,
        folded,
        folded,
        limit,
        offset,
      ],
    );
  }

  void closeQueries() {
    _queryWorker?.close();
    _queryWorker = null;
  }

  void close() {
    closeQueries();
    _workExecutor?.close();
    db.close();
    configuration.close();
  }

  // ---- File sources: configuration in `file_sources` (configuration.sqlite3),
  // scan state in `file_source_state` (this database).

  static Map<String, Object?> _fileSource(Row config, Row? state) => {
    'id': config['id'],
    'source': config['source_id'],
    'root': config['root'],
    'root_trail': config['root_trail'],
    'name': _readableName(config['name'] as String?),
    'enabled': config['enabled'],
    'status': state?['status'] ?? ScanStatus.pending,
    'error': state?['error'],
  };

  /// Cloud drives used to be saved under a label ending in their internal
  /// address (`OneDrive · onedrive://account`): such a name counts as none.
  static String? _readableName(String? name) =>
      name != null && _cloudAddress.hasMatch(name) ? null : name;
  static final _cloudAddress = RegExp(
    r'\b(googledrive|onedrive|dropbox)://account$',
  );

  /// Every file source with its scan state, oldest first.
  List<Map<String, Object?>> fileSources() {
    final states = {
      for (final r in db.select('SELECT * FROM file_source_state'))
        r['file_source_id'] as String: r,
    };
    // A file source belongs to its connection's data partition.
    return [
      for (final c in configuration.select(
        'SELECT f.* FROM file_sources f WHERE NOT EXISTS (SELECT 1 FROM plugin_instance_configs c '
        'WHERE c.instance_id=f.source_id AND c.owner<>?) ORDER BY created, id',
        [activeAccount],
      ))
        if (!(c['id'] as String).startsWith('sync:') ||
            (c['id'] as String).startsWith('sync:$activeAccount:'))
          _fileSource(c, states[c['id']]),
    ];
  }

  Map<String, Object?>? fileSource(String id) {
    final config = configuration.select(
      'SELECT * FROM file_sources WHERE id=?',
      [id],
    ).firstOrNull;
    if (config == null) return null;
    return _fileSource(
      config,
      db.select('SELECT * FROM file_source_state WHERE file_source_id=?', [
        id,
      ]).firstOrNull,
    );
  }

  bool fileSourceExists(String id) => configuration.select(
    'SELECT 1 FROM file_sources WHERE id=?',
    [id],
  ).isNotEmpty;

  /// File sources that are enabled and whose connection is not disabled.
  List<String> enabledFileSourceIds() =>
      enabledSnapshot ?? _enabledFileSourceIds();

  List<String> _enabledFileSourceIds() => [
    for (final r in configuration.select(
      'SELECT id,source_id FROM file_sources f WHERE enabled=1 '
      'AND NOT EXISTS (SELECT 1 FROM plugin_instance_configs c '
      'WHERE c.instance_id=f.source_id AND c.enabled_desired=0)',
    ))
      if (connectionVisibleToAccount(r['source_id'] as String) &&
          (!(r['id'] as String).startsWith('sync:') ||
              (r['id'] as String).startsWith('sync:$activeAccount:')))
        r['id'] as String,
  ];

  void insertFileSource(
    String id,
    String source,
    String? root,
    String? name, {
    String? rootTrail,
  }) => configuration.execute(
    'INSERT INTO file_sources(id,source_id,root,name,created,root_trail) VALUES (?,?,?,?,?,?)',
    [id, source, root, name, DateTime.now().microsecondsSinceEpoch, rootTrail],
  );

  void setFileSourceEnabled(String id, bool enabled) => configuration.execute(
    'UPDATE file_sources SET enabled=? WHERE id=?',
    [enabled ? 1 : 0, id],
  );

  void renameFileSource(String id, String name) => configuration.execute(
    'UPDATE file_sources SET name=? WHERE id=?',
    [name, id],
  );

  void deleteFileSource(String id) =>
      configuration.execute('DELETE FROM file_sources WHERE id=?', [id]);

  /// Everything file source [id] brought into the library, for removing it:
  /// its scan state and evidence; the files only it found, with their
  /// playback progress; and the media left without files, with their
  /// metadata, along with series and seasons left without episodes. Files and
  /// media another file source also found stay. Generated subtitles and
  /// processing outputs, which belong to the connection, stay too.
  /// Runs inside the caller's transaction.
  void deleteFileSourceData(String id) {
    db.execute(
      'CREATE TEMP TABLE IF NOT EXISTS removed_resources(id TEXT PRIMARY KEY)',
    );
    db.execute(
      'CREATE TEMP TABLE IF NOT EXISTS removed_media(id TEXT PRIMARY KEY)',
    );
    db.execute('DELETE FROM removed_resources');
    db.execute('DELETE FROM removed_media');
    try {
      db.execute(
        '''INSERT INTO removed_resources SELECT resource_id FROM evidence e
        WHERE file_source_id=? AND NOT EXISTS (SELECT 1 FROM evidence o
          WHERE o.resource_id=e.resource_id AND o.file_source_id<>?)''',
        [id, id],
      );
      // Candidates for removal; only those left without files are removed.
      db.execute(
        '''INSERT OR IGNORE INTO removed_media
        SELECT media_id FROM resources WHERE id IN (SELECT id FROM removed_resources)
        UNION SELECT media_id FROM media_evidence WHERE file_source_id=?''',
        [id],
      );
      for (final table in [
        'scan_notes',
        'scan_queue',
        'scan_tasks',
        'evidence',
        'media_evidence',
        'file_source_state',
      ]) {
        db.execute('DELETE FROM $table WHERE file_source_id=?', [id]);
      }
      for (final table in [
        'progress',
        'subtitle_choices',
        'local_identity',
        'resource_locators',
        'evidence',
      ]) {
        db.execute(
          'DELETE FROM $table WHERE resource_id IN (SELECT id FROM removed_resources)',
        );
      }
      // Space progress outlives a scan scope; local progress goes with
      // its files, as before there was a local partition.
      for (final table in ['account_progress', 'account_subtitle_choices']) {
        db.execute(
          'DELETE FROM $table WHERE account_id=? AND resource_id IN (SELECT id FROM removed_resources)',
          [ConfigurationDatabase.localOwner],
        );
      }
      db.execute(
        'DELETE FROM resources WHERE id IN (SELECT id FROM removed_resources)',
      );
      _deleteMediaWithoutFiles();
    } finally {
      db.execute('DROP TABLE removed_resources');
      db.execute('DROP TABLE removed_media');
    }
  }

  /// Removes up to [limit] files only file source [id] found, with what
  /// they leave unreferenced; returns whether any were left to remove. The
  /// caller commits each batch on its own and calls [deleteFileSourceData]
  /// last, so no transaction grows with the size of the file source.
  bool deleteFileSourceBatch(String id, {int limit = 2000}) {
    db.execute(
      'CREATE TEMP TABLE IF NOT EXISTS removed_resources(id TEXT PRIMARY KEY)',
    );
    db.execute(
      'CREATE TEMP TABLE IF NOT EXISTS removed_media(id TEXT PRIMARY KEY)',
    );
    db.execute('DELETE FROM removed_resources');
    db.execute('DELETE FROM removed_media');
    try {
      db.execute(
        '''INSERT INTO removed_resources SELECT resource_id FROM evidence e
        WHERE file_source_id=? AND NOT EXISTS (SELECT 1 FROM evidence o
          WHERE o.resource_id=e.resource_id AND o.file_source_id<>?)
        LIMIT ?''',
        [id, id, limit],
      );
      final found =
          db.select('SELECT COUNT(*) AS n FROM removed_resources').first['n']
              as int;
      if (found == 0) return false;
      db.execute(
        '''INSERT OR IGNORE INTO removed_media
        SELECT media_id FROM resources WHERE id IN (SELECT id FROM removed_resources)''',
      );
      db.execute(
        'DELETE FROM media_evidence WHERE file_source_id=? '
        'AND media_id IN (SELECT id FROM removed_media)',
        [id],
      );
      for (final table in [
        'progress',
        'subtitle_choices',
        'local_identity',
        'resource_locators',
        'evidence',
      ]) {
        db.execute(
          'DELETE FROM $table WHERE resource_id IN (SELECT id FROM removed_resources)',
        );
      }
      // Space progress outlives a scan scope; local progress goes with
      // its files, as before there was a local partition.
      for (final table in ['account_progress', 'account_subtitle_choices']) {
        db.execute(
          'DELETE FROM $table WHERE account_id=? AND resource_id IN (SELECT id FROM removed_resources)',
          [ConfigurationDatabase.localOwner],
        );
      }
      db.execute(
        'DELETE FROM resources WHERE id IN (SELECT id FROM removed_resources)',
      );
      _deleteMediaWithoutFiles();
      return true;
    } finally {
      db.execute('DROP TABLE removed_resources');
      db.execute('DROP TABLE removed_media');
    }
  }

  /// Deletes the media in `removed_media` that have no files and no other
  /// file source's evidence left, then their series and seasons that are left
  /// without children, files or server items.
  void _deleteMediaWithoutFiles() {
    const empty = '''NOT EXISTS (SELECT 1 FROM resources r WHERE r.media_id=removed_media.id)
      AND NOT EXISTS (SELECT 1 FROM media_evidence e WHERE e.media_id=removed_media.id)''';
    db.execute('DELETE FROM removed_media WHERE NOT ($empty)');
    // Episodes, then seasons, then series.
    for (var level = 0; level < 3; level++) {
      final ids = [
        for (final r in db.select('SELECT id FROM removed_media'))
          r['id'] as String,
      ];
      if (ids.isEmpty) return;
      final parents = [
        for (final r in db.select(
          'SELECT DISTINCT parent_id FROM metadata_relations '
          'WHERE child_id IN (SELECT id FROM removed_media)',
        ))
          r['parent_id'] as String,
      ];
      db.execute(
        'DELETE FROM metadata_relations WHERE child_id IN (SELECT id FROM removed_media) '
        'OR parent_id IN (SELECT id FROM removed_media)',
      );
      for (final table in const [
        'memberships',
        'ignored',
        'media_evidence',
        'source_media',
        'library_movie_versions',
        'metadata_containers',
        'metadata_queue',
        'metadata_observations',
        'metadata_overrides',
        'metadata_projection',
        'metadata_jobs',
        'metadata_history',
        'artwork_selections',
        'metadata_state',
      ]) {
        db.execute(
          'DELETE FROM $table WHERE media_id IN (SELECT id FROM removed_media)',
        );
      }
      db.execute(
        'DELETE FROM media WHERE id IN (SELECT id FROM removed_media)',
      );
      db.execute('DELETE FROM removed_media');
      for (final parent in parents) {
        db.execute(
          '''INSERT OR IGNORE INTO removed_media SELECT ? WHERE $_emptyContainer''',
          [parent, ...List.filled(5, parent)],
        );
      }
    }
  }

  void _setScanState(String id, String status, String? error) => db.execute(
    'INSERT INTO file_source_state VALUES (?,?,?) '
    'ON CONFLICT(file_source_id) DO UPDATE SET status=excluded.status, error=excluded.error',
    [id, status, error],
  );

  ResultSet sourceMedia(String source, String key) => db.select(
    'SELECT media_id FROM source_media WHERE source=? AND source_key=?',
    [source, key],
  );

  ResultSet sourceParent(String source, String key) => db.select(
    'SELECT parent_key FROM source_media WHERE source=? AND source_key=?',
    [source, key],
  );

  String? moviePartParent(String media) =>
      db.select(
            'SELECT parent.media_id FROM source_media part JOIN source_media parent '
            'ON parent.source=part.source AND parent.source_key=part.parent_key '
            'WHERE part.media_id=? AND part.kind=?',
            [media, SourceMediaInfo.moviePartKind],
          ).firstOrNull?['media_id']
          as String?;

  bool isMoviePart(String media) =>
      db.select('SELECT ${_isMoviePart('?')} AS result', [
        media,
      ]).single['result'] ==
      1;

  bool hasMovieParts(String media) => db.select(
    'SELECT 1 FROM source_media parent JOIN source_media part '
    'ON part.source=parent.source AND part.parent_key=parent.source_key '
    'WHERE parent.media_id=? AND part.kind=? LIMIT 1',
    [media, SourceMediaInfo.moviePartKind],
  ).isNotEmpty;

  void insertMedia(String id, String title) {
    db.execute('INSERT INTO media(id,title) VALUES (?,?)', [id, title]);
    LibrarySearchIndex.upsert(db, id, title);
  }

  void insertSourceMedia(
    String source,
    String key,
    String media,
    String kind,
    String? parent,
    int? year,
    int? season,
    int? episode,
  ) => db.execute('INSERT INTO source_media VALUES (?,?,?,?,?,?,?,?)', [
    source,
    key,
    media,
    kind,
    parent,
    year,
    season,
    episode,
  ]);

  void updateMoviePart(String source, SourceMediaInfo info, String media) {
    db.execute(
      '''INSERT INTO source_media VALUES (?,?,?,?,?,?,?,?)
    ON CONFLICT(source,source_key) DO UPDATE SET
      kind=excluded.kind,parent_key=excluded.parent_key,episode=excluded.episode
    WHERE source_media.media_id=excluded.media_id AND
      (source_media.kind IS NOT excluded.kind OR
       source_media.parent_key IS NOT excluded.parent_key OR
       source_media.episode IS NOT excluded.episode)''',
      [
        source,
        info.id,
        media,
        info.kind,
        info.parentId,
        null,
        null,
        info.episode,
      ],
    );
    LibraryVersionGroups.refresh(db, media);
  }

  void observeMedia(String fileSource, String media) => db.execute(
    'INSERT OR IGNORE INTO media_evidence VALUES (?,?)',
    [fileSource, media],
  );

  void observeMembership(String media, int timestamp) => db.execute(
    'INSERT OR IGNORE INTO memberships SELECT ?,? WHERE NOT EXISTS (SELECT 1 FROM ignored WHERE media_id=?)',
    [media, timestamp, media],
  );

  /// Children shown by the same rules as [query].
  ResultSet children(String media, int limit, int offset) => db.select(
    '''WITH $_enabledSourcesCte, children AS (
      SELECT s.media_id FROM source_media p JOIN source_media s ON s.source=p.source AND s.parent_key=p.source_key WHERE p.media_id=?
      UNION SELECT child_id FROM metadata_relations WHERE parent_id=?),
      visible AS (SELECT m.*,${_versionGroup('m.id')} AS version_group,
      CASE WHEN sm.kind='${SourceMediaInfo.moviePartKind}' THEN sm.kind
        ELSE COALESCE(json_extract(mp.fields,'\$.kind'),sm.kind) END AS kind,
      COALESCE(json_extract(mp.fields,'\$.season'),sm.season) AS season,
      CASE WHEN sm.kind='${SourceMediaInfo.moviePartKind}' THEN sm.episode
        ELSE COALESCE(json_extract(mp.fields,'\$.episode'),sm.episode) END AS episode
      FROM children c JOIN media m ON m.id=c.media_id
      LEFT JOIN metadata_projection mp ON mp.media_id=m.id
      LEFT JOIN source_media sm ON sm.media_id=m.id
      WHERE ${_visibleMedia('m.id')}
      AND $_visibleContainer
      GROUP BY m.id),
      -- One row per version group (an episode with several files).
      grouped AS (SELECT *, ROW_NUMBER() OVER(PARTITION BY version_group ORDER BY id) AS version_rank FROM visible)
      SELECT * FROM grouped WHERE version_rank=1
      ORDER BY season,episode,id LIMIT ? OFFSET ?''',
    [jsonEncode(enabledFileSourceIds()), media, media, limit, offset],
  );

  /// The containers [media] was put into; the one of the scraped data first.
  List<String> parents(String media) => {
    for (final row in db.select(
      'SELECT parent_id AS id FROM metadata_relations WHERE child_id=? '
      'UNION ALL SELECT p.media_id FROM source_media s JOIN source_media p '
      'ON p.source=s.source AND p.source_key=s.parent_key WHERE s.media_id=?',
      [media, media],
    ))
      row['id'] as String,
  }.toList();

  ResultSet mediaForLocator(String source, String item) =>
      resourceFor(source, item);

  ResultSet localResource(String path) => db.select(
    'SELECT r.* FROM local_identity l JOIN resources r ON r.id=l.resource_id WHERE l.path=?',
    [path],
  );

  void ensureLocator(String source, String item, String resource) => db.execute(
    'INSERT OR IGNORE INTO resource_locators VALUES (?,?,?)',
    [source, item, resource],
  );

  void insertResource(
    String id,
    String media,
    String source,
    String item,
    String name, {
    String? path,
  }) {
    db.execute(
      'INSERT INTO resources(id,media_id,source,item,name,path) VALUES (?,?,?,?,?,?)',
      [id, media, source, item, name, path],
    );
    LibraryVersionGroups.refresh(db, media);
  }

  /// Records the size the source listed for the file at [source]/[item].
  void setResourceSize(String source, String item, int size) => db.execute(
    'UPDATE resources SET size=? WHERE id IN '
    '(SELECT resource_id FROM resource_locators WHERE source=? AND item=?)',
    [size, source, item],
  );

  /// Names a disc found before by its standard folder [old] after [name]. A
  /// title from metadata or the user stays.
  void renameDisc(String media, String resource, String old, String name) {
    db.execute('UPDATE media SET title=? WHERE id=? AND title=?', [
      name,
      media,
      old,
    ]);
    if (db.updatedRows > 0) {
      LibrarySearchIndex.upsert(db, media, name);
    }
    db.execute('UPDATE resources SET name=? WHERE id=? AND name=?', [
      name,
      resource,
      old,
    ]);
    if (db.updatedRows > 0) {
      LibraryVersionGroups.refresh(db, media);
    }
  }

  /// The file recorded for [item] itself, not one another source shares.
  Row? scannedResource(String source, String item) => db.select(
    'SELECT * FROM resources WHERE source=? AND item=?',
    [source, item],
  ).firstOrNull;

  void setResourcePath(String resource, String path) =>
      db.execute('UPDATE resources SET path=? WHERE id=?', [path, resource]);

  /// Follows a file renamed from [old] to [name] in its source. A title from
  /// metadata or the user stays.
  void renameResource(String media, String resource, String old, String name) {
    db.execute('UPDATE resources SET name=? WHERE id=?', [name, resource]);
    db.execute(
      'UPDATE metadata_state SET fallback_title=? WHERE media_id=? AND fallback_title=?',
      [name, media, old],
    );
    final described = db.select(
      'SELECT 1 FROM metadata_projection WHERE media_id=?',
      [media],
    ).isNotEmpty;
    if (described) {
      metadata.rebuild(media);
    } else {
      db.execute('UPDATE media SET title=? WHERE id=? AND title=?', [
        name,
        media,
        old,
      ]);
      if (db.updatedRows > 0) LibrarySearchIndex.upsert(db, media, name);
    }
    LibraryVersionGroups.refresh(db, media);
  }

  void insertLocator(String source, String item, String resource) => db.execute(
    'INSERT INTO resource_locators VALUES (?,?,?)',
    [source, item, resource],
  );

  void insertLocalIdentity(String path, String resource) =>
      db.execute('INSERT INTO local_identity VALUES (?,?)', [path, resource]);

  /// Hidden dot files (macOS `._movie.mkv` sidecars kept from scans before
  /// they were filtered) are never offered for playback.
  ResultSet resources(String media) => db.select(
    "SELECT r.id,r.media_id,l.source,l.item,r.name,r.size,r.path FROM resources r JOIN resource_locators l ON l.resource_id=r.id WHERE r.media_id=? AND ($_sourceVisibility) AND substr(r.name,1,1)<>'.' AND ${_availableResource('r.id')} ORDER BY r.id,l.source,l.item",
    [media],
  );

  /// The media in the version group of [media] (including it).
  List<String> versionGroup(String media) => [
    for (final r in db.select(
      'WITH g(k) AS (SELECT ${_versionGroup('?')}) '
      'SELECT ? AS id '
      'UNION SELECT v.media_id FROM library_movie_versions v '
      'JOIN metadata_state ms ON ms.media_id=v.media_id AND ms.association=v.association, g '
      'WHERE v.group_key=g.k AND NOT ${_isMoviePart('v.media_id')} '
      'UNION SELECT ms.media_id FROM metadata_state ms, g '
      "WHERE json_extract(ms.association,'\$.kind') IN ('movie','episode') "
      "AND json_extract(ms.association,'\$.provider')||':'||json_extract(ms.association,'\$.kind')||':'||json_extract(ms.association,'\$.id')=g.k "
      'AND NOT EXISTS (SELECT 1 FROM library_movie_versions v '
      '  WHERE v.media_id=ms.media_id AND v.association=ms.association) '
      'AND NOT ${_isMoviePart('ms.media_id')}',
      [media, media, media],
    ))
      r['id'] as String,
  ];

  /// The files of every shown version of [media], largest first; files of
  /// unknown size last.
  ResultSet versions(String media) => db.select(
    '''WITH $_enabledSourcesCte
    SELECT r.id,r.media_id,l.source,l.item,r.name,r.size FROM resources r
    JOIN resource_locators l ON l.resource_id=r.id
    WHERE r.media_id IN (SELECT value FROM json_each(?))
      AND substr(r.name,1,1)<>'.' AND r.id NOT IN (SELECT id FROM excluded_resources) AND ${_visibleMedia('r.media_id')}
      AND EXISTS (SELECT 1 FROM evidence e WHERE e.resource_id=r.id
        AND e.available=1 AND e.file_source_id IN (SELECT id FROM enabled_sources))
    ORDER BY r.size IS NULL,r.size DESC,r.name,r.id,l.source,l.item''',
    [jsonEncode(enabledFileSourceIds()), jsonEncode(versionGroup(media))],
  );

  /// One entry per identified film in the collection, oldest first.
  /// Prefer the open media so its card stays highlighted across file versions.
  ResultSet collectionMembers(String collection, {String? preferredMedia}) =>
      db.select(
        '''WITH members AS (
    SELECT m.*,mp.fields,${_versionGroup('m.id')} AS version_group
    FROM metadata_projection mp JOIN media m ON m.id=mp.media_id
    WHERE json_extract(mp.fields,'\$.collection.id')=?
    AND EXISTS (SELECT 1 FROM memberships ms WHERE ms.media_id=m.id)),
    grouped AS (SELECT *,ROW_NUMBER() OVER (
      PARTITION BY version_group ORDER BY CASE WHEN id=? THEN 0 ELSE 1 END,id
    ) AS version_rank FROM members)
    SELECT m.* FROM grouped g JOIN media m ON m.id=g.id
    WHERE g.version_rank=1
    ORDER BY COALESCE(json_extract(g.fields,'\$.airDate'),json_extract(g.fields,'\$.year')),m.id''',
        [collection, preferredMedia],
      );

  /// Clears a finished mark; the progress row stays for recently played.
  void resetProgress(String resource) {
    final session = 'reset-${DateTime.now().microsecondsSinceEpoch}';
    beginSession(resource, session, DateTime.now().millisecondsSinceEpoch);
    final duration = checkpoint(resource).firstOrNull?['duration'] as int? ?? 0;
    saveProgress(
      0,
      duration,
      DateTime.now().millisecondsSinceEpoch,
      0,
      resource,
      session,
    );
  }

  /// Those of [resources] with a position or a finished mark, or any row at
  /// all when in [also].
  List<String> recordedResources(
    Set<String> resources, {
    Set<String> also = const {},
  }) => [
    for (final row in db.select(
      'SELECT resource_id FROM $progressRelation WHERE resource_id IN (SELECT value FROM json_each(?)) '
      'AND (position>0 OR completed=1 OR resource_id IN (SELECT value FROM json_each(?))) ORDER BY resource_id',
      [jsonEncode(resources.toList()), jsonEncode(also.toList())],
    ))
      row['resource_id'] as String,
  ];

  /// Sources of everything that has a record.
  Set<String> recordedSources() => {
    for (final row in db.select(
      'SELECT DISTINCT r.source FROM $progressRelation p JOIN resources r ON r.id=p.resource_id '
      'WHERE p.position>0 OR p.completed=1',
    ))
      row['source'] as String,
  };

  /// Empties every record of the viewer as of [at] and returns the resources.
  /// The rows stay: they are newer than what a media server still knows.
  List<String> clearProgress(int at) {
    final owner = ConfigurationDatabase.progressOwner(configuration);
    final cleared = [
      for (final row in db.select(
        'SELECT resource_id FROM account_progress WHERE account_id=? AND (position>0 OR completed=1)',
        [owner],
      ))
        row['resource_id'] as String,
    ];
    db.execute(
      'UPDATE account_progress SET position=0,completed=0,session=?,updated_at=? '
      'WHERE account_id=? AND (position>0 OR completed=1)',
      ['reset-$at', at, owner],
    );
    return cleared;
  }

  /// Titles with a record: started ones have something left to watch. A
  /// series counts once, and so do the versions of a movie.
  ({int started, int finished}) recordCounts() {
    final row = db.select(
      """WITH RECURSIVE
      recorded AS (SELECT r.media_id AS id,MAX(p.completed=0) AS started
        FROM $progressRelation p JOIN resources r ON r.id=p.resource_id
        WHERE p.position>0 OR p.completed=1 GROUP BY r.media_id),
      up(leaf,id) AS (SELECT id,id FROM recorded
        UNION SELECT up.leaf,mr.parent_id FROM up JOIN metadata_relations mr ON mr.child_id=up.id
        UNION SELECT up.leaf,parent.media_id FROM up JOIN source_media child ON child.media_id=up.id
          JOIN source_media parent ON parent.source=child.source AND parent.source_key=child.parent_key),
      tops AS (SELECT up.leaf,MIN(${_versionGroup('up.id')}) AS title FROM up
        WHERE NOT EXISTS (SELECT 1 FROM metadata_relations mr WHERE mr.child_id=up.id)
          AND NOT EXISTS (SELECT 1 FROM source_media child JOIN source_media parent
            ON parent.source=child.source AND parent.source_key=child.parent_key WHERE child.media_id=up.id)
        GROUP BY up.leaf),
      titles AS (SELECT MAX(recorded.started) AS started FROM recorded JOIN tops ON tops.leaf=recorded.id
        GROUP BY tops.title)
      SELECT COALESCE(SUM(started),0) AS started,COALESCE(SUM(1-started),0) AS finished FROM titles""",
    ).single;
    return (started: row['started'] as int, finished: row['finished'] as int);
  }

  void ignoreMedia(String media) =>
      db.execute('INSERT OR IGNORE INTO ignored VALUES (?)', [media]);

  void removeMembership(String media) =>
      db.execute('DELETE FROM memberships WHERE media_id=?', [media]);

  void clearAllIgnored() => db.execute('DELETE FROM ignored');

  void markScanRunning(String fileSource) =>
      _setScanState(fileSource, ScanStatus.scanning, null);

  ResultSet scanTask(String fileSource) => db.select(
    'SELECT * FROM scan_tasks WHERE file_source_id=?',
    [fileSource],
  );

  void insertScanTask(String fileSource, String batch, int revision) =>
      db.execute('INSERT INTO scan_tasks VALUES (?,?,?)', [
        fileSource,
        batch,
        revision,
      ]);

  void insertScanRoot(String fileSource, String root) => db.execute(
    'INSERT INTO scan_queue(file_source_id,node) VALUES (?,?)',
    [fileSource, root],
  );

  ResultSet nextScanNode(String fileSource) => db.select(
    'SELECT * FROM scan_queue WHERE file_source_id=? AND done=0 ORDER BY node LIMIT 1',
    [fileSource],
  );

  void enqueueScanNode(
    String fileSource,
    String node, {
    String? path,
  }) => db.execute(
    'INSERT OR IGNORE INTO scan_queue(file_source_id,node,path) VALUES (?,?,?)',
    [fileSource, node, path],
  );

  /// Ends the visit of a folder that cannot be read now. [path] is what its
  /// files are recorded under when they have an ID instead of a path. A media
  /// server ([files] false) says what a folder contains only when it is read.
  void skipScanNode(
    String fileSource,
    String node,
    String? path, {
    bool files = true,
  }) => db.execute(
    'UPDATE scan_queue SET done=1,skipped=?,path=? WHERE file_source_id=? AND node=?',
    [files ? 1 : 2, path, fileSource, node],
  );

  /// Counts the files known below folders this scan could not read as seen:
  /// nobody looked, so nothing says that they are gone.
  void keepSkippedResources(String fileSource, String batch) {
    for (final node in db.select(
      'SELECT node,path,skipped FROM scan_queue WHERE file_source_id=? AND skipped>0',
      [fileSource],
    )) {
      final id = node['node'] as String, path = node['path'] as String?;
      void keep(String where, List<Object?> parameters) => db.execute(
        'UPDATE evidence SET seen=? WHERE file_source_id=? AND available=1 '
        'AND seen<>? AND resource_id IN (SELECT r.id FROM resources r WHERE $where)',
        [batch, fileSource, batch, ...parameters],
      );
      if (node['skipped'] == 2 || path == '') {
        keep('1', const []);
      } else if (path != null) {
        // Files not listed since paths are recorded could be anywhere.
        keep("r.path IS NULL OR substr(r.path,1,length(?))=?", [
          '$path/',
          '$path/',
        ]);
      } else {
        final folder =
            '${id.replaceAll('\\', '/').replaceAll(RegExp(r'^/+|/+$'), '')}/';
        keep(r"substr(ltrim(replace(r.item,'\','/'),'/'),1,length(?))=?", [
          folder,
          folder,
        ]);
      }
    }
  }

  void observeResource(String fileSource, String resource, String batch) =>
      db.execute(
        'INSERT INTO evidence VALUES (?,?,?,1) ON CONFLICT(file_source_id,resource_id) DO UPDATE SET seen=excluded.seen,available=1',
        [fileSource, resource, batch],
      );

  void advanceScanNode(
    int offset,
    int done,
    String fileSource,
    String node,
  ) => db.execute(
    'UPDATE scan_queue SET offset=?,done=? WHERE file_source_id=? AND node=?',
    [offset, done, fileSource, node],
  );

  /// Keeps [note] on the page of [node] at [offset] until the scan is over.
  void insertScanNote(
    String fileSource,
    String node,
    int offset,
    String note,
  ) => db.execute('INSERT OR REPLACE INTO scan_notes VALUES (?,?,?,?)', [
    fileSource,
    node,
    offset,
    note,
  ]);

  ResultSet scanNotes(String fileSource) => db.select(
    'SELECT note FROM scan_notes WHERE file_source_id=? ORDER BY rowid',
    [fileSource],
  );

  /// Whether the scan has read pages without a note on them.
  bool scanLacksNotes(String fileSource) => db
      .select(
        '''SELECT 1 FROM scan_queue q WHERE file_source_id=?
    AND (offset>0 OR done=1 AND skipped=0)
    AND NOT EXISTS (SELECT 1 FROM scan_notes n
      WHERE n.file_source_id=q.file_source_id AND n.node=q.node) LIMIT 1''',
        [fileSource],
      )
      .isNotEmpty;

  bool scanSkippedFolders(String fileSource) => db.select(
    'SELECT 1 FROM scan_queue WHERE file_source_id=? AND skipped>0 LIMIT 1',
    [fileSource],
  ).isNotEmpty;

  /// Reconciles only a successfully completed traversal, inside its transaction.
  /// Keep file identities and progress so returning files reuse them, but drop
  /// stale library associations unless another file source still observes them.
  void markUnseenResourcesMissing(String fileSource, String batch) {
    db.execute(
      'UPDATE evidence SET available=0 WHERE file_source_id=? AND seen<>? '
      'AND resource_id IN (SELECT r.id FROM resources r WHERE $_sourceVisibility)',
      [fileSource, batch],
    );
    // Resources by media, then their evidence by resource (index
    // evidence_resource): driving the check from this file source's
    // evidence instead scans all of it per row, quadratic in its size.
    final removed = db.select(
      '''DELETE FROM media_evidence WHERE file_source_id=?
      AND EXISTS (SELECT 1 FROM resources r WHERE r.media_id=media_evidence.media_id)
      AND NOT EXISTS (SELECT 1 FROM resources r WHERE r.media_id=media_evidence.media_id
        AND EXISTS (SELECT 1 FROM evidence e WHERE e.resource_id=r.id
          AND e.available=1 AND e.file_source_id=?))
      RETURNING media_id''',
      [fileSource, fileSource],
    );
    pruneUnobservedMemberships([
      for (final row in removed) row['media_id'] as String,
    ]);
  }

  void removeScanTask(String fileSource) =>
      db.execute('DELETE FROM scan_tasks WHERE file_source_id=?', [fileSource]);

  void markScanComplete(String fileSource) {
    _setScanState(fileSource, ScanStatus.done, null);
    db.execute(
      'INSERT INTO scan_clocks VALUES(?,?,?) ON CONFLICT(file_source_id) DO UPDATE SET operation_id=excluded.operation_id,completed=excluded.completed',
      [fileSource, SyncStore.newId(), DateTime.now().millisecondsSinceEpoch],
    );
  }

  void markScanFailed(String error, String fileSource) =>
      _setScanState(fileSource, ScanStatus.failed, error);

  ResultSet scannedMediaCount(String fileSource) => db.select(
    'SELECT COUNT(*) AS n FROM evidence e JOIN scan_tasks t ON t.file_source_id=e.file_source_id AND t.batch=e.seen WHERE e.file_source_id=?',
    [fileSource],
  );

  int fileSourceMediaCount(String fileSource) =>
      db.select(
            'SELECT COUNT(DISTINCT r.media_id) AS n FROM evidence e '
            'JOIN resources r ON r.id=e.resource_id '
            'WHERE e.file_source_id=? AND e.available=1',
            [fileSource],
          ).first['n']
          as int;

  ResultSet resourceFor(String source, String item) {
    const query =
        'SELECT r.id,r.media_id,l.source,l.item,r.name '
        'FROM resources r JOIN resource_locators l ON l.resource_id=r.id '
        'WHERE l.source=? AND ';
    final exact = db.select('${query}l.item=?', [source, item]);
    if (exact.isNotEmpty) return exact;
    final protocol = configuration.select(
      'SELECT plugin_id FROM plugin_instance_configs WHERE instance_id=?',
      [source],
    ).firstOrNull?['plugin_id'];
    // These sources root their paths at the server. Cloud item IDs omit
    // the leading slash; metadata and display titles never define identity.
    final kind = protocol is String
        ? protocol.replaceFirst(RegExp(r'^source\.'), '')
        : protocol;
    if (!const ['smb', 'webdav', 'ftp', 'sftp', 's3'].contains(kind)) {
      return exact;
    }
    return db.select('${query}l.item IN (?,?) ORDER BY r.id LIMIT 1', [
      source,
      '/${item.replaceFirst(RegExp(r'^/+'), '')}',
      item.replaceFirst(RegExp(r'^/+'), ''),
    ]);
  }

  ResultSet checkpoint(String resource) => db.select(
    'SELECT * FROM $progressRelation WHERE resource_id=?',
    [resource],
  );
  ResultSet subtitleChoice(String resource) => db.select(
    'SELECT choice FROM account_subtitle_choices WHERE account_id=? AND resource_id=?',
    [activeAccount, resource],
  );

  void saveSubtitleChoice(String resource, String choice, int timestamp) =>
      db.execute(
        'INSERT INTO account_subtitle_choices VALUES (?,?,?,?) ON CONFLICT(account_id,resource_id) DO UPDATE SET choice=excluded.choice,updated_at=excluded.updated_at',
        [activeAccount, resource, choice, timestamp],
      );

  void beginSession(String resource, String session, int timestamp) =>
      db.execute(
        'INSERT INTO account_progress(account_id,resource_id,session,updated_at) VALUES (?,?,?,?) ON CONFLICT(account_id,resource_id) DO UPDATE SET session=excluded.session,updated_at=excluded.updated_at',
        [
          ConfigurationDatabase.progressOwner(configuration),
          resource,
          session,
          timestamp,
        ],
      );

  void saveProgress(
    int position,
    int duration,
    int timestamp,
    int completed,
    String resource,
    String session,
  ) => db.execute(
    'UPDATE account_progress SET position=?,duration=?,updated_at=?,completed=? WHERE resource_id=? AND session=? AND (account_id=? OR substr(account_id,1,length(?))=?)',
    [
      position,
      duration,
      timestamp,
      completed,
      resource,
      session,
      activeAccount,
      '$activeAccount:watch:',
      '$activeAccount:watch:',
    ],
  );

  ResultSet continueWatching(int limit, [int offset = 0]) {
    // Only a Space maps files to shared resources; the local partition has
    // no bindings (and possibly no sync tables).
    final owner = activeAccount;
    final bindings = [
      if (owner != ConfigurationDatabase.localOwner)
        for (final row in configuration.select(
          "SELECT id,json_extract(data,'\$.resource_uid') AS uid FROM account_sync WHERE account=? AND kind='resource_binding'",
          [owner],
        ))
          {'id': row['id'], 'uid': row['uid']},
    ];
    return db.select(
      """WITH $_enabledSourcesCte,
      bindings AS (SELECT json_extract(value,'\$.id') AS id,json_extract(value,'\$.uid') AS uid FROM json_each(?)),
      resources_ranked AS (SELECT COALESCE(movie.id,m.id) AS id,COALESCE(movie.title,m.title) AS title,
      m.id AS resource_media_id,movie.id IS NOT NULL AS is_movie_part,
      r.id AS resource_id,p.position,p.duration,p.completed,p.updated_at,
      ${_versionGroup('COALESCE(movie.id,m.id)')} AS version_group,
      ROW_NUMBER() OVER(PARTITION BY COALESCE('cloud:'||b.uid,'local:'||r.id)
        ORDER BY p.updated_at DESC,
        EXISTS(SELECT 1 FROM metadata_state ms WHERE ms.media_id=m.id AND ms.association IS NOT NULL) DESC,r.id) AS resource_rank
      FROM $progressRelation p JOIN resources r ON r.id=p.resource_id JOIN media m ON m.id=r.media_id
      LEFT JOIN source_media part ON part.media_id=m.id AND part.source=r.source AND part.kind='${SourceMediaInfo.moviePartKind}'
      LEFT JOIN source_media parent ON parent.source=part.source AND parent.source_key=part.parent_key
      LEFT JOIN media movie ON movie.id=parent.media_id
      LEFT JOIN bindings b ON b.id=r.id
      WHERE ${_visibleMedia('m.id')} AND r.id NOT IN (SELECT id FROM excluded_resources) AND ${_availableResource('r.id')}),
      -- Resolve aliases before metadata version grouping and pagination.
      ranked AS (SELECT *,ROW_NUMBER() OVER(PARTITION BY version_group ORDER BY updated_at DESC,resource_id) AS rank,
        MAX(position>0 OR completed=1) OVER(PARTITION BY version_group) AS recorded
        FROM resources_ranked WHERE resource_rank=1)
      SELECT * FROM ranked WHERE rank=1 AND (position>0 OR is_movie_part AND recorded) AND completed=0 ORDER BY updated_at DESC,id LIMIT ? OFFSET ?""",
      [jsonEncode(enabledFileSourceIds()), jsonEncode(bindings), limit, offset],
    );
  }

  ResultSet resourceObservations(String resource) => db.select(
    'SELECT available FROM evidence WHERE resource_id=?',
    [resource],
  );

  ResultSet fileSourceImpact(String fileSource) => db.select(
    'SELECT COUNT(DISTINCT media_id) AS n FROM media_evidence WHERE file_source_id=?',
    [fileSource],
  );

  ResultSet fileSourceMedia(String fileSource) => db.select(
    'SELECT media_id FROM media_evidence WHERE file_source_id=?',
    [fileSource],
  );

  /// Drops [media] from the poster wall unless another file source still
  /// found it.
  void pruneUnobservedMembership(String media) =>
      pruneUnobservedMemberships([media]);

  /// [pruneUnobservedMembership] for many media in one statement.
  void pruneUnobservedMemberships(List<String> media) {
    if (media.isEmpty) return;
    db.execute(
      'DELETE FROM memberships WHERE media_id IN (SELECT value FROM json_each(?)) '
      'AND NOT EXISTS (SELECT 1 FROM media_evidence e WHERE e.media_id=memberships.media_id)',
      [jsonEncode(media)],
    );
  }
}
