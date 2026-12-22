import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/app/player_window.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/media_chapter.dart';
import 'package:openplayx/core/capabilities/media_preview_capability.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/remote_access/remote_transport.dart';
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

  testWidgets('a player window opens other media through the main window', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    addTearDown(RemoteTransport.selectedPaths.clear);
    await initializeAnalyticsWindowBridge();
    final released = <String>[], asked = <String>[];
    Object? failure;
    Completer<void>? gate;
    bool Function()? stillWanted;
    MediaPreviews previews(String id) => MediaPreviews(
      id: 'source/$id',
      grid: MediaPreviewGrid.tryCreate(
        width: 320,
        height: 180,
        columns: 10,
        rows: 10,
        count: 250,
        interval: const Duration(seconds: 10),
      )!,
      load: (_, _) => Future.value(Uint8List.fromList([id.length])),
    );
    SourceSelection selection(ResourceRef ref, String name) => SourceSelection(
      name,
      PlayableStream(
        Uri.parse('http://127.0.0.1/${ref.id}'),
        previews: previews(ref.id),
        chapters: [
          const MediaChapter(Duration.zero, 'Start'),
          MediaChapter(const Duration(seconds: 30), ref.id),
        ],
        release: () async => released.add(ref.id),
      ),
      ref: ref,
    );
    final windows = PlayerWindows(
      select: (ref, name, {entry, startFromBeginning = false, wanted}) async {
        asked.add(ref.id);
        stillWanted = wanted;
        await gate?.future;
        if (failure case final error?) throw error;
        final next = selection(ref, name);
        if (wanted?.call() == false) {
          await next.stream.release();
          return null;
        }
        return next;
      },
    );
    RemoteTransport.selectPath('source', true);
    RemoteTransport.selectPath('other', false);
    expect(
      await windows.open(selection(const ResourceRef('source', 'one'), 'One')),
      isTrue,
    );
    engine = 'child';
    final backend = FakeBackend();
    await tester.pumpWidget(
      TestApp(
        home: PlayerWindowPage(backend: backend, request: request!),
      ),
    );
    await tester.pumpAndSettle();
    final page = tester.state<PlayerPageState>(find.byType(PlayerPage));
    List<String?> chapters() => [
      for (final chapter in page.controller.chapters.items) chapter.name,
    ];
    expect(chapters(), ['Start', 'one']);
    expect(released, isEmpty);

    final select = tester
        .widget<PlayerPage>(find.byType(PlayerPage))
        .selectMedia!;
    final next = await select(const ResourceRef('other', 'two'), 'Two');
    expect(asked, ['two']);
    expect(next!.name, 'Two');
    expect(next.ref!.instanceId, 'other');
    await page.playSelection(next);
    await tester.pumpAndSettle();
    expect(backend.opened.last.path, '/two');
    expect(chapters(), ['Start', 'two']);
    expect(page.controller.previews.grid, isNotNull);
    expect(page.controller.state.remote, isTrue);
    // The main window owned the first stream, and lets go of it.
    expect(released, ['one']);
    RemoteTransport.selectPath('other', true);
    await tester.pump(const Duration(milliseconds: 150));
    await tester.pump();
    expect(page.controller.state.remote, isFalse);

    // Errors keep their kind, not their text.
    for (final (error, code) in [
      (const PluginException('offline', 'https://server/?token=1'), 'offline'),
      (StateError('https://server/?token=1'), 'unavailable'),
    ]) {
      failure = error;
      await expectLater(
        select(const ResourceRef('other', 'three'), 'Three'),
        throwsA(
          isA<PluginException>()
              .having((e) => e.code, 'code', code)
              .having((e) => '$e', 'text', isNot(contains('token'))),
        ),
      );
    }
    failure = null;

    // Not wanted any more once it is there.
    expect(
      await select(
        const ResourceRef('other', 'four'),
        'Four',
        wanted: () => false,
      ),
      isNull,
    );
    await tester.pump();
    expect(released, ['one', 'four']);

    // Closing the window releases what it plays, and what is still opening.
    gate = Completer();
    final late = select(const ResourceRef('other', 'five'), 'Five');
    await tester.pump();
    expect(stillWanted!(), isTrue);
    await deliver(_native.name, const MethodCall('onWindowsChanged'));
    await tester.pump();
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 20)),
    );
    await tester.pump();
    expect(released, ['one', 'four', 'two']);
    expect(stillWanted!(), isFalse);
    gate.complete();
    expect(await late, isNull);
    expect(released, ['one', 'four', 'two', 'five']);
    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  });
}
