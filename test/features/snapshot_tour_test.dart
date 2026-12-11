import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/app/snapshot_tour.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';

import '../app_test_host.dart';

import 'package:openplayx/presentation/settings/app_theme_controller.dart';

class _Appearance extends AppThemeController {
  ThemeMode selected = ThemeMode.light;
  String selectedLanguage = 'en';
  @override
  ThemeMode get mode => selected;
  @override
  Future<void> setMode(ThemeMode value) async => selected = value;
  @override
  Future<void> setLanguage(String value) async => selectedLanguage = value;
}

void main() {
  testWidgets(
    'tour taps actual widgets, navigates back, acknowledges shots and continues optional failures',
    (tester) async {
      final root = Directory.systemTemp.createTempSync('opx_tour');
      addTearDown(() => root.deleteSync(recursive: true));
      final events = <(String, Map<String, dynamic>)>[];
      final original = debugPrint;
      debugPrint = (message, {wrapWidth}) {
        if (message?.startsWith('OPX_SNAPSHOT') != true) return;
        final split = message!.indexOf(' ');
        final data = jsonDecode(
          utf8.decode(base64.decode(message.substring(split + 1))),
        ) as Map<String, dynamic>;
        final tag = message.substring(0, split);
        events.add((tag, data));
        if (tag == SnapshotTour.marker) {
          File('${root.path}/ack-${data['seq']}').writeAsStringSync('ok');
        }
      };
      addTearDown(() => debugPrint = original);
      var taps = 0;
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) => Scaffold(
              body: Column(
                children: [
                  TextButton(
                    key: const ValueKey('open'),
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const Scaffold(
                          body: Center(child: Text('Second page')),
                        ),
                      ),
                    ),
                    child: const Text('Open'),
                  ),
                  TextButton(
                    onPressed: () => taps++,
                    child: const Text('Count'),
                  ),
                  const Offstage(child: Text('Hidden')),
                ],
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final appearance = _Appearance();
      var done = false;
      Object? failure;
      final running =
          SnapshotTour.runPlan(appearance, {
            'startDelayMs': 0,
            'ackTimeoutMs': 100,
            'shotDelayMs': 0,
            'settleTimeoutMs': 0,
            'steps': <Map<String, dynamic>>[
              {'waitFor': 'open'},
              {'tap': 'open'},
              {'waitForText': 'Second page'},
              {'shot': 'detail'},
              {'back': true},
              {'tapText': 'Count'},
              {'theme': 'dark'},
              {'language': 'zh-Hant'},
              {'waitMs': 1},
              {'waitForText': 'Hidden', 'timeoutMs': 0},
              {'unknown': true},
              {'tap': 'missing', 'timeoutMs': 0, 'optional': true},
              {'shot': 'home'},
            ],
          }, root).then(
            (_) => done = true,
            onError: (Object e) {
              failure = e;
              done = true;
            },
          );
      for (var i = 0; i < 150 && !done; i++) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 20)),
        );
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(done, isTrue);
      await running;
      expect(failure, isNull);
      expect(taps, 1);
      expect(appearance.selected, ThemeMode.dark);
      expect(appearance.selectedLanguage, 'zh-Hant');
      expect(
        events
            .where((e) => e.$1 == SnapshotTour.marker)
            .map((e) => e.$2['name']),
        ['detail', 'home'],
      );
      expect(events.where((e) => e.$1.endsWith('_STEP_FAILED')), hasLength(2));
      expect(events.last.$2['shots'], 2);
      expect(find.text('Open'), findsOneWidget);
      // A required failure terminates the plan before the following shot.
      var stopped = false;
      final next = SnapshotTour.runPlan(appearance, {
        'startDelayMs': 0,
        'steps': <Map<String, dynamic>>[
          {'tap': 'missing', 'timeoutMs': 0, 'required': true},
          {'shot': 'must-not-run'},
        ],
      }, root).then((_) => stopped = true);
      for (var i = 0; i < 30 && !stopped; i++) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 20)),
        );
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(stopped, isTrue);
      await next;
      expect(events.last.$2['shots'], 0);
      expect(
        File('${root.path}/ack-1').existsSync(),
        isFalse,
        reason: 'A new plan clears old acknowledgements',
      );
      expect(SnapshotTour.requested, isFalse);
      SnapshotTour.startIfRequested(appearance);
    },
  );

  testWidgets('player steps hold opening and pin controls until released', (
    tester,
  ) async {
    final root = Directory.systemTemp.createTempSync('opx_tour_player');
    addTearDown(() => root.deleteSync(recursive: true));
    var holdDone = false;
    bool? pinnedAtShot;
    final original = debugPrint;
    debugPrint = (message, {wrapWidth}) {
      if (message?.startsWith('${SnapshotTour.marker} ') != true) return;
      pinnedAtShot = SnapshotTour.pinPlayerControls;
      unawaited(SnapshotTour.playerOpenHold().then((_) => holdDone = true));
      File('${root.path}/ack-1').writeAsStringSync('ok');
    };
    addTearDown(() => debugPrint = original);
    await tester.pumpWidget(const SizedBox());
    expect(SnapshotTour.pinPlayerControls, isFalse);
    var done = false;
    final running = SnapshotTour.runPlan(_Appearance(), {
      'startDelayMs': 0,
      'shotDelayMs': 0,
      'settleTimeoutMs': 0,
      'steps': <Map<String, dynamic>>[
        {'holdPlayerOpen': true},
        {'pinPlayerControls': true},
        {'shot': 'loading'},
        {'waitMs': 50},
      ],
    }, root).then((_) => done = true);
    for (var i = 0; i < 50 && !done; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump(const Duration(milliseconds: 100));
    }
    await running;
    expect(pinnedAtShot, isTrue);
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    expect(holdDone, isTrue, reason: 'the tour releases the hold at its end');
    expect(SnapshotTour.pinPlayerControls, isFalse);
  });
  testWidgets('tour remote keys move focus without activating controls', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    final root = Directory.systemTemp.createTempSync('opx_tour_remote');
    addTearDown(() => root.deleteSync(recursive: true));
    final first = FocusNode(), second = FocusNode();
    addTearDown(first.dispose);
    addTearDown(second.dispose);
    var activations = 0;
    await tester.pumpWidget(
      AppExperience(
        television: true,
        child: TestApp(
          home: Scaffold(
            body: FocusTraversalGroup(
              child: Row(
                children: [
                  TextButton(
                    focusNode: first,
                    autofocus: true,
                    onPressed: () => activations++,
                    child: const Text('First'),
                  ),
                  TextButton(
                    focusNode: second,
                    onPressed: () => activations++,
                    child: const Text('Second'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(first.hasFocus, isTrue);
    var done = false;
    final running = SnapshotTour.runPlan(_Appearance(), {
      'startDelayMs': 0,
      'steps': <Map<String, dynamic>>[
        {'key': 'right'},
      ],
    }, root).then((_) => done = true);
    for (var i = 0; i < 50 && !done; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump(const Duration(milliseconds: 50));
    }
    await running;
    expect(second.hasFocus, isTrue);
    expect(activations, 0);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets(
    'layer capture writes a PNG and reports its path in OPX_SNAPSHOT',
    (tester) async {
      final root = Directory.systemTemp.createTempSync('opx_tour_layer');
      final outDir = Directory('${root.path}/shots');
      addTearDown(() => root.deleteSync(recursive: true));
      final shotEvents = <Map<String, dynamic>>[];
      final original = debugPrint;
      debugPrint = (message, {wrapWidth}) {
        if (message?.startsWith('${SnapshotTour.marker} ') != true) return;
        final split = message!.indexOf(' ');
        final data = jsonDecode(
          utf8.decode(base64.decode(message.substring(split + 1))),
        ) as Map<String, dynamic>;
        shotEvents.add(data);
        File('${root.path}/ack-${data['seq']}').writeAsStringSync('ok');
      };
      addTearDown(() => debugPrint = original);
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: Center(child: Text('Layer shot'))),
        ),
      );
      await tester.pumpAndSettle();
      var done = false;
      final running = SnapshotTour.runPlan(_Appearance(), {
        'startDelayMs': 0,
        'ackTimeoutMs': 100,
        'shotDelayMs': 0,
        'settleTimeoutMs': 0,
        'capture': 'layer',
        'outDir': outDir.path,
        'steps': <Map<String, dynamic>>[
          {'shot': '01-layer'},
        ],
      }, root).then((_) => done = true);
      for (var i = 0; i < 100 && !done; i++) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 20)),
        );
        await tester.pump(const Duration(milliseconds: 50));
      }
      await running;
      expect(shotEvents, hasLength(1));
      final filePath = shotEvents.single['file'] as String?;
      expect(filePath, '${outDir.path}/01-layer.png');
      final bytes = File(filePath!).readAsBytesSync();
      expect(bytes.length, greaterThan(8));
      // PNG magic header
      expect(bytes.sublist(0, 8), [137, 80, 78, 71, 13, 10, 26, 10]);
    },
  );
}
