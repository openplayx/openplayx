import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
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
      final solidCenter = tester.getCenter(find.byKey(const ValueKey('solid-pill')));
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
}
