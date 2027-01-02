import 'dart:async';

import 'package:sqlite3/sqlite3.dart';
import 'package:workmanager/workmanager.dart';

import '../../data/configuration/configuration_database.dart';
import '../../data/configuration/server_environment.dart';
import '../../data/library/library_database.dart';
import '../library/library_work_executor.dart';
import '../../data/storage/app_directories.dart';
import '../../data/sync/sync_service.dart';
import '../sources/source_manager.dart';
import '../sources/source_space_sync.dart';

const spaceUploadTask = 'openplayx.space.upload';
const _libraryName = String.fromEnvironment(
  'OPENPLAYX_METADATA_DATABASE',
  defaultValue: 'library.sqlite3',
);
SpaceUploadAttempt? _activeUpload;

/// A task carries only an environment selector. Credentials and every mutation
/// remain in their original SQLite partition, including after process death.
class SpaceUploadScheduler {
  SpaceUploadScheduler({Workmanager? workmanager})
    : _work = workmanager ?? Workmanager();
  final Workmanager _work;
  String get _environment => ServerEnvironment.active.name;
  Map<String, dynamic> get _input => {'environment': _environment};

  Future<void> registerRecovery() => _work.registerPeriodicTask(
    '$spaceUploadTask.recovery.$_environment',
    spaceUploadTask,
    inputData: _input,
    frequency: const Duration(minutes: 15),
    // As for the recovery of metadata: not while the App starts.
    initialDelay: const Duration(minutes: 15),
    existingWorkPolicy: ExistingPeriodicWorkPolicy.update,
    constraints: Constraints(networkType: NetworkType.connected),
    backoffPolicy: BackoffPolicy.exponential,
    backoffPolicyDelay: const Duration(seconds: 30),
  );

  Future<void> enqueue() => _work.registerOneOffTask(
    '$spaceUploadTask.$_environment',
    spaceUploadTask,
    inputData: _input,
    existingWorkPolicy: ExistingWorkPolicy.keep,
    constraints: Constraints(networkType: NetworkType.connected),
    backoffPolicy: BackoffPolicy.exponential,
    backoffPolicyDelay: const Duration(seconds: 30),
  );
}

bool spaceUploadEnabled(Database config) {
  final owner = ConfigurationDatabase.dataAccount(config);
  if (owner == null) return false;
  return config.select(
    "SELECT 1 FROM account_sync WHERE account=? AND kind='meta' AND id='consent' AND json_extract(data,'\$.enabled')=1",
    [owner],
  ).isNotEmpty;
}

bool hasPendingSpaceUpload(Database config) {
  if (!spaceUploadEnabled(config)) return false;
  final owner = ConfigurationDatabase.dataAccount(config)!;
  return config.select(
    "SELECT 1 FROM account_sync_outbox WHERE account=? UNION ALL SELECT 1 FROM account_sync WHERE account=? AND kind IN ('local_checkpoint','unmapped_sample','proposal','data_operation','subtitle_edit','replacement','import_pending') LIMIT 1",
    [owner, owner],
  ).isNotEmpty;
}

/// The same durable protocol as foreground sync, with an OS-owned retry signal.
/// A failed attempt never deletes its queue to make a job appear successful.
class SpaceUploadAttempt {
  SpaceUploadAttempt(this.sync);
  final AccountSyncService sync;
  bool _disposed = false;
  Future<bool> run() async {
    if (_disposed) return false;
    if (!sync.enabled) return true;
    await sync.synchronize();
    return !_disposed && sync.error == null && sync.pendingCount == 0;
  }

  void stop() {
    if (_disposed) return;
    _disposed = true;
    sync.dispose();
  }
}

void stopSpaceUpload() => _activeUpload?.stop();

/// Invoked by the existing single WorkManager dispatcher, not by any page.
Future<bool> runSpaceUploadTask(Map<String, dynamic>? input) async {
  await appSupportDirectory();
  if (input?['environment'] != ServerEnvironment.active.name) return true;
  Database? config, library;
  LibraryWriteWorker? writer;
  SourceManager? sources;
  SpaceUploadAttempt? attempt;
  try {
    config = await ConfigurationDatabase.open();
    library = await LibraryDatabase.open(_libraryName);
    // The engine's one library writer, shared with a metadata task that may
    // run beside this one; this connection only reads.
    final libraryWriter = writer = LibraryWriteWorker.shared(
      library.select('PRAGMA database_list').first['file'] as String,
      config.select('PRAGMA database_list').first['file'] as String,
    );
    await libraryWriter.request('initialize', {'recover': false});
    final sync = AccountSyncService(
      config,
      library,
      executor: () => libraryWriter,
      writer: () => libraryWriter,
    );
    attempt = _activeUpload = SpaceUploadAttempt(sync);
    if (!sync.enabled) return true;
    sources = SourceManager()..libraryWriter = libraryWriter;
    sync.sourceSync = SourceSpaceSync(sync, sources).run;
    final started = DateTime.now().toUtc().toIso8601String();
    final before = sync.pendingCount;
    final succeeded = await attempt.run();
    ConfigurationDatabase.writeSetting(
      config,
      'space_upload_background',
      'last_attempt',
      {
        'environment': ServerEnvironment.active.name,
        'started_at': started,
        'finished_at': DateTime.now().toUtc().toIso8601String(),
        'succeeded': succeeded,
        'pending_before': before,
        'pending_after': sync.pendingCount,
        'error': sync.error,
      },
    );
    return succeeded;
  } catch (_) {
    return false; // WorkManager persists exponential retries across restarts.
  } finally {
    if (identical(_activeUpload, attempt)) _activeUpload = null;
    attempt?.stop();
    await sources?.dispose();
    writer?.close();
    library?.close();
    config?.close();
  }
}
