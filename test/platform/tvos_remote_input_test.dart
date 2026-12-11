import 'dart:async';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/platform/input/tvos_remote_input.dart';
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
            child: Row(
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
}
