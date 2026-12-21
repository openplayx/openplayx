import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/presentation/shared/components/forms/text_context_menu.dart';

void main() {
  final shared = <Object?>[];

  setUp(() {
    shared.clear();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, (call) async {
          if (call.method == 'Share.invoke') shared.add(call.arguments);
          return null;
        });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, null);
  });

  Future<EditableTextState> openMenu(WidgetTester tester, Widget field) async {
    await tester.pumpWidget(MaterialApp(home: Scaffold(body: field)));
    final state = tester.state<EditableTextState>(find.byType(EditableText));
    // Focus first, then select everything and open the menu.
    await tester.tap(find.byType(EditableText));
    await tester.pumpAndSettle();
    state.selectAll(SelectionChangedCause.toolbar);
    state.hideToolbar();
    await tester.pumpAndSettle();
    expect(state.showToolbar(), isTrue);
    await tester.pumpAndSettle();
    if (find.text('Share').evaluate().isEmpty) {
      await tester.tap(find.byIcon(Icons.more_vert));
      await tester.pumpAndSettle();
    }
    expect(find.text('Share'), findsOneWidget);
    return state;
  }

  final android = TargetPlatformVariant.only(TargetPlatform.android);

  testWidgets('shares the selected text', (tester) async {
    await openMenu(
      tester,
      const SelectableText(
        'OpenPlayX',
        contextMenuBuilder: buildTextContextMenu,
      ),
    );
    await tester.tap(find.text('Share'));
    await tester.pumpAndSettle();
    expect(shared, ['OpenPlayX']);
  }, variant: android);

  testWidgets('ignores share after the text was replaced', (tester) async {
    final text = ValueNotifier('OpenPlayX');
    addTearDown(text.dispose);
    final state = await openMenu(
      tester,
      ValueListenableBuilder(
        valueListenable: text,
        builder: (_, value, _) =>
            SelectableText(value, contextMenuBuilder: buildTextContextMenu),
      ),
    );
    // New text gets a new controller without a selection. The open menu stays.
    text.value = 'Replaced';
    await tester.pump();
    expect(state.textEditingValue.selection.isValid, isFalse);
    await tester.tap(find.text('Share'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(shared, isEmpty);
    expect(find.text('Share'), findsNothing);
  }, variant: android);
}
