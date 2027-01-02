import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/presentation/shared/adaptations/tv/tv_action.dart';
import 'package:openplayx/presentation/shared/adaptations/tv/tv_focus_guard.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx/presentation/shared/components/forms/secret_input.dart';
import 'package:openplayx/presentation/shared/components/media/media_shelf.dart';
import 'package:openplayx/presentation/shared/components/settings/settings_section.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../app_test_host.dart';
import '../support/tv_remote_audit.dart';

const _up = LogicalKeyboardKey.arrowUp;
const _down = LogicalKeyboardKey.arrowDown;
const _left = LogicalKeyboardKey.arrowLeft;
const _right = LogicalKeyboardKey.arrowRight;
const _ok = LogicalKeyboardKey.select;

/// The text on, or key of, the focused control.
String get _focused {
  final context = FocusManager.instance.primaryFocus!.context!;
  if (context.findAncestorStateOfType<EditableTextState>() != null) {
    return 'field';
  }
  return TvRemoteAudit.describe(FocusManager.instance.primaryFocus);
}

Widget _button(String name) => TvAction(
  onPressed: () {},
  child: Center(child: Text(name)),
);

/// Controls at fixed places.
Widget _places(
  Map<String, Rect> places, [
  Widget Function(String) button = _button,
]) => Stack(
  children: [
    for (final MapEntry(key: name, value: rect) in places.entries)
      Positioned.fromRect(rect: rect, child: button(name)),
  ],
);

Future<TvRemoteAudit> _show(WidgetTester tester, Widget body) async {
  tester.view.physicalSize = const Size(1280, 720);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    AppExperience(
      television: true,
      child: TestApp(home: Scaffold(body: body)),
    ),
  );
  final audit = TvRemoteAudit(tester);
  await audit.settle();
  addTearDown(() => tester.pumpWidget(const SizedBox()));
  return audit;
}

/// Presses each arrow and expects the focus on the control beside it.
Future<void> _walk(
  TvRemoteAudit audit,
  List<(LogicalKeyboardKey, String)> steps,
) async {
  for (final (i, (arrow, name)) in steps.indexed) {
    await audit.press(arrow);
    expect(_focused, contains(name), reason: 'step $i, ${arrow.keyLabel}');
  }
}

void main() {
  group('up and down', () {
    testWidgets('stop at a control standing to the side', (tester) async {
      final audit = await _show(
        tester,
        _places(const {
          'top': Rect.fromLTWH(100, 100, 200, 50),
          'aside': Rect.fromLTWH(900, 250, 100, 50),
          'bottom': Rect.fromLTWH(100, 400, 200, 50),
        }),
      );
      expect(_focused, contains('top'));
      await _walk(audit, [
        (_down, 'aside'),
        (_down, 'bottom'),
        (_up, 'aside'),
        (_up, 'top'),
      ]);
    });

    testWidgets('take the closest control of a line and find the way back', (
      tester,
    ) async {
      final audit = await _show(
        tester,
        _places(const {
          'a': Rect.fromLTWH(100, 100, 200, 50),
          'b': Rect.fromLTWH(400, 100, 200, 50),
          'c': Rect.fromLTWH(700, 100, 200, 50),
          'under b': Rect.fromLTWH(420, 250, 100, 50),
          'under c': Rect.fromLTWH(720, 250, 100, 50),
        }),
      );
      await _walk(audit, [
        (_down, 'under b'),
        (_up, 'a'),
        (_right, 'b'),
        (_right, 'c'),
        (_down, 'under c'),
        (_up, 'c'),
      ]);
    });

    testWidgets('start a line over below something as wide as it', (
      tester,
    ) async {
      final audit = await _show(
        tester,
        _places(const {
          'wide': Rect.fromLTWH(100, 100, 1000, 50),
          'first': Rect.fromLTWH(100, 250, 200, 50),
          'middle': Rect.fromLTWH(500, 250, 200, 50),
          'last': Rect.fromLTWH(900, 250, 200, 50),
        }),
      );
      await _walk(audit, [(_down, 'first'), (_right, 'middle')]);
    });

    testWidgets('visit every field of a form and leave it again', (
      tester,
    ) async {
      final first = TextEditingController(), second = SecretController();
      addTearDown(first.dispose);
      addTearDown(second.dispose);
      final audit = await _show(
        tester,
        ListView(
          children: [
            SizedBox(height: 60, child: _button('before')),
            ShadInput(controller: first),
            SecretInput(controller: second),
            SizedBox(height: 60, child: _button('after')),
          ],
        ),
      );
      await _walk(audit, [
        (_down, 'field'),
        (_down, 'field'),
        (_right, 'icon:'),
        (_left, 'field'),
        (_down, 'after'),
        (_up, 'field'),
        (_up, 'field'),
        (_up, 'before'),
      ]);
    });

    testWidgets('leave a header for what the list shows', (tester) async {
      final scroll = ScrollController(initialScrollOffset: 400);
      addTearDown(scroll.dispose);
      final audit = await _show(
        tester,
        Column(
          children: [
            TvPageChrome(child: SizedBox(height: 60, child: _button('header'))),
            Expanded(
              child: ListView(
                controller: scroll,
                children: [
                  for (var i = 0; i < 20; i++)
                    SizedBox(height: 100, child: _button('row $i.')),
                ],
              ),
            ),
          ],
        ),
      );
      audit
          .targets()
          .firstWhere((n) => TvRemoteAudit.describe(n).contains('header'))
          .requestFocus();
      await audit.settle();
      final offset = scroll.offset;
      await audit.press(_down);
      expect(_focused, contains('row ${(offset / 100).ceil()}.'));
      expect(scroll.offset, offset);
    });
  });

  testWidgets('left and right stay on the line and stop at its end', (
    tester,
  ) async {
    final audit = await _show(
      tester,
      _places(const {
        'a': Rect.fromLTWH(100, 100, 200, 50),
        'b': Rect.fromLTWH(400, 100, 200, 50),
        'lower': Rect.fromLTWH(900, 160, 200, 50),
      }),
    );
    await _walk(audit, [
      (_right, 'b'),
      (_right, 'b'),
      (_left, 'a'),
      (_left, 'a'),
    ]);
  });

  for (final seed in [1, 2, 3]) {
    testWidgets('any mix of arrows moves by lines, seed $seed', (tester) async {
      // Lines of different lengths, widths and offsets, as pages have them.
      final random = Random(seed);
      final places = <String, Rect>{};
      for (var line = 0; line < 7; line++) {
        var x = 40.0 + random.nextInt(500);
        for (var i = 0; i <= random.nextInt(5); i++) {
          final width = 60.0 + random.nextInt(260);
          if (x + width > 1240) break;
          places['$line-$i.'] = Rect.fromLTWH(x, 20 + line * 95, width, 50);
          x += width + 20;
        }
      }
      final audit = await _show(tester, _places(places));
      (int, int) at() {
        final match = RegExp(r'(\d)-(\d)\.').firstMatch(_focused)!;
        return (int.parse(match[1]!), int.parse(match[2]!));
      }

      final visited = {at()};
      final back = {_up: _down, _down: _up, _left: _right, _right: _left};
      for (var step = 0; step < 150; step++) {
        final arrow = back.keys.elementAt(random.nextInt(4));
        final (line, i) = at();
        await audit.press(arrow);
        final now = at();
        final last =
            places.keys.where((k) => k.startsWith('$line-')).length - 1;
        final reason = 'step $step, ${arrow.keyLabel} on $line-$i';
        if (arrow == _left) expect(now, (line, max(i - 1, 0)), reason: reason);
        if (arrow == _right) {
          expect(now, (line, min(i + 1, last)), reason: reason);
        }
        if (arrow == _up) expect(now.$1, max(line - 1, 0), reason: reason);
        if (arrow == _down) expect(now.$1, min(line + 1, 6), reason: reason);
        if (now != (line, i)) {
          await audit.press(back[arrow]!);
          expect(at(), (line, i), reason: '$reason and back');
          await audit.press(arrow);
          expect(at(), now, reason: '$reason, back and again');
        }
        visited.add(now);
      }
      expect(visited.length, greaterThan(places.length ~/ 2));
    });
  }

  group('the first focus', () {
    testWidgets('is not the header, nor a control under it', (tester) async {
      await _show(
        tester,
        Column(
          children: [
            TvPageChrome(child: SizedBox(height: 60, child: _button('header'))),
            SizedBox(height: 60, child: _button('content')),
          ],
        ),
      );
      expect(_focused, contains('content'));
    });

    testWidgets('is the control the page names', (tester) async {
      await _show(
        tester,
        Column(
          children: [
            SizedBox(height: 60, child: _button('first')),
            TvDefaultFocus(
              child: SizedBox(height: 60, child: _button('named')),
            ),
          ],
        ),
      );
      expect(_focused, contains('named'));
    });

    testWidgets('is the field of a secret, not its eye', (tester) async {
      final secret = SecretController();
      addTearDown(secret.dispose);
      await _show(tester, SecretInput(controller: secret));
      expect(_focused, 'field');
    });

    for (final (name, actions, focused) in [
      ('its first answer', ['cancel', 'delete'], 'cancel'),
      ('its only button', ['close'], 'close'),
    ]) {
      testWidgets('of a dialog is $name, not the X', (tester) async {
        final audit = await _show(
          tester,
          Builder(
            builder: (context) => TvAction(
              onPressed: () => showShadDialog<void>(
                context: context,
                builder: (_) => ShadDialog(
                  title: const Text('title'),
                  actions: [
                    for (final action in actions)
                      ShadButton(onPressed: () {}, child: Text(action)),
                  ],
                ),
              ),
              child: const Text('open'),
            ),
          ),
        );
        await audit.press(_ok);
        expect(find.text('title'), findsOneWidget);
        expect(_focused, contains(focused));
        expect(await audit.page(), isEmpty);
      });
    }

    testWidgets('of a menu is the current choice', (tester) async {
      final audit = await _show(
        tester,
        SettingsSection(
          children: [
            SettingsMenuRow(
              title: 'menu',
              value: 'c',
              items: [
                for (final item in ['a', 'b', 'c', 'd'])
                  SettingsMenuItem('item $item', () {}, selected: item == 'c'),
              ],
            ),
          ],
        ),
      );
      await audit.press(_ok);
      expect(_focused, contains('item c'));
      final items = audit.targets().where(TvRemoteAudit.inPopup).toList();
      expect(items, hasLength(4));
      expect(await audit.popup(items), isEmpty);
    });
  });

  testWidgets('a TV shelf ends with a tile for everything', (tester) async {
    var opened = 0;
    Widget shelf(String name) => MediaShelf(
      title: name,
      trailing: 'All of $name',
      onViewAll: () => opened++,
      itemCount: 2,
      tileWidth: 176,
      tileHeight: 200,
      itemBuilder: (_, i) =>
          SizedBox(width: 176, height: 200, child: _button('$name $i')),
    );
    final audit = await _show(
      tester,
      ListView(children: [shelf('one'), shelf('two')]),
    );
    await _walk(audit, [
      (_down, 'two 0'),
      (_up, 'one 0'),
      (_right, 'one 1'),
      (_right, 'All of one'),
      (_right, 'All of one'),
    ]);
    await audit.press(_ok);
    expect(opened, 1);
    expect(await audit.page(), isEmpty);
  });

  testWidgets('the audit itself notices what the remote passes', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 720);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    // Flutter's own rules, as on a page outside the guard.
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: _places(const {
            'top': Rect.fromLTWH(100, 100, 200, 50),
            'aside': Rect.fromLTWH(900, 250, 100, 50),
            'bottom': Rect.fromLTWH(100, 400, 200, 50),
          }, (name) => TextButton(onPressed: () {}, child: Text(name))),
        ),
      ),
    );
    final audit = TvRemoteAudit(tester);
    await audit.settle();
    expect(
      await audit.page(),
      contains(allOf(contains('passes'), contains('aside'))),
    );
    await tester.pumpWidget(const SizedBox());
  });
}
