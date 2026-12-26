import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/app/app_exit.dart';
import 'package:openplayx/app/player_window.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';

const _native = MethodChannel('mixin.one/desktop_multi_window');
const _ipc = MethodChannel('mixin.one/desktop_multi_window/channels');

void main() {
  final messenger =
      TestWidgetsFlutterBinding.ensureInitialized().defaultBinaryMessenger;
  final open = <String>{};
  final asked = <String>[];
  var starting = 0;
  var stuck = false;

  Future<void> windowsChanged() => messenger.handlePlatformMessage(
    _native.name,
    const StandardMethodCodec().encodeMethodCall(
      const MethodCall('onWindowsChanged'),
    ),
    (_) {},
  );

  setUp(() {
    open.clear();
    asked.clear();
    starting = 0;
    stuck = false;
    messenger.setMockMethodCallHandler(_native, (call) async {
      switch (call.method) {
        case 'createWindow':
          final id = 'child${open.length}';
          open.add(id);
          return id;
        case 'getAllWindows':
          return [
            for (final id in open) {'windowId': id, 'windowArgument': ''},
          ];
      }
      return null;
    });
    messenger.setMockMethodCallHandler(_ipc, (call) async {
      final args = call.arguments as Map;
      if (args['method'] != 'close_window') return null;
      if (starting-- > 0) throw PlatformException(code: 'CHANNEL_UNREGISTERED');
      final id = (args['channel'] as String).split('/').last;
      asked.add(id);
      if (stuck) return null;
      open.remove(id);
      Future<void>.delayed(const Duration(milliseconds: 200), windowsChanged);
      return null;
    });
  });
  tearDown(() {
    AppExit.uninstall();
    messenger.setMockMethodCallHandler(_native, null);
    messenger.setMockMethodCallHandler(_ipc, null);
  });

  Future<void> openWindows(int count) async {
    final windows = PlayerWindows();
    for (var i = 0; i < count; i++) {
      final selection = SourceSelection(
        'Fixture',
        PlayableStream(Uri.parse('file:///fixture$i.mp4')),
      );
      expect(await windows.open(selection), isTrue);
    }
  }

  // In real time: cancelling the stream of window changes completes outside
  // the fake clock.
  test('quitting waits until every player window is gone', () async {
    await openWindows(2);
    starting = 1; // One of them does not listen yet.
    var ready = false;
    final prepared = AppExit.prepare().then((_) => ready = true);
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(ready, isFalse);
    await prepared.timeout(const Duration(seconds: 5));
    expect(asked, unorderedEquals(['child0', 'child1']));
  });

  testWidgets('a stuck player window does not block quitting', (tester) async {
    await openWindows(1);
    stuck = true;
    var ready = false;
    unawaited(AppExit.prepare().then((_) => ready = true));
    await tester.pump(const Duration(seconds: 1));
    expect(ready, isFalse);
    for (var i = 0; i < 200 && !ready; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
    expect(ready, isTrue);
    expect(asked, ['child0']);
    open.clear();
    await windowsChanged();
    await tester.pump(const Duration(seconds: 1));
  });
}
