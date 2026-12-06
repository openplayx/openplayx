// Renders the real app shell on phone, desktop and TV for design review.
// Skipped unless OPX_PREVIEW_DIR is given:
//
//   flutter test test/features/design_preview_test.dart \
//     --dart-define=OPX_PREVIEW_DIR=/tmp/previews \
//     --dart-define=OPX_PREVIEW_ART_DIR=docs/design/tv-redesign/mockup/art \
//     --dart-define="OPX_PREVIEW_FONT=/Library/Fonts/Arial Unicode.ttf"
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx/presentation/shell/app_shell.dart';

import '../app_test_host.dart';
import '../support/preview_library.dart';
import 'player/player_page_test.dart' show FakeBackend;

const _output = String.fromEnvironment('OPX_PREVIEW_DIR');
const _art = String.fromEnvironment('OPX_PREVIEW_ART_DIR');
const _font = String.fromEnvironment('OPX_PREVIEW_FONT');

void main() {
  final devices = [
    ('phone', TargetPlatform.iOS, const Size(390, 844), 3.0, false),
    ('desktop', TargetPlatform.macOS, const Size(1440, 900), 2.0, false),
    ('tv', TargetPlatform.android, const Size(1920, 1080), 1.0, true),
  ];
  for (final (name, platform, size, ratio, television) in devices) {
    testWidgets('$name design preview', skip: _output.isEmpty, (tester) async {
      debugDefaultTargetPlatformOverride = platform;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      tester.view.devicePixelRatio = ratio;
      tester.view.physicalSize = size * ratio;
      if (name == 'phone') {
        tester.view.padding = FakeViewPadding(
          top: 47 * ratio,
          bottom: 34 * ratio,
        );
      }
      addTearDown(tester.view.reset);
      await tester.runAsync(() => loadPreviewFonts(_font));
      final seeded = await seedPreviewLibrary(tester, _art);
      addTearDown(seeded.library.close);
      final capture = GlobalKey();
      // Artwork is read and decoded on the real clock, so the page (and the
      // loads it starts) is built inside runAsync.
      await tester.runAsync(
        () => tester.pumpWidget(
          RepaintBoundary(
            key: capture,
            child: AppExperience(
              television: television,
              child: TestApp(
                home: AppShell(
                  library: seeded.library,
                  sources: PreviewSources(seeded.images),
                  backend: FakeBackend(),
                ),
              ),
            ),
          ),
        ),
      );
      Future<void> settleImages() async {
        await tester.runAsync(() async {
          for (var i = 0; i < 10; i++) {
            await Future<void>.delayed(const Duration(milliseconds: 150));
            await tester.pump(const Duration(milliseconds: 200));
          }
        });
        await tester.pump(const Duration(milliseconds: 600));
      }

      Future<void> shot(String file) async {
        await settleImages();
        await tester.runAsync(() async {
          final boundary =
              capture.currentContext!.findRenderObject()!
                  as RenderRepaintBoundary;
          final image = await boundary.toImage(pixelRatio: ratio);
          final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
          await Directory(_output).create(recursive: true);
          await File('$_output/$file.png')
              .writeAsBytes(bytes!.buffer.asUint8List());
          image.dispose();
        });
      }

      await shot('$name-home');
      if (television) {
        await tester.runAsync(
          () => tester.sendKeyEvent(LogicalKeyboardKey.arrowDown),
        );
        await shot('$name-home-rows');
        await tester.runAsync(
          () => tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft),
        );
        await shot('$name-sidebar');
      } else {
        await tester.runAsync(
          () => tester.drag(
            find.byKey(const PageStorageKey('home')),
            Offset(0, -size.height * .55),
          ),
        );
        await shot('$name-home-rows');
      }
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 10));
    });
  }
}
