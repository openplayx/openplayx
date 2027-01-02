import 'dart:async';
import 'dart:convert';

import 'package:desktop_multi_window/desktop_multi_window.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/app/player_window.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';

import '../app_test_host.dart';
import '../features/player/player_page_test.dart' show FakeBackend;

import 'package:openplayx/presentation/player/player_page.dart';
import 'package:openplayx/presentation/player/state/player_prefs.dart';

const _native = MethodChannel('mixin.one/desktop_multi_window');
const _ipc = MethodChannel('mixin.one/desktop_multi_window/channels');
const _chrome = MethodChannel('openplayx/window_chrome');
const _codec = StandardMethodCodec();

void main() {
  final messenger =
      TestWidgetsFlutterBinding.ensureInitialized().defaultBinaryMessenger;
  final button = find.byKey(const ValueKey('desktop-player-assistant'));
  late String engine;
  late List<Map<String, dynamic>> requests;
  late List<String> shown, presented;

  Future<Object?> deliver(MethodCall call) async {
    final reply = Completer<ByteData?>();
    await messenger.handlePlatformMessage(
      _ipc.name,
      _codec.encodeMethodCall(call),
      reply.complete,
    );
    final data = await reply.future;
    if (data == null) throw MissingPluginException();
    return _codec.decodeEnvelope(data);
  }

  setUp(() {
    engine = 'owner';
    requests = [];
    shown = [];
    presented = [];
    messenger.setMockMethodCallHandler(_native, (call) async {
      switch (call.method) {
        case 'getWindowDefinition':
          return {'windowId': engine, 'windowArgument': ''};
        case 'createWindow':
          requests.add(
            jsonDecode((call.arguments as Map)['arguments'] as String)
                as Map<String, dynamic>,
          );
          return 'child${requests.length}';
        case 'getAllWindows':
          return <Map<Object?, Object?>>[];
        case 'window_show':
          shown.add((call.arguments as Map)['windowId'] as String);
      }
      return null;
    });
    messenger.setMockMethodCallHandler(_ipc, (call) async {
      if (call.method != 'invokeMethod') return null;
      final args = Map<Object?, Object?>.of(call.arguments as Map);
      if (args['method'] == 'assistant_snapshot') {
        return {'status': 'playing', 'session_id': args['channel']};
      }
      return deliver(MethodCall('methodCall', args));
    });
    messenger.setMockMethodCallHandler(_chrome, (call) async {
      if (call.method == 'present') presented.add(call.method);
      return null;
    });
  });
  tearDown(() {
    for (final channel in [_native, _ipc, _chrome]) {
      messenger.setMockMethodCallHandler(channel, null);
    }
  });

  Future<void> open(PlayerWindows windows) async => expect(
    await windows.open(
      SourceSelection(
        'Clip',
        PlayableStream(Uri.parse('http://127.0.0.1/clip')),
      ),
    ),
    isTrue,
  );

  Future<void> showWindow(WidgetTester tester, int number) async {
    engine = 'child$number';
    await tester.pumpWidget(
      TestApp(
        home: PlayerWindowPage(
          backend: FakeBackend(),
          request: requests[number - 1],
        ),
      ),
    );
    await tester.pumpAndSettle();
    tester.state<PlayerPageState>(find.byType(PlayerPage)).showControls();
    await tester.pumpAndSettle();
  }

  for (final platform in [TargetPlatform.macOS, TargetPlatform.linux]) {
    testWidgets(
      '${platform.name}: a player window opens the assistant in the main window',
      (tester) async {
        debugDefaultTargetPlatformOverride = platform;
        addTearDown(() => debugDefaultTargetPlatformOverride = null);
        await initializeAnalyticsWindowBridge();
        final asked = <Object?>[];
        late final PlayerWindows windows;
        windows = PlayerWindows(
          assistant: () =>
              () => asked.add(windows.lastSnapshot?['session_id']),
        );
        await open(windows);
        await open(windows);
        await showWindow(tester, 1);
        shown.clear();

        await tester.tap(button);
        await tester.pumpAndSettle();
        // The window that asked, not the one opened last.
        expect(asked, ['mixin.one/window_controller/child1']);
        expect(shown, ['owner']);
        expect(
          presented,
          platform == TargetPlatform.linux ? ['present'] : isEmpty,
        );
      },
    );
  }

  test('a choice in a player window is saved by the main window', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    await initializeAnalyticsWindowBridge();
    final saved = <PlayerPrefs>[];
    await open(PlayerWindows(onPrefs: saved.add));
    final prefs = const PlayerPrefs().copyWith(enhancementLayerNotice: false);
    Future<void> send(Object? session) => WindowController.fromWindowId('owner')
        .invokeMethod<void>('player_prefs', {
          'session': session,
          'prefs': prefs.encode(),
        });
    await send(requests.single['session']);
    expect(saved.single.encode(), prefs.encode());
    // A window that is gone has no say; its own engine then saves it.
    await expectLater(send('unknown'), throwsA(anything));
    expect(saved, hasLength(1));
  });

  testWidgets('a player window has no assistant button without an assistant', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    await initializeAnalyticsWindowBridge();
    final windows = PlayerWindows(assistant: () => null);
    await open(windows);
    await showWindow(tester, 1);
    expect(button, findsNothing);
  });
}
