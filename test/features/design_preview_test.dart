// Renders the real app shell on phone, desktop and TV for design review.
// Skipped unless OPX_PREVIEW_DIR is given:
//
//   flutter test test/features/design_preview_test.dart \
//     --dart-define=OPX_PREVIEW_DIR=/tmp/previews \
//     --dart-define=OPX_PREVIEW_ART_DIR=../design/ui/tv-redesign/mockup/art \
//     --dart-define="OPX_PREVIEW_FONT=/Library/Fonts/Arial Unicode.ttf"
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx_playback/playback.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx/presentation/shell/app_shell.dart';
import 'package:openplayx/presentation/player/player_page.dart';
import 'package:openplayx/presentation/settings/app_theme_controller.dart';

import '../app_test_host.dart';
import '../support/preview_library.dart';
import 'player/player_page_test.dart' show FakeBackend;

/// Plays a still frame so the player has a picture behind its controls.
class PreviewBackend extends FakeBackend {
  PreviewBackend(this.frame);
  final List<int>? frame;
  @override
  Widget buildVideo() => frame == null
      ? const ColoredBox(color: Colors.black)
      : Image.memory(
          Uint8List.fromList(frame!),
          fit: BoxFit.cover,
          gaplessPlayback: true,
        );
  @override
  Future<void> open(Uri uri) async {
    await super.open(uri);
    value = const PlayerSnapshot(
      status: PlaybackStatus.paused,
      position: Duration(minutes: 51, seconds: 6),
      duration: Duration(hours: 2, minutes: 1, seconds: 58),
      canSeek: true,
      videoSize: Size(1920, 1080),
    );
  }

  @override
  Future<void> play() async {}
  @override
  Future<void> pause() async {}
}

const _output = String.fromEnvironment('OPX_PREVIEW_DIR');
const _art = String.fromEnvironment('OPX_PREVIEW_ART_DIR');
const _font = String.fromEnvironment('OPX_PREVIEW_FONT');
const _homeOnly = bool.fromEnvironment('OPX_PREVIEW_HOME_ONLY');

void main() {
  final devices = [
    ('phone', TargetPlatform.iOS, const Size(390, 844), 3.0, false),
    ('phone-landscape', TargetPlatform.iOS, const Size(844, 390), 2.0, false),
    ('desktop', TargetPlatform.macOS, const Size(1440, 900), 2.0, false),
    ('tv', TargetPlatform.android, const Size(1920, 1080), 1.0, true),
    if (_homeOnly) ...[
      ('tablet-portrait', TargetPlatform.iOS, const Size(768, 1024), 1.5, false),
      ('tablet-landscape', TargetPlatform.iOS, const Size(1024, 768), 1.5, false),
      ('desktop-portrait', TargetPlatform.macOS, const Size(900, 1440), 1.0, false),
      ('desktop-short', TargetPlatform.macOS, const Size(1920, 600), 1.0, false),
      ('tv-portrait', TargetPlatform.android, const Size(720, 1280), 1.0, true),
    ],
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
      if (name == 'phone-landscape') {
        tester.view.padding = FakeViewPadding(
          left: 47 * ratio,
          right: 47 * ratio,
          bottom: 21 * ratio,
        );
      }
      if (name.startsWith('tablet-')) {
        tester.view.padding = FakeViewPadding(top: 24 * ratio, bottom: 20 * ratio);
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
                  backend: PreviewBackend(seeded.images['backdrop2.jpg']),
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
        expect(tester.takeException(), isNull, reason: file);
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

      Future<void> key(LogicalKeyboardKey key) =>
          tester.runAsync(() => tester.sendKeyEvent(key));
      final series = find.text(previewSeries).hitTestable();

      if (_homeOnly || name == 'phone-landscape') {
        await settleImages();
        await tester.runAsync(
          () =>
              AppAppearance.of(tester.element(find.byType(AppShell)))
                  .setMode(ThemeMode.light),
        );
        await tester.pumpAndSettle();
      }
      await shot('$name-home');
      if (_homeOnly || name == 'phone-landscape') {
        await tester.pumpWidget(const SizedBox());
        return;
      }
      if (name != 'phone') {
        final appearance = AppAppearance.of(
          tester.element(find.byType(AppShell)),
        );
        await tester.runAsync(() => appearance.setMode(ThemeMode.dark));
        await tester.pumpAndSettle();
        Future<void> destination(String name) async {
          if (television) {
            final toggle = find.byKey(const ValueKey('tv-nav-toggle'));
            if (toggle.hitTestable().evaluate().isNotEmpty) {
              await tester.runAsync(() => tester.tap(toggle));
              await tester.pumpAndSettle();
            }
          }
          await tester.runAsync(
            () => tester.tap(
              find.byKey(ValueKey('${television ? 'tv-nav' : 'nav'}-$name')),
            ),
          );
          await tester.pumpAndSettle();
          if (television) {
            await key(LogicalKeyboardKey.arrowRight);
            await tester.pumpAndSettle();
          }
        }

        await destination('settings');
        await shot('$name-settings');
        await tester.runAsync(
          () => tester.tap(find.byKey(const ValueKey('settings-外观'))),
        );
        await shot('$name-settings-appearance');
        if (television) {
          final nav = Navigator.of(
            tester.element(find.byKey(const ValueKey('appearance'))),
          );
          await tester.runAsync(() async {
            nav.pop();
          });
          await tester.pumpAndSettle();
        }
        if (!television) {
          await tester.runAsync(
            () =>
                tester.tap(find.byKey(const ValueKey('settings-video-cache'))),
          );
          await shot('$name-settings-video-cache');
          await tester.runAsync(
            () => tester.tap(
              find.byKey(const ValueKey('assistant-advanced-settings')),
            ),
          );
          await tester.pumpAndSettle();
          await tester.runAsync(
            () => tester.tap(find.byKey(const ValueKey('plugin-group-model'))),
          );
          await shot('$name-settings-nested');
          expect(
            find.byKey(const ValueKey('settings-player')).hitTestable(),
            findsOneWidget,
          );
        }
        if (!television) {
          await destination('sources');
          await shot('$name-sources');
          await destination('plugins');
          await shot('$name-ask');
        }
        await destination('home');
      }
      if (television) {
        await key(LogicalKeyboardKey.arrowDown);
        await shot('$name-home-rows');
        await tester.runAsync(
          () => tester.tap(find.byKey(const ValueKey('tv-nav-toggle'))),
        );
        await tester.pumpAndSettle();
        expect(
          find.byKey(const ValueKey('tv-nav-search')).hitTestable(),
          findsOneWidget,
        );
        await shot('$name-sidebar');
        await key(LogicalKeyboardKey.arrowRight);
      } else {
        await tester.runAsync(
          () => tester.drag(
            find.byKey(const PageStorageKey('home')),
            Offset(0, -size.height * .55),
          ),
        );
        await shot('$name-home-rows');
      }
      // The series detail, opened from its tile.
      await tester.runAsync(
        () => tester.scrollUntilVisible(
          series,
          200,
          scrollable: find
              .descendant(
                of: find.byKey(const PageStorageKey('home')),
                matching: find.byType(Scrollable),
              )
              .first,
        ),
      );
      await tester.runAsync(() => tester.tap(series.first));
      await shot('$name-detail');
      if (television) {
        await key(LogicalKeyboardKey.arrowDown);
      } else {
        await tester.runAsync(
          () => tester.drag(
            find.byType(Scrollable).last,
            Offset(0, -size.height * .5),
          ),
        );
      }
      await shot('$name-detail-rows');
      if (television) {
        await tester.runAsync(
          () => tester.ensureVisible(
            find.byKey(const ValueKey('tv-detail-play')),
          ),
        );
        await tester.runAsync(
          () => tester.tap(find.byKey(const ValueKey('tv-detail-play'))),
        );
      } else {
        await tester.ensureVisible(
          find.byKey(const ValueKey('media-detail-play')),
        );
        await tester.pumpAndSettle();
        await tester.runAsync(
          () => tester.tap(find.byKey(const ValueKey('media-detail-play'))),
        );
      }
      await settleImages();
      if (name == 'phone') {
        // Phones play in landscape.
        tester.view.physicalSize = Size(size.height, size.width) * ratio;
        tester.view.padding = FakeViewPadding(
          left: 47 * ratio,
          right: 47 * ratio,
          bottom: 21 * ratio,
        );
      }
      await settleImages();
      expect(find.byType(PlayerPage), findsOneWidget);
      await shot('$name-player');
      await tester.runAsync(
        () => tester.tap(
          television
              ? find.byKey(const ValueKey('tv-player-subtitles'))
              : find.byTooltip(name == 'phone' ? '更多播放设置' : '音轨与字幕'),
        ),
      );
      await shot('$name-player-menu');
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 10));
    });
  }
}
