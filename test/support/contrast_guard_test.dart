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

  group('the standard', () {
    Widget on(Color background, Widget child) => ColoredBox(
      color: background,
      child: Padding(padding: const EdgeInsets.all(8), child: child),
    );
    Text text(String data, int color, {double size = 14, bool bold = false}) =>
        Text(
          data,
          style: TextStyle(
            inherit: false,
            color: Color(0xFF000000 | color),
            fontSize: size,
            fontWeight: bold ? FontWeight.w700 : null,
          ),
        );

    testWidgets('small text needs 4.5:1', (tester) async {
      // The value of the focused row in the player's panels on TV, 1.82:1.
      await show(tester, on(const Color(0xFFF5F5F5), text('value', 0xB8B8B8)));
      final found = await problem(tester);
      expect(found, contains('"value"'));
      expect(found, contains('1.82:1'));
      // The gray next to the line on white: 4.48:1 and 4.54:1.
      await show(tester, text('short', 0x777777));
      expect(await problem(tester), contains('"short"'));
      await show(tester, text('enough', 0x767676));
      expect(await problem(tester), isEmpty);
    });

    testWidgets('large text and icons need 3:1', (tester) async {
      await show(
        tester,
        Column(
          children: [
            text('large', 0x8C8C8C, size: 24),
            text('bold', 0x8C8C8C, size: 19, bold: true),
            const Icon(Icons.add, color: Color(0xFF8C8C8C)),
          ],
        ),
      );
      expect(await problem(tester), isEmpty);
      await show(
        tester,
        Column(
          children: [
            text('large', 0x9C9C9C, size: 24),
            text('small', 0x8C8C8C, size: 19),
            const Icon(Icons.add, color: Color(0xFF9C9C9C)),
          ],
        ),
      );
      final found = await problem(tester);
      expect(found, contains('"large"'));
      expect(found, contains('"small"'));
      expect(found, contains('"${String.fromCharCode(Icons.add.codePoint)}"'));
    });

    testWidgets('disabled controls may be faint, but not invisible', (
      tester,
    ) async {
      Widget button(Color color) => TextButton(
        onPressed: null,
        style: TextButton.styleFrom(disabledForegroundColor: color),
        child: const Text('off'),
      );
      await show(tester, button(const Color(0xFFB8B8B8)));
      expect(await problem(tester), isEmpty);
      await show(tester, button(const Color(0xFFF0F0F0)));
      expect(await problem(tester), contains('"off"'));
      // The same gray on a control that works.
      await show(
        tester,
        TextButton(
          onPressed: () {},
          style: TextButton.styleFrom(foregroundColor: const Color(0xFFB8B8B8)),
          child: const Text('on'),
        ),
      );
      expect(await problem(tester), contains('"on"'));
      // shadcn_ui fades a control and tells nobody that it is disabled.
      await show(
        tester,
        Opacity(
          opacity: .4,
          child: AbsorbPointer(child: text('faded', 0x18181B)),
        ),
      );
      expect(await problem(tester), isEmpty);
    });
  });

  testWidgets('judges a control again when only its fill changes', (
    tester,
  ) async {
    final focus = FocusNode();
    addTearDown(focus.dispose);
    await show(
      tester,
      Focus(
        focusNode: focus,
        child: Builder(
          builder: (context) => ColoredBox(
            color: Focus.of(context).hasFocus
                ? const Color(0xFFF5F5F5)
                : Colors.black,
            child: const Padding(
              padding: EdgeInsets.all(8),
              child: Text('row', style: white),
            ),
          ),
        ),
      ),
    );
    expect(await problem(tester), isEmpty);
    focus.requestFocus();
    await tester.pumpAndSettle();
    expect(await problem(tester), contains('"row"'));
  });

  testWidgets('sees text next to an endless animation, not text in motion', (
    tester,
  ) async {
    Widget page(Widget child) => MaterialApp(
      home: ColoredBox(
        color: Colors.white,
        child: Column(children: [const CircularProgressIndicator(), child]),
      ),
    );
    await tester.pumpWidget(page(const Text('loading', style: white)));
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 60));
    }
    expect(await problem(tester), contains('"loading"'));

    await tester.pumpWidget(
      page(
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: 1),
          duration: const Duration(seconds: 1),
          builder: (_, value, _) => Opacity(
            opacity: value,
            child: const Text(
              'arriving',
              style: TextStyle(inherit: false, color: Colors.black),
            ),
          ),
        ),
      ),
    );
    for (var i = 0; i < 30; i++) {
      await tester.pump(const Duration(milliseconds: 60));
    }
    expect(await problem(tester), isEmpty);
  });

  testWidgets('checks text that lets touches through and text with a shadow', (
    tester,
  ) async {
    await show(
      tester,
      Stack(
        alignment: Alignment.center,
        children: [
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {},
            child: const SizedBox(width: 300, height: 100),
          ),
          const IgnorePointer(child: Text('caption', style: white)),
        ],
      ),
    );
    expect(await problem(tester), contains('"caption"'));
    await show(
      tester,
      Text(
        'shadow',
        style: white.copyWith(
          shadows: const [Shadow(blurRadius: 1, color: Color(0x10000000))],
        ),
      ),
    );
    expect(await problem(tester), contains('"shadow"'));
  });

  testWidgets('what is white next to white text is none of its glyphs', (
    tester,
  ) async {
    // Like a time on a picture that was scrolled to just below a white bar,
    // but white on every side.
    Future<String> framed(double gap, String text, List<Shadow> shadows) async {
      await show(
        tester,
        ColoredBox(
          color: const Color(0xFF99999A),
          child: DecoratedBox(
            decoration: BoxDecoration(
              // The guard judges a screen that looks the same only once.
              border: Border.all(color: Colors.white, width: 8 + gap),
            ),
            child: Padding(
              padding: EdgeInsets.all(8 + 2 * gap),
              child: Text(
                text,
                style: white.copyWith(
                  fontSize: 12.5,
                  height: 2,
                  shadows: shadows,
                ),
              ),
            ),
          ),
        ),
      );
      return problem(tester);
    }

    for (final gap in [1.0, 2.0, 3.0]) {
      expect(
        await framed(gap, '0    4', const [
          Shadow(blurRadius: 6, color: Colors.black87),
          Shadow(blurRadius: 3, color: Colors.black87),
          Shadow(blurRadius: 3, color: Colors.black87),
        ]),
        isEmpty,
        reason: '$gap',
      );
      // Too faint to help.
      expect(
        await framed(gap, '0    7', const [
          Shadow(blurRadius: 1, color: Colors.black12),
        ]),
        contains('"0    7"'),
        reason: '$gap',
      );
    }
  });

  testWidgets('ignores text below an overlay that lets touches through', (
    tester,
  ) async {
    await show(
      tester,
      const Stack(
        alignment: Alignment.center,
        children: [
          ColoredBox(
            color: Color(0xFFEEEEEE),
            child: Text('below', style: white),
          ),
          IgnorePointer(
            child: ColoredBox(
              color: Color(0xFFF4F4F5),
              child: SizedBox(width: 300, height: 100),
            ),
          ),
        ],
      ),
    );
    expect(await problem(tester), isEmpty);
  });

  testWidgets('does not take the edge of an icon for the background', (
    tester,
  ) async {
    const color = Color(0xFFFAFAFA);
    for (final (icon, top) in [(28.0, 1.0), (29.0, 0.0)]) {
      await tester.pumpWidget(
        MaterialApp(
          home: ColoredBox(
            color: const Color(0xFF2D2D31),
            child: Padding(
              padding: EdgeInsets.only(top: top),
              child: Center(
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Icon(Icons.replay, color: color, size: icon),
                    const Padding(
                      padding: EdgeInsets.only(top: 2),
                      child: Text(
                        '10',
                        style: TextStyle(
                          inherit: false,
                          color: color,
                          fontSize: 11.2,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
      expect(await problem(tester), isEmpty, reason: 'icon of $icon');
    }
  });

  // Known exceptions are found by their file, also in a copy of the project.
  test('finds the files of the App in a folder of any name', () {
    final app = Uri.directory('/work/openplayx/openplayx-2');
    String? path(String file) => ContrastGuard.pathInApp(file, app: app);
    expect(path('file:///work/openplayx/openplayx-2/lib/a.dart'), 'lib/a.dart');
    expect(path('file:///work/openplayx/package-media/lib/a.dart'), isNull);
  });

  testWidgets('names the line that made the text', (tester) async {
    await show(tester, const Text('where', style: white));
    expect(
      await problem(tester),
      contains('test/support/contrast_guard_test.dart:'),
    );
  });
}
