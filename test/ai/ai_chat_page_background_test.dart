import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/presentation/assistant/ai_chat_panel.dart';

import '../app_test_host.dart';

void main() {
  for (final size in [const Size(390, 844), const Size(844, 390)]) {
    testWidgets('assistant covers the previous page at $size', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = size;
      tester.view.padding = const FakeViewPadding(top: 47, bottom: 34);
      addTearDown(tester.view.reset);
      final capture = GlobalKey();
      late BuildContext pageContext;
      const underneath = Color(0xffff00ff);
      await tester.pumpWidget(
        RepaintBoundary(
          key: capture,
          child: TestApp(
            home: Builder(
              builder: (context) {
                pageContext = context;
                return const ColoredBox(color: underneath);
              },
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      unawaited(
        showAiChatPage(
          pageContext,
          builder: (context, close) => Column(
            children: [
              TextButton(onPressed: close, child: const Text('Close')),
              const Spacer(),
              const TextField(key: Key('composer')),
            ],
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Check painted pixels: offstage route finders cannot detect a
      // transparent page revealing the old header, tabs or safe areas.
      await tester.runAsync(() async {
        final boundary =
            capture.currentContext!.findRenderObject() as RenderRepaintBoundary;
        final image = await boundary.toImage(pixelRatio: 1);
        final pixels = (await image.toByteData(
          format: ui.ImageByteFormat.rawRgba,
        ))!;
        for (final y in [4, 60, size.height.toInt() - 4]) {
          final offset = (y * image.width + 4) * 4;
          expect(
            pixels.buffer.asUint8List(offset, 4),
            isNot(orderedEquals([255, 0, 255, 255])),
            reason: 'Previous page must not show through at y=$y',
          );
          expect(pixels.getUint8(offset + 3), 255);
        }
        image.dispose();
      });
      expect(
        tester.getRect(find.byKey(const Key('composer'))).bottom,
        lessThanOrEqualTo(size.height - 34),
      );
      await tester.tap(find.text('Close'));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('composer')), findsNothing);
      expect(tester.takeException(), isNull);
    });
  }
}
