import 'dart:async';

import '../../data/sync/sync_service.dart';
import '../space/space_model.dart';
import '../sync/space_events_lifecycle.dart';

import '../../data/analytics/analytics_service.dart';
import '../../data/diagnostics/diagnostics_bootstrap.dart';

import 'dart:io';
import 'dart:math';

import 'package:sqlite3/sqlite3.dart';

import '../../core/capabilities/source_capability.dart';
import '../../core/capabilities/metadata_capability.dart';
import '../../data/configuration/configuration_database.dart';
import '../../data/metadata/metadata_repository.dart';
import '../../data/library/library_database.dart';
import '../../data/library/library_work_executor.dart';
import 'library_work_executor.dart';
import '../../data/library/scan_status.dart';
import '../../data/library/library_repository.dart';
import '../sources/source_manager.dart';
import '../sources/source_space_sync.dart';
import 'file_source.dart';
import 'media_models.dart';
import '../../data/sources/source_config.dart';
import '../../l10n/l10n.dart';

/// Library business operations: identity, membership, source traversal and playback.
/// [LibraryRepository] owns SQL and metadata storage; [LibraryDatabase] owns
/// opening, schema migration and recovery. Media identity survives removal.
class LibraryService {
  /// [db] is the library database (data the App produces); [configuration]
  /// is `configuration.sqlite3` (what the user configured), in memory when
  /// omitted. The service owns and closes both.
  ///
  /// A library file gets a writer isolate, its only writer in this engine;
  /// with [ownWriter] this connection writes instead (the writer isolate's
  /// own service, benchmarks that time SQL on it).
  LibraryService(
    Database db, {
    Database? configuration,
    bool recoverInterrupted = true,
    bool watchExternalChanges = false,
    bool initialize = true,
    bool startSync = true,
    LibraryWorkExecutor? executor,
    bool ownWriter = false,
  }) {
    repository = LibraryRepository(
      db,
      configuration: configuration,
      recoverInterrupted: recoverInterrupted,
      initialize: initialize,
      onChanged: notifyChanged,
    );
    repository.workExecutor =
        executor ??
        (repository.backgroundQueries && !ownWriter
            ? LibraryWriteWorker(
                repository.databasePath,
                repository.configuration
                        .select('PRAGMA database_list')
                        .first['file']
                    as String,
              )
            : null);
    _sync = AccountSyncService(
      repository.configuration,
      db,
      executor: () => repository.workExecutor,
      writer: () => identical(writer, localWriter) ? null : writer,
    );
    writeScope = LibraryWriteScope(db, repository.configuration)
      ..register<LibraryService>(this)
      ..register<AccountSyncService>(_sync);
    localWriter = InlineLibraryWriter(writeScope);
    final worker = repository.workExecutor;
    writer = worker is LibraryWriter ? worker as LibraryWriter : localWriter;
    _guardConnection(ownWriter);
    _sync.restoreLocalProjections();
    space = SpaceModel(_sync);
    repository.sharedHidden = _sync.hiddenMedia;
    repository.metadata.sharedOverrides = _sync.mediaOverrides;
    _sync.addListener(notifyChanged);
    if (startSync) {
      _sync.start();
      try {
        (_eventsLifecycle = SpaceEventsLifecycle(_sync)).attach();
      } on Object {
        // No widgets binding (command-line tools): foreground by default.
      }
    }
    _dataVersion = repository.dataVersion;
    if (watchExternalChanges) {
      _externalWatch = Timer.periodic(
        const Duration(seconds: 2),
        (_) => checkExternalChanges(),
      );
    }
  }
  late final AccountSyncService _sync;

  /// The one writer of the library in this engine: the writer isolate's
  /// connection when the library is a file, else this connection.
  late final LibraryWriter writer;

  /// This service's own objects, as write operations see them when this
  /// connection is the writer (the writer isolate, in-memory libraries).
  late final LibraryWriteScope writeScope;
  late final InlineLibraryWriter localWriter;

  /// Runs [operation] on [writer] and announces the change.
  Future<R> write<A, R>(LibraryWrite<A, R> operation, A arguments) async {
    final result = await writer.write(operation, arguments);
    notifyChanged();
    return result;
  }

  static const _writeAudit = String.fromEnvironment('OPENPLAYX_WRITE_AUDIT');
  static final _reportedStrayWrites = <String>{};

  /// With a writer isolate, this connection only reads; a commit here is a
  /// write that bypassed [writer] and contends for the file lock. Debug
  /// builds refuse it so it is found; release builds report it once and let
  /// it through. `--dart-define=OPENPLAYX_WRITE_AUDIT=<file>` also records
  /// writes App code issues on an in-memory library (tests), without
  /// refusing them.
  void _guardConnection(bool ownWriter) {
    if (ownWriter) return;
    final separateWriter = !identical(writer, localWriter);
    if (!separateWriter && _writeAudit.isEmpty) return;
    var strict = false;
    assert(() {
      strict = separateWriter;
      return true;
    }());
    db.commitFilter = () {
      if (InlineLibraryWriter.active) return true;
      final frames = [
        for (final line in StackTrace.current.toString().split('\n'))
          if (line.trim().isNotEmpty &&
              !line.contains('(dart:') &&
              !line.contains('<asynchronous suspension>') &&
              !line.contains('package:sqlite3/') &&
              !line.contains('_guardConnection'))
            line.replaceFirst(RegExp(r'^#\d+\s+'), '').trim(),
      ];
      final layer = RegExp(
        r'package:openplayx/(capabilities|features|app|assistant|ui|playback)/',
      );
      final app = frames.where(layer.hasMatch).firstOrNull;
      // Only App code counts: a test or tool may arrange data on the file
      // directly.
      final issued = separateWriter
          ? frames.any((f) => f.contains('package:openplayx/'))
          : app != null;
      if (!issued) return true;
      final site = app ?? frames.firstOrNull ?? 'unknown';
      if (_writeAudit.isNotEmpty) {
        File(_writeAudit).writeAsStringSync(
          '---\n${frames.take(12).join('\n')}\n',
          mode: FileMode.append,
        );
      }
      if (_reportedStrayWrites.add(site) && separateWriter) {
        // ignore: avoid_print
        if (strict) print('Library write outside the writer at $site');
        unawaited(
          reportDiagnostic(
            StateError('Library write outside the writer at $site'),
            DiagnosticRole.main,
            StackTrace.current,
          ),
        );
      }
      return !strict;
    };
  }

  late final SpaceModel space;
  final _changes = StreamController<void>.broadcast();
  Stream<void> get changes => _changes.stream;
  Timer? _externalWatch;
  SpaceEventsLifecycle? _eventsLifecycle;
  final _followed = <SourceManager, StreamSubscription<SourceChange>>{};

  /// Keeps the library consistent with [sources]: a removed connection takes
  /// its file sources and what only they brought in along; a connection
  /// switched on or off shows or hides its media.
  void followSources(SourceManager sources) {
    sources.onLocalEdit = _sync.captureSourceEditClock;
    if (!identical(writer, localWriter)) sources.libraryWriter = writer;
    repository.connectionVisible = sources.sourceVisibleToAccount;
    _sync.sourceSync ??= SourceSpaceSync(_sync, sources).run;
    _sync.removeSpaceSources ??= (owner) async {
      for (final config in sources.configsOwnedBy(owner)) {
        await sources.remove(config.id);
      }
    };
    _followed[sources] ??= sources.changes.listen((change) {
      if (_closeRequested) return;
      switch (change) {
        case SourceRemoved(:final id):
          unawaited(removeFileSourcesOf(id).catchError((Object _) {}));
        case SourceDirectoryChanged():
        case SourceEnabledChanged():
          if (change case SourceEnabledChanged(:final id, :final enabled)) {
            _sync.setSourceEnabled(id, enabled);
          }
          _sync.accountChanged();
          _sync.requestDataSync();
          notifyChanged();
      }
    });
  }

  int _dataVersion = 0;
  bool _inTransaction = false;
  bool _databaseClosed = false;
  void notifyChanged() {
    if (_closeRequested || _changes.isClosed) return;
    if (_inTransaction) return;
    // Leading + trailing throttle while background metadata work runs; it emits several
    // changes per item and every listener rebuilds with synchronous queries.
    if (_notifyTimer != null) {
      _notifyPending = true;
      return;
    }
    _changes.add(null);
    if (_running.isEmpty) return;
    _notifyTimer = Timer(const Duration(milliseconds: 300), () {
      _notifyTimer = null;
      if (_notifyPending) {
        _notifyPending = false;
        notifyChanged();
      }
    });
  }

  Timer? _notifyTimer;

  /// Metadata scraping progress (done/total) for the library page header.
  ({int done, int total}) metadataProgress() => repository.metadataProgress();

  /// Scraping progress of the media found by one file source.
  ({int done, int total}) metadataProgressFor(String fileSource) =>
      repository.metadataProgressFor(fileSource);
  final _priorityRequests = StreamController<void>.broadcast();

  /// Fires when a visible item was moved to the front of the metadata queue.
  Stream<void> get priorityRequests => _priorityRequests.stream;

  /// Raises metadata priority for items the user is looking at (recent list,
  /// detail page, visible library entries). Already-processed items are no-ops.
  void prioritizeMetadata(Iterable<String> mediaIds) {
    if (_closeRequested || _databaseClosed) return;
    final ids = mediaIds.toSet().toList();
    if (ids.isEmpty) return;
    unawaited(
      writer.write(_prioritize, ids).then((raised) {
        if (raised > 0 && !_priorityRequests.isClosed) {
          _priorityRequests.add(null);
        }
      }, onError: (Object _) {}),
    );
  }

  static int _prioritize(LibraryWriteScope scope, List<String> ids) =>
      scope.get<LibraryService>().repository.prioritizeMetadata(ids);

  bool _notifyPending = false;

  void checkExternalChanges() {
    if (_closeRequested) return;
    final version = repository.dataVersion;
    if (version != _dataVersion) {
      _dataVersion = version;
      notifyChanged();
    }
  }

  void _closeDatabase() {
    if (_databaseClosed) return;
    _databaseClosed = true;
    _externalWatch?.cancel();
    _notifyTimer?.cancel();
    _notifyTimer = null;
    _notifyPending = false;
    unawaited(_priorityRequests.close());
    unawaited(_changes.close());
    repository.close();
  }

  late final LibraryRepository repository;

  /// Compatibility access for metadata and assistant persistence. New library
  /// operations belong in LibraryRepository rather than issuing SQL here.
  Database get db => repository.db;

  /// `configuration.sqlite3`: the user's settings (ASR backends, external
  /// services, assistant model, metadata settings, file sources).
  Database get configuration => repository.configuration;
  MetadataRepository get metadata => repository.metadata;
  bool get isClosing => _closeRequested;
  void beginMetadataWork(String id) {
    if (_closeRequested) throw StateError(appStrings.errLibraryClosing);
    _running.add("metadata:$id");
  }

  void endMetadataWork(String id) {
    _running.remove("metadata:$id");
    if (_closeRequested && _running.isEmpty) _closeDatabase();
  }

  final Set<String> _running = {};
  bool _closeRequested = false;
  static String _id() =>
      '${DateTime.now().microsecondsSinceEpoch}-${Random.secure().nextInt(1 << 32)}';
  static Future<LibraryService> open({
    bool recoverInterrupted = true,
    bool watchExternalChanges = true,
    String databaseName = 'library.sqlite3',
  }) async {
    final db = await LibraryDatabase.open(databaseName);
    Database? configuration;
    try {
      configuration = await ConfigurationDatabase.open();
      final executor = LibraryWriteWorker.shared(
        db.select('PRAGMA database_list').first['file'] as String,
        configuration.select('PRAGMA database_list').first['file'] as String,
      );
      try {
        await executor.request('initialize', {'recover': recoverInterrupted});
      } catch (_) {
        executor.close();
        rethrow;
      }
      final service = LibraryService(
        db,
        configuration: configuration,
        recoverInterrupted: recoverInterrupted,
        watchExternalChanges: watchExternalChanges,
        initialize: false,
        executor: executor,
      );
      service.repository.workExecutor = executor;
      return service;
    } catch (_) {
      db.close();
      configuration?.close();
      rethrow;
    }
  }

  static Future<LibraryService> openPaths(
    String libraryPath,
    String configurationPath, {
    bool recoverInterrupted = true,
    bool watchExternalChanges = true,
    bool startSync = true,
  }) async {
    final db = LibraryDatabase.openPath(libraryPath),
        configuration = sqlite3.open(configurationPath);
    configuration.execute(
      'PRAGMA busy_timeout=${LibraryDatabase.busyTimeout.inMilliseconds}',
    );
    final executor = LibraryWriteWorker(libraryPath, configurationPath);
    try {
      await executor.request('initialize', {'recover': recoverInterrupted});
      final service = LibraryService(
        db,
        configuration: configuration,
        initialize: false,
        executor: executor,
        startSync: startSync,
        watchExternalChanges: watchExternalChanges,
      );
      service.repository.workExecutor = executor;
      return service;
    } catch (_) {
      executor.close();
      db.close();
      configuration.close();
      rethrow;
    }
  }

  T transaction<T>(T Function() action) {
    if (_inTransaction) return action();
    _inTransaction = true;
    try {
      final result = repository.transaction(action);
      _inTransaction = false;
      notifyChanged();
      return result;
    } catch (_) {
      _inTransaction = false;
      rethrow;
    }
  }

  /// File sources (a connection plus one chosen folder) with their scan
  /// state: `id`, `source`, `root`, `name`, `enabled`, `status`, `error`.
  List<Map<String, Object?>> fileSources() => repository
      .fileSources()
      .where(
        (row) => repository.connectionVisibleToAccount(row['source'] as String),
      )
      .toList();

  /// [fileSources] as models.
  List<FileSource> fileSourceList() => [
    for (final row in fileSources()) FileSource.fromRow(row),
  ];

  /// Detects exact duplicate, parent-covers-existing, and child-covered-by-
  /// existing overlaps for [root] against existing file sources on
  /// [connectionId]. Internal `sync:` rows are excluded.
  List<ScopeOverlap> detectScopeOverlaps(String connectionId, String? root) {
    final overlaps = <ScopeOverlap>[];
    for (final existing in fileSourceList()) {
      if (existing.id.startsWith('sync:') ||
          existing.connectionId != connectionId) {
        continue;
      }
      final kind = compareScopeRoots(root, existing.root);
      if (kind != null) {
        overlaps.add(ScopeOverlap(kind: kind, existing: existing));
      }
    }
    overlaps.sort((a, b) => a.kind.index.compareTo(b.kind.index));
    return overlaps;
  }

  void setFileSourceEnabled(String id, bool enabled) {
    repository.setFileSourceEnabled(id, enabled);
    final source = configuration.select(
      'SELECT source_id FROM file_sources WHERE id=?',
      [id],
    ).firstOrNull;
    if (source != null)
      _sync.captureSourceConfigurationEdit(source['source_id'] as String);
    _sync.requestDataSync();
    notifyChanged();
  }

  void renameFileSource(String id, String name) {
    if (name.trim().isEmpty) throw ArgumentError(appStrings.errNameRequired);
    repository.renameFileSource(id, name.trim());
    notifyChanged();
  }

  /// Adds a file source on [source] (a connection), optionally limited to
  /// the folder [root]. Returns its id.
  String addFileSource(
    String source, {
    String? root,
    String? name,
    SourceEntry? rootEntry,
  }) {
    final id = _id();
    repository.insertFileSource(
      id,
      source,
      root,
      name?.trim().isEmpty == true ? null : name,
    );
    _sync.shareFolder(source, root, selected: true);
    if (rootEntry?.media != null) {
      final media = register(rootEntry!);
      transaction(() => _observe(id, media));
    }
    notifyChanged();
    return id;
  }

  /// [addFileSource] from the main isolate: the configuration is written
  /// here, what [rootEntry] brings into the library by the writer.
  Future<String> addFileSourceAsync(
    String source, {
    String? root,
    String? name,
    SourceEntry? rootEntry,
  }) async {
    final id = _id();
    repository.insertFileSource(
      id,
      source,
      root,
      name?.trim().isEmpty == true ? null : name,
    );
    _sync.shareFolder(source, root, selected: true);
    if (rootEntry?.media != null) {
      await write(_observeEntry, (id, rootEntry!));
    }
    notifyChanged();
    return id;
  }

  static void _observeEntry(
    LibraryWriteScope scope,
    (String fileSource, SourceEntry entry) a,
  ) {
    final library = scope.get<LibraryService>();
    library._observe(a.$1, library.register(a.$2));
  }

  /// [addToHome] from the main isolate.
  Future<String> addToHomeAsync(
    String source, {
    String? root,
    String? name,
    SourceEntry? entry,
  }) async {
    final existing = fileSourceList()
        .where(
          (f) =>
              !f.id.startsWith('sync:') &&
              f.connectionId == source &&
              compareScopeRoots(root, f.root) == ScopeOverlapKind.exact,
        )
        .firstOrNull;
    if (existing != null) {
      if (!existing.enabled) setFileSourceEnabled(existing.id, true);
      return existing.id;
    }
    return addFileSourceAsync(source, root: root, name: name, rootEntry: entry);
  }

  /// Reuses a confirmed scope, including disabled bindings, on retries.
  String addToHome(
    String source, {
    String? root,
    String? name,
    SourceEntry? entry,
  }) {
    final existing = fileSourceList()
        .where(
          (f) =>
              !f.id.startsWith('sync:') &&
              f.connectionId == source &&
              compareScopeRoots(root, f.root) == ScopeOverlapKind.exact,
        )
        .firstOrNull;
    if (existing != null) {
      if (!existing.enabled) setFileSourceEnabled(existing.id, true);
      return existing.id;
    }
    return addFileSource(source, root: root, name: name, rootEntry: entry);
  }

  /// Persist work before returning to the home page. The service owns its
  /// lifetime; errors remain in the binding's state for an in-place retry.
  void startScan(String id, SourceManager sources) {
    if (_closeRequested) throw StateError(appStrings.errLibraryClosing);
    if (_running.contains(id)) return;
    final binding = fileSourceList().firstWhere((f) => f.id == id);
    final config = sources.configs.firstWhere(
      (c) => c.id == binding.connectionId,
    );
    unawaited(
      write(_prepareScan, (
        id,
        binding.root ?? '',
        config.revision,
      )).then((_) => scan(id, sources)).catchError((Object _) {}),
    );
  }

  static void _prepareScan(
    LibraryWriteScope scope,
    (String id, String root, int revision) a,
  ) {
    final repository = scope.get<LibraryService>().repository;
    final (id, root, revision) = a;
    final prior = repository.scanTask(id).firstOrNull;
    if (prior == null || prior['revision'] != revision) {
      repository.removeScanTask(id);
      repository.insertScanTask(id, _id(), revision);
      repository.insertScanRoot(id, root);
    }
    repository.markScanRunning(id);
  }

  /// Restore interrupted traversal using its saved page cursor.
  Future<void> recoverScans(SourceManager sources) async {
    await sources.load();
    if (_closeRequested) return;
    for (final binding in fileSourceList()) {
      final config = sources.configs
          .where((c) => c.id == binding.connectionId)
          .firstOrNull;
      if (binding.enabled &&
          config?.enabled == true &&
          config!.scanMode != ScanMode.disabled &&
          (binding.status == ScanStatus.interrupted || binding.scanning) &&
          repository.scanTask(binding.id).isNotEmpty) {
        startScan(binding.id, sources);
      }
    }
  }

  String _content(SourceEntry entry) {
    final info = entry.media;
    if (info != null) {
      final known = repository
          .sourceMedia(entry.ref.instanceId, info.id)
          .firstOrNull;
      if (known != null) {
        final media = known['media_id'] as String;
        _serverMetadata(media, entry);
        return media;
      }
    }
    if (info != null && info.parentId != null) {
      final visited = <String>{info.id};
      String? parent = info.parentId;
      while (parent != null) {
        if (!visited.add(parent)) {
          throw PluginException('invalidInput', appStrings.errSeasonCycle);
        }
        parent =
            repository
                    .sourceParent(entry.ref.instanceId, parent)
                    .firstOrNull?['parent_key']
                as String?;
      }
    }
    final media = _id();
    repository.insertMedia(media, info?.title ?? entry.name);
    if (info != null) {
      repository.insertSourceMedia(
        entry.ref.instanceId,
        info.id,
        media,
        info.kind,
        info.parentId,
        info.year,
        info.season,
        info.episode,
      );
    }
    _serverMetadata(media, entry);
    return media;
  }

  void _serverMetadata(String media, SourceEntry entry) {
    final info = entry.media;
    if (info == null) return;
    final kind = MediaKind.values.where((k) => k.name == info.kind).firstOrNull;
    if (kind == null) return;
    final record = metadataFromSource(info, entry.ref.instanceId);
    final selected = metadata.association(media);
    if (selected != null && !metadata.compatible(record, selected)) return;
    metadata.apply(
      media,
      record,
      sourceKey: 'server:${entry.ref.instanceId}',
      authority: 300,
      expectedRevision: metadata.revision(media),
      operationId: _id(),
      select: selected == null,
    );
  }

  void _observe(String fileSource, String media) {
    repository.observeMedia(fileSource, media);
    repository.observeMembership(media, DateTime.now().millisecondsSinceEpoch);
    repository.queueMetadata(media);
  }

  List<Row> children(String media, {int offset = 0, int limit = 40}) =>
      repository.children(media, limit, offset);

  /// [register] from the main isolate.
  Future<String> registerAsync(SourceEntry entry, {String? localPath}) =>
      write(_registerEntry, (entry, localPath));

  static String _registerEntry(
    LibraryWriteScope scope,
    (SourceEntry, String?) a,
  ) => scope.get<LibraryService>().register(a.$1, localPath: a.$2);

  String register(SourceEntry entry, {String? localPath}) => transaction(() {
    final media = _register(entry, localPath: localPath);
    final size = entry.size;
    if (size != null && !entry.isFolder) {
      repository.setResourceSize(entry.ref.instanceId, entry.ref.id, size);
    }
    return media;
  });

  String _register(SourceEntry entry, {String? localPath}) {
    final existing = repository.mediaForLocator(
      entry.ref.instanceId,
      entry.ref.id,
    );
    if (existing.isNotEmpty) {
      final media = existing.first['media_id'] as String;
      repository.ensureLocator(
        entry.ref.instanceId,
        entry.ref.id,
        existing.first['id'] as String,
      );
      if (entry.isDisc) {
        final folder = entry.ref.id.split(RegExp(r'[/\\]')).last;
        if (folder != entry.name) {
          repository.renameDisc(
            media,
            existing.first['id'] as String,
            folder,
            entry.name,
          );
        }
      }
      _serverMetadata(media, entry);
      return media;
    }
    if (localPath != null) {
      final local = repository.localResource(localPath);
      if (local.isNotEmpty) {
        repository.ensureLocator(
          entry.ref.instanceId,
          entry.ref.id,
          local.first['id'] as String,
        );
        return local.first['media_id'] as String;
      }
    }
    final media = _content(entry);
    if (entry.isFolder) return media;
    final resource = _id();
    repository.insertResource(
      resource,
      media,
      entry.ref.instanceId,
      entry.ref.id,
      entry.name,
    );
    repository.insertLocator(entry.ref.instanceId, entry.ref.id, resource);
    if (localPath != null) {
      repository.insertLocalIdentity(localPath, resource);
    }
    return media;
  }

  /// Media whose files are all hidden dot files (macOS `._movie.mp4` sidecars,
  /// kept from scans before those were filtered) never show in the library.
  List<Row> query({
    String search = '',
    String? source,
    String? contentType,
    int? year,
    bool? watched,
    int offset = 0,
    int limit = 40,
  }) {
    if (offset < 0 || limit < 1 || limit > 200) {
      throw ArgumentError(appStrings.errInvalidPagingShort);
    }
    return repository.query(
      search: search,
      source: source,
      contentType: contentType,
      year: year,
      watched: watched,
      offset: offset,
      limit: limit,
    );
  }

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
  }) {
    if (offset < 0 || limit < 1 || limit > 200) {
      throw ArgumentError(appStrings.errInvalidPagingShort);
    }
    return repository.queryAsync(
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
    );
  }

  /// The choices for browsing the library without typing a search.
  Future<LibraryFacets> browseFacetsAsync() async =>
      LibraryFacets.fromRows(await repository.homeDataAsync('facets'));

  List<Row> resources(String media) => repository.resources(media);

  /// Files to play [media] from: every shown version of the same movie or
  /// episode, largest first.
  List<Row> versions(String media) => repository.versions(media);

  /// [versions] as models, largest first.
  List<MediaVersion> versionList(String media) => [
    for (final row in versions(media)) MediaVersion.fromRow(row),
  ];

  /// Children of [media] (seasons, episodes, extras) as models.
  List<MediaItem> childItems(String media, {int limit = 40}) => [
    for (final row in children(media, limit: limit)) MediaItem.fromRow(row),
  ];

  /// Other parts of [media]'s collection as models.
  List<MediaItem> collectionItems(String media) => [
    for (final row in collection(media)) MediaItem.fromRow(row),
  ];

  /// Watch progress of resource [resource], if it was ever played.
  WatchProgress? progressOf(String resource) => switch (checkpoint(resource)) {
    final row? => WatchProgress.fromRow(row),
    null => null,
  };

  /// Other library items in the same film collection (including [media]).
  List<Row> collection(String media) {
    final collection = metadata.fields(media)['collection'];
    final id = collection is Map ? collection['id'] : null;
    return id is String
        ? repository.collectionMembers(id, preferredMedia: media)
        : const [];
  }

  /// The playable resources of a movie, or of every episode under a series.
  List<String> playableResources(String media) {
    final result = <String>[];
    final seen = <String>{};
    void visit(String id, int depth) {
      if (!seen.add(id)) return;
      result.addAll(resources(id).map((r) => r['id'] as String));
      if (depth >= 2) return;
      for (final child in children(id, limit: 500)) {
        visit(child['id'] as String, depth + 1);
      }
    }

    visit(media, 0);
    return result;
  }

  /// Every playable resource has been watched to the end.
  bool isWatched(String media) {
    final all = playableResources(media);
    return all.isNotEmpty && all.every((r) => checkpoint(r)?['completed'] == 1);
  }

  /// [setWatched] from the main isolate.
  Future<void> setWatchedAsync(String media, bool watched) =>
      write(_setWatched, (media, watched));

  static void _setWatched(LibraryWriteScope scope, (String, bool) a) =>
      scope.get<LibraryService>().setWatched(a.$1, a.$2);

  /// Marks a movie, or every episode of a series, as watched or unwatched.
  void setWatched(String media, bool watched) => transaction(() {
    for (final resource in playableResources(media)) {
      if (!watched) {
        repository.resetProgress(resource);
        continue;
      }
      final duration = checkpoint(resource)?['duration'];
      final length = duration is int && duration > 0 ? duration : 1;
      final session = beginSession(resource);
      repository.saveProgress(
        length,
        length,
        DateTime.now().millisecondsSinceEpoch,
        1,
        resource,
        session,
      );
    }
  });
  void rename(String media, String title) {
    if (title.trim().isEmpty) throw ArgumentError(appStrings.errTitleRequired);
    transaction(
      () => metadata.overrideField(
        media,
        'title',
        title.trim(),
        expectedRevision: metadata.revision(media),
      ),
    );
  }

  /// Hide a title from the poster wall; later scans do not bring it back.
  /// Files, media records and progress are untouched.
  void hide(String media) => transaction(() {
    // All versions, or the next one would stand in for the hidden title.
    for (final version in repository.versionGroup(media)) {
      repository.ignoreMedia(version);
      repository.removeMembership(version);
    }
  });
  void clearIgnored() => transaction(() => repository.clearAllIgnored());

  /// Clears every scraped match and reclaims the space, on the writer.
  /// Projections are rebuilt in bounded transactions, so another engine's
  /// writes wait at most one batch.
  Future<void> clearScrapedMetadata() async {
    await writer.write(_clearScraped, null);
    String? after = '';
    while (after != null) {
      after = await writer.write<String, String?>(_rebuildProjections, after);
    }
    notifyChanged();
    await writer.write(_vacuum, null, transaction: false);
  }

  static void _clearScraped(LibraryWriteScope scope, Null _) =>
      scope.get<LibraryService>().metadata.clearScrapedRows(rebuild: false);

  static String? _rebuildProjections(LibraryWriteScope scope, String after) =>
      scope.get<LibraryService>().metadata.rebuildBatch(after);

  static void _vacuum(LibraryWriteScope scope, Null _) =>
      scope.get<LibraryService>().metadata.vacuum();

  /// Browse explicitly selected scope, preserving source identities. Only a fully
  /// successful traversal marks old observations unavailable; failures retain data.
  Future<void> scan(String fileSource, SourceManager sources) async {
    if (!_running.add(fileSource)) throw StateError(appStrings.errScanRunning);
    var analyticsSuccess = false;
    final analyticsTimer = Stopwatch()..start();
    var analyticsCount = 0;
    var batch = _id();
    try {
      final b = repository.fileSource(fileSource);
      if (b == null) throw StateError(appStrings.errFileSourceMissing);
      if (b['enabled'] == 0) throw StateError(appStrings.errFileSourceDisabled);
      await sources.load();
      final source = b['source'] as String;
      final config = sources.configs.firstWhere((c) => c.id == source);
      if (!config.enabled || config.scanMode == ScanMode.disabled) {
        throw StateError(appStrings.errSourceScanDisabled);
      }
      var scanRoot = config.rootPath;
      if (config.kind == SourceKind.local) {
        try {
          scanRoot = await Directory(scanRoot).resolveSymbolicLinks();
        } catch (_) {}
      }
      final revision = config.revision;
      batch = await write(_beginScan, (
        fileSource,
        batch,
        revision,
        b['root'] as String? ?? '',
      ));
      var requests = 0;
      while (true) {
        final work = repository.nextScanNode(fileSource).firstOrNull;
        if (work == null) break;
        final nodeId = work['node'] as String;
        final node = nodeId.isEmpty ? null : ResourceRef(source, nodeId);
        final offset = work['offset'] as int;
        if (_closeRequested) throw StateError(appStrings.errLibraryClosing);
        if (++requests % 100 == 0) await Future<void>.delayed(Duration.zero);
        final page = await sources.browse(
          source,
          BrowseRequest(node: node, offset: offset),
        );
        await sources.reload();
        if (!sources.configs.any(
              (c) => c.id == source && c.enabled && c.revision == revision,
            ) ||
            !repository.fileSourceExists(fileSource)) {
          throw StateError(appStrings.errScanBindingChanged);
        }
        for (var start = 0; start < page.entries.length; start += 200) {
          if (_closeRequested) throw StateError(appStrings.errLibraryClosing);
          if (!repository.fileSourceExists(fileSource) ||
              !sources.configs.any(
                (c) => c.id == source && c.enabled && c.revision == revision,
              )) {
            throw StateError(appStrings.errScanBindingChanged);
          }
          final end = min(start + 200, page.entries.length);
          final entries = page.entries.sublist(start, end);
          final executor = repository.workExecutor;
          if (executor == null) {
            analyticsCount += await write(_ingestScanBatch, (
              entries,
              config,
              scanRoot,
              fileSource,
              batch,
              sources.scanExtensions.toList(),
            ));
          } else {
            analyticsCount += await executor.request('scanBatch', {
              'entries': entries,
              'config': config,
              'root': scanRoot,
              'scope': fileSource,
              'batch': batch,
              'extensions': sources.scanExtensions.toList(),
            }) as int;
            notifyChanged();
          }
          if (end < page.entries.length) {
            await Future<void>.delayed(Duration.zero);
          }
        }
        final next = page.nextOffset;
        if (next != null && next <= offset) {
          throw StateError(appStrings.errSourceCursorStuck);
        }
        await write(_advanceScanNode, (
          next ?? offset,
          next == null ? 1 : 0,
          fileSource,
          nodeId,
        ));
      }
      final executor = repository.workExecutor;
      if (executor == null) {
        await write(_finishScan, (fileSource, batch));
      } else {
        await executor.request('finishScan', {
          'scope': fileSource,
          'batch': batch,
        });
      }
      _sync.captureScanClock(fileSource);
      analyticsSuccess = true;
    } catch (error) {
      try {
        await write(_markScanFailed, (
          error is PluginException
              ? error.message
              : appStrings.errScanIncomplete,
          fileSource,
        ));
      } catch (_) {
        // The library is closing; the interrupted scan resumes next time.
      }
      rethrow;
    } finally {
      _running.remove(fileSource);
      notifyChanged();
      unawaited(
        AnalyticsService.instance.capture('library_scan_completed', {
          'success': analyticsSuccess,
          'duration_ms': analyticsTimer.elapsedMilliseconds,
          'item_count': analyticsCount,
        }),
      );
      if (_closeRequested && _running.isEmpty) _closeDatabase();
    }
  }

  static String _beginScan(
    LibraryWriteScope scope,
    (String fileSource, String batch, int revision, String root) a,
  ) {
    final repository = scope.get<LibraryService>().repository;
    final (fileSource, batch, revision, root) = a;
    repository.markScanRunning(fileSource);
    final prior = repository.scanTask(fileSource).firstOrNull;
    if (prior != null && prior['revision'] == revision) {
      return prior['batch'] as String;
    }
    repository.removeScanTask(fileSource);
    repository.insertScanTask(fileSource, batch, revision);
    repository.insertScanRoot(fileSource, root);
    return batch;
  }

  static int _ingestScanBatch(
    LibraryWriteScope scope,
    (
      List<SourceEntry>,
      SourceConfig,
      String root,
      String fileSource,
      String batch,
      List<String> extensions,
    )
    a,
  ) => scope.get<LibraryService>().ingestScanBatch(
    a.$1,
    a.$2,
    a.$3,
    a.$4,
    a.$5,
    a.$6,
  );

  static void _advanceScanNode(
    LibraryWriteScope scope,
    (int offset, int done, String fileSource, String node) a,
  ) => scope.get<LibraryService>().repository.advanceScanNode(
    a.$1,
    a.$2,
    a.$3,
    a.$4,
  );

  static void _finishScan(LibraryWriteScope scope, (String, String) a) =>
      scope.get<LibraryService>().finishScan(a.$1, a.$2);

  static void _markScanFailed(LibraryWriteScope scope, (String, String) a) =>
      scope.get<LibraryService>().repository.markScanFailed(a.$1, a.$2);

  void finishScan(String scope, String batch) => transaction(() {
    repository.markUnseenResourcesMissing(scope, batch);
    repository.removeScanTask(scope);
    repository.markScanComplete(scope);
  });

  int ingestScanBatch(
    List<SourceEntry> entries,
    SourceConfig config,
    String scanRoot,
    String fileSource,
    String batch,
    List<String> extensions,
  ) {
    final source = config.id;
    var count = 0;
    transaction(() {
      for (final entry in entries) {
        if (entry.ref.instanceId != source) {
          throw StateError(appStrings.errSourceIdentityMismatch);
        }
        final prefix = scanRoot;
        final normalized = entry.ref.id.replaceAll('\\', '/');
        final root = prefix
            .replaceAll('\\', '/')
            .replaceFirst(RegExp(r'/+$'), '');
        final relative = normalized.startsWith('$root/')
            ? normalized.substring(root.length + 1)
            : normalized;
        if (config.isFileSource && config.excludedFromScan(relative)) {
          continue;
        }
        if (!_sync.scanAllows(source, entry.ref.id, folder: entry.isFolder)) {
          continue;
        }
        if (entry.isFolder) {
          if (entry.media != null) {
            final container = register(entry);
            transaction(() => _observe(fileSource, container));
          }
          repository.enqueueScanNode(fileSource, entry.ref.id);
          continue;
        }
        if (config.isFileSource &&
            !entry.isDisc &&
            !matchesScanExtension(entry.name, extensions)) {
          continue;
        }
        count++;
        final media = register(
          entry,
          localPath: config.kind == SourceKind.local ? entry.ref.id : null,
        );
        transaction(() {
          final resource =
              resourceFor(entry.ref)?['id'] ?? resources(media).first['id'];
          repository.observeResource(fileSource, resource as String, batch);
          _observe(fileSource, media);
        });
      }
    });
    return count;
  }

  /// Valid media files the running scan of [fileSource] has found so far.
  int scannedMediaCount(String fileSource) =>
      repository.scannedMediaCount(fileSource).first['n'] as int;

  /// Available playable titles found by a scope, including completed scans.
  int fileSourceMediaCount(String id) => repository.fileSourceMediaCount(id);

  /// Title of media [id], if it exists.
  String? mediaTitle(String id) =>
      db.select('SELECT title FROM media WHERE id=?', [
            id,
          ]).firstOrNull?['title']
          as String?;

  Row? resourceFor(ResourceRef ref) =>
      repository.resourceFor(ref.instanceId, ref.id).firstOrNull;
  Row? checkpoint(String resource) =>
      repository.checkpoint(resource).firstOrNull;

  /// The subtitle last chosen for [resource] (encoded by the player).
  String? subtitleChoice(String resource) =>
      repository.subtitleChoice(resource).firstOrNull?['choice'] as String?;

  /// [saveSubtitleChoice] from the main isolate.
  Future<void> saveSubtitleChoiceAsync(String resource, String choice) =>
      writer.write(_saveSubtitleChoice, (resource, choice));

  static void _saveSubtitleChoice(
    LibraryWriteScope scope,
    (String, String) a,
  ) => scope.get<LibraryService>().saveSubtitleChoice(a.$1, a.$2);

  void saveSubtitleChoice(String resource, String choice) =>
      repository.saveSubtitleChoice(
        resource,
        choice,
        DateTime.now().millisecondsSinceEpoch,
      );

  /// [beginSession] from the main isolate.
  Future<String> beginSessionAsync(String resource) =>
      writer.write(_beginSession, resource);

  static String _beginSession(LibraryWriteScope scope, String resource) =>
      scope.get<LibraryService>().beginSession(resource);

  String beginSession(String resource) {
    final session = _id();
    repository.beginSession(
      resource,
      session,
      DateTime.now().millisecondsSinceEpoch,
    );
    return session;
  }

  /// [saveProgress] from the main isolate.
  Future<void> saveProgressAsync(
    String resource,
    String session,
    Duration position,
    Duration duration, {
    bool completed = false,
  }) async {
    if (position.isNegative || duration <= Duration.zero) return;
    await writer.write(_saveProgress, (
      resource,
      session,
      position,
      duration,
      completed,
    ));
  }

  static void _saveProgress(
    LibraryWriteScope scope,
    (String, String, Duration, Duration, bool) a,
  ) => scope.get<LibraryService>().saveProgress(
    a.$1,
    a.$2,
    a.$3,
    a.$4,
    completed: a.$5,
  );

  void saveProgress(
    String resource,
    String session,
    Duration position,
    Duration duration, {
    bool completed = false,
  }) {
    if (position.isNegative || duration <= Duration.zero) return;
    repository.saveProgress(
      position.inMilliseconds.clamp(0, duration.inMilliseconds),
      duration.inMilliseconds,
      DateTime.now().millisecondsSinceEpoch,
      completed ? 1 : 0,
      resource,
      session,
    );
    _sync.recordLocalCheckpoint(resource, session);
  }

  Future<List<Map<String, Object?>>> continueWatchingAsync({
    int limit = 200,
    int offset = 0,
  }) => repository.homeDataAsync('resume', limit: limit, offset: offset);

  List<Row> continueWatching({int limit = 20}) =>
      repository.continueWatching(limit);

  bool observedMissing(String resource) {
    final rows = repository.resourceObservations(resource);
    return rows.isNotEmpty && rows.every((r) => r['available'] == 0);
  }

  /// How many titles only [fileSource] found (shown before removing it).
  int fileSourceImpact(String fileSource) =>
      repository.fileSourceImpact(fileSource).first['n'] as int;

  /// Removes the file source and its scan results. Titles no other file
  /// source found, and that were not added by hand, leave the poster wall.
  /// File sources in the connection [source].
  List<String> fileSourcesOf(String source) => [
    for (final s in fileSources())
      if (s['source'] == source) s['id'] as String,
  ];

  /// Removes every file source of the deleted connection [source], with
  /// everything they brought into the library.
  Future<void> removeFileSourcesOf(String source) async {
    for (final id in fileSourcesOf(source)) {
      // Dropping the connection here keeps its folders shared in the Space.
      await removeFileSourceAsync(id, unshare: false);
    }
  }

  /// [removeFileSource] from the main isolate, its files removed in
  /// bounded batches.
  Future<void> removeFileSourceAsync(
    String fileSource, {
    bool unshare = true,
  }) async {
    while (await writer.write(_removeFileSourceBatch, fileSource)) {}
    await writer.write(_removeFileSourceData, fileSource);
    // Configuration last: if this fails the file source stays, without
    // results, and can be scanned or removed again.
    _deleteFileSource(fileSource, unshare: unshare);
    notifyChanged();
  }

  void _deleteFileSource(String id, {bool unshare = true}) {
    final row = configuration.select(
      'SELECT source_id,root FROM file_sources WHERE id=?',
      [id],
    ).firstOrNull;
    repository.deleteFileSource(id);
    // Projected folders are another administrator's selection.
    if (!unshare ||
        row == null ||
        id.startsWith('sync:') ||
        id.startsWith('sync-folder:')) {
      return;
    }
    final source = row['source_id'] as String, root = row['root'] as String?;
    final stillSelected = configuration.select(
      "SELECT 1 FROM file_sources WHERE source_id=? AND COALESCE(root,'')=?",
      [source, root ?? ''],
    ).isNotEmpty;
    if (!stillSelected) _sync.shareFolder(source, root, selected: false);
  }

  static bool _removeFileSourceBatch(LibraryWriteScope scope, String id) =>
      scope.get<LibraryService>().repository.deleteFileSourceBatch(id);

  static void _removeFileSourceData(LibraryWriteScope scope, String id) {
    final repository = scope.get<LibraryService>().repository;
    final affected = repository.fileSourceMedia(id);
    repository.deleteFileSourceData(id);
    repository.pruneUnobservedMemberships([
      for (final media in affected) media['media_id'] as String,
    ]);
  }

  void removeFileSource(String fileSource) {
    transaction(() {
      final affected = repository.fileSourceMedia(fileSource);
      repository.deleteFileSourceData(fileSource);
      repository.pruneUnobservedMemberships([
        for (final media in affected) media['media_id'] as String,
      ]);
    });
    // Configuration last: if this fails the file source stays, without
    // results, and can be scanned or removed again.
    _deleteFileSource(fileSource);
    notifyChanged();
  }

  /// Applies durable shared data in the library worker without starting sync.
  Future<void> replaySharedProgress(String owner) =>
      _sync.replayProgress(owner, useWorker: false);

  Future<void> projectSharedCatalog(
    String owner, {
    Set<String>? resourceUids,
    int batchSize = 200,
  }) => _sync.projectCatalogBatched(
    owner,
    useWorker: false,
    resourceUids: resourceUids,
    batchSize: batchSize,
  );

  void close() {
    if (_closeRequested) return;
    _closeRequested = true;
    _eventsLifecycle?.detach();
    space.dispose();
    _sync.dispose();
    _externalWatch?.cancel();
    _notifyTimer?.cancel();
    _notifyTimer = null;
    _notifyPending = false;
    for (final entry in _followed.entries) {
      entry.key.onLocalEdit = null;
      entry.key.libraryWriter = null;
      unawaited(entry.value.cancel());
    }
    _followed.clear();
    if (_running.isEmpty) _closeDatabase();
  }
}
