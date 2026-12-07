import 'dart:async';
import 'dart:convert';

import '../../app_test_host.dart';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:desktop_multi_window/desktop_multi_window.dart';
import 'package:openplayx/app/player_window.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/remote_access/remote_transport.dart';

import 'player_page_test.dart' show FakeBackend;

void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  const native = MethodChannel('mixin.one/desktop_multi_window');
  const ipc = MethodChannel('mixin.one/desktop_multi_window/channels');

  tearDown(() {
    binding.defaultBinaryMessenger.setMockMethodCallHandler(native, null);
    binding.defaultBinaryMessenger.setMockMethodCallHandler(ipc, null);
    RemoteTransport.selectedPaths.clear();
  });

  Future<void> closeWindows() async {
    await binding.defaultBinaryMessenger.handlePlatformMessage(
      native.name,
      const StandardMethodCodec().encodeMethodCall(
        const MethodCall('onWindowsChanged'),
      ),
      (_) {},
    );
    await Future<void>.delayed(Duration.zero);
  }

  test('child receives initial path, startup changes and reconnects; close cancels updates', () async {
    Map<String, dynamic>? request;
    final paths = <Map<Object?, Object?>>[];
    var ready = false;
    var released = false;
    binding.defaultBinaryMessenger.setMockMethodCallHandler(native, (
      call,
    ) async {
      if (call.method == 'createWindow') {
        request = jsonDecode(
          (call.arguments as Map)['arguments'] as String,
        ) as Map<String, dynamic>;
        return 'path-child';
      }
      if (call.method == 'getAllWindows') return <Map<Object?, Object?>>[];
      throw MissingPluginException();
    });
    binding.defaultBinaryMessenger.setMockMethodCallHandler(ipc, (call) async {
      final payload = call.arguments as Map;
      expect(payload['channel'], 'mixin.one/window_controller/path-child');
      expect(payload['method'], 'playback_path');
      if (!ready) throw PlatformException(code: 'CHANNEL_NOT_FOUND');
      paths.add(payload['arguments'] as Map<Object?, Object?>);
      return null;
    });
    RemoteTransport.selectPath('source', false);
    final windows = PlayerWindows();
    expect(
      await windows.open(
        SourceSelection(
          'clip',
          PlayableStream(
            Uri.parse('http://127.0.0.1/clip'),
            release: () async => released = true,
          ),
          ref: const ResourceRef('source', 'clip'),
        ),
      ),
      true,
    );
    expect(request!['localPath'], false);
    // The path changes before the child installs its channel handler.
    RemoteTransport.selectPath('source', true);
    ready = true;
    await Future<void>.delayed(const Duration(milliseconds: 150));
    expect(paths.last, {'sourceId': 'source', 'local': true});
    RemoteTransport.selectPath('source', false);
    await Future<void>.delayed(Duration.zero);
    expect(paths.last, {'sourceId': 'source', 'local': false});
    final count = paths.length;
    RemoteTransport.selectPath('unrelated', true);
    await Future<void>.delayed(Duration.zero);
    expect(paths.length, count);
    await closeWindows();
    expect(released, true);
    RemoteTransport.selectPath('source', true);
    await Future<void>.delayed(Duration.zero);
    expect(paths.length, count);
  });

  testWidgets(
    'desktop badge uses transferred path and follows window messages',
    (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      tester.view.physicalSize = const Size(1100, 700);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      binding.defaultBinaryMessenger.setMockMethodCallHandler(native, (
        call,
      ) async {
        if (call.method == 'getWindowDefinition') {
          return {'windowId': 'badge-child', 'windowArgument': ''};
        }
        return null;
      });
      binding.defaultBinaryMessenger.setMockMethodCallHandler(
        ipc,
        (_) async => null,
      );
      await tester.pumpWidget(
        TestApp(
          home: PlayerWindowPage(
            backend: FakeBackend(),
            request: {
              'name': 'clip',
              'uri': 'http://127.0.0.1/clip',
              'ref': {'instance': 'source', 'id': 'clip'},
              'localPath': false,
            },
          ),
        ),
      );
      await tester.pumpAndSettle();
      final badge = find.byKey(const Key('playback-remote-badge'));
      expect(badge, findsOneWidget);
      expect(find.text('远程'), findsOneWidget);

      Future<void> path(String source, bool local) async {
        final done = Completer<void>();
        await binding.defaultBinaryMessenger.handlePlatformMessage(
          ipc.name,
          const StandardMethodCodec().encodeMethodCall(
            MethodCall('methodCall', {
              'channel': 'mixin.one/window_controller/badge-child',
              'method': 'playback_path',
              'arguments': {'sourceId': source, 'local': local},
            }),
          ),
          (_) => done.complete(),
        );
        await done.future;
        await tester.pumpAndSettle();
      }

      await path('source', true);
      expect(badge, findsNothing);
      await path('unrelated', false);
      expect(badge, findsNothing);
      await path('source', false);
      expect(badge, findsOneWidget);
      await tester.pumpWidget(const SizedBox.shrink());
      await WindowController.fromWindowId('badge-child')
          .setWindowMethodHandler(null);
    },
  );
}
