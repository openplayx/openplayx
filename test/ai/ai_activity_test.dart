import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/assistant/conversation/conversation_coordinator.dart';
import 'package:openplayx/presentation/assistant/widgets/ai_activity.dart';
import 'package:openplayx/presentation/assistant/widgets/ai_disclosure.dart';

import 'chat_frontend_test.dart' show host;

void main() {
  testWidgets('activity uses a compact shimmer with an accessible status', (
    tester,
  ) async {
    await tester.pumpWidget(
      host(
        AiActivityRow(turn: ConversationTurn('turn', []), activity: 'thinking'),
      ),
    );
    expect(find.byType(AiShimmer), findsOneWidget);
    expect(tester.widget<AiShimmer>(find.byType(AiShimmer)).enabled, isTrue);
    expect(find.text('Thinking...'), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is Container &&
            widget.constraints?.maxWidth == 40 &&
            widget.constraints?.maxHeight == 3,
      ),
      findsNothing,
    );
    expect(tester.getSize(find.byType(AiActivityRow)).height, lessThan(32));
    expect(find.bySemanticsLabel('Thinking'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    expect(tester.takeException(), isNull);
  });

  testWidgets('thinking shows a sweep and keeps reasoning expandable', (
    tester,
  ) async {
    await tester.pumpWidget(
      host(const AiReasoningBlock(text: 'Inspect the source', streaming: true)),
    );
    expect(find.text('Reasoning'), findsNothing);
    expect(find.text('Thinking...'), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is Container &&
            widget.constraints?.maxWidth == 40 &&
            widget.constraints?.maxHeight == 3,
      ),
      findsNothing,
    );
    expect(tester.widget<AiShimmer>(find.byType(AiShimmer)).enabled, isTrue);
    expect(find.bySemanticsLabel('Thinking'), findsOneWidget);
    expect(find.text('Inspect the source'), findsNothing);
    expect(find.byType(CircularProgressIndicator), findsNothing);
    await tester.tap(find.text('Thinking...'));
    await tester.pump(const Duration(milliseconds: 250));
    expect(find.text('Inspect the source'), findsOneWidget);
    await tester.pumpWidget(
      host(const AiReasoningBlock(text: 'Inspect the source')),
    );
    await tester.pumpAndSettle();
    expect(find.text('Reasoning'), findsOneWidget);
    expect(tester.widget<AiShimmer>(find.byType(AiShimmer)).enabled, isFalse);
    await tester.pumpWidget(const SizedBox());
  });
}
