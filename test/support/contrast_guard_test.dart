import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'contrast_guard.dart';

/// The guard passes silently when it sees nothing, so prove that it sees.
void main() {
  Future<void> show(WidgetTester tester, Widget child) async {
    await tester.pumpWidget(
      MaterialApp(
        home: ColoredBox(
          color: Colors.white,
          child: Center(child: child),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<String> problem(WidgetTester tester) async =>
      (await tester.runAsync(ContrastGuard.instance.findings))!.join('\n');

  const white = TextStyle(color: Colors.white, inherit: false);

  testWidgets('reports text that translucent layers leave invisible', (
    tester,
  ) async {
    await show(
      tester,
      const ColoredBox(
        color: Color(0x14FFFFFF),
        child: Padding(
          padding: EdgeInsets.all(8),
          child: Text('hidden', style: white),
        ),
      ),
    );
    expect(await problem(tester), contains('"hidden"'));
  });

  testWidgets('reports the label of a translucent chip on a light canvas', (
    tester,
  ) async {
    // The player's language chips once looked like this in the light theme.
    await show(
      tester,
      Material(
        color: Colors.black,
        child: Theme(
          data: ThemeData(canvasColor: Colors.white),
          child: ChoiceChip(
            label: const Text('English', style: white),
            selected: false,
            showCheckmark: false,
            backgroundColor: const Color(0x14FFFFFF),
            onSelected: (_) {},
          ),
        ),
      ),
    );
    expect(await problem(tester), contains('"English"'));
  });

  testWidgets('reports an invisible icon and text on a gradient', (
    tester,
  ) async {
    await show(
      tester,
      const DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFFFFF), Color(0xFFEEEEEE)],
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.add, color: Colors.white),
              Text('faded', style: white),
            ],
          ),
        ),
      ),
    );
    final found = await problem(tester);
    expect(found, contains('"faded"'));
    expect(found, contains('"${String.fromCharCode(Icons.add.codePoint)}"'));
  });

  testWidgets('reports a screen the test has already left', (tester) async {
    await show(tester, const Text('gone', style: white));
    await show(tester, const SizedBox());
    expect(await problem(tester), contains('"gone"'));
  });

  testWidgets('accepts readable text and ignores covered text', (tester) async {
    await show(
      tester,
      const Stack(
        alignment: Alignment.center,
        children: [
          Text('below', style: white),
          ColoredBox(
            color: Colors.black,
            child: SizedBox(
              width: 300,
              height: 200,
              child: Center(child: Text('readable', style: white)),
            ),
          ),
        ],
      ),
    );
    expect(await problem(tester), isEmpty);
  });

  testWidgets('ignores text scrolled halfway under a bar', (tester) async {
    await show(
      tester,
      const Stack(
        alignment: Alignment.center,
        children: [
          ColoredBox(
            color: Colors.black,
            child: SizedBox(
              width: 300,
              height: 40,
              child: Center(child: Text('halfway', style: white)),
            ),
          ),
          Positioned.fill(
            child: Align(
              alignment: Alignment.topCenter,
              child: FractionallySizedBox(
                heightFactor: .5,
                widthFactor: 1,
                child: ColoredBox(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
    expect(await problem(tester), isEmpty);
  });
}
