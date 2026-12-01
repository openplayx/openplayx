import 'dart:async';
import 'dart:convert';

import '../../core/capabilities/metadata_capability.dart';
import '../../core/capabilities/source_capability.dart';
import '../../data/library/library_work_executor.dart';
import '../../data/metadata/metadata_repository.dart';
import '../sources/source_manager.dart';
import 'providers/nfo_metadata_plugin.dart';
import '../library/library_service.dart';
import 'media_name_parser.dart';
import '../../l10n/l10n.dart';

/// Metadata operations shared by manual editing and the library background queue.
/// The queue owns automatic matching policy; interactive searches keep candidates.
class MetadataService {
  MetadataService(
    this.library,
    this.sources, {
    MetadataRegistry? registry,
    this.canApply,
  }) : registry = registry ?? MetadataRegistry() {
    this.registry.register('nfo', NfoMetadataPlugin(sources.readAttachment));
    _providerRevision = repository.setting('tmdbRevision');
  }
  final bool Function(String media)? canApply;
  final LibraryService library;
  final SourceManager sources;
  final MetadataRegistry registry;
  MetadataRepository get repository => library.metadata;
  final _cancelled = <String>{};
  final _active = <String>{};
  bool _stopBatch = false;
  void cancelActive() {
    _stopBatch = true;
    for (final id in _active.toList()) {
      cancel(id);
    }
  }

  bool _disposed = false;
  late final String _providerRevision;
  Map<String, dynamic> _snapshot(String media) => {
    'language': language,
    'nameEvidence': {
      'rule': MediaNameEvidence.ruleVersion,
      'title': evidence(media).title,
      'year': evidence(media).year,
      'season': evidence(media).season,
      'episodes': evidence(media).episodes,
      'tags': evidence(media).tags,
    },
    'providerRevision': repository.setting('tmdbRevision'),
    'sourceRevisions': {
      for (final r in library.resources(media))
        if (sources.configs.any((c) => c.id == r['source']))
          r['source'] as String: sources.configs
              .firstWhere((c) => c.id == r['source'])
              .revision,
    },
  };
  bool _snapshotCurrent(String id) {
    final input = jsonDecode(
      repository.job(id)['input'] as String,
    ) as Map<String, dynamic>;
    final revisions = input['sourceRevisions'] as Map? ?? {};
    // The language is not checked: a job started before a language switch
    // finishes in its language; the switch only affects new scrapes.
    return (!input.containsKey('providerRevision') ||
            input['providerRevision'] == repository.setting('tmdbRevision')) &&
        revisions.entries.every(
          (r) => sources.configs.any(
            (c) => c.id == r.key && c.enabled && c.revision == r.value,
          ),
        );
  }

  Future<void> _validate(String id) async {
    await sources.reload();
    _check(id);
  }

  String get language => repository.language;
  MediaNameEvidence evidence(String media) {
    final files = library.resources(media);
    final fields = repository.fields(media);
    final name =
        files.firstOrNull?['name'] as String? ??
        fields['title'] as String? ??
        '';
    final known = MediaKind.values
        .where((k) => k.name == fields['kind'])
        .firstOrNull;
    return const MediaNameParser().parse(
      name,
      kind: known,
      path: files.firstOrNull?['item'] as String?,
    );
  }

  /// The identified movie or series that a bonus clip belongs to: the single
  /// top-level title of the other (non-bonus) files in its owning folder.
  /// Null when that folder holds none, several, or nothing identified yet.
  String? extraHost(String media) {
    final file = library.resources(media).firstOrNull;
    if (file == null) return null;
    final item = file['item'] as String;
    final folder = MediaNameParser.hostFolder(item);
    if (folder == null) return null;
    final rows = library.db.select(
      '''SELECT r.media_id,r.item,r.name FROM resources r JOIN memberships m ON m.media_id=r.media_id
      WHERE r.source=? AND substr(r.item,1,?)=? AND r.media_id<>? LIMIT 3001''',
      [file['source'], folder.length + 1, '$folder/', media],
    );
    if (rows.isEmpty || rows.length > 3000) return null;
    const parser = MediaNameParser();
    String top(String id) {
      final seen = {id};
      while (true) {
        final parent =
            library.db.select(
                  'SELECT parent_id FROM metadata_relations WHERE child_id=?',
                  [id],
                ).firstOrNull?['parent_id']
                as String?;
        if (parent == null || !seen.add(parent)) return id;
        id = parent;
      }
    }

    final hosts = <String>{};
    for (final r in rows) {
      final name = r['name'] as String;
      if (name.startsWith('.') ||
          parser.parse(name, path: r['item'] as String).extra) {
        continue;
      }
      hosts.add(top(r['media_id'] as String));
    }
    final identified = hosts
        .where(
          (h) =>
              const ['movie', 'series'].contains(repository.fields(h)['kind']),
        )
        .toSet();
    // Unidentified episodes leave their own rows among the hosts; the series
    // they were grouped under is still the single identified one.
    return identified.length == 1 ? identified.single : null;
  }

  /// Whether other files beside a bonus clip are still waiting for metadata,
  /// so its owning title may become identifiable later.
  bool extraHostPending(String media) {
    final file = library.resources(media).firstOrNull;
    final folder = file == null
        ? null
        : MediaNameParser.hostFolder(file['item'] as String);
    if (folder == null) return false;
    return library.db
        .select(
          '''SELECT 1 FROM resources r JOIN metadata_queue q ON q.media_id=r.media_id
      WHERE r.source=? AND substr(r.item,1,?)=? AND r.media_id<>?
        AND q.state IN ('queued','running') LIMIT 1''',
          [file!['source'], folder.length + 1, '$folder/', media],
        )
        .isNotEmpty;
  }

  /// Files a bonus clip under [host] so it leaves the top-level library and
  /// shows in the host's extras instead.
  Future<void> attachExtra(String media, String host) =>
      library.write(LibraryStatements.execute, (
        'INSERT INTO metadata_relations VALUES (?,?) ON CONFLICT(child_id) DO UPDATE SET parent_id=excluded.parent_id',
        [host, media],
      ));

  /// Files a bonus clip under a TMDB series found by search job [id]; the
  /// series row is the same one its episodes are grouped under.
  Future<void> attachExtraToSeries(String id, MetadataRef series) async {
    final job = repository.job(id);
    final media = job['media_id'] as String;
    await _run(id, () async {
      await _stage(id, 'fetching');
      final show = (await registry.lookup(
        'tmdb',
        MetadataRequest(
          action: MetadataAction.details,
          kind: MediaKind.series,
          ref: series,
          language: language,
        ),
      )).records.single;
      await _validate(id);
      final source =
          library.resources(media).firstOrNull?['source'] as String? ?? 'local';
      _check(id);
      await library.write(_attachSeries, (
        id,
        media,
        'tmdb:$source:${show.ref.key}',
        show,
      ));
    });
  }

  static void _attachSeries(
    LibraryWriteScope scope,
    (String id, String media, String scope, MetadataRecord show) a,
  ) {
    final repository = _metadataOf(scope);
    _checkRevision(repository, a.$1);
    repository.stage(a.$1, 'applying');
    repository.attachHierarchy(a.$2, [
      (scope: a.$3, record: a.$4),
    ], operationId: a.$1);
    repository.stage(a.$1, 'completed');
  }

  bool _current(String id) =>
      !_disposed &&
      !library.isClosing &&
      !_cancelled.contains(id) &&
      (canApply?.call(repository.job(id)['media_id'] as String) ?? true) &&
      _snapshotCurrent(id) &&
      repository.job(id)['revision'] ==
          repository.revision(repository.job(id)['media_id'] as String);
  void _check(String id) {
    if (!_current(id)) {
      throw PluginException('cancelled', appStrings.errQueryStale);
    }
  }

  static MetadataRepository _metadataOf(LibraryWriteScope scope) =>
      scope.get<LibraryService>().metadata;

  /// The writer's half of [_check], atomic with the write it guards: the job
  /// still matches its media's revision.
  static void _checkRevision(MetadataRepository repository, String id) {
    final job = repository.job(id);
    if (job['revision'] != repository.revision(job['media_id'] as String)) {
      throw PluginException('cancelled', appStrings.errQueryStale);
    }
  }

  /// [MetadataRepository.stage] on the library writer.
  Future<void> _stage(
    String id,
    String stage, {
    String? error,
    List<MetadataRecord>? candidates,
  }) => library.write(_stageJob, (id, stage, error, candidates));

  static void _stageJob(
    LibraryWriteScope scope,
    (String, String, String?, List<MetadataRecord>?) a,
  ) => _metadataOf(scope).stage(a.$1, a.$2, error: a.$3, candidates: a.$4);

  /// [MetadataRepository.createJob] on the library writer.
  Future<String> _createJob(String media, Map<String, dynamic> input) =>
      library.write(_newJob, (media, input));

  static String _newJob(
    LibraryWriteScope scope,
    (String, Map<String, dynamic>) a,
  ) => _metadataOf(scope).createJob(a.$1, a.$2);

  void cancel(String id) {
    _cancelled.add(id);
    if (!library.isClosing) {
      unawaited(_stage(id, 'cancelled').catchError((Object _) {}));
    }
  }

  Future<T> _run<T>(String id, Future<T> Function() action) async {
    library.beginMetadataWork(id);
    _active.add(id);
    try {
      _check(id);
      return await action();
    } catch (error) {
      final code = error is PluginException ? error.code : 'invalidMetadata';
      try {
        await _stage(
          id,
          code == 'cancelled' || code == 'conflict' ? 'cancelled' : 'failed',
          error: code,
        );
      } catch (_) {
        // The library is closing; the job stays in its last stage.
      }
      rethrow;
    } finally {
      _active.remove(id);
      library.endMetadataWork(id);
    }
  }

  Future<String> search(
    String media, {
    required String query,
    MediaKind kind = MediaKind.movie,
    int? year,
    String? providerId,
    int page = 1,
  }) async {
    if (_providerRevision != repository.setting('tmdbRevision')) {
      throw PluginException('cancelled', appStrings.errTmdbConfigChanged);
    }
    final id = await _createJob(media, {
      ..._snapshot(media),
      'query': query,
      'kind': kind.name,
      'year': year,
      'language': language,
      'page': page,
      'providerId': providerId,
    });
    await _run(id, () async {
      await _stage(id, 'searching');
      final result = await registry.lookup(
        'tmdb',
        providerId == null
            ? MetadataRequest(
                action: MetadataAction.search,
                kind: kind,
                query: query,
                year: year,
                language: language,
                page: page,
              )
            : MetadataRequest(
                action: MetadataAction.details,
                kind: kind,
                ref: MetadataRef('tmdb', kind, providerId),
                language: language,
              ),
      );
      await _validate(id);
      final input = jsonDecode(
        repository.job(id)['input'] as String,
      ) as Map<String, dynamic>;
      await library.write(LibraryStatements.execute, (
        'UPDATE metadata_jobs SET input=? WHERE id=?',
        [
          jsonEncode({...input, 'nextPage': result.nextPage}),
          id,
        ],
      ));
      await _stage(
        id,
        result.records.isEmpty ? 'unmatched' : 'awaitingSelection',
        candidates: result.records,
      );
    });
    return id;
  }

  /// Other names TMDB knows [ref] by; empty when it has none on record.
  /// Search results for [query] in [language] (page 1), without creating a
  /// job: lets automatic matching compare an English file title with the
  /// English catalog titles when the UI language is another one.
  Future<MetadataResult> searchTitles(
    String query, {
    required MediaKind kind,
    int? year,
    String language = 'en-US',
  }) => registry.lookup(
    'tmdb',
    MetadataRequest(
      action: MetadataAction.search,
      kind: kind,
      query: query,
      year: year,
      language: language,
    ),
  );

  final _episodeTitles = <String, Map<int, String>>{};

  /// Episode titles of [season] in [language], by episode number. Release
  /// names carry English episode titles whatever the UI language, so
  /// automatic matching compares against these. Cached per season.
  Future<Map<int, String>> episodeTitles(
    MetadataRef season, {
    String language = 'en-US',
  }) async {
    final key = '${season.key}|$language';
    final cached = _episodeTitles[key];
    if (cached != null) return cached;
    try {
      final result = await registry.lookup(
        'tmdb',
        MetadataRequest(
          action: MetadataAction.children,
          kind: season.kind,
          ref: season,
          language: language,
        ),
      );
      if (_episodeTitles.length >= 64) _episodeTitles.clear();
      return _episodeTitles[key] = {
        for (final r in result.records)
          if (r.ref.episode != null) r.ref.episode!: r.title,
      };
    } on PluginException catch (e) {
      if (e.code == 'notFound' || e.code == 'unsupported') return const {};
      rethrow;
    }
  }

  Future<List<String>> alternativeTitles(MetadataRef ref) async {
    try {
      final result = await registry.lookup(
        'tmdb',
        MetadataRequest(
          action: MetadataAction.alternativeTitles,
          kind: ref.kind,
          ref: ref,
          language: language,
        ),
      );
      final titles = result.records.firstOrNull?.fields['alternativeTitles'];
      return titles is List ? titles.whereType<String>().toList() : const [];
    } on PluginException catch (e) {
      if (e.code == 'notFound' || e.code == 'unsupported') return const [];
      rethrow;
    }
  }

  Future<void> confirm(
    String id,
    MetadataRef selected, {
    bool userConfirmed = true,
  }) async {
    final job = repository.job(id);
    if (job['stage'] != 'awaitingSelection') {
      throw PluginException('conflict', appStrings.errRequeryCandidates);
    }
    final requiredKind = evidence(job['media_id'] as String).kind;
    if ([MediaKind.episode, MediaKind.season].contains(requiredKind) &&
        selected.kind != requiredKind) {
      throw PluginException('invalidInput', appStrings.errChooseEpisodeFirst);
    }
    final candidates = (jsonDecode(job['candidates'] as String) as List)
        .map((e) => MetadataRecord.fromJson(e as Map<String, dynamic>))
        .toList();
    if (!candidates.any((c) => c.ref.key == selected.key)) {
      throw PluginException(
        'invalidInput',
        appStrings.errCandidateNotThisQuery,
      );
    }
    await _run(id, () async {
      await _stage(id, 'fetching');
      final result = await registry.lookup(
        'tmdb',
        MetadataRequest(
          action: MetadataAction.details,
          kind: selected.kind,
          ref: selected,
          language: language,
        ),
      );
      await _validate(id);
      if (result.records.length != 1 ||
          result.records.single.ref.key != selected.key) {
        throw PluginException(
          'invalidMetadata',
          appStrings.errDetailIdentityMismatch,
        );
      }
      final media = job['media_id'] as String;
      final ancestors = await _onlineAncestors(media, selected);
      await _validate(id);
      _check(id);
      await library.write(_confirmMatch, (
        id,
        media,
        result.records.single,
        job['revision'] as int,
        userConfirmed,
        ancestors,
      ));
    });
  }

  static void _confirmMatch(
    LibraryWriteScope scope,
    (
      String id,
      String media,
      MetadataRecord record,
      int revision,
      bool userConfirmed,
      List<({String scope, MetadataRecord record})> ancestors,
    )
    a,
  ) {
    final (id, media, record, revision, userConfirmed, ancestors) = a;
    final repository = _metadataOf(scope);
    _checkRevision(repository, id);
    repository.stage(id, 'applying');
    repository.apply(
      media,
      record,
      sourceKey: 'tmdb',
      authority: 100,
      expectedRevision: revision,
      operationId: id,
      select: true,
      userConfirmed: userConfirmed,
    );
    scope.library.execute('DELETE FROM metadata_relations WHERE child_id=?', [
      media,
    ]);
    repository.attachHierarchy(media, ancestors, operationId: id);
    repository.stage(id, 'completed');
  }

  // ---- Manual edits, committed by the library writer.

  /// Locks [field] of [media] to [value]; null restores the matched value.
  Future<void> overrideField(
    String media,
    String field,
    Object? value, {
    required int expectedRevision,
  }) => library.write(_overrideField, (media, field, value, expectedRevision));

  static void _overrideField(
    LibraryWriteScope scope,
    (String, String, Object?, int) a,
  ) =>
      _metadataOf(scope)
          .overrideField(a.$1, a.$2, a.$3, expectedRevision: a.$4);

  /// Restores [field] of [media] to its matched value.
  Future<void> restoreField(String media, String field) =>
      library.write(_restoreField, (media, field));

  static void _restoreField(LibraryWriteScope scope, (String, String) a) {
    final repository = _metadataOf(scope);
    repository.overrideField(
      a.$1,
      a.$2,
      null,
      expectedRevision: repository.revision(a.$1),
    );
  }

  Future<void> selectArtwork(String media, ArtworkDescriptor artwork) =>
      library.write(_selectArtwork, (media, artwork));

  static void _selectArtwork(
    LibraryWriteScope scope,
    (String, ArtworkDescriptor) a,
  ) {
    final repository = _metadataOf(scope);
    repository.selectArtwork(
      a.$1,
      a.$2,
      expectedRevision: repository.revision(a.$1),
    );
  }

  /// Unlocks every locked artwork type of [media].
  Future<void> unlockArtwork(String media) =>
      library.write(_unlockArtwork, media);

  static void _unlockArtwork(LibraryWriteScope scope, String media) {
    final repository = _metadataOf(scope);
    for (final type in const ['poster', 'backdrop', 'thumbnail']) {
      if (repository.artworkLocked(media, type: type)) {
        repository.unlockArtwork(
          media,
          type: type,
          expectedRevision: repository.revision(media),
        );
      }
    }
  }

  /// Forgets the match and scraped data of [media].
  Future<void> reset(String media, {required int expectedRevision}) =>
      library.write(_reset, (
        media,
        expectedRevision,
        'reset:${DateTime.now().microsecondsSinceEpoch}',
      ));

  static void _reset(LibraryWriteScope scope, (String, int, String) a) =>
      _metadataOf(scope).reset(a.$1, expectedRevision: a.$2, operationId: a.$3);

  Future<void> chooseLocal(String id, int index) async {
    final job = repository.job(id);
    if (job['stage'] != 'awaitingSelection') {
      throw PluginException('conflict', appStrings.errReloadCandidates);
    }
    final records = (jsonDecode(job['candidates'] as String) as List)
        .map((e) => MetadataRecord.fromJson(e as Map<String, dynamic>))
        .toList();
    if (index < 0 ||
        index >= records.length ||
        !records[index].ref.provider.startsWith('nfo:')) {
      throw PluginException(
        'invalidInput',
        appStrings.errInvalidLocalCandidate,
      );
    }
    await _run(id, () async {
      final media = job['media_id'] as String;
      final record = records[index];
      _check(id);
      await library.write(_chooseLocal, (
        id,
        media,
        record,
        job['revision'] as int,
      ));
    });
  }

  static void _chooseLocal(
    LibraryWriteScope scope,
    (String id, String media, MetadataRecord record, int revision) a,
  ) {
    final (id, media, record, revision) = a;
    final repository = _metadataOf(scope);
    _checkRevision(repository, id);
    repository.apply(
      media,
      record,
      sourceKey: 'nfo:${record.ref.provider.substring(4)}:${record.ref.id}',
      authority: 200,
      expectedRevision: revision,
      operationId: id,
      select: true,
      userConfirmed: true,
      selectedRef: record.externalIds.firstOrNull ?? record.ref,
    );
    repository.stage(id, 'completed');
  }

  Future<void> children(String id, MetadataRef selected) async {
    final job = repository.job(id);
    final candidates = (jsonDecode(job['candidates'] as String) as List).map(
      (e) => MetadataRecord.fromJson(e as Map<String, dynamic>),
    );
    if (job['stage'] != 'awaitingSelection' ||
        !candidates.any((c) => c.ref.key == selected.key)) {
      throw PluginException('invalidInput', appStrings.errChooseSeriesFirst);
    }
    await _run(id, () async {
      await _stage(id, 'fetching');
      final result = await registry.lookup(
        'tmdb',
        MetadataRequest(
          action: MetadataAction.children,
          kind: selected.kind,
          ref: selected,
          language: language,
        ),
      );
      await _validate(id);
      await _stage(
        id,
        result.records.isEmpty ? 'unmatched' : 'awaitingSelection',
        candidates: result.records,
      );
    });
  }

  Future<void> refresh(String media) async {
    final ref = repository.association(media);
    if (ref == null) {
      throw PluginException('invalidInput', appStrings.errConfirmMatchFirst);
    }
    final server = ref.provider.startsWith('server:');
    if (!server &&
        (ref.provider != 'tmdb' ||
            ([MediaKind.season, MediaKind.episode].contains(ref.kind) &&
                ref.seriesId == null))) {
      await importSidecars(media);
      return;
    }
    final source = server ? ref.provider.substring(7) : null;
    final id = await _createJob(media, {
      ..._snapshot(media),
      'refresh': ref.toJson(),
      if (source != null)
        'sourceRevisions': {
          source: sources.configs.firstWhere((c) => c.id == source).revision,
        },
    });
    await _run(id, () async {
      await _stage(id, 'fetching');
      final request = MetadataRequest(
        action: MetadataAction.details,
        kind: ref.kind,
        ref: ref,
        language: language,
      );
      final result = server
          ? await sources.lookupMetadata(source!, request)
          : await registry.lookup('tmdb', request);
      await _validate(id);
      if (result.records.length != 1 ||
          result.records.single.ref.key != ref.key) {
        throw PluginException(
          'invalidMetadata',
          appStrings.errDetailIdentityMismatch,
        );
      }
      _check(id);
      await library.write(_applyRefresh, (
        id,
        media,
        result.records.single,
        server ? 'server:$source' : 'tmdb',
        server ? 300 : 100,
      ));
    });
  }

  static void _applyRefresh(
    LibraryWriteScope scope,
    (String id, String media, MetadataRecord record, String key, int authority)
    a,
  ) {
    final (id, media, record, key, authority) = a;
    final repository = _metadataOf(scope);
    _checkRevision(repository, id);
    repository.stage(id, 'applying');
    repository.apply(
      media,
      record,
      sourceKey: key,
      authority: authority,
      expectedRevision: repository.job(id)['revision'] as int,
      operationId: id,
    );
    repository.stage(id, 'completed');
  }

  Future<List<SourceEntry>> _directory(ResourceRef parent) async {
    final entries = <SourceEntry>[];
    int? offset = 0;
    do {
      final page = await sources.browse(
        parent.instanceId,
        BrowseRequest(node: parent, offset: offset!, limit: 200),
      );
      entries.addAll(page.entries);
      if (entries.length > 10000) {
        throw PluginException('quotaExceeded', appStrings.errCatalogTooLarge);
      }
      if (page.nextOffset != null && page.nextOffset! <= offset) {
        throw PluginException('invalidMetadata', appStrings.errCursorStuck);
      }
      offset = page.nextOffset;
    } while (offset != null);
    return entries;
  }

  MetadataRecord _adjacentArtwork(
    MetadataRecord record,
    List<SourceEntry> entries,
    String stem, {
    required bool directoryOwned,
  }) {
    final artwork = [...record.artwork];
    for (final file in entries.where((e) => !e.isFolder)) {
      final name = file.name.toLowerCase();
      final prefix = stem.toLowerCase();
      final type =
          name.startsWith('$prefix-poster.') ||
              directoryOwned && name.startsWith('poster.')
          ? 'poster'
          : name.startsWith('$prefix-fanart.') ||
                directoryOwned && name.startsWith('fanart.')
          ? 'backdrop'
          : name.startsWith('$prefix-thumb.')
          ? 'thumbnail'
          : null;
      if (type != null &&
          RegExp(r'\.(jpg|jpeg|png|webp)$').hasMatch(name) &&
          !artwork.any((a) => a.source?.id == file.ref.id)) {
        artwork.add(
          ArtworkDescriptor(
            id: '${file.ref.instanceId}:${file.ref.id}',
            type: type,
            source: file.ref,
          ),
        );
      }
    }
    return MetadataRecord(
      ref: record.ref,
      fields: record.fields,
      language: record.language,
      externalIds: record.externalIds,
      artwork: artwork,
      warnings: record.warnings,
      contentRevision: record.contentRevision,
    );
  }

  Future<List<({String scope, MetadataRecord record})>> _localAncestors(
    String media,
    MetadataRecord item,
    ResourceRef directory,
  ) async {
    if (![MediaKind.episode, MediaKind.season].contains(item.ref.kind)) {
      return [];
    }
    final config = sources.configs.firstWhere(
      (c) => c.id == directory.instanceId,
    );
    var root = config.kind.oauth ? config.cloudRootId : config.rootPath;
    // Folders of the file sources on this connection that found [media].
    final found = {
      for (final r in library.db.select(
        'SELECT DISTINCT e.file_source_id FROM evidence e JOIN resources r ON r.id=e.resource_id WHERE r.media_id=?',
        [media],
      ))
        r['file_source_id'],
    };
    final fileSourceRoots = library.fileSources().where(
      (f) => f['source'] == directory.instanceId && found.contains(f['id']),
    );
    for (final row in fileSourceRoots) {
      final candidate = row['root'] as String?;
      if (candidate != null &&
          candidate.length > root.length &&
          directory.id.startsWith(candidate)) {
        root = candidate;
      }
    }
    root = root.replaceFirst(RegExp(r'/+$'), '');
    var path = directory.id.replaceFirst(RegExp(r'/+$'), '');
    MetadataRecord? show, season;
    String? showKey, seasonKey;
    for (var level = 0; level < 3; level++) {
      if (!config.kind.oauth && path != root && !path.startsWith('$root/')) {
        break;
      }
      final entries = await _directory(
        ResourceRef(
          directory.instanceId,
          config.kind.oauth
              ? path
              : path.isEmpty
              ? '/'
              : path,
        ),
      );
      for (final name in ['tvshow.nfo', 'season.nfo']) {
        final file = entries
            .where((e) => !e.isFolder && e.name.toLowerCase() == name)
            .firstOrNull;
        if (file == null) continue;
        final result = await registry.lookup(
          'nfo',
          MetadataRequest(
            action: MetadataAction.details,
            kind: name == 'tvshow.nfo' ? MediaKind.series : MediaKind.season,
            attachment: file.ref,
          ),
        );
        var record = result.records.single;
        if (record.ref.kind !=
            (name == 'tvshow.nfo' ? MediaKind.series : MediaKind.season)) {
          continue;
        }
        record = _adjacentArtwork(
          record,
          entries,
          name.substring(0, name.length - 4),
          directoryOwned: true,
        );
        if (name == 'tvshow.nfo') {
          show = record;
          showKey = 'nfo:${directory.instanceId}:${file.ref.id}';
        } else if (season == null) {
          season = record;
          seasonKey = 'nfo:${directory.instanceId}:${file.ref.id}';
        }
      }
      if (show != null || path == root) break;
      if (config.kind.oauth) {
        // A bound subfolder is an additional ancestor boundary.
        if (fileSourceRoots.any((r) => r['root'] == path)) break;
        final parent = await sources.parent(
          ResourceRef(directory.instanceId, path),
        );
        if (parent == null) break;
        path = parent.id;
        continue;
      }
      final slash = path.lastIndexOf('/');
      if (slash < 0) break;
      path = path.substring(0, slash);
    }
    if (show == null) return [];
    final number = item.fields['season'] as int?;
    if (item.ref.kind == MediaKind.episode &&
        season == null &&
        number != null &&
        number >= 0) {
      seasonKey = '$showKey:season:$number';
      season = MetadataRecord(
        ref: MetadataRef(
          'local:${directory.instanceId}',
          MediaKind.season,
          seasonKey,
          season: number,
        ),
        fields: {
          'title': '${show.title} · S${number.toString().padLeft(2, '0')}',
          'kind': 'season',
          'season': number,
        },
      );
    }
    return [
      (scope: showKey!, record: show),
      if (season != null && item.ref.kind == MediaKind.episode)
        (scope: seasonKey!, record: season),
    ];
  }

  Future<List<({String scope, MetadataRecord record})>> _onlineAncestors(
    String media,
    MetadataRef ref,
  ) async {
    if (ref.seriesId == null ||
        ![MediaKind.episode, MediaKind.season].contains(ref.kind)) {
      return [];
    }
    final source =
        library.resources(media).firstOrNull?['source'] as String? ?? 'local';
    final show = (await registry.lookup(
      'tmdb',
      MetadataRequest(
        action: MetadataAction.details,
        kind: MediaKind.series,
        ref: MetadataRef('tmdb', MediaKind.series, ref.seriesId!),
        language: language,
      ),
    )).records.single;
    final ancestors = <({String scope, MetadataRecord record})>[
      (scope: 'tmdb:$source:${show.ref.key}', record: show),
    ];
    if (ref.kind == MediaKind.episode) {
      final seasonRef = show.children
          .where((s) => s.ref.season == ref.season)
          .firstOrNull
          ?.ref;
      if (seasonRef == null) {
        throw PluginException(
          'invalidMetadata',
          appStrings.errEpisodeSeasonMissing,
        );
      }
      final season = (await registry.lookup(
        'tmdb',
        MetadataRequest(
          action: MetadataAction.details,
          kind: MediaKind.season,
          ref: seasonRef,
          language: language,
        ),
      )).records.single;
      ancestors.add((scope: 'tmdb:$source:${season.ref.key}', record: season));
    }
    return ancestors;
  }

  /// Imports the NFO beside each file of [media]. With [skipUnreadable] an
  /// NFO that cannot be parsed (release-group ASCII art named like the video,
  /// oversized files) counts as absent instead of failing the import, so
  /// background matching can still search the catalog.
  Future<void> importSidecars(
    String media, {
    bool skipUnreadable = false,
  }) async {
    for (final resource in library.resources(media)) {
      final source = resource['source'] as String;
      final config = sources.configs.where((c) => c.id == source).firstOrNull;
      // Direct-open resources carry no directory grant and never trigger scraping.
      if (config == null || !config.isFileSource || !config.enabled) continue;
      final item = resource['item'] as String;
      final slash = item.lastIndexOf('/');
      if (slash < 0 && !config.kind.oauth) continue;
      final directory = config.kind.oauth
          ? await sources.parent(ResourceRef(source, item))
          : ResourceRef(source, item.substring(0, slash + 1));
      if (directory == null) continue;
      final id = await _createJob(media, {
        'sidecars': source,
        'sourceRevision': config.revision,
      });
      await _run(id, () async {
        await _stage(id, 'collecting');
        final entries = await _directory(directory);
        final stem = (resource['name'] as String).replaceFirst(
          RegExp(r'\.[^.]+$'),
          '',
        );
        final exact = entries
            .where(
              (e) =>
                  !e.isFolder &&
                  e.name.toLowerCase() == '${stem.toLowerCase()}.nfo',
            )
            .firstOrNull;
        final single =
            entries
                .where(
                  (e) =>
                      !e.isFolder &&
                      RegExp(
                        r'\.(mkv|mp4|avi|mov|m4v|ts|m2ts|webm|wmv)$',
                        caseSensitive: false,
                      ).hasMatch(e.name),
                )
                .length ==
            1;
        final generic = single && evidence(media).kind == MediaKind.movie
            ? entries
                  .where(
                    (e) => !e.isFolder && e.name.toLowerCase() == 'movie.nfo',
                  )
                  .firstOrNull
            : null;
        final nfo = exact ?? generic;
        final keys = <String>[];
        final records = <MetadataRecord>[];
        PluginException? parseFailure;
        for (final file in {
          ?nfo,
          if (exact != null && generic != null) generic,
        }) {
          try {
            final result = await registry.lookup(
              'nfo',
              MetadataRequest(
                action: MetadataAction.details,
                kind: evidence(media).kind,
                attachment: file.ref,
              ),
            );
            records.add(result.records.single);
            keys.add('nfo:$source:${file.ref.id}');
          } on PluginException catch (error) {
            parseFailure = error;
          }
        }
        if (records.isEmpty &&
            parseFailure != null &&
            !(skipUnreadable &&
                const {
                  'invalidMetadata',
                  'quotaExceeded',
                }.contains(parseFailure.code))) {
          throw parseFailure;
        }
        _check(id);
        await sources.reload();
        if (!sources.configs.any(
          (c) => c.id == source && c.enabled && c.revision == config.revision,
        )) {
          throw PluginException('cancelled', appStrings.errSourceConfigChanged);
        }
        _check(id);
        if (records.isEmpty) {
          // Keep last imported fields, visibly mark vanished NFO sources.
          await library.write(_markNfoMissing, media);
          final parsed = evidence(media);
          final selected = repository.association(media);
          final fallback = MetadataRecord(
            ref: MetadataRef(
              'local:$source',
              selected?.kind ?? parsed.kind,
              item,
            ),
            fields: {
              'kind': (selected?.kind ?? parsed.kind).name,
              if (parsed.season != null) 'season': parsed.season,
              if (parsed.episodes.isNotEmpty) 'episode': parsed.episodes.first,
            },
            externalIds: [?selected],
          );
          final enriched = _adjacentArtwork(
            fallback,
            entries,
            stem,
            directoryOwned: single,
          );
          final parents = await _localAncestors(media, enriched, directory);
          _check(id);
          if (enriched.artwork.isEmpty && parents.isEmpty) {
            await _stage(id, 'unmatched');
            return;
          }
          records.add(enriched);
          keys.add('filename:$source:$item');
        }
        var record = records.first;
        final selected = repository.association(media);
        final identity =
            record.externalIds.where((r) => r.provider == 'tmdb').firstOrNull ??
            record.externalIds.firstOrNull ??
            record.ref;
        bool conflicts(MetadataRecord a, MetadataRecord b) => a.externalIds.any(
          (i) => b.externalIds.any(
            (j) =>
                i.provider == j.provider && i.kind == j.kind && i.key != j.key,
          ),
        );
        final parsed = evidence(media);
        final kindConflict =
            parsed.episodes.isNotEmpty && record.ref.kind != MediaKind.episode;
        if (kindConflict ||
            records.skip(1).any((r) => conflicts(record, r)) ||
            (selected != null &&
                !repository.compatible(record, selected) &&
                !(selected.provider.startsWith('nfo:') &&
                    !repository.confirmed(media)))) {
          await _stage(
            id,
            'awaitingSelection',
            error: 'identityConflict',
            candidates: records,
          );
          return;
        }
        record = _adjacentArtwork(
          record,
          entries,
          stem,
          directoryOwned: single,
        );
        final ancestors = await _localAncestors(media, record, directory);
        await sources.reload();
        if (!sources.configs.any(
          (c) => c.id == source && c.enabled && c.revision == config.revision,
        )) {
          throw PluginException('cancelled', appStrings.errSourceConfigChanged);
        }
        _check(id);
        await library.write(_applySidecars, (
          id,
          media,
          selected,
          identity,
          record,
          keys.first,
          ancestors,
        ));
      });
    }
  }

  static void _applySidecars(
    LibraryWriteScope scope,
    (
      String id,
      String media,
      MetadataRef? selected,
      MetadataRef identity,
      MetadataRecord record,
      String key,
      List<({String scope, MetadataRecord record})> ancestors,
    )
    a,
  ) {
    final (id, media, selected, identity, record, key, ancestors) = a;
    final repository = _metadataOf(scope);
    _checkRevision(repository, id);
    if (selected == null ||
        selected.provider.startsWith('nfo:') && !repository.confirmed(media)) {
      repository.ensure(media);
      scope.library.execute(
        'UPDATE metadata_state SET association=? WHERE media_id=?',
        [jsonEncode(identity.toJson()), media],
      );
    }
    repository.apply(
      media,
      record,
      sourceKey: key,
      authority: key.startsWith('filename:') ? 0 : 200,
      expectedRevision: repository.job(id)['revision'] as int,
      operationId: id,
    );
    repository.attachHierarchy(media, ancestors, operationId: id);
    repository.stage(id, 'completed', candidates: [record]);
  }

  static void _markNfoMissing(LibraryWriteScope scope, String media) {
    final repository = _metadataOf(scope);
    for (final row in scope.library.select(
      "SELECT source_key FROM metadata_observations WHERE media_id=? AND source_key LIKE 'nfo:%'",
      [media],
    )) {
      repository.markMissing(media, row['source_key'] as String);
    }
  }

  /// Explicit batch command. Each item commits independently and retries remain
  /// bounded by provider transport.
  Future<Map<String, int>> importLibrary({
    void Function(int, int)? onProgress,
  }) async {
    final lease = 'batch:${DateTime.now().microsecondsSinceEpoch}';
    library.beginMetadataWork(lease);
    try {
      final rows = library.db.select('SELECT media_id FROM memberships');
      _stopBatch = false;
      var completed = 0, failed = 0, waiting = 0, unmatched = 0;
      for (final row in rows) {
        if (_disposed || library.isClosing || _stopBatch) break;
        final media = row['media_id'] as String;
        try {
          await importSidecars(media);
          if (repository.latestJob(media)?['stage'] == 'awaitingSelection') {
            waiting++;
          } else if (repository.latestJob(media)?['stage'] == 'completed') {
            completed++;
          } else {
            unmatched++;
          }
        } catch (_) {
          failed++;
        }
        onProgress?.call(completed + failed + waiting + unmatched, rows.length);
      }
      return {
        'completed': completed,
        'failed': failed,
        'waiting': waiting,
        'unmatched': unmatched,
      };
    } finally {
      library.endMetadataWork(lease);
    }
  }

  Future<void> dispose() async {
    cancelActive();
    _disposed = true;
    await registry.dispose();
  }
}
