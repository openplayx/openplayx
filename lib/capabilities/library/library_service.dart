import 'dart:async';

import '../../data/sync/sync_service.dart';
import '../space/space_model.dart';
import '../sync/space_events_lifecycle.dart';

import '../../data/analytics/analytics_service.dart';
import '../../data/analytics/failure_reason.dart';
import '../../data/diagnostics/diagnostics_bootstrap.dart';

import 'dart:io';
import 'dart:math';

import 'package:sqlite3/sqlite3.dart';

import '../../core/capabilities/source_capability.dart';
import '../../core/capabilities/metadata_capability.dart';
import '../../data/configuration/configuration_database.dart';
import '../../data/metadata/auto_match_policy.dart';
import '../../data/metadata/metadata_queue.dart';
import '../../data/metadata/metadata_repository.dart';
import '../metadata/media_name_parser.dart';
import '../metadata/server_metadata_prefs.dart';
import '../../data/library/library_database.dart';
import '../../data/library/library_work_executor.dart';
import 'library_work_executor.dart';
import '../../data/library/scan_status.dart';
import '../../data/library/library_repository.dart';
import '../../data/library/library_version_groups.dart';
import '../sources/source_manager.dart';
import '../sources/source_space_sync.dart';
import 'file_source.dart';
import 'media_models.dart';
import 'scan_paths.dart';
import 'view_notes.dart';
import '../../data/sources/source_config.dart';
import '../../data/sources/source_scan_paths.dart';
import '../../l10n/l10n.dart';
import '../../data/configuration/watch_record_store.dart';

part 'watch_records.dart';

/// A change to visibility can invalidate the entire displayed list.
typedef LibraryListingRevision = ({int content, String visibility});

typedef FileSourceScanState = ({FileSource source, int count});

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

  /// Deletes what was watched, here and wherever else it is known.
  late final WatchRecords records = WatchRecords._(this);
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
      unawaited(records.deliver());
      switch (change) {
        case SourceRemoved(:final id):
          unawaited(removeFileSourcesOf(id).catchError((Object _) {}));
        case SourceSaved():
          // [SourceManager.onLocalEdit] has told the sync already.
          break;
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
    records._follow(sources);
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

  bool get autoMatchGlobalEnabled => AutoMatchPolicy.globalEnabled(metadata);
  bool autoMatchSourceEnabled(String sourceId) =>
      AutoMatchPolicy.sourceEnabled(metadata, sourceId);
  bool autoMatchFileSourceEnabled(String fileSourceId) =>
      AutoMatchPolicy.fileSourceEnabled(metadata, fileSourceId);
  bool autoMatchEffectiveForSource(String sourceId) =>
      AutoMatchPolicy.effectiveForSource(metadata, sourceId);
  bool autoMatchEffectiveForFileSource(String sourceId, String fileSourceId) =>
      AutoMatchPolicy.effectiveForFileSource(metadata, sourceId, fileSourceId);

  Future<void> setAutoMatchGlobal(bool enabled) async {
    AutoMatchPolicy.setGlobalEnabled(metadata, enabled);
    if (!enabled && !_closeRequested) {
      await writer.write(_cancelDisallowedMetadata, null);
    }
    notifyChanged();
  }

  Future<void> setAutoMatchSource(String sourceId, bool enabled) async {
    AutoMatchPolicy.setSourceEnabled(metadata, sourceId, enabled);
    if (!enabled && !_closeRequested) {
      await writer.write(_cancelDisallowedMetadata, null);
    }
    notifyChanged();
  }

  Future<void> setAutoMatchFileSource(String fileSourceId, bool enabled) async {
    AutoMatchPolicy.setFileSourceEnabled(metadata, fileSourceId, enabled);
    if (!enabled && !_closeRequested) {
      await writer.write(_cancelDisallowedMetadata, null);
    }
    notifyChanged();
  }

  static void _cancelDisallowedMetadata(LibraryWriteScope scope, void _) {
    final db = scope.library;
    final config = scope.configuration;
    final repo = MetadataRepository(db, configuration: config);
    final globalOn = AutoMatchPolicy.globalEnabled(repo);
    if (!globalOn) {
      db.execute(
        "UPDATE metadata_queue SET state='cancelled',lease_owner=NULL,lease_until=NULL WHERE state IN ('queued','running','waitingConfiguration')",
      );
      return;
    }
    final offSources = AutoMatchPolicy.disabledSources(repo);
    final offFileSources = AutoMatchPolicy.disabledFileSources(repo);
    if (offSources.isEmpty && offFileSources.isEmpty) return;
    final pending = db.select(
      "SELECT media_id FROM metadata_queue WHERE state IN ('queued','running','waitingConfiguration')",
    );
    for (final row in pending) {
      final mediaId = row['media_id'] as String;
      if (!AutoMatchPolicy.isMediaAllowed(
        db,
        config,
        mediaId,
        global: true,
        disabledSourceIds: offSources,
        disabledFileSourceIds: offFileSources,
      )) {
        db.execute(
          "UPDATE metadata_queue SET state='cancelled',lease_owner=NULL,lease_until=NULL WHERE media_id=? AND state IN ('queued','running','waitingConfiguration')",
          [mediaId],
        );
      }
    }
  }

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
  bool _scansPaused = false;
  Completer<void>? _scanResume;

  /// Whether background library scans are temporarily paused (for example while
  /// video playback is active so scanning does not compete for LAN/NAS I/O).
  bool get scansPaused => _scansPaused;

  /// Pauses or resumes active background scans at the next page/batch boundary.
  void setScansPaused(bool paused) {
    if (_closeRequested || _scansPaused == paused) return;
    _scansPaused = paused;
    if (paused) {
      _scanResume = Completer<void>();
    } else {
      final resume = _scanResume;
      _scanResume = null;
      if (resume != null && !resume.isCompleted) resume.complete();
    }
  }

  Future<void> _waitWhileScansPaused() async {
    while (_scansPaused && !_closeRequested) {
      final resume = _scanResume;
      if (resume == null) break;
      await resume.future;
    }
  }

  /// Whether the scan root of [source] still lists with the saved sign-in.
  Future<bool> _stillOpens(
    SourceManager sources,
    String source,
    String rootNode,
  ) async {
    try {
      await sources.browse(
        source,
        BrowseRequest(
          node: rootNode.isEmpty ? null : ResourceRef(source, rootNode),
          forLibraryScan: true,
        ),
      );
      return true;
    } on PluginException {
      return false;
    }
  }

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

  List<FileSourceScanState> fileSourceScanStates() => [
    for (final source in fileSourceList().where((source) => source.enabled))
      (
        source: source,
        count: source.scanning
            ? scannedMediaCount(source.id)
            : fileSourceMediaCount(source.id),
      ),
  ];

  Future<List<FileSourceScanState>> fileSourceScanStatesAsync() async {
    final rows = await repository.homeDataAsync('counts');
    if (isClosing) return [];
    final counts = {for (final row in rows) row['id']: row['count'] as int};
    return [
      for (final source in fileSourceList().where((source) => source.enabled))
        (source: source, count: counts[source.id] ?? 0),
    ];
  }

  /// Detects exact duplicate, parent-covers-existing, and child-covered-by-
  /// existing overlaps for [root] against existing file sources on
  /// [connectionId]. Internal `sync:` rows are excluded. [rootTrail] tells the
  /// folders above a root that is an opaque ID.
  List<ScopeOverlap> detectScopeOverlaps(
    String connectionId,
    String? root, {
    List<ScopeStep> rootTrail = const [],
  }) {
    final overlaps = <ScopeOverlap>[];
    for (final existing in fileSourceList()) {
      if (existing.id.startsWith('sync:') ||
          existing.connectionId != connectionId) {
        continue;
      }
      final kind = compareScopeRoots(
        root,
        existing.root,
        candidateAncestors: rootTrail.map((step) => step.id),
        existingAncestors: existing.rootTrail.map((step) => step.id),
      );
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
    List<ScopeStep> rootTrail = const [],
  }) {
    final id = _id();
    repository.insertFileSource(
      id,
      source,
      root,
      name?.trim().isEmpty == true ? null : name,
      rootTrail: encodeScopeTrail(rootTrail),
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
    List<ScopeStep> rootTrail = const [],
  }) async {
    final id = _id();
    repository.insertFileSource(
      id,
      source,
      root,
      name?.trim().isEmpty == true ? null : name,
      rootTrail: encodeScopeTrail(rootTrail),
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
    List<ScopeStep> rootTrail = const [],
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
    return addFileSourceAsync(
      source,
      root: root,
      name: name,
      rootEntry: entry,
      rootTrail: rootTrail,
    );
  }

  /// Reuses a confirmed scope, including disabled bindings, on retries.
  String addToHome(
    String source, {
    String? root,
    String? name,
    SourceEntry? entry,
    List<ScopeStep> rootTrail = const [],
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
    return addFileSource(
      source,
      root: root,
      name: name,
      rootEntry: entry,
      rootTrail: rootTrail,
    );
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
    if (info != null) _validateSourceParent(entry.ref.instanceId, info);
    final media = _id();
    repository.insertMedia(
      media,
      info != null && info.hasMetadata ? info.title : entry.name,
    );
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

  void _validateSourceParent(String source, SourceMediaInfo info) {
    final visited = <String>{info.id};
    var parent = info.parentId;
    while (parent != null) {
      if (!visited.add(parent)) {
        throw PluginException('invalidInput', appStrings.errSeasonCycle);
      }
      parent =
          repository.sourceParent(source, parent).firstOrNull?['parent_key']
              as String?;
    }
  }

  void _serverMetadata(String media, SourceEntry entry) {
    final info = entry.media;
    if (info == null || !info.hasMetadata) return;
    final kind = MediaKind.values.where((k) => k.name == info.kind).firstOrNull;
    if (kind == null) return;
    final record = metadataFromSource(info, entry.ref.instanceId);
    final selected = metadata.association(media);
    if (selected != null && !metadata.compatible(record, selected)) return;
    final preferApp =
        ServerMetadataPrefs.priorityOf(metadata) == ServerMetadataPriority.app;
    metadata.apply(
      media,
      record,
      sourceKey: 'server:${entry.ref.instanceId}',
      authority: preferApp ? 50 : 300,
      expectedRevision: metadata.revision(media),
      operationId: _id(),
      select: !preferApp && selected == null,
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

  /// [entry], or the file it refers to ([SourceEntry.sameAs]). An entry that
  /// the library already has keeps its own identity and with it the progress.
  SourceEntry _original(SourceEntry entry) {
    final original = entry.sameAs;
    if (original == null || resourceFor(entry.ref) != null) return entry;
    return SourceEntry(
      ResourceRef(entry.ref.instanceId, original),
      entry.name,
      isFolder: entry.isFolder,
      media: entry.media,
      size: entry.size,
      isDisc: entry.isDisc,
      relatedScanNodes: entry.relatedScanNodes,
    );
  }

  /// [path] is where a source with opaque IDs shows the file.
  String register(SourceEntry entry, {String? localPath, String? path}) =>
      transaction(() {
        entry = _original(entry);
        final media = _register(entry, localPath: localPath, path: path);
        final info = entry.media;
        if (info != null && info.kind == SourceMediaInfo.moviePartKind) {
          _validateSourceParent(entry.ref.instanceId, info);
          repository.updateMoviePart(entry.ref.instanceId, info, media);
        }
        final size = entry.size;
        if (size != null && !entry.isFolder) {
          repository.setResourceSize(entry.ref.instanceId, entry.ref.id, size);
        }
        return media;
      });

  String _register(SourceEntry entry, {String? localPath, String? path}) {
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
      path: path,
    );
    repository.insertLocator(entry.ref.instanceId, entry.ref.id, resource);
    if (localPath != null) {
      repository.insertLocalIdentity(localPath, resource);
    }
    return media;
  }

  /// What the name and folders of a file say it is.
  static Object _identity(String name, String? path) {
    final e = const MediaNameParser().parse(
      name,
      path: evidencePath(name, path),
    );
    return (
      e.title,
      e.year,
      e.kind,
      e.season,
      e.episodes.join(','),
      e.extra,
      e.extra && path != null ? MediaNameParser.hostFolder(path) : null,
    );
  }

  /// Brings the known file of [entry] up to its present name and place in the
  /// source. When they now describe another work, a match that nobody
  /// confirmed is looked for again. Progress, the user's own edits and
  /// confirmed matches stay.
  void _followSource(SourceEntry entry, String? path) {
    if (entry.isDisc) return;
    final known = repository.scannedResource(
      entry.ref.instanceId,
      entry.ref.id,
    );
    if (known == null) return;
    final name = known['name'] as String, oldPath = known['path'] as String?;
    final moved = path != null && path != oldPath;
    if (name == entry.name && !moved) return;
    final resource = known['id'] as String, media = known['media_id'] as String;
    if (moved) repository.setResourcePath(resource, path);
    if (name != entry.name) {
      repository.renameResource(media, resource, name, entry.name);
    }
    if (entry.media?.hasMetadata == true) return;
    // Before paths were recorded, an ID told nothing about the folders.
    final itemIsPath = !entry.ref.id.contains('://');
    final before = oldPath ?? (itemIsPath ? resourcePath(known) : null);
    if (_identity(name, before) ==
        _identity(entry.name, path ?? resourcePath(known))) {
      return;
    }
    if (metadata.confirmed(media) ||
        !AutoMatchPolicy.isMediaAllowed(
          repository.db,
          repository.configuration,
          media,
        )) {
      return;
    }
    final provider = metadata.association(media)?.provider;
    if (provider == null || provider == 'tmdb' || provider == 'bangumi') {
      metadata.reset(
        media,
        expectedRevision: metadata.revision(media),
        operationId: _id(),
      );
    } else {
      MetadataQueue.observe(repository.db, media, refresh: true);
    }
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

  bool get usesBackgroundQueries => repository.backgroundQueries;

  String get databasePath => repository.databasePath;

  LibraryListingRevision get listingRevision => (
    content: repository.listingRevision,
    visibility: repository.listingVisibility,
  );

  int get progressRevision => repository.progressRevision;

  ({LibraryListingRevision listing, int overlay, int configuration})
  get detailRevision => (
    listing: listingRevision,
    overlay: space.mediaRevision,
    configuration: repository.configurationVersion,
  );

  ({bool structural, Set<String> ids}) listingChangesSince(int revision) =>
      repository.listingChangesSince(revision);

  Set<String> affectedListingIds(Set<String> ids) =>
      repository.affectedListingIds(ids);

  Set<String> listingGroupKeys(Set<String> ids) => repository.groupKeys(ids);

  List<Map<String, Object?>> posterSnapshots(Set<String> ids) => [
    for (final row in repository.tileSnapshots(ids))
      Map<String, Object?>.of(row),
  ];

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

  bool isMoviePart(String media) => repository.isMoviePart(media);

  /// Movie files in order, including the main file as the first part.
  /// Accepts the movie itself or one of its additional parts.
  List<MediaItem> movieParts(String media) {
    final first = repository.moviePartParent(media) ?? media;
    if (!repository.hasMovieParts(first)) return const [];
    final additional = childItems(
      first,
      limit: 500,
    ).where((item) => item.isMoviePart).toList();
    if (additional.isEmpty) return const [];
    return [
      MediaItem(id: first, title: mediaTitle(first) ?? '', kind: 'movie'),
      ...additional,
    ];
  }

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
    final parts = movieParts(media);
    if (parts.isNotEmpty && parts.first.id == media) {
      return {
        for (final part in parts)
          for (final version in versionList(part.id)) version.id,
      }.toList();
    }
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

  /// Everything below [media] has been watched, by the rule of the watched
  /// filter: one version of a movie or an episode counts for all of them.
  bool isWatched(String media) => repository.isWatched(media);

  /// [setWatched] from the main isolate. Media servers get to know as well,
  /// after the library and without holding it up.
  Future<void> setWatchedAsync(String media, bool watched) async {
    records.settle(all: true);
    final marked = playableResources(media);
    await write(_setWatched, (media, watched));
    final now = DateTime.now().millisecondsSinceEpoch;
    records._tell([for (final id in marked) (id, now)], watched: watched);
  }

  /// Takes over what a server knows about [resource], unless the library knows
  /// something newer. True when the server's state is the one that counts.
  Future<bool> adoptWatchStateAsync(String resource, SourceWatchState state) =>
      writer.write(_adoptWatchState, (resource, state));

  static bool _adoptWatchState(
    LibraryWriteScope scope,
    (String, SourceWatchState) a,
  ) => scope.get<LibraryService>().adoptWatchState(a.$1, a.$2);

  bool adoptWatchState(String resource, SourceWatchState state) {
    var position = state.position.inMilliseconds,
        duration = state.duration.inMilliseconds;
    if (state.completed) position = duration = duration > 0 ? duration : 1;
    if (position <= 0 || position > duration) return false;
    final row = checkpoint(resource);
    // Opening a file leaves a row without a position; a reset is a decision.
    final known =
        row != null &&
        (row['position'] != 0 ||
            row['completed'] == 1 ||
            row['duration'] != 0 ||
            '${row['session']}'.startsWith('reset-'));
    final at = state.at?.millisecondsSinceEpoch;
    if (known) {
      if ((row['completed'] == 1) == state.completed &&
          (state.completed ||
              ((row['position'] as int) - position).abs() < 2000)) {
        return true;
      }
      // Our own reports come back with the server's clock, and rounded to its
      // rules for what counts as started and finished.
      if (at == null || at <= (row['updated_at'] as int) + 60000) return false;
    }
    final session = beginSession(resource);
    repository.saveProgress(
      position,
      duration,
      at ?? DateTime.now().millisecondsSinceEpoch,
      state.completed ? 1 : 0,
      resource,
      session,
    );
    return true;
  }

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
    Object? analyticsFailure;
    var analyticsSourceType = 'unknown';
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
      analyticsSourceType = config.kind.name;
      if (!config.enabled || config.scanMode == ScanMode.disabled) {
        throw StateError(appStrings.errSourceScanDisabled);
      }
      final scanRoot = await config.resolveScanRoot();
      final revision = config.revision;
      final rootNode = b['root'] as String? ?? '';
      batch = await write(_beginScan, (
        fileSource,
        batch,
        revision,
        rootNode,
        config.kind == SourceKind.dlna,
      ));
      var requests = 0;
      final opaque = usesOpaqueIds(config);
      final dlna = config.kind == SourceKind.dlna;
      final folders = <String, String>{};
      Future<void> ingest(List<SourceEntry> listed, String? folder) async {
        for (var start = 0; start < listed.length; start += 200) {
          if (_closeRequested) throw StateError(appStrings.errLibraryClosing);
          await _waitWhileScansPaused();
          if (_closeRequested) throw StateError(appStrings.errLibraryClosing);
          if (!repository.fileSourceExists(fileSource) ||
              !sources.configs.any(
                (c) => c.id == source && c.enabled && c.revision == revision,
              )) {
            throw StateError(appStrings.errScanBindingChanged);
          }
          final end = min(start + 200, listed.length);
          final entries = listed.sublist(start, end);
          final extensions = sources.scanExtensionsFor(source).toList();
          final executor = repository.workExecutor;
          if (executor == null) {
            analyticsCount += await write(_ingestScanBatch, (
              entries,
              config,
              scanRoot,
              fileSource,
              batch,
              extensions,
              folder,
            ));
          } else {
            analyticsCount += await executor.request('scanBatch', {
              'entries': entries,
              'config': config,
              'root': scanRoot,
              'scope': fileSource,
              'batch': batch,
              'extensions': extensions,
              'folder': folder,
            }) as int;
            notifyChanged();
          }
          if (end < listed.length) {
            await Future<void>.delayed(Duration.zero);
          }
        }
      }

      while (true) {
        final work = repository.nextScanNode(fileSource).firstOrNull;
        if (work == null) break;
        final nodeId = work['node'] as String;
        final node = nodeId.isEmpty ? null : ResourceRef(source, nodeId);
        final offset = work['offset'] as int;
        if (_closeRequested) throw StateError(appStrings.errLibraryClosing);
        await _waitWhileScansPaused();
        if (_closeRequested) throw StateError(appStrings.errLibraryClosing);
        if (++requests % 100 == 0) await Future<void>.delayed(Duration.zero);
        BrowseResult page;
        String? folder;
        DiscFolder? disc;
        final notes = dlna ? ViewNotes() : null;
        (String path, List<SourceEntry> files)? wholeDisc;
        try {
          if (opaque) {
            // Queued by its parent with a path; the scan root, and folders
            // queued by an earlier version, are looked up.
            folder = work['path'] as String? ?? folders[nodeId];
            folder ??= folders[nodeId] = switch (config.kind) {
              SourceKind.local => androidFolderPath(
                nodeId.isEmpty ? config.address : nodeId,
              ),
              // Such a server does not tell what is above a folder.
              SourceKind.dlna =>
                nodeId == rootNode
                    ? decodeScopeTrail(b['root_trail'] as String?)
                          .map((step) => pathSegment(step.name))
                          .join('/')
                    : '',
              _ =>
                (await sources.folderNames(source, node) ?? const [])
                    .map(pathSegment)
                    .join('/'),
            };
          }
          // A local folder plays a disc as a whole and lists it as one title.
          if (dlna ||
              config.isFileSource &&
                  (opaque || config.kind != SourceKind.local)) {
            disc = DiscFolder.of(folder ?? nodeId, bareNames: dlna);
          }
          page = await sources.browse(
            source,
            BrowseRequest(
              node: node,
              offset: disc == null ? offset : 0,
              forLibraryScan: true,
            ),
          );
          if (disc != null) {
            // Which files matter is known once all are.
            final listed = [...page.entries];
            for (var at = page.nextOffset; at != null;) {
              if (_closeRequested) {
                throw StateError(appStrings.errLibraryClosing);
              }
              await _waitWhileScansPaused();
              page = await sources.browse(
                source,
                BrowseRequest(node: node, offset: at, forLibraryScan: true),
              );
              listed.addAll(page.entries);
              final next = page.nextOffset;
              if (next != null && next <= at) {
                throw StateError(appStrings.errSourceCursorStuck);
              }
              at = next;
            }
            final selected = disc.select(listed);
            page = BrowseResult(selected.entries);
            if (selected.disc) {
              final files = listed.where((e) => !e.isFolder).toList();
              wholeDisc = (folder ?? nodeId, files);
              folder = disc.outer;
            }
          }
        } on PluginException catch (error) {
          // A single unreadable or vanished child folder (e.g. a restricted
          // NAS subfolder or broken symlink) must not abort the entire scan.
          // Only the scan root itself or transport/auth failures abort.
          final isChildNode = nodeId != rootNode;
          final skippable =
              error.code == 'permissionDenied' ||
              error.code == 'notFound' ||
              // Some servers ask for another account where this one may not
              // enter. The sign-in itself is fine if the root still opens.
              (isChildNode &&
                  error.code == 'authRequired' &&
                  await _stillOpens(sources, source, rootNode));
          if (isChildNode && skippable) {
            await write(_skipScanNode, (
              fileSource,
              nodeId,
              opaque ? disc?.outer ?? folder : null,
              config.isFileSource,
            ));
            continue;
          }
          rethrow;
        }
        await sources.reload();
        if (!sources.configs.any(
              (c) => c.id == source && c.enabled && c.revision == revision,
            ) ||
            !repository.fileSourceExists(fileSource)) {
          throw StateError(appStrings.errScanBindingChanged);
        }
        if (notes != null) {
          if (wholeDisc case (final _, final files)?) {
            // The same disc in a view such as "Folders" waits for its own.
            if (files.every((e) => e.sameAs != null)) {
              notes.discs.add(wholeDisc);
              page = BrowseResult(const []);
            } else {
              notes.judged.addAll(files.map(ViewNotes.original));
            }
          } else {
            bool clip(SourceEntry e) =>
                !e.isFolder && e.sameAs != null && DiscFolder.isClip(e.name);
            notes.clips.addAll(page.entries.where(clip));
            page = BrowseResult(
              page.entries.where((e) => !clip(e)).toList(),
              nextOffset: page.nextOffset,
            );
          }
          if (folder != null) notes.place(page.entries, folder);
        }
        await ingest(page.entries, folder);
        final next = page.nextOffset;
        if (next != null && next <= offset) {
          throw StateError(appStrings.errSourceCursorStuck);
        }
        await write(_advanceScanNode, (
          next ?? offset,
          next == null ? 1 : 0,
          fileSource,
          nodeId,
          offset,
          notes?.encode(),
        ));
      }
      final notes = ViewNotes();
      for (final row in repository.scanNotes(fileSource)) {
        notes.add(source, row['note'] as String);
      }
      for (final (path, files) in notes.discs) {
        final ids = files.map(ViewNotes.original).toList();
        if (notes.judged.containsAll(ids)) continue;
        notes.judged.addAll(ids);
        final disc = DiscFolder.of(path, bareNames: true)!;
        final titles = disc.select(files).entries;
        notes.place(titles, disc.outer);
        await ingest(titles, disc.outer);
      }
      // A folder that could not be read may be that of a disc. Its menus stay
      // out until it can; files the library has are kept by [finishScan].
      if (!repository.scanSkippedFolders(fileSource)) {
        await ingest([
          for (final clip in notes.clips)
            if (!notes.judged.contains(clip.sameAs)) clip,
        ], null);
      }
      final views = notes.views
        ..removeWhere((id, _) => notes.placed.contains(id));
      final viewed = views.entries.map((e) => (e.key, e.value)).toList();
      for (var start = 0; start < viewed.length; start += 200) {
        if (_closeRequested) throw StateError(appStrings.errLibraryClosing);
        await write(_followViews, (
          source,
          viewed.sublist(start, min(start + 200, viewed.length)),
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
    } catch (error) {
      analyticsFailure = error;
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
          // Closing the library stops a scan, which resumes next time.
          ...taskOutcome(
            analyticsFailure,
            cancelled: analyticsFailure != null && _closeRequested,
          ),
          'source_type': analyticsSourceType,
          'duration_ms': analyticsTimer.elapsedMilliseconds,
          'item_count': analyticsCount,
        }),
      );
      if (_closeRequested && _running.isEmpty) _closeDatabase();
    }
  }

  static String _beginScan(
    LibraryWriteScope scope,
    (String fileSource, String batch, int revision, String root, bool notes) a,
  ) {
    final repository = scope.get<LibraryService>().repository;
    final (fileSource, batch, revision, root, notes) = a;
    repository.markScanRunning(fileSource);
    final prior = repository.scanTask(fileSource).firstOrNull;
    // An earlier version kept no notes of what it had read.
    if (prior != null &&
        prior['revision'] == revision &&
        !(notes && repository.scanLacksNotes(fileSource))) {
      return prior['batch'] as String;
    }
    repository.removeScanTask(fileSource);
    repository.insertScanTask(fileSource, batch, revision);
    repository.insertScanRoot(fileSource, root);
    return batch;
  }

  /// Files that are only listed in views are where the deepest one shows them.
  static void _followViews(
    LibraryWriteScope scope,
    (String source, List<(String item, String path)> files) a,
  ) {
    final library = scope.get<LibraryService>();
    library.transaction(() {
      for (final (item, path) in a.$2) {
        final known = library.repository.scannedResource(a.$1, item);
        if (known == null) continue;
        library._followSource(
          SourceEntry(
            ResourceRef(a.$1, item),
            known['name'] as String,
            isFolder: false,
          ),
          path,
        );
      }
    });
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
      String? folder,
    )
    a,
  ) => scope.get<LibraryService>().ingestScanBatch(
    a.$1,
    a.$2,
    a.$3,
    a.$4,
    a.$5,
    a.$6,
    folder: a.$7,
  );

  static void _skipScanNode(
    LibraryWriteScope scope,
    (String fileSource, String node, String? path, bool files) a,
  ) => scope.get<LibraryService>().repository.skipScanNode(
    a.$1,
    a.$2,
    a.$3,
    files: a.$4,
  );

  static void _advanceScanNode(
    LibraryWriteScope scope,
    (
      int offset,
      int done,
      String fileSource,
      String node,
      int from,
      String? note,
    )
    a,
  ) {
    final library = scope.get<LibraryService>();
    final (offset, done, fileSource, node, from, note) = a;
    library.transaction(() {
      if (note != null) {
        library.repository.insertScanNote(fileSource, node, from, note);
      }
      library.repository.advanceScanNode(offset, done, fileSource, node);
    });
  }

  static void _finishScan(LibraryWriteScope scope, (String, String) a) =>
      scope.get<LibraryService>().finishScan(a.$1, a.$2);

  static void _markScanFailed(LibraryWriteScope scope, (String, String) a) =>
      scope.get<LibraryService>().repository.markScanFailed(a.$1, a.$2);

  void finishScan(String scope, String batch) => transaction(() {
    repository.keepSkippedResources(scope, batch);
    repository.markUnseenResourcesMissing(scope, batch);
    repository.removeScanTask(scope);
    repository.markScanComplete(scope);
  });

  /// [folder] is the display path of the scanned folder; null when the IDs of
  /// its [entries] are paths themselves.
  int ingestScanBatch(
    List<SourceEntry> entries,
    SourceConfig config,
    String scanRoot,
    String fileSource,
    String batch,
    List<String> extensions, {
    String? folder,
  }) {
    final source = config.id;
    var count = 0;
    transaction(() {
      for (final listed in entries) {
        final entry = _original(listed);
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
        if (config.isFileSource &&
            entry.isFolder &&
            SourceConfig.isSystemIgnoredFolder(entry.name)) {
          continue;
        }
        if (config.isFileSource && config.excludedFromScan(relative)) {
          continue;
        }
        if (!_sync.scanAllows(
          source,
          entry.ref.id,
          folder: entry.isFolder,
          fileSource: fileSource,
        )) {
          continue;
        }
        for (final node in entry.relatedScanNodes) {
          repository.enqueueScanNode(fileSource, node);
        }
        if (entry.isFolder) {
          if (entry.media != null) {
            final container = register(entry);
            transaction(() => _observe(fileSource, container));
          }
          repository.enqueueScanNode(
            fileSource,
            entry.ref.id,
            path: folder == null ? null : joinPath(folder, entry.name),
          );
          continue;
        }
        if (config.isFileSource &&
            !entry.isDisc &&
            !matchesScanExtension(entry.name, extensions)) {
          continue;
        }
        count++;
        // A view such as "All Video" is not where the file is, see [scan].
        final path = folder == null || listed.sameAs != null
            ? null
            : joinPath(folder, entry.name);
        final media = register(
          entry,
          localPath: config.nativeScanPath(entry.ref.id),
          path: path,
        );
        // The folders a server lists a file in may title it differently.
        if (listed.sameAs == null) _followSource(entry, path);
        // The files of a disc title, also those an earlier scan added alone.
        if ((config.isFileSource || config.kind == SourceKind.dlna) &&
            entry.media != null) {
          repository.updateMoviePart(source, entry.media!, media);
        }
        transaction(() {
          final resource =
              resourceFor(entry.ref)?['id'] ?? resources(media).first['id'];
          repository.observeResource(fileSource, resource as String, batch);
          _observe(fileSource, media);
          if (entry.media?.watchState case final state?) {
            adoptWatchState(resource, state);
          }
        });
        _attachScanExtra(source, media, path ?? normalized, entry.name);
      }
    });
    return count;
  }

  /// Bonus material (`Show/Featurettes/Making Of.mkv`) joins the title that
  /// owns its folder right away, so the wall shows one card per title even
  /// before metadata runs. When the owner is not registered yet, the metadata
  /// queue attaches the clip later via [MetadataService.extraHost].
  void _attachScanExtra(String source, String media, String path, String name) {
    const parser = MediaNameParser();
    if (!parser.parse(name, path: evidencePath(name, path)).extra) return;
    final folder = MediaNameParser.hostFolder(path);
    if (folder == null) return;
    final rows = repository.db.select(
      '''SELECT r.media_id,$resourcePathSql AS item,r.name FROM resources r
      WHERE r.source=? AND substr($resourcePathSql,1,length(?))=?
        AND r.media_id<>? LIMIT 3001''',
      [source, '$folder/', '$folder/', media],
    );
    if (rows.isEmpty || rows.length > 3000) return;
    String? host;
    for (final row in rows) {
      final item = row['item'] as String;
      // Only the files directly in the owning folder name the title.
      if (item.substring(folder.length + 1).contains('/')) continue;
      final fileName = row['name'] as String;
      if (fileName.startsWith('.')) continue;
      if (parser.parse(fileName, path: item).extra) continue;
      host ??= row['media_id'] as String;
    }
    if (host == null) return;
    repository.db.execute(
      'INSERT INTO metadata_relations VALUES (?,?) '
      'ON CONFLICT(child_id) DO UPDATE SET parent_id=excluded.parent_id',
      [host, media],
    );
    LibraryVersionGroups.refresh(repository.db, media);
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
  Future<String> beginSessionAsync(String resource) {
    // Playing decides: a deletion before it can no longer be undone.
    records.settle(all: true);
    return writer.write(_beginSession, resource);
  }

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
    records._close();
    _scansPaused = false;
    final resume = _scanResume;
    _scanResume = null;
    if (resume != null && !resume.isCompleted) resume.complete();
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
