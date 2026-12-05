import 'dart:ui' as ui;

import 'package:flutter/cupertino.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/app/app.dart';
import 'package:openplayx/presentation/settings/app_theme_controller.dart';
import 'package:openplayx/presentation/shared/adaptive/app_page.dart';
import 'package:openplayx/presentation/shared/foundations/theme/app_palette.dart';

void main() {
  for (final palette in [
    AppPalette.dark,
    AppPalette.light,
    AppPalette.blueradiance,
  ]) {
    testWidgets(
      '${palette.name}: routes cover previous content during transitions',
      (tester) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = const Size(390, 844);
        addTearDown(tester.view.reset);
        final appearance = AppThemeController(initialPalette: palette);
        addTearDown(appearance.dispose);
        final capture = GlobalKey();
        late BuildContext routeContext;
        await tester.pumpWidget(
          RepaintBoundary(
            key: capture,
            child: OpenPlayXApp(
              appearance: appearance,
              home: Builder(
                builder: (context) {
                  routeContext = context;
                  // A distinctive old page must never show through the new page.
                  return const ColoredBox(color: Color(0xFFFF0000));
                },
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        Future<void> expectCovered() async => tester.runAsync(() async {
          final boundary =
              capture.currentContext!.findRenderObject()!
                  as RenderRepaintBoundary;
          final image = await boundary.toImage();
          final bytes = (await image.toByteData(
            format: ui.ImageByteFormat.rawRgba,
          ))!;
          // Right-hand body area is covered by the incoming route mid-slide.
          final offset = (400 * image.width + 350) * 4;
          expect([
            bytes.getUint8(offset),
            bytes.getUint8(offset + 1),
            bytes.getUint8(offset + 2),
          ], isNot([255, 0, 0]));
          image.dispose();
        });

        Navigator.of(routeContext).push(
          CupertinoPageRoute<void>(
            builder: (_) => const AppPage(
              title: Text('Sync'),
              pageContext: PageContextData(pageType: 'test'),
              body: SizedBox.expand(),
            ),
          ),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 150));
        await expectCovered();
        await tester.pumpAndSettle();
        await expectCovered();

        final gesture = await tester.startGesture(const Offset(1, 400));
        await gesture.moveBy(const Offset(120, 0));
        await tester.pump();
        await expectCovered();
        await gesture.cancel();
        await tester.pumpAndSettle();

        Navigator.of(routeContext).pop();
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 100));
        await expectCovered();
        await tester.pumpAndSettle();
        expect(find.text('Sync'), findsNothing);
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(const SizedBox.shrink());
      },
    );
  }
}
