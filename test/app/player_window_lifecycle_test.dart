import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/app/player_window.dart';

import '../app_test_host.dart';
import '../features/player/player_page_test.dart' show FakeBackend;

const _native = MethodChannel('mixin.one/desktop_multi_window');
const _ipc = MethodChannel('mixin.one/desktop_multi_window/channels');
const _close = MethodChannel('openplayx/player_window');
const _codec = StandardMethodCodec();

/// Like libmpv: the native handle outlives dispose() until close() completes.
class _SlowClosingBackend extends FakeBackend {
  final native = Completer<void>();
  int closes = 0;
  @override
  Future<void> close() {
    closes++;
    dispose();
    return native.future;
  }
}

Future<dynamic> _incoming(
  TestDefaultBinaryMessenger messenger,
  String channel,
  MethodCall call,
) async {
  final reply = Completer<ByteData?>();
  await messenger.handlePlatformMessage(
    channel,
    _codec.encodeMethodCall(call),
    reply.complete,
  );
  final data = await reply.future;
  if (data == null) throw MissingPluginException();
  return _codec.decodeEnvelope(data);
}

void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  final messenger = binding.defaultBinaryMessenger;
  var closed = 0, shown = 0;
  setUp(() {
    closed = 0;
    shown = 0;
    messenger.setMockMethodCallHandler(_native, (call) async {
      if (call.method == 'getWindowDefinition')
        return {'windowId': 'child', 'windowArgument': ''};
      if (call.method == 'window_show') {
        shown++;
        return null;
      }
      throw MissingPluginException();
    });
    messenger.setMockMethodCallHandler(_ipc, (call) async => null);
    messenger.setMockMethodCallHandler(_close, (call) async {
      if (call.method == 'close') closed++;
      return null;
    });
  });
  tearDown(() {
    messenger.setMockMethodCallHandler(_native, null);
    messenger.setMockMethodCallHandler(_ipc, null);
    messenger.setMockMethodCallHandler(_close, null);
  });
  test('ordinary startup does not create a playback window, and idle controls reject stale sessions', () async {
    expect(await runPlayerWindowIfRequested([]), isFalse);
    expect(await runPlayerWindowIfRequested(['normal']), isFalse);
    final windows = PlayerWindows();
    expect(await windows.snapshot(), {'status': 'idle', 'session_id': null});
    await expectLater(windows.control('pause', {}), throwsStateError);
  });
  test('the owner analytics bridge accepts scalar properties without forwarding nested data', () async {
    await initializeAnalyticsWindowBridge();
    expect(
      await _incoming(
        messenger,
        _ipc.name,
        const MethodCall('methodCall', {
          'channel': 'mixin.one/window_controller/child',
          'method': 'analytics_event',
          'arguments': {
            'event': 'window_test',
            'properties': {
              'name': 'player',
              'count': 1,
              'active': true,
              'nested': {'discard': true},
            },
          },
        }),
      ),
      isNull,
    );
    await expectLater(
      _incoming(
        messenger,
        _ipc.name,
        const MethodCall('methodCall', {
          'channel': 'mixin.one/window_controller/child',
          'method': 'unknown',
          'arguments': null,
        }),
      ),
      throwsA(isA<MissingPluginException>()),
    );
  });
  testWidgets(
    'the child reports playback, rejects stale commands and stops before native close',
    (tester) async {
      final backend = FakeBackend();
      await tester.pumpWidget(
        TestApp(
          home: PlayerWindowPage(
            request: const {
              'uri': 'file:///window-fixture.mp4',
              'name': 'Window fixture',
              'ref': {'instance': '@local', 'id': '/window-fixture.mp4'},
            },
            backend: backend,
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(shown, 1);
      expect(backend.opened.single, Uri.parse('file:///window-fixture.mp4'));
      Future<dynamic> command(String method, [Object? args]) => _incoming(
        messenger,
        _ipc.name,
        MethodCall('methodCall', {
          'channel': 'mixin.one/window_controller/child',
          'method': method,
          'arguments': args,
        }),
      );
      final snapshot =
          await tester.runAsync(() => command('assistant_snapshot')) as Map;
      expect(snapshot['status'], 'playing');
      await expectLater(
        command('assistant_control', {
          'command': 'pause',
          'arguments': {'session_id': 'stale'},
        }),
        throwsA(
          isA<PlatformException>().having(
            (e) => e.code,
            'code',
            'staleSession',
          ),
        ),
      );
      await tester.runAsync(
        () => _incoming(
          messenger,
          _close.name,
          const MethodCall('windowClosing'),
        ),
      );
      await tester.pumpAndSettle();
      expect(closed, 1);
      expect(backend.stops, greaterThan(0));
      await expectLater(
        command('assistant_snapshot'),
        throwsA(
          isA<PlatformException>().having(
            (e) => e.code,
            'code',
            'staleSession',
          ),
        ),
      );
      await tester.pumpWidget(const SizedBox());
      await tester.pumpAndSettle();
      expect(backend.released, isTrue);
    },
  );
  testWidgets(
    'the window stays open until the engine released its native callbacks',
    (tester) async {
      final backend = _SlowClosingBackend();
      await tester.pumpWidget(
        TestApp(
          home: PlayerWindowPage(
            request: const {
              'uri': 'file:///window-fixture.mp4',
              'name': 'Window fixture',
            },
            backend: backend,
          ),
        ),
      );
      await tester.pumpAndSettle();
      // The app quits; a click must not overtake the release it started.
      final first = _incoming(
        messenger,
        _ipc.name,
        const MethodCall('methodCall', {
          'channel': 'mixin.one/window_controller/child',
          'method': 'close_window',
          'arguments': null,
        }),
      );
      final second = _incoming(
        messenger,
        _close.name,
        const MethodCall('windowClosing'),
      );
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      expect(backend.closes, 1);
      expect(closed, 0);

      backend.native.complete();
      await tester.pump();
      await first;
      await second;
      expect(closed, 1);
    },
  );
  testWidgets('an engine that never closes does not keep the window open', (
    tester,
  ) async {
    final backend = _SlowClosingBackend();
    await tester.pumpWidget(
      TestApp(
        home: PlayerWindowPage(
          request: const {
            'uri': 'file:///window-fixture.mp4',
            'name': 'Window fixture',
          },
          backend: backend,
        ),
      ),
    );
    await tester.pumpAndSettle();
    final done = _incoming(
      messenger,
      _close.name,
      const MethodCall('windowClosing'),
    );
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(closed, 0);
    await tester.pump(const Duration(seconds: 5));
    await done;
    expect(closed, 1);
  });
}
