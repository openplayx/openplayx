import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/app/player_window.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/media_preview_capability.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/presentation/player/player_page.dart';

import '../app_test_host.dart';
import '../features/player/player_page_test.dart' show FakeBackend;

const _native = MethodChannel('mixin.one/desktop_multi_window');
const _ipc = MethodChannel('mixin.one/desktop_multi_window/channels');
const _codec = StandardMethodCodec();

void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  final messenger = binding.defaultBinaryMessenger;
  late String engine;
  Map<String, dynamic>? request;

  /// Delivers a call to a window of this isolate, as the native side does.
  Future<Object?> deliver(String channel, MethodCall call) async {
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

  setUp(() {
    engine = 'owner';
    request = null;
    messenger.setMockMethodCallHandler(_native, (call) async {
      switch (call.method) {
        case 'getWindowDefinition':
          return {'windowId': engine, 'windowArgument': ''};
        case 'createWindow':
          request = jsonDecode(
            (call.arguments as Map)['arguments'] as String,
          ) as Map<String, dynamic>;
          return 'child';
        case 'getAllWindows':
          return <Map<Object?, Object?>>[];
      }
      return null;
    });
    messenger.setMockMethodCallHandler(_ipc, (call) async {
      if (call.method != 'invokeMethod') return null;
      return deliver(
        _ipc.name,
        MethodCall(
          'methodCall',
          Map<Object?, Object?>.of(call.arguments as Map),
        ),
      );
    });
  });
  tearDown(() {
    messenger.setMockMethodCallHandler(_native, null);
    messenger.setMockMethodCallHandler(_ipc, null);
  });

  testWidgets('a player window gets its thumbnails from the main window', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    await initializeAnalyticsWindowBridge();
    final sheets = <int>[];
    var cancelled = 0;
    Completer<Uint8List>? open;
    final previews = MediaPreviews(
      id: 'source/item/version/320',
      grid: MediaPreviewGrid.tryCreate(
        width: 320,
        height: 180,
        columns: 10,
        rows: 10,
        count: 250,
        interval: const Duration(seconds: 10),
      )!,
      load: (sheet, stop) {
        sheets.add(sheet);
        if (sheet == 0) return Future.value(Uint8List.fromList([1, 2, 3]));
        if (sheet == 1) {
          return Future.error(StateError('https://server/?token=secret'));
        }
        final reply = open = Completer<Uint8List>();
        unawaited(
          stop.then((_) {
            cancelled++;
            reply.completeError(StateError('cancelled'));
          }),
        );
        return reply.future;
      },
    );
    var released = false;
    expect(
      await PlayerWindows().open(
        SourceSelection(
          'clip',
          PlayableStream(
            Uri.parse('http://127.0.0.1/clip'),
            previews: previews,
            release: () async => released = true,
          ),
        ),
      ),
      isTrue,
    );
    // The layout travels, neither the source nor its identity.
    expect(jsonEncode(request), isNot(contains('source/item')));
    expect((request!['previews'] as Map)['grid'], previews.grid.toJson());

    engine = 'child';
    await tester.pumpWidget(
      TestApp(
        home: PlayerWindowPage(backend: FakeBackend(), request: request!),
      ),
    );
    await tester.pumpAndSettle();
    final player = tester
        .state<PlayerPageState>(find.byType(PlayerPage))
        .controller
        .previews;
    expect(player.grid!.toJson(), previews.grid.toJson());

    // Asked through the messages of the two windows.
    Future<Object?> call(String method, Map<String, Object?> arguments) =>
        deliver(
          _ipc.name,
          MethodCall('methodCall', {
            'channel': 'mixin.one/window_controller/owner',
            'method': method,
            'arguments': arguments,
          }),
        );
    final key = (request!['previews'] as Map)['key'];
    expect(
      await call('preview_sheet', {'key': key, 'request': 90, 'sheet': 0}),
      [1, 2, 3],
    );
    for (final arguments in [
      {'key': key, 'request': 91, 'sheet': 1},
      {'key': 'unknown', 'request': 92, 'sheet': 0},
    ]) {
      await expectLater(
        call('preview_sheet', arguments),
        throwsA(
          isA<PlatformException>()
              .having((e) => e.code, 'code', 'previewUnavailable')
              .having((e) => '$e', 'text', isNot(contains('secret'))),
        ),
      );
    }

    // The player asks and cancels by itself.
    sheets.clear();
    player.request(const Duration(seconds: 2100));
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump();
    expect(sheets, [2]);
    expect(open!.isCompleted, isFalse);
    player.cancel();
    await tester.pump();
    await tester.pump();
    expect(cancelled, 1);

    // Closing the window ends what is still open and its access.
    player.request(const Duration(seconds: 2100));
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump();
    expect(sheets, [2, 2]);
    await deliver(_native.name, const MethodCall('onWindowsChanged'));
    await tester.pump();
    // The end of the window stream is not on the clock of the test.
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 20)),
    );
    await tester.pump();
    expect(cancelled, 2);
    expect(released, isTrue);
    await expectLater(
      call('preview_sheet', {'key': key, 'request': 93, 'sheet': 0}),
      throwsA(isA<PlatformException>()),
    );
    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  });
}
