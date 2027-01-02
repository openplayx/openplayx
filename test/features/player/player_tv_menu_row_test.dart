import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openplayx/presentation/player/widgets/player_theme.dart';
import 'package:openplayx/presentation/player/widgets/player_widgets.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';

import '../../app_test_host.dart';

double _contrast(Color a, Color b) {
  final (x, y) = (a.computeLuminance(), b.computeLuminance());
  return (max(x, y) + .05) / (min(x, y) + .05);
}

void main() {
  // The value of the focused row was light gray on the light fill.
  testWidgets('a row on TV stays readable with and without focus', (
    tester,
  ) async {
    await tester.pumpWidget(
      AppExperience(
        television: true,
        child: TestApp(
          home: const Scaffold(
            backgroundColor: Colors.black,
            body: PlayerTheme(
              child: Column(
                children: [
                  PlayerMenuRow(label: 'Output', value: 'HDR'),
                  PlayerMenuRow(label: 'Renderer', value: 'mpv'),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    var lit = 0;
    for (final value in ['HDR', 'mpv']) {
      final box = tester.widget<AnimatedContainer>(
        find.ancestor(
          of: find.text(value),
          matching: find.byType(AnimatedContainer),
        ),
      );
      final ground = Color.alphaBlend(
        (box.decoration! as ShapeDecoration).color!,
        Colors.black,
      );
      if (ground.computeLuminance() > .5) lit++;
      final text = tester.widget<Text>(find.text(value)).style!.color!;
      expect(
        _contrast(Color.alphaBlend(text, ground), ground),
        greaterThan(4.5),
        reason: '$value: $text on $ground',
      );
    }
    expect(lit, 1, reason: 'exactly one row has the light fill of the focus');
  });
}
