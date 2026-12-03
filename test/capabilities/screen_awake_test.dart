import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/display/screen_awake.dart';
import 'package:openplayx/capabilities/display/screen_awake_native.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('native bridge sends booleans over the app channel', () async {
    const channel = MethodChannel('openplayx/screen_awake');
    final calls = <MethodCall>[];
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call);
      return null;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    final platform = ScreenAwakePlatform();
    await platform.setEnabled(true);
    await platform.setEnabled(false);
    expect(calls.map((c) => c.method), ['setEnabled', 'setEnabled']);
    expect(calls.map((c) => c.arguments), [true, false]);
  });

  test(
    'pausing one session retains another session and deduplicates progress',
    () async {
      final calls = <bool>[];
      final coordinator = ScreenAwakeCoordinator(
        setEnabled: (value) async {
          calls.add(value);
        },
      );
      final first = ScreenAwakeSession(coordinator: coordinator);
      final second = ScreenAwakeSession(coordinator: coordinator);
      first.setPlaying(true);
      await coordinator.settled;
      first.setPlaying(true);
      second.setPlaying(true);
      first.setPlaying(false);
      await coordinator.settled;
      expect(calls, [true]);
      second.dispose();
      await coordinator.settled;
      expect(calls, [true, false]);
      first.dispose();
    },
  );

  test('dispose releases a pending acquisition and cannot reacquire', () async {
    final acquired = Completer<void>();
    final started = Completer<void>();
    final calls = <bool>[];
    final coordinator = ScreenAwakeCoordinator(
      setEnabled: (value) async {
        calls.add(value);
        if (value) {
          started.complete();
          await acquired.future;
        }
      },
    );
    final session = ScreenAwakeSession(coordinator: coordinator);
    session.setPlaying(true);
    await started.future;
    session.dispose();
    session.setPlaying(true);
    acquired.complete();
    await coordinator.settled;
    expect(calls, [true, false]);
  });

  test(
    'a platform failure does not break later acquisition or release',
    () async {
      final calls = <bool>[];
      final coordinator = ScreenAwakeCoordinator(
        setEnabled: (value) async {
          calls.add(value);
          if (calls.length == 1) throw PlatformException(code: 'denied');
        },
      );
      final session = ScreenAwakeSession(coordinator: coordinator);
      session.setPlaying(true);
      await coordinator.settled;
      // A denied request must not be retried on every position update.
      session.setPlaying(true);
      await coordinator.settled;
      expect(calls, [true]);
      session.setPlaying(false);
      await coordinator.settled;
      session.setPlaying(true);
      await coordinator.settled;
      session.dispose();
      await coordinator.settled;
      expect(calls, [true, false, true, false]);
    },
  );
}
