import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/assistant/conversation/conversation_coordinator.dart';
import 'package:openplayx/features/assistant/view/widgets/ai_activity.dart';

import 'chat_frontend_test.dart' show host;

void main() {
  testWidgets('dots appear only after a pause and hide on the next update', (
    tester,
  ) async {
    final updates = ValueNotifier(0);
    final turn = ConversationTurn('turn', []);
    await tester.pumpWidget(
      host(AiActivityRow(turn: turn, activity: 'answering', updates: updates)),
    );
    expect(find.byType(AiTypingDots), findsNothing);
    for (var i = 0; i < 5; i++) {
      await tester.pump(const Duration(milliseconds: 300));
      updates.value++;
      await tester.pump();
      expect(find.byType(AiTypingDots), findsNothing);
    }
    await tester.pump(const Duration(milliseconds: 999));
    expect(find.byType(AiTypingDots), findsNothing);
    await tester.pump(const Duration(milliseconds: 1));
    expect(find.byType(AiTypingDots), findsOneWidget);
    final dots = tester.getRect(find.byType(AiTypingDots));
    final row = tester.getRect(find.byType(AiActivityRow));
    expect(dots.left, closeTo(row.left, 1));
    updates.value++;
    await tester.pump();
    expect(find.byType(AiTypingDots), findsNothing);
    await tester.pumpWidget(const SizedBox());
    updates.dispose();
    await tester.pump(const Duration(seconds: 2));
    expect(tester.takeException(), isNull);
  });

  testWidgets('confirmation does not show waiting dots', (tester) async {
    await tester.pumpWidget(
      host(
        AiActivityRow(turn: ConversationTurn('turn', []), activity: 'confirm'),
      ),
    );
    await tester.pump(const Duration(seconds: 3));
    expect(find.byType(AiTypingDots), findsNothing);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('dots change emphasis every 550ms with a lower contrast', (
    tester,
  ) async {
    await tester.pumpWidget(host(const AiTypingDots(size: 5)));
    List<Color> colors() => tester
        .widgetList<Container>(
          find.descendant(
            of: find.byType(AiTypingDots),
            matching: find.byType(Container),
          ),
        )
        .map((w) => (w.decoration! as BoxDecoration).color!)
        .toList();
    final initial = colors();
    expect(initial.first.a, closeTo(0.65, 0.01));
    expect(initial.last.a, closeTo(0.22, 0.01));
    await tester.pump(const Duration(milliseconds: 549));
    expect(colors(), initial);
    await tester.pump(const Duration(milliseconds: 1));
    expect(colors()[1], initial[0]);
    await tester.pumpWidget(const SizedBox());
  });
}
