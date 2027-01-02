import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:workmanager/workmanager.dart';
import 'package:openplayx/capabilities/sync/space_upload_background.dart';
import 'package:openplayx/capabilities/sync/space_upload_runtime.dart';
import 'package:openplayx/data/configuration/configuration_database.dart';
import 'package:openplayx/data/configuration/server_environment.dart';
import 'package:openplayx/data/sync/sync_service.dart';
import 'package:openplayx/data/sync/sync_store.dart';

class _Work implements Workmanager {
  final calls = <Invocation>[];
  @override
  dynamic noSuchMethod(Invocation invocation) {
    calls.add(invocation);
    return Future<void>.value();
  }
}

class _Sync implements AccountSyncService {
  @override
  bool enabled = true;
  @override
  String? error;
  @override
  int pendingCount = 2;
  int runs = 0;
  bool disposed = false;
  Completer<void>? gate;
  @override
  Future<void> synchronize() async {
    runs++;
    await gate?.future;
  }

  @override
  void dispose() {
    disposed = true;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('OS tasks are unique per environment, network constrained and recover periodically', () async {
    final work = _Work(), scheduler = SpaceUploadScheduler(workmanager: work);
    ServerEnvironment.resetForTesting(active: ServerTarget.test);
    addTearDown(ServerEnvironment.resetForTesting);
    await scheduler.registerRecovery();
    await scheduler.enqueue();
    final periodic = work.calls.first, oneOff = work.calls.last;
    expect(periodic.positionalArguments, [
      'openplayx.space.upload.recovery.test',
      spaceUploadTask,
    ]);
    expect(periodic.namedArguments[#frequency], const Duration(minutes: 15));
    // Not while the App starts, also when an older version registered it.
    expect(periodic.namedArguments[#initialDelay], const Duration(minutes: 15));
    expect(
      periodic.namedArguments[#existingWorkPolicy],
      ExistingPeriodicWorkPolicy.update,
    );
    expect(oneOff.namedArguments[#existingWorkPolicy], ExistingWorkPolicy.keep);
    for (final call in work.calls) {
      expect(call.namedArguments[#inputData], {'environment': 'test'});
      expect(
        (call.namedArguments[#constraints] as Constraints).networkType,
        NetworkType.connected,
      );
      expect(call.namedArguments[#backoffPolicy], BackoffPolicy.exponential);
      expect(
        call.namedArguments[#backoffPolicyDelay],
        const Duration(seconds: 30),
      );
    }
  });

  test('failed uploads request native retry and retained queues cannot be reported complete', () async {
    final sync = _Sync(), attempt = SpaceUploadAttempt(_Sync());
    attempt.stop();
    expect(await attempt.run(), isFalse);
    final upload = SpaceUploadAttempt(sync);
    sync.error = 'invalid_request';
    expect(await upload.run(), isFalse);
    expect(sync.pendingCount, 2);
    sync.error = null;
    expect(await upload.run(), isFalse);
    sync.pendingCount = 0;
    expect(await upload.run(), isTrue);
    upload.stop();
    upload.stop();
    expect(sync.disposed, isTrue);
  });

  test('paused sync is respected and stopping a running task disposes its transport', () async {
    final sync = _Sync()..enabled = false;
    final upload = SpaceUploadAttempt(sync);
    expect(await upload.run(), isTrue);
    expect(sync.runs, 0);
    sync.enabled = true;
    sync.gate = Completer<void>();
    final running = upload.run();
    upload.stop();
    sync.gate!.complete();
    expect(await running, isFalse);
    expect(sync.disposed, isTrue);
  });

  test('committed queue changes and leaving the foreground schedule upload without a page button', () async {
    final db = sqlite3.openInMemory();
    ConfigurationDatabase.initialize(db);
    final store = SyncStore(db);
    ConfigurationDatabase.writeSetting(db, 'sync_space', 'session', {
      'userId': 'space-test',
      'accessToken': 'test-access',
      'refreshToken': 'test-refresh',
    });
    store.put('space-test', 'meta', 'consent', {'enabled': true});
    final changes = StreamController<void>.broadcast(sync: true);
    var scheduled = 0;
    final runtime = SpaceUploadRuntime(
      db,
      changes.stream,
      enqueue: () async {
        scheduled++;
      },
    );
    await runtime.start();
    expect(scheduled, 1);
    expect(hasPendingSpaceUpload(db), isFalse);
    store.enqueue('space-test', '/playback/test/report', {'mutation_id': 'm'});
    changes.add(null);
    await Future<void>.delayed(const Duration(milliseconds: 300));
    expect(scheduled, 1);
    await Future<void>.delayed(const Duration(milliseconds: 300));
    expect(scheduled, 2);
    runtime.didChangeAppLifecycleState(AppLifecycleState.paused);
    await Future<void>.delayed(Duration.zero);
    expect(scheduled, 3);
    store.put('space-test', 'meta', 'consent', {'enabled': false});
    runtime.didChangeAppLifecycleState(AppLifecycleState.paused);
    await Future<void>.delayed(Duration.zero);
    expect(scheduled, 3);
    await runtime.dispose();
    await changes.close();
    db.close();
  });
}
