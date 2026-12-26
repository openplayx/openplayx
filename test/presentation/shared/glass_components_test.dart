import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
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
                  GlassIconButton(
                    key: const ValueKey('hover-icon'),
                    icon: Icons.play_arrow,
                    tooltip: 'Play',
                    onMedia: true,
                    onPressed: () => iconTaps++,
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
      bool shaders = true,
      bool highContrast = false,
    }) async {
      debugDefaultTargetPlatformOverride = platform;
      Glass.debugShadersSupported = shaders;
      late GlassMaterial material;
      await tester.pumpWidget(
        MediaQuery(
          data: MediaQueryData(highContrast: highContrast),
          child: AppExperience(
            television: television,
            child: Builder(
              builder: (context) {
                material = Glass.materialOf(context, refract: refract);
                return const SizedBox();
              },
            ),
          ),
        ),
      );
      debugDefaultTargetPlatformOverride = null;
      Glass.debugShadersSupported = null;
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
    });

    testWidgets('a television never reads the screen back', (tester) async {
      // Apple TV reports iOS.
      for (final platform in [TargetPlatform.iOS, TargetPlatform.android]) {
        expect(
          await materialOn(tester, platform, television: true),
          GlassMaterial.flat,
        );
      }
      await tester.pumpWidget(
        TestApp(
          home: const AppExperience(
            television: true,
            child: Column(
              children: [
                GlassSurface(child: Text('media')),
                GlassSurface(onMedia: false, child: Text('page')),
              ],
            ),
          ),
        ),
      );
      expect(find.text('media'), findsOneWidget);
      expect(find.byType(BackdropFilter), findsNothing);
    });

    testWidgets('player controls refract only a picture drawn as a texture', (
      tester,
    ) async {
      final readable = ValueNotifier(false), backend = ChangeNotifier();
      addTearDown(readable.dispose);
      addTearDown(backend.dispose);
      Future<bool> refracts(Widget video, {bool clip = true}) async {
        await tester.pumpWidget(
          TestApp(
            home: PlayerPictureScope(
              readable: readable,
              child: Stack(
                children: [
                  PlayerPictureProbe(
                    listenable: backend,
                    readable: readable,
                    child: video,
                  ),
                  PlayerControlSurface(
                    clipChild: clip,
                    child: const Text('controls'),
                  ),
                ],
              ),
            ),
          ),
        );
        await tester.pump();
        return tester.widget<GlassSurface>(find.byType(GlassSurface)).refract;
      }

      final native = PlatformViewSurface(
        controller: _NativeView(),
        hitTestBehavior: PlatformViewHitTestBehavior.transparent,
        gestureRecognizers: const {},
      );
      for (final clip in [true, false]) {
        expect(await refracts(const SizedBox(), clip: clip), isFalse);
        expect(await refracts(const Texture(textureId: 1), clip: clip), isTrue);
        expect(await refracts(native, clip: clip), isFalse);
      }
    });

    testWidgets('player controls outside a player do not refract', (
      tester,
    ) async {
      await tester.pumpWidget(
        TestApp(home: const PlayerControlSurface(child: Text('controls'))),
      );
      expect(
        tester.widget<GlassSurface>(find.byType(GlassSurface)).refract,
        isFalse,
      );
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
