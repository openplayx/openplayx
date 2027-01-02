import 'dart:async';
import 'dart:convert';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/platform/input/tvos_remote_input.dart';
import 'package:openplayx/platform/input/tvos_remote_log.dart';
import 'package:openplayx/platform/input/tvos_swipe_navigation.dart';
import 'package:openplayx/presentation/shared/adaptations/tv/tv_focus_guard.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('travel, not move-event count, determines navigation', () {
    for (final samples in [10, 100, 1000]) {
      final swipe = TvosSwipeNavigation();
      swipe.update('started', 0, 0);
      final steps = <LogicalKeyboardKey>[];
      for (var i = 1; i <= samples; i++) {
        final key = swipe.update('move', .61 * i / samples, 0);
        if (key != null) steps.add(key);
      }
      expect(steps, [
        LogicalKeyboardKey.arrowRight,
        LogicalKeyboardKey.arrowRight,
      ]);
    }
  });

  test('small jitter and a stationary finger never trigger repeat', () {
    final swipe = TvosSwipeNavigation()..update('started', 0, 0);
    for (var i = 0; i < 1000; i++) {
      expect(swipe.update('move', i.isEven ? .015 : -.015, 0), isNull);
    }
    expect(swipe.update('move', .25, 0), LogicalKeyboardKey.arrowRight);
    for (var i = 0; i < 1000; i++) {
      expect(swipe.update('move', .25, 0), isNull);
    }
  });

  test('a coalesced fast movement leaves no delayed extra steps', () {
    final swipe = TvosSwipeNavigation()..update('started', -.9, 0);
    expect(swipe.update('move', .9, 0), LogicalKeyboardKey.arrowRight);
    expect(swipe.update('move', .91, 0), isNull);
    expect(swipe.update('move', .89, 0), isNull);
    expect(swipe.update('move', .6, 0), LogicalKeyboardKey.arrowLeft);
  });

  test('tells further steps of a swipe from the first one', () {
    final swipe = TvosSwipeNavigation()..update('started', 0, 0);
    bool step(double x, double y) {
      expect(swipe.update('move', x, y), isNotNull);
      return swipe.continued;
    }

    expect(step(0, .35), isFalse);
    expect(step(0, .70), isTrue);
    expect(step(0, .35), isFalse, reason: 'the finger turned round');
    expect(step(.3, .35), isFalse);
    expect(step(.6, .35), isTrue);
    swipe
      ..update('ended', .6, .35)
      ..update('started', 0, 0);
    expect(step(.3, 0), isFalse);
  });

  test('vertical travel and diagonal travel choose one direction', () {
    final swipe = TvosSwipeNavigation()..update('started', 0, 0);
    expect(swipe.update('move', .1, .29), isNull);
    expect(swipe.update('move', .1, .31), LogicalKeyboardKey.arrowDown);
    expect(swipe.update('move', .1, -.01), LogicalKeyboardKey.arrowUp);
    expect(swipe.update('move', -.2, .1), LogicalKeyboardKey.arrowLeft);
  });

  for (final phase in ['ended', 'cancelled', 'click_s', 'click_e']) {
    test('$phase ends navigation until a fresh touch starts', () {
      final swipe = TvosSwipeNavigation()..update('started', 0, 0);
      swipe.update(phase, 0, 0);
      expect(swipe.update('move', .8, .8), isNull);
      swipe.update('started', .8, .8);
      expect(swipe.update('move', .5, .8), LogicalKeyboardKey.arrowLeft);
    });
  }

  test(
    'absolute controller positions and invalid coordinates cannot navigate',
    () {
      final swipe = TvosSwipeNavigation();
      expect(swipe.update('move', .8, 0), isNull);
      swipe.update('started', 0, 0);
      expect(swipe.update('loc', 1, 0), isNull);
      expect(swipe.update('move', .25, 0), LogicalKeyboardKey.arrowRight);
      expect(swipe.update('move', double.nan, 0), isNull);
      expect(swipe.update('move', .8, 0), isNull);
    },
  );

  const configuration = MethodChannel('flutter/tv_remote', JSONMethodCodec());
  const touches = BasicMessageChannel<dynamic>(
    'flutter/tv_remote_touches',
    JSONMessageCodec(),
  );
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  Future<void> touch(String type, double x, double y) async {
    await messenger.handlePlatformMessage(
      touches.name,
      touches.codec.encodeMessage({'type': type, 'x': x, 'y': y}),
      (_) {},
    );
  }

  testWidgets(
    'raw input waits for native acknowledgement and resets on suspend',
    (tester) async {
      final acknowledgement = Completer<void>();
      final steps = <LogicalKeyboardKey>[];
      messenger.setMockMethodCallHandler(configuration, (call) async {
        expect(call.method, 'configure');
        expect(call.arguments, TvosRemoteInput.configuration);
        await acknowledgement.future;
        return null;
      });
      final remote = TvosRemoteInput(onStep: steps.add);
      addTearDown(remote.dispose);
      addTearDown(
        () => messenger.setMockMethodCallHandler(configuration, null),
      );
      final started = remote.start();
      await touch('started', 0, 0);
      await touch('move', .5, 0);
      expect(steps, isEmpty);
      acknowledgement.complete();
      await started;
      await touch('move', .7, 0);
      expect(
        steps,
        isEmpty,
        reason: 'pre-acknowledgement touch is not retained',
      );
      await touch('started', 0, 0);
      await touch('loc', .9, 0);
      await touch('move', .25, 0);
      expect(steps, [LogicalKeyboardKey.arrowRight]);
      remote.didChangeAppLifecycleState(AppLifecycleState.inactive);
      await touch('move', .8, 0);
      remote.didChangeAppLifecycleState(AppLifecycleState.resumed);
      await touch('move', .8, 0);
      expect(steps, hasLength(1));
      await touch('started', .8, 0);
      await touch('move', .5, 0);
      expect(steps.last, LogicalKeyboardKey.arrowLeft);
    },
  );

  testWidgets(
    'configure retries the engine startup race without duplicate navigation',
    (tester) async {
      var attempts = 0;
      messenger.setMockMethodCallHandler(configuration, (call) async {
        if (++attempts == 1) throw MissingPluginException();
        return null;
      });
      final steps = <LogicalKeyboardKey>[];
      final remote = TvosRemoteInput(onStep: steps.add);
      addTearDown(remote.dispose);
      addTearDown(
        () => messenger.setMockMethodCallHandler(configuration, null),
      );
      final started = remote.start();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      await started;
      expect(attempts, 2);
      await remote.start();
      expect(attempts, 2);
      await touch('started', 0, 0);
      await touch('move', .25, 0);
      await touch('loc', .9, 0);
      await tester.pump(const Duration(seconds: 2));
      expect(steps, [LogicalKeyboardKey.arrowRight]);
    },
  );

  testWidgets(
    'swipe moves real focus once, stops, reverses; button repeat remains usable',
    (tester) async {
      messenger.setMockMethodCallHandler(configuration, (_) async => null);
      final remote = TvosRemoteInput();
      addTearDown(remote.dispose);
      addTearDown(
        () => messenger.setMockMethodCallHandler(configuration, null),
      );
      final nodes = List.generate(5, (_) => FocusNode());
      addTearDown(() {
        for (final node in nodes) {
          node.dispose();
        }
      });
      await tester.pumpWidget(
        MaterialApp(
          home: TvFocusGuard(
            child: Scaffold(
              body: Row(
                children: [
                  for (var i = 0; i < nodes.length; i++)
                    TextButton(
                      focusNode: nodes[i],
                      autofocus: i == 0,
                      onPressed: () {},
                      child: Text('$i'),
                    ),
                ],
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await remote.start();
      expect(nodes[0].hasFocus, isTrue);
      await touch('started', 0, 0);
      await touch('move', .25, 0);
      await tester.pump();
      expect(nodes[1].hasFocus, isTrue);
      await tester.pump(const Duration(seconds: 2));
      await touch('move', .25, 0);
      await tester.pump();
      expect(nodes[1].hasFocus, isTrue);
      await touch('move', -.01, 0);
      await tester.pump();
      expect(nodes[0].hasFocus, isTrue);
      await touch('ended', -.01, 0);
      await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump();
      expect(nodes[1].hasFocus, isTrue);
      await touch('started', 0, 0);
      await touch('move', .25, 0);
      await tester.pump();
      expect(
        nodes[1].hasFocus,
        isTrue,
        reason: 'native held key owns its press',
      );
      await tester.sendKeyRepeatEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump();
      expect(nodes[2].hasFocus, isTrue);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowRight);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump();
      expect(nodes[3].hasFocus, isTrue);
      await tester.pumpWidget(const SizedBox());
    },
  );

  Future<void> raw(Object? message) => messenger.handlePlatformMessage(
    touches.name,
    touches.codec.encodeMessage(message),
    (_) {},
  );

  Future<TvosRemoteInput> start({
    ValueChanged<LogicalKeyboardKey>? onStep,
    TvosRemoteLog? log,
  }) async {
    messenger.setMockMethodCallHandler(configuration, (_) async => null);
    addTearDown(() => messenger.setMockMethodCallHandler(configuration, null));
    final remote = TvosRemoteInput(onStep: onStep, log: log);
    addTearDown(remote.dispose);
    await remote.start();
    return remote;
  }

  /// Every key the app gets to see, as `phase key source`.
  List<String> watchKeys() {
    final seen = <String>[];
    bool watch(KeyEvent event) {
      seen.add(
        '${event.runtimeType} ${event.logicalKey.keyId} '
        '${remoteKeySource(event).name}',
      );
      return false;
    }

    HardwareKeyboard.instance.addHandler(watch);
    addTearDown(() => HardwareKeyboard.instance.removeHandler(watch));
    return seen;
  }

  group('fallback', () {
    testWidgets('invalid messages are ignored and do no harm', (tester) async {
      final steps = <LogicalKeyboardKey>[];
      await start(onStep: steps.add);
      await touch('started', 0, 0);
      for (final message in <Object?>[
        null,
        'move',
        [1, 2],
        <String, Object?>{},
        {'type': 'move'},
        {'type': 'move', 'x': .9},
        {'type': 'move', 'x': '.9', 'y': 0},
        {'type': 'move', 'x': null, 'y': .9},
        {'type': 7, 'x': .9, 'y': 0},
        {'type': 'swirl', 'x': .9, 'y': 0},
      ]) {
        await raw(message);
      }
      expect(tester.takeException(), isNull);
      expect(steps, isEmpty);
      await touch('move', .25, 0);
      expect(steps, [LogicalKeyboardKey.arrowRight]);
    });

    test('infinite coordinates end the gesture', () {
      final swipe = TvosSwipeNavigation()..update('started', 0, 0);
      expect(swipe.update('move', double.infinity, 0), isNull);
      expect(swipe.update('move', .8, 0), isNull);
      swipe.update('started', 0, 0);
      expect(swipe.update('move', 0, double.negativeInfinity), isNull);
      expect(swipe.update('move', 0, .8), isNull);
    });

    for (final end in ['ended', 'cancelled']) {
      testWidgets('nothing follows once a fast gesture $end', (tester) async {
        final steps = <LogicalKeyboardKey>[];
        await start(onStep: steps.add);
        await touch('started', -1, 0);
        for (var i = 1; i <= 8; i++) {
          await touch('move', -1 + i * .25, 0);
        }
        await touch(end, 1, 0);
        final made = steps.length;
        expect(made, 8);
        await touch('move', -1, 0);
        await tester.pump(const Duration(seconds: 5));
        expect(steps, hasLength(made));
      });
    }

    testWidgets('without touches the buttons are plain presses', (
      tester,
    ) async {
      debugTvosRemote = true;
      addTearDown(() => debugTvosRemote = null);
      await start();
      final seen = watchKeys();
      await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowLeft);
      await tester.sendKeyRepeatEvent(LogicalKeyboardKey.arrowLeft);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowLeft);
      await tester.pump(const Duration(seconds: 5));
      final left = LogicalKeyboardKey.arrowLeft.keyId;
      expect(seen, [
        'KeyDownEvent $left press',
        'KeyRepeatEvent $left press',
        'KeyUpEvent $left press',
      ]);
    });
  });

  group('raw input log', () {
    late List<String> lines;
    setUp(() => TvosRemoteLog.debugWrite = (lines = []).add);
    tearDown(() => TvosRemoteLog.debugWrite = null);

    List<Map<String, dynamic>> records() => [
      for (final line in lines)
        jsonDecode(line.substring(TvosRemoteLog.prefix.length))
            as Map<String, dynamic>,
    ];

    /// Touches, presses and invalid messages, mixed.
    Future<void> gestures(WidgetTester tester) async {
      await touch('started', 0, 0);
      await touch('move', .25, 0);
      await touch('loc', .9, .1);
      await raw({'type': 'move', 'x': 'x', 'y': 0});
      await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowRight);
      await touch('move', .5, 0);
      await tester.sendKeyRepeatEvent(LogicalKeyboardKey.arrowRight);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowRight);
      await touch('move', .5, .4);
      await touch('cancelled', .5, .4);
      await tester.sendKeyDownEvent(LogicalKeyboardKey.select);
      await touch('click_s', 0, 0);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.select);
      await touch('click_e', 0, 0);
      await tester.sendKeyEvent(
        LogicalKeyboardKey.goBack,
        physicalKey: PhysicalKeyboardKey.escape,
      );
      await tester.sendKeyEvent(LogicalKeyboardKey.keyA);
    }

    testWidgets('is silent unless the build asks for it', (tester) async {
      await start();
      await gestures(tester);
      expect(lines, TvosRemoteLog.enabled ? isNotEmpty : isEmpty);
    });

    testWidgets('touches and keys share one timeline', (tester) async {
      final remote = await start(log: TvosRemoteLog());
      await gestures(tester);
      expect(lines, everyElement(startsWith('[tv-remote] {"us":')));
      final all = records();
      final times = [for (final record in all) record.remove('us') as int];
      expect(times, orderedEquals([...times]..sort()));
      Map<String, Object?> at(String type, num? x, num? y) => {
        'kind': 'touch',
        'type': type,
        'x': x,
        'y': y,
      };
      Map<String, Object?> key(String key, String phase, String source) => {
        'kind': 'key',
        'key': key,
        'phase': phase,
        'source': source,
      };
      expect(all, [
        {'kind': 'start', 'version': 1},
        at('started', 0, 0),
        at('move', .25, 0),
        key('right', 'down', 'touch'),
        key('right', 'up', 'touch'),
        at('loc', .9, .1),
        at('move', null, 0),
        key('right', 'down', 'press'),
        // Held by the button, so this travel makes no key.
        at('move', .5, 0),
        key('right', 'repeat', 'press'),
        key('right', 'up', 'press'),
        at('move', .5, .4),
        key('down', 'down', 'touch'),
        key('down', 'up', 'touch'),
        at('cancelled', .5, .4),
        key('select', 'down', 'press'),
        at('click_s', 0, 0),
        key('select', 'up', 'press'),
        at('click_e', 0, 0),
        key('back', 'down', 'press'),
        key('back', 'up', 'press'),
        // The letter is not written.
      ]);
      remote.dispose();
      final before = lines.length;
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      expect(lines, hasLength(before));
    });

    testWidgets('changes no key', (tester) async {
      final seen = watchKeys();
      final plain = await start();
      await gestures(tester);
      final expected = [...seen];
      expect(expected, isNotEmpty);
      plain.dispose();
      seen.clear();
      await start(log: TvosRemoteLog());
      await gestures(tester);
      expect(seen, expected);
    });

    test('odd values stay parseable', () {
      TvosRemoteLog()
        ..touch({'type': 3, 'x': double.nan, 'y': double.infinity})
        ..touch('text');
      expect(records().skip(1).map((record) => record..remove('us')), [
        {'kind': 'touch', 'type': null, 'x': null, 'y': null},
        {'kind': 'touch', 'type': null},
      ]);
    });

    test('never reaches the print hooks of diagnostics', () {
      TvosRemoteLog.debugWrite = null;
      final hooked = <String?>[];
      final original = debugPrint;
      debugPrint = (message, {wrapWidth}) => hooked.add(message);
      addTearDown(() => debugPrint = original);
      runZoned(
        () => TvosRemoteLog().touch({'type': 'move', 'x': 0, 'y': 0}),
        zoneSpecification: ZoneSpecification(
          print: (self, parent, zone, line) => hooked.add(line),
        ),
      );
      expect(hooked, isEmpty);
    });
  });
}
