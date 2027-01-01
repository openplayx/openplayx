import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/app/player_window.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/core/capabilities/source_subtitle.dart';
import 'package:openplayx/presentation/player/player_page.dart';
import 'package:openplayx_playback/playback.dart';

import '../app_test_host.dart';
import '../features/player/player_page_test.dart' show FakeBackend;

class _Backend extends FakeBackend {
  /// Addresses that cannot be played.
  final broken = <String>{};

  @override
  Future<void> open(Uri uri) async {
    if (broken.contains(uri.path)) {
      opened.add(uri);
      throw StateError('unsupported');
    }
    await super.open(uri);
  }
}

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

  /// Opens [stream] in a window and shows that window.
  Future<PlayerPageState> show(
    WidgetTester tester,
    PlayableStream stream,
    PlayerBackend backend,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    await initializeAnalyticsWindowBridge();
    expect(
      await PlayerWindows().open(
        SourceSelection('One', stream, ref: const ResourceRef('source', 'one')),
      ),
      isTrue,
    );
    // The window learns what it may ask for, not from whom.
    expect(jsonEncode(request), isNot(contains('secret')));
    engine = 'child';
    await tester.pumpWidget(
      TestApp(
        home: PlayerWindowPage(backend: backend, request: request!),
      ),
    );
    // A window that waits for a stream shows a spinner and does not settle.
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
    return tester.state<PlayerPageState>(find.byType(PlayerPage));
  }

  Future<void> close(WidgetTester tester, PlayerPageState page) async {
    await page.stopPlayback();
    await deliver(_native.name, const MethodCall('onWindowsChanged'));
    await tester.pump();
    // The end of the window stream is not on the clock of the test.
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 20)),
    );
    await tester.pump();
    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
    debugDefaultTargetPlatformOverride = null;
  }

  testWidgets('a window retries a stream once the broken one is closed', (
    tester,
  ) async {
    final events = <String>[];
    final gate = Completer<void>();
    final backend = _Backend()..broken.add('/one');
    final page = await show(
      tester,
      PlayableStream(
        Uri.parse('http://127.0.0.1/one'),
        playbackMethod: 'DirectPlay',
        release: () async {
          events.add('release one');
          await gate.future;
          events.add('one released');
        },
        fallback: () async {
          events.add('fallback');
          return PlayableStream(
            Uri.parse('http://127.0.0.1/two'),
            playbackMethod: 'Transcode',
            release: () async => events.add('release two'),
          );
        },
      ),
      backend,
    );
    // The source may allow only one stream.
    expect(events, ['release one']);
    gate.complete();
    await tester.pumpAndSettle();
    expect(events, ['release one', 'one released', 'fallback']);
    expect(backend.opened.map((u) => u.path), ['/one', '/two']);
    expect(page.controller.state.error, isNull);
    await close(tester, page);
    expect(events.last, 'release two');
    expect(events.where((e) => e.startsWith('release')), hasLength(2));
  });

  testWidgets('a failed retry tells the window a code only', (tester) async {
    var released = 0, asked = 0;
    final backend = _Backend()..broken.add('/one');
    final page = await show(
      tester,
      PlayableStream(
        Uri.parse('http://127.0.0.1/one'),
        release: () async => released++,
        fallback: () async {
          asked++;
          throw const PluginException(
            'rateLimited',
            'http://server/?token=secret',
          );
        },
      ),
      backend,
    );
    expect((released, asked), (1, 1));
    expect(page.controller.state.error, isNotNull);
    expect(find.textContaining('secret'), findsNothing);
    await close(tester, page);
    expect((released, asked), (1, 1));
  });

  testWidgets('a window reports its position and asks for a lighter stream', (
    tester,
  ) async {
    final reports = <(Duration, Duration, bool, bool)>[];
    final released = <String>[];
    final page = await show(
      tester,
      PlayableStream(
        Uri.parse('http://127.0.0.1/one'),
        progress: (at, length, {required paused, required completed}) async {
          reports.add((at, length, paused, completed));
          throw StateError('the server is gone');
        },
        lighter: (lines) async => PlayableStream(
          Uri.parse('http://127.0.0.1/$lines'),
          release: () async => released.add('$lines'),
        ),
        release: () async => released.add('one'),
      ),
      _Backend(),
    );
    final stream = page.controller.history.currentStream!()!;
    reports.clear();
    await stream.report(
      const Duration(minutes: 5),
      const Duration(hours: 1),
      paused: true,
      completed: true,
    );
    expect(reports, [
      (const Duration(minutes: 5), const Duration(hours: 1), true, true),
    ]);

    final lighter = (await page.controller.convertLighter(720))!;
    expect(lighter.stream.uri.path, '/720');
    expect(lighter.ref!.id, 'one');
    // The original stays open until it is replaced.
    expect(released, isEmpty);
    await lighter.stream.release();
    expect(released, ['720']);
    await close(tester, page);
    expect(released, ['720', 'one']);
  });

  testWidgets('a window lists and reads the subtitles of its source', (
    tester,
  ) async {
    final page = await show(
      tester,
      PlayableStream(
        Uri.parse('http://127.0.0.1/one'),
        subtitles: (_) async => [
          SourceSubtitle(
            id: '7',
            name: 'English.idx',
            language: 'en',
            isForced: true,
            read: (_) async => [1, 2],
            companion: SourceSubtitle(
              id: '8',
              name: 'English.sub',
              read: (_) async => [3],
            ),
          ),
          SourceSubtitle(
            id: '9',
            name: 'Broken.srt',
            read: (_) async => throw StateError('http://server/?token=secret'),
          ),
        ],
      ),
      _Backend(),
    );
    final stream = page.controller.history.currentStream!()!;
    final found = await stream.subtitles!(Completer<void>().future);
    expect(
      (found[0].id, found[0].name, found[0].language),
      ('7', 'English.idx', 'en'),
    );
    expect(found[0].isForced, isTrue);
    expect(await found[0].read!(Completer<void>().future), [1, 2]);
    expect(await found[0].companion!.read!(Completer<void>().future), [3]);
    await expectLater(
      found[1].read!(Completer<void>().future),
      throwsA(
        isA<PluginException>()
            .having((e) => e.code, 'code', 'unavailable')
            .having((e) => e.message, 'message', isEmpty),
      ),
    );
    await close(tester, page);
  });

  testWidgets('a window asks the source what plays', (tester) async {
    final answers = <SourceWork?>[
      const SourceWork(
        tmdbId: 62086,
        seriesTmdbId: 1396,
        seriesTitle: 'Show',
        season: 1,
        episode: 2,
      ),
      null,
    ];
    final page = await show(
      tester,
      PlayableStream(
        Uri.parse('http://127.0.0.1/one'),
        work: () async => answers.removeAt(0),
      ),
      _Backend(),
    );
    final ask = page.controller.sourceWork!;
    // Not before somebody needs it.
    expect(answers, hasLength(2));
    final work = (await ask())!;
    expect((work.tmdbId, work.seriesTmdbId), (62086, 1396));
    expect((work.seriesTitle, work.season, work.episode), ('Show', 1, 2));
    expect(await ask(), isNull);
    await close(tester, page);
  });
}
