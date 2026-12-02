import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/features/assistant/view/widgets/ai_disclosure.dart';
import 'package:openplayx/features/assistant/view/widgets/ai_motion.dart';

import 'chat_frontend_test.dart' show host;

void main() {
  testWidgets(
    'message entrance reserves height and does not replay on updates',
    (tester) async {
      Widget message(String text, {bool animate = true}) => host(
        Align(
          alignment: Alignment.topLeft,
          child: AiMessageEntrance(
            animate: animate,
            child: SizedBox(width: 180, height: 80, child: Text(text)),
          ),
        ),
      );
      await tester.pumpWidget(message('First tokens'));
      final size = tester.getSize(find.byType(AiMessageEntrance));
      final opacity = find.descendant(
        of: find.byType(AiMessageEntrance),
        matching: find.byType(Opacity),
      );
      expect(tester.widget<Opacity>(opacity).opacity, 0);
      await tester.pump(const Duration(milliseconds: 80));
      final progress = tester.widget<Opacity>(opacity).opacity;
      expect(progress, greaterThan(0));
      expect(progress, lessThan(1));
      await tester.pumpWidget(
        message('First tokens, then more', animate: false),
      );
      expect(
        tester.widget<Opacity>(opacity).opacity,
        greaterThanOrEqualTo(progress),
      );
      expect(tester.getSize(find.byType(AiMessageEntrance)), size);
      await tester.pumpAndSettle();
      expect(tester.widget<Opacity>(opacity).opacity, 1);
    },
  );

  testWidgets(
    'history is visible immediately and reduced motion skips entrance',
    (tester) async {
      for (final reduced in [false, true]) {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: MediaQuery(
              data: MediaQueryData(disableAnimations: reduced),
              child: AiMessageEntrance(
                animate: reduced,
                child: const Text('Already here'),
              ),
            ),
          ),
        );
        final opacity = find.descendant(
          of: find.byType(AiMessageEntrance),
          matching: find.byType(Opacity),
        );
        if (reduced) {
          expect(opacity, findsNothing);
        } else {
          expect(tester.widget<Opacity>(opacity).opacity, 1);
        }
        expect(tester.binding.transientCallbackCount, 0);
      }
    },
  );

  testWidgets(
    'disclosure can reverse mid-transition and removes closed content',
    (tester) async {
      await tester.pumpWidget(
        host(
          const Align(
            alignment: Alignment.topLeft,
            child: AiDisclosure(
              label: Text('Tool details'),
              body: SizedBox(height: 160, child: Text('Tool output')),
            ),
          ),
        ),
      );
      final disclosure = find.byType(AiDisclosure);
      final closedHeight = tester.getSize(disclosure).height;
      expect(find.text('Tool output'), findsNothing);
      await tester.tap(find.text('Tool details'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 60));
      final openingHeight = tester.getSize(disclosure).height;
      expect(openingHeight, greaterThan(closedHeight));
      expect(openingHeight, lessThan(closedHeight + 160));
      await tester.tap(find.text('Tool details'));
      await tester.pump();
      expect(tester.getSize(disclosure).height, closeTo(openingHeight, 0.1));
      await tester.pumpAndSettle();
      expect(tester.getSize(disclosure).height, closedHeight);
      expect(find.text('Tool output'), findsNothing);
      await tester.tap(find.text('Tool details'));
      await tester.pumpAndSettle();
      expect(
        tester.getSize(disclosure).height,
        closeTo(closedHeight + 160, 0.1),
      );
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'reduced motion opens and closes disclosure without a transition',
    (tester) async {
      await tester.pumpWidget(
        host(
          const MediaQuery(
            data: MediaQueryData(disableAnimations: true),
            child: AiDisclosure(
              label: Text('Details'),
              body: SizedBox(height: 100, child: Text('Output')),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Details'));
      await tester.pump();
      expect(find.text('Output'), findsOneWidget);
      expect(tester.binding.transientCallbackCount, 0);
      await tester.tap(find.text('Details'));
      await tester.pump();
      expect(find.text('Output'), findsNothing);
      expect(tester.binding.transientCallbackCount, 0);
    },
  );
}
