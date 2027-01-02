import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/platform/glass/native_glass_view.dart';
import 'package:openplayx/presentation/player/widgets/player_picture_probe.dart';
import 'package:openplayx/presentation/player/widgets/player_widgets.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx/presentation/shared/components/surfaces/glass.dart';

import '../../app_test_host.dart';

void main() {
  testWidgets(
    'GlassSurface, PillButton, and GlassIconButton handle shadow, hover, focus, keyboard, and selected states',
    (tester) async {
      var pillTaps = 0;
      var iconTaps = 0;

      await tester.pumpWidget(
        TestApp(
          home: Scaffold(
            body: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const GlassSurface(
                    shadow: true,
                    onMedia: false,
                    padding: EdgeInsets.all(8),
                    child: Text('Shadowed'),
                  ),
                  const SizedBox(height: 12),
                  PillButton(
                    key: const ValueKey('glass-pill'),
                    label: 'Secondary',
                    icon: Icons.info_outline,
                    glass: true,
                    onMedia: false,
                    onPressed: () => pillTaps++,
                  ),
                  const SizedBox(height: 12),
                  PillButton(
                    key: const ValueKey('solid-pill'),
                    label: 'Primary',
                    onMedia: false,
                    onPressed: () => pillTaps++,
                  ),
                  const SizedBox(height: 12),
                  GlassIconButton(
                    key: const ValueKey('selected-icon'),
                    icon: Icons.more_horiz,
                    tooltip: 'More',
                    onMedia: false,
                    selected: true,
                    onPressed: () => iconTaps++,
                  ),
                  const SizedBox(height: 12),
                  ColoredBox(
                    color: Colors.black,
                    child: GlassIconButton(
                      key: const ValueKey('hover-icon'),
                      icon: Icons.play_arrow,
                      tooltip: 'Play',
                      onMedia: true,
                      onPressed: () => iconTaps++,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Hover over glass pill, solid pill, and hover icon.
      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: Offset.zero);
      addTearDown(mouse.removePointer);

      for (final key in ['glass-pill', 'solid-pill', 'hover-icon']) {
        await mouse.moveTo(tester.getCenter(find.byKey(ValueKey(key))));
        await tester.pumpAndSettle();
      }

      // Tap down then cancel on solid pill.
      final solidCenter = tester.getCenter(
        find.byKey(const ValueKey('solid-pill')),
      );
      final touch = await tester.startGesture(solidCenter);
      await tester.pump();
      await touch.cancel();
      await tester.pump();

      // Focus glass pill via Tab and activate with Enter.
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pump();
      expect(pillTaps, greaterThanOrEqualTo(1));

      // Tap selected icon.
      await tester.tap(find.byKey(const ValueKey('selected-icon')));
      await tester.pump();
      expect(iconTaps, 1);
    },
  );

  group('glass material', () {
    Future<GlassMaterial> materialOn(
      WidgetTester tester,
      TargetPlatform platform, {
      bool television = false,
      bool refract = true,
      bool nativeBackdrop = false,
      bool shaders = true,
      bool nativeGlass = true,
      bool highContrast = false,
    }) async {
      debugDefaultTargetPlatformOverride = platform;
      Glass.debugShadersSupported = shaders;
      Glass.nativeBuilder = nativeGlass ? NativeGlassView.new : null;
      late GlassMaterial material;
      await tester.pumpWidget(
        MediaQuery(
          data: MediaQueryData(highContrast: highContrast),
          child: AppExperience(
            television: television,
            child: Builder(
              builder: (context) {
                material = Glass.materialOf(
                  context,
                  refract: refract,
                  nativeBackdrop: nativeBackdrop,
                );
                return const SizedBox();
              },
            ),
          ),
        ),
      );
      debugDefaultTargetPlatformOverride = null;
      Glass.debugShadersSupported = null;
      Glass.nativeBuilder = null;
      return material;
    }

    testWidgets('only iOS and macOS refract', (tester) async {
      for (final platform in TargetPlatform.values) {
        final apple =
            platform == TargetPlatform.iOS || platform == TargetPlatform.macOS;
        expect(
          await materialOn(tester, platform),
          apple ? GlassMaterial.liquid : GlassMaterial.frosted,
          reason: platform.name,
        );
      }
    });

    testWidgets('falls back to frosted glass', (tester) async {
      const ios = TargetPlatform.iOS;
      expect(
        await materialOn(tester, ios, shaders: false),
        GlassMaterial.frosted,
      );
      expect(
        await materialOn(tester, ios, refract: false),
        GlassMaterial.frosted,
      );
      expect(
        await materialOn(tester, ios, highContrast: true),
        GlassMaterial.frosted,
      );
      expect(
        await materialOn(
          tester,
          ios,
          refract: false,
          nativeBackdrop: true,
          nativeGlass: false,
        ),
        GlassMaterial.frosted,
      );
      expect(
        await materialOn(
          tester,
          ios,
          refract: false,
          nativeBackdrop: true,
          highContrast: true,
        ),
        GlassMaterial.frosted,
      );
    });

    testWidgets(
      'uses system native liquid glass over native backdrops on Apple OS 26+',
      (tester) async {
        for (final platform in TargetPlatform.values) {
          final apple =
              platform == TargetPlatform.iOS ||
              platform == TargetPlatform.macOS;
          expect(
            await materialOn(
              tester,
              platform,
              refract: false,
              nativeBackdrop: true,
              nativeGlass: true,
            ),
            apple ? GlassMaterial.nativeLiquid : GlassMaterial.frosted,
            reason: platform.name,
          );
        }

        // Disabled during layer-capture snapshots.
        Glass.nativeGlassEnabled = false;
        addTearDown(() => Glass.nativeGlassEnabled = true);
        expect(
          await materialOn(
            tester,
            TargetPlatform.iOS,
            refract: false,
            nativeBackdrop: true,
            nativeGlass: true,
          ),
          GlassMaterial.frosted,
        );
      },
    );

    test('parses major OS version from localized operatingSystemVersion', () {
      expect(parseMajorOsVersion('Version 26.0 (Build 23A341)'), 26);
      expect(parseMajorOsVersion('Version 27.2.1 (Build 24B156)'), 27);
      expect(parseMajorOsVersion('版本 27.3（版号 26C62）'), 27);
      expect(parseMajorOsVersion('Version 18.7.12 (Build 22H390)'), 18);
      expect(parseMajorOsVersion('Version 15.6.1 (Build 24G90)'), 15);
      expect(parseMajorOsVersion('unknown'), isNull);
    });

    testWidgets('a television never reads the screen back', (tester) async {
      // Apple TV reports iOS.
      for (final platform in [TargetPlatform.iOS, TargetPlatform.android]) {
        expect(
          await materialOn(tester, platform, television: true),
          GlassMaterial.flat,
        );
        expect(
          await materialOn(
            tester,
            platform,
            television: true,
            refract: false,
            nativeBackdrop: true,
            nativeGlass: true,
          ),
          GlassMaterial.flat,
        );
      }
      await tester.pumpWidget(
        TestApp(
          home: const AppExperience(
            television: true,
            child: Material(
              type: MaterialType.transparency,
              child: Column(
                children: [
                  GlassSurface(child: Text('media')),
                  GlassSurface(onMedia: false, child: Text('page')),
                ],
              ),
            ),
          ),
        ),
      );
      expect(find.text('media'), findsOneWidget);
      expect(find.byType(BackdropFilter), findsNothing);
    });

    testWidgets(
      'player controls pick shader glass for textures and native glass for native views',
      (tester) async {
        final kind = ValueNotifier(PlayerPictureKind.none);
        final backend = ChangeNotifier();
        addTearDown(kind.dispose);
        addTearDown(backend.dispose);
        Future<GlassSurface> surfaceFor(
          Widget video, {
          bool clip = true,
        }) async {
          await tester.pumpWidget(
            TestApp(
              home: PlayerPictureScope(
                kind: kind,
                child: Stack(
                  children: [
                    const Positioned.fill(
                      child: ColoredBox(color: Colors.black),
                    ),
                    PlayerPictureProbe(
                      listenable: backend,
                      kind: kind,
                      child: video,
                    ),
                    PlayerControlSurface(
                      clipChild: clip,
                      child: const Text(
                        'controls',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
          await tester.pump();
          return tester.widget<GlassSurface>(find.byType(GlassSurface));
        }

        final native = PlatformViewSurface(
          controller: _NativeView(),
          hitTestBehavior: PlatformViewHitTestBehavior.transparent,
          gestureRecognizers: const {},
        );
        for (final clip in [true, false]) {
          final empty = await surfaceFor(const SizedBox(), clip: clip);
          expect(empty.refract, isFalse);
          expect(empty.nativeBackdrop, isFalse);

          final tex = await surfaceFor(const Texture(textureId: 1), clip: clip);
          expect(tex.refract, isTrue);
          expect(tex.nativeBackdrop, isFalse);

          final nat = await surfaceFor(native, clip: clip);
          expect(nat.refract, isFalse);
          expect(nat.nativeBackdrop, isTrue);
        }
      },
    );

    testWidgets(
      'renders UiKitView on iOS 26+ and AppKitView on macOS 26+ over native video',
      (tester) async {
        Glass.nativeBuilder = NativeGlassView.new;
        addTearDown(() {
          Glass.nativeBuilder = null;
          debugDefaultTargetPlatformOverride = null;
        });
        final kind = ValueNotifier(PlayerPictureKind.native);
        addTearDown(kind.dispose);

        for (final (platform, viewType) in [
          (TargetPlatform.iOS, UiKitView),
          (TargetPlatform.macOS, AppKitView),
        ]) {
          debugDefaultTargetPlatformOverride = platform;
          await tester.pumpWidget(
            TestApp(
              key: ValueKey(platform),
              home: PlayerPictureScope(
                kind: kind,
                child: const Center(
                  child: PlayerControlSurface(
                    shape: CircleBorder(),
                    child: SizedBox(width: 64, height: 64),
                  ),
                ),
              ),
            ),
          );
          await tester.pump();
          expect(find.byType(viewType), findsOneWidget, reason: platform.name);
        }
      },
    );

    testWidgets('player controls outside a player do not refract', (
      tester,
    ) async {
      await tester.pumpWidget(
        TestApp(
          home: const ColoredBox(
            color: Colors.black,
            child: PlayerControlSurface(
              child: Text('controls', style: TextStyle(color: Colors.white)),
            ),
          ),
        ),
      );
      final surface = tester.widget<GlassSurface>(find.byType(GlassSurface));
      expect(surface.refract, isFalse);
      expect(surface.nativeBackdrop, isFalse);
    });
  });
}

class _NativeView extends PlatformViewController {
  @override
  int get viewId => 1;
  @override
  Future<void> dispatchPointerEvent(PointerEvent event) async {}
  @override
  Future<void> clearFocus() async {}
  @override
  Future<void> dispose() async {}
}
