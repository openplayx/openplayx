import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/metadata/metadata_background.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:workmanager/workmanager.dart';

import '../support/temp_paths.dart';

class _Work implements Workmanager {
  bool fail = true;
  final calls = <Invocation>[];
  @override
  dynamic noSuchMethod(Invocation invocation) {
    calls.add(invocation);
    if (invocation.memberName == #initialize && fail) {
      return Future<void>.error(StateError('native unavailable'));
    }
    return Future<void>.value();
  }
}

class _Android extends AndroidMetadataScheduler {
  _Android(Workmanager workmanager) : super(workmanager: workmanager);
  @override
  bool get native => true;
}

class _Tv extends TVOSMetadataScheduler {
  @override
  bool get native => true;
}

void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  test('Android scheduling retries initialization and independently enqueues collection and online work', () async {
    final work = _Work(), scheduler = _Android(_Work());
    // Use one scheduler instance across the native failure and recovery.
    final retrying = _Android(work);
    await expectLater(retrying.initialize(), throwsStateError);
    work.fail = false;
    await retrying.initialize();
    expect(work.calls.where((c) => c.memberName == #initialize), hasLength(2));
    final recoveries = work.calls.where(
      (c) => c.memberName == #registerPeriodicTask,
    );
    expect(recoveries, hasLength(2));
    for (final periodic in recoveries) {
      expect(periodic.namedArguments[#frequency], const Duration(minutes: 15));
      // Not while the App starts, also when an older version registered it.
      expect(
        periodic.namedArguments[#initialDelay],
        const Duration(minutes: 15),
      );
      expect(
        periodic.namedArguments[#existingWorkPolicy],
        ExistingPeriodicWorkPolicy.update,
      );
    }
    await retrying.schedule(collect: true, online: false);
    await retrying.schedule(collect: false, online: true);
    final tasks = work.calls
        .where((c) => c.memberName == #registerOneOffTask)
        .toList();
    expect(tasks.map((c) => c.positionalArguments.first), [
      metadataCollectTask,
      metadataOnlineTask,
    ]);
    final before = work.calls.length;
    await retrying.schedule(collect: false, online: false);
    expect(work.calls, hasLength(before));
    expect(scheduler.native, isTrue);
  });
  test('tvOS scheduler sends online policy and background entry point completes empty queues', () async {
    final temp = Directory.systemTemp.createTempSync('opx_background_metadata');
    final previous = PathProviderPlatform.instance;
    PathProviderPlatform.instance = TempPaths(temp.path);
    final scheduled = <MethodCall>[];
    final completed = <Object?>[];
    binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('openplayx/tvos'),
      (call) async {
        scheduled.add(call);
        return null;
      },
    );
    binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('openplayx/tvos_background'),
      (call) async {
        completed.add(call.arguments);
        return null;
      },
    );
    try {
      final scheduler = _Tv();
      await scheduler.initialize();
      await scheduler.schedule(collect: true, online: false);
      await scheduler.schedule(collect: false, online: false);
      expect(scheduled, hasLength(2));
      expect(scheduled.last.arguments, {'online': false});
      await tvosMetadataBackgroundMain();
      expect(completed, [true]);
    } finally {
      PathProviderPlatform.instance = previous;
      binding.defaultBinaryMessenger.setMockMethodCallHandler(
        const MethodChannel('openplayx/tvos'),
        null,
      );
      binding.defaultBinaryMessenger.setMockMethodCallHandler(
        const MethodChannel('openplayx/tvos_background'),
        null,
      );
      await Future<void>.delayed(const Duration(milliseconds: 100));
      temp.deleteSync(recursive: true);
    }
  });
}
