import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/playback/controllers/subtitle_alignment_controller.dart';
import 'package:openplayx/capabilities/playback/controllers/subtitle_controller.dart';
import 'package:openplayx/presentation/player/widgets/player_theme.dart';
import 'package:openplayx/presentation/player/widgets/subtitle_alignment_panel.dart';

import '../../app_test_host.dart';
import '../../capabilities/subtitles/subtitle_alignment_test.dart' show fixture;
import 'subtitle_alignment_controller_test.dart' show Backend;

/// What the panel sits on in the player.
class _PlayerSurface extends StatelessWidget {
  const _PlayerSurface({required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) => PlayerTheme(
    child: Scaffold(backgroundColor: Colors.black, body: child),
  );
}

void main() {
  testWidgets(
    'reference picker failure, analysis, preview anchor and history remain usable',
    (tester) async {
      tester.view.physicalSize = const Size(1000, 1800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final directory = Directory.systemTemp.createTempSync('alignment-panel-');
      final source = File('${directory.path}/source.srt')
        ..writeAsStringSync(fixture());
      final reference = File('${directory.path}/reference.srt')
        ..writeAsStringSync(fixture(offset: 2500));
      final backend = Backend();
      final subtitles = SubtitleController(
        backend: backend,
        attempt: (action) async {
          await action();
          return true;
        },
        currentRef: () => null,
      );
      final controller = SubtitleAlignmentController(
        subtitles: subtitles,
        duration: () => const Duration(seconds: 500),
        outputDirectory: () async => directory,
      );
      addTearDown(() async {
        await tester.pumpWidget(const SizedBox());
        controller.dispose();
        subtitles.dispose();
        backend.dispose();
        directory.deleteSync(recursive: true);
      });
      await tester.runAsync(() => subtitles.addFile(source.uri));
      var fail = true, closed = 0;
      Duration? sought;
      await tester.pumpWidget(
        TestApp(
          home: _PlayerSurface(
            child: Center(
              child: SizedBox(
                width: 600,
                child: SubtitleAlignmentPanel(
                  controller: controller,
                  subtitles: subtitles,
                  pickReference: () async {
                    if (fail) throw StateError('picker failed');
                    return reference.uri;
                  },
                  addSubtitle: () {},
                  seek: (value) async => sought = value,
                  close: () => closed++,
                  supportsDelay: true,
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('alignment-reference')));
      await tester.pumpAndSettle();
      expect(controller.reference, isNull);
      fail = false;
      await tester.tap(find.byKey(const Key('alignment-reference')));
      await tester.pumpAndSettle();
      expect(controller.reference, reference.uri);
      await tester.runAsync(controller.start);
      await tester.pumpAndSettle();
      expect(controller.result?.safe, isTrue);
      expect(find.text('100.0%'), findsOneWidget);
      final anchors = find.byWidgetPredicate(
        (w) =>
            w.key is ValueKey<String> &&
            (w.key as ValueKey<String>).value.startsWith('alignment-anchor-'),
      );
      await tester.ensureVisible(anchors.first);
      await tester.tap(anchors.first);
      await tester.pumpAndSettle();
      expect(sought, isNotNull);
      expect(closed, 1);
      await tester.runAsync(() => controller.useCandidate(accept: true));
      await tester.pumpAndSettle();
      expect(controller.applied, isTrue);
      await tester.tap(find.text('对齐记录'));
      await tester.pumpAndSettle();
      expect(controller.history, hasLength(1));
      await tester.runAsync(controller.restore);
      await tester.pumpAndSettle();
      await tester.tap(find.text('手动偏移'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('alignment-delay-1')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('对齐记录'));
      await tester.pumpAndSettle();
      expect(controller.manualHistory, isNotEmpty);
      await tester.tap(find.text('恢复原始字幕'));
      await tester.pumpAndSettle();
      expect(subtitles.state.delay, Duration.zero);
      expect(tester.takeException(), isNull);
    },
  );
}
