import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/app/snapshot_tour.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx/presentation/shared/adaptive/snapshot_navigation.dart';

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

  testWidgets('discovers available tabs and nested pages on every run', (
    tester,
  ) async {
    final root = Directory.systemTemp.createTempSync('opx_page_discovery');
    addTearDown(() => root.deleteSync(recursive: true));
    final events = <Map<String, dynamic>>[];
    final transitions = <(String, String, String)>[];
    final failures = <String>[];
    final preparedAtShot = <bool>[];
    var prepared = false;
    Map<String, String>? preparedFiles;
    final original = debugPrint;
    debugPrint = (message, {wrapWidth}) {
      if (message?.startsWith('${SnapshotTour.marker}_STEP_FAILED ') == true) {
        failures.add(message!);
      }
      if (message?.startsWith('${SnapshotTour.marker}_TRANSITION ') == true) {
        final data = jsonDecode(
          utf8.decode(base64Decode(message!.split(' ').last)),
        ) as Map<String, dynamic>;
        transitions.add((
          data['from'] as String,
          data['to'] as String,
          data['kind'] as String,
        ));
      }
      if (message?.startsWith('${SnapshotTour.marker} ') != true) return;
      final data = jsonDecode(
        utf8.decode(base64Decode(message!.split(' ').last)),
      ) as Map<String, dynamic>;
      events.add(data);
      preparedAtShot.add(prepared);
      File('${root.path}/ack-${data['seq']}').writeAsStringSync('ok');
    };
    addTearDown(() => debugPrint = original);
    var selected = 0;
    var editorOpen = false;
    var duplicateCalls = 0;
    var destructiveCalls = 0;
    var hiddenCalls = 0;

    Future<List<String>> capture({required bool newPage}) async {
      events.clear();
      transitions.clear();
      preparedAtShot.clear();
      prepared = false;
      preparedFiles = null;
      await tester.pumpWidget(
        MaterialApp(
          home: StatefulBuilder(
            builder: (context, setState) {
              void push(WidgetBuilder builder) =>
                  Navigator.of(context)
                      .push(MaterialPageRoute<void>(builder: builder));
              return Scaffold(
                body: SnapshotTabs(
                  tabs: ['home', if (newPage) 'new-tab'],
                  selected: selected,
                  select: (index) => setState(() => selected = index),
                  prepareMedia: (files) async {
                    preparedFiles = Map.of(files);
                    await Future<void>.delayed(
                      const Duration(milliseconds: 100),
                    );
                    prepared = true;
                  },
                  child: selected != 0
                      ? SnapshotPageLink(
                          id: 'settings',
                          open: () => duplicateCalls++,
                          child: const Text('New tab'),
                        )
                      : Column(
                          children: [
                            SnapshotPageLink(
                              id: 'settings',
                              open: () => push(
                                (settingsContext) => Scaffold(
                                  body: Column(
                                    children: [
                                      if (newPage)
                                        SnapshotPageLink(
                                          id: 'tab-shortcut',
                                          open: () =>
                                              setState(() => selected = 1),
                                          child: const Text('Open new tab'),
                                        ),
                                      SnapshotPageLink(
                                        id: 'new-page',
                                        open: !newPage
                                            ? null
                                            : () =>
                                                  Navigator.of(settingsContext)
                                                      .push(
                                                        MaterialPageRoute<void>(
                                                          builder: (_) =>
                                                              const Text(
                                                                'New page',
                                                              ),
                                                        ),
                                                      ),
                                        child: const Text('Settings'),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              child: const Text('Settings link'),
                            ),
                            SnapshotPageLink(
                              id: 'settings',
                              open: () => duplicateCalls++,
                              child: const Text('Another settings link'),
                            ),
                            SnapshotPageLink(
                              id: 'inline-editor',
                              state: SnapshotState.expanded,
                              open: () => setState(() => editorOpen = true),
                              restore: () => setState(() => editorOpen = false),
                              child: const Text('Editor link'),
                            ),
                            if (editorOpen)
                              SnapshotPageContent(
                                id: 'inline-editor',
                                child: SnapshotPageLink(
                                  id: 'inline-child',
                                  open: () => push((_) => const Text('Child')),
                                  child: const Text('Editor'),
                                ),
                              ),
                            Offstage(
                              child: SnapshotPageLink(
                                id: 'hidden',
                                open: () => hiddenCalls++,
                                child: const Text('Hidden'),
                              ),
                            ),
                            TextButton(
                              onPressed: () => destructiveCalls++,
                              child: const Text('Delete'),
                            ),
                          ],
                        ),
                ),
              );
            },
          ),
        ),
      );
      var done = false;
      final running = SnapshotTour.runPlan(_Appearance(), {
        'discover': true,
        if (newPage) 'mediaFixture': {'sample.mp4': 'test-fixture'},
        'startDelayMs': 0,
        'settleTimeoutMs': 0,
        'shotDelayMs': 0,
        'navigationTimeoutMs': 250,
      }, root).then((_) => done = true);
      for (var i = 0; i < 150 && !done; i++) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 20)),
        );
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(done, isTrue);
      await running;
      expect(failures, isEmpty);
      expect(preparedFiles, newPage ? {'sample.mp4': 'test-fixture'} : isNull);
      expect(preparedAtShot, everyElement(newPage));
      final editor = events.singleWhere((e) => e['name'] == 'inline-editor');
      expect(editor['state'], 'expanded');
      expect(editor['parent'], 'home');
      expect(
        transitions,
        unorderedEquals([
          ('home', 'settings', 'open'),
          ('home', 'inline-editor', 'open'),
          ('inline-editor', 'inline-child', 'open'),
          if (newPage) ...[
            ('home', 'new-tab', 'tab'),
            ('new-tab', 'home', 'tab'),
            ('settings', 'new-tab', 'open'),
            ('settings', 'new-page', 'open'),
            ('new-tab', 'settings', 'open'),
          ],
        ]),
      );
      return [for (final event in events) event['name'] as String];
    }

    expect(await capture(newPage: false), [
      'home',
      'settings',
      'inline-editor',
      'inline-child',
    ]);
    expect(await capture(newPage: true), [
      'home',
      'settings',
      'new-page',
      'inline-editor',
      'inline-child',
      'new-tab',
    ]);
    expect(await capture(newPage: false), [
      'home',
      'settings',
      'inline-editor',
      'inline-child',
    ]);
    expect(selected, 0);
    expect(editorOpen, isFalse);
    expect(failures, isEmpty);
    expect(duplicateCalls, 0);
    expect(destructiveCalls, 0);
    expect(hiddenCalls, 0);
  });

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
