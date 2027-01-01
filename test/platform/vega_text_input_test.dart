import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/platform/vega/vega_text_input.dart';
import 'package:openplayx/presentation/shared/adaptations/tv/tv_focus_guard.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';

/// The runner's side of the channel, and the keyboard behind it.
class _Runner {
  _Runner(this.messenger);

  final TestDefaultBinaryMessenger messenger;
  final calls = <MethodCall>[];
  int _edits = 0;

  Map<Object?, Object?> get editor =>
      calls.lastWhere((call) => call.method == 'open').arguments as Map;
  Map<Object?, Object?> get state =>
      calls.lastWhere((call) => call.method == 'state').arguments as Map;
  int get opened => calls.where((call) => call.method == 'open').length;
  int get closed => calls.where((call) => call.method == 'close').length;

  Future<void> send(
    String method, [
    Map<String, Object?> arguments = const {},
  ]) => messenger.handlePlatformMessage(
    VegaTextInput.channel.name,
    const StandardMethodCodec().encodeMethodCall(
      MethodCall(method, {'session': editor['session'], ...arguments}),
    ),
    (_) {},
  );

  Future<void> edit(
    String method, [
    Map<String, Object?> arguments = const {},
  ]) => send(method, {'edit': ++_edits, ...arguments});
}

void main() {
  late _Runner runner;
  late TextEditingController first, second;
  late List<String> submitted;

  Future<void> start(
    WidgetTester tester, {
    bool obscure = false,
    int? maxLength,
    int maxLines = 1,
    TextInputAction? action,
    TextInputType? type,
  }) async {
    runner = _Runner(tester.binding.defaultBinaryMessenger);
    runner.messenger.setMockMethodCallHandler(VegaTextInput.channel, (
      call,
    ) async {
      runner.calls.add(call);
      return null;
    });
    first = TextEditingController();
    second = TextEditingController();
    submitted = [];
    final input = VegaTextInput()..install();
    addTearDown(() {
      input.uninstall();
      runner.messenger.setMockMethodCallHandler(VegaTextInput.channel, null);
      first.dispose();
      second.dispose();
    });
    await tester.pumpWidget(
      AppExperience(
        television: true,
        child: MaterialApp(
          builder: (_, child) => TvFocusGuard(child: child!),
          home: Material(
            child: Column(
              children: [
                TextField(
                  controller: first,
                  autofocus: true,
                  obscureText: obscure,
                  maxLength: maxLength,
                  maxLines: maxLines,
                  textInputAction: action,
                  keyboardType: type,
                  onSubmitted: submitted.add,
                ),
                TextField(controller: second),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  bool focused(TextEditingController controller) {
    final state = FocusManager.instance.primaryFocus?.context
        ?.findAncestorStateOfType<EditableTextState>();
    return identical(state?.widget.controller, controller);
  }

  Future<void> ok(WidgetTester tester) async {
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump();
  }

  testWidgets('passing a field with the arrows opens nothing, OK does', (
    tester,
  ) async {
    await start(tester);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    expect(focused(second), isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pump();
    expect(focused(first), isTrue);
    expect(runner.calls, isEmpty);
    await ok(tester);
    expect(runner.opened, 1);
    expect(runner.editor['type'], 'NORMAL');
  });

  testWidgets('the Vega keyboard can enter a dotted SMB host address', (
    tester,
  ) async {
    await start(tester, type: TextInputType.text);
    await ok(tester);
    for (final part in ['192', '.', '168', '.', '1', '.', '10']) {
      await runner.edit('commit', {'text': part});
    }
    expect(first.text, '192.168.1.10');
    expect(runner.state['text'], first.text);
  });

  testWidgets('types, composes, deletes and moves in characters', (
    tester,
  ) async {
    await start(tester);
    await ok(tester);
    await runner.edit('commit', {'text': 'aé'});
    await runner.edit('compose', {'text': 'ni'});
    expect(first.value.composing, const TextRange(start: 2, end: 4));
    await runner.edit('commit', {'text': '你😀'});
    expect(first.text, 'aé你😀');
    expect(first.value.composing, TextRange.empty);
    // 1 + 2 + 3 + 4 bytes.
    expect(runner.state, containsPair('start', 10));
    expect(runner.state, containsPair('edit', 3));
    await runner.edit('delete', {'before': 4, 'after': 0});
    expect(first.text, 'aé你');
    await runner.edit('select', {'start': 3, 'end': 3});
    expect(first.selection, const TextSelection.collapsed(offset: 2));
    await runner.edit('delete', {'before': 2, 'after': 3});
    expect(first.text, 'a');
    await runner.edit('commit', {'text': 'b'});
    await runner.edit('composeRegion', {'before': 2, 'after': 0});
    expect(first.value.composing, const TextRange(start: 0, end: 2));
    await runner.edit('commit', {'text': 'Z'});
    expect(first.text, 'Z');
  });

  testWidgets('the keyboard learns what the field made of an edit', (
    tester,
  ) async {
    await start(tester, maxLength: 3);
    await ok(tester);
    await runner.edit('commit', {'text': 'abc'});
    expect(runner.state['changedByField'], isFalse);
    await runner.edit('commit', {'text': 'd'});
    expect(first.text, 'abc');
    expect(runner.state['text'], 'abc');
    expect(runner.state['changedByField'], isTrue);
  });

  testWidgets('a hidden password never leaves the field', (tester) async {
    await start(tester, obscure: true);
    first.text = 'sécret';
    await ok(tester);
    expect(runner.editor['type'], 'PASSWORD');
    expect(
      (runner.editor['flags'] as String).split(','),
      containsAll(['HIDDEN_TEXT', 'SENSITIVE_DATA', 'NO_SUGGESTIONS']),
    );
    await runner.edit('delete', {'before': 5, 'after': 0});
    await runner.edit('commit', {'text': 'é9'});
    expect(first.text, 'sé9');
    expect(runner.state['text'], '***');
    expect(runner.state['start'], 3);
    for (final call in runner.calls) {
      final sent = (call.arguments as Map?)?['text'] ?? '';
      expect(sent, matches(r'^\**$'));
    }
  });

  testWidgets('Back keeps the text and the field, OK opens it again', (
    tester,
  ) async {
    await start(tester);
    await ok(tester);
    await runner.edit('compose', {'text': 'half'});
    await runner.send('closed');
    await tester.pumpAndSettle();
    expect(first.text, 'half');
    expect(first.value.composing, TextRange.empty);
    expect(focused(first), isTrue);
    await ok(tester);
    expect(runner.opened, 2);
    expect(runner.editor['text'], 'half');
  });

  testWidgets('Done submits, closes and returns to the field', (tester) async {
    await start(tester, action: TextInputAction.search);
    await ok(tester);
    expect(runner.editor['action'], 1);
    await runner.edit('commit', {'text': 'dune'});
    await runner.send('action', {'action': 1});
    await tester.pumpAndSettle();
    expect(submitted, ['dune']);
    expect(runner.closed, 1);
    expect(runner.opened, 1);
    expect(focused(first), isTrue);
  });

  testWidgets('Next stays open on the next field and drops late edits', (
    tester,
  ) async {
    await start(tester, action: TextInputAction.next);
    await ok(tester);
    final old = runner.editor['session'];
    await runner.edit('commit', {'text': 'one'});
    await runner.send('action', {'action': 5});
    await tester.pumpAndSettle();
    expect(focused(second), isTrue);
    expect(runner.editor['session'], isNot(old));
    expect(runner.editor['text'], isEmpty);
    expect(runner.closed, 0);
    await runner.edit('commit', {'text': 'late', 'session': old});
    expect(second.text, isEmpty);
    // The runner waits for an answer to every edit.
    expect(runner.state['edit'], 2);
    await runner.edit('commit', {'text': 'two'});
    expect((first.text, second.text), ('one', 'two'));
  });

  testWidgets('several lines get a line break, leaving the page closes', (
    tester,
  ) async {
    await start(tester, maxLines: 3);
    await ok(tester);
    expect(runner.editor['action'], 0);
    expect(runner.editor['flags'], 'MULTILINE');
    await runner.edit('compose', {'text': 'a'});
    await runner.send('action', {'action': 0});
    expect(first.text, 'a\n');
    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
    expect(runner.closed, 1);
  });

  testWidgets('address fields ask for the address keyboard', (tester) async {
    await start(tester, type: TextInputType.url);
    await ok(tester);
    expect(runner.editor['type'], 'URL');
  });

  // The service refuses a listener before it is connected. Without one, the
  // app never learns that the keyboard closed itself on Back, and the next
  // field opens it again on the way past.
  test('the runner listens for the keyboard only once connected', () {
    final source = File('vega/runner/keyboard.cc').readAsStringSync();
    final onConnected = source.indexOf('connected_ = connected;');
    final listens = source.indexOf('service_->addInputUiListener(');
    final connects = source.indexOf('service_->connect(');
    expect(onConnected, isNonNegative);
    expect(listens, greaterThan(onConnected));
    expect(connects, greaterThan(listens));
    expect(
      source.substring(onConnected, listens),
      isNot(contains('});\n        });')),
      reason: 'registered inside the connection callback',
    );
  });

  test('the runner lets go of the keyboard without calling Dart', () {
    final source = File('vega/runner/keyboard.cc').readAsStringSync();
    String body(String name) =>
        source.split('\n$name {').last.split('\n}').first;
    final destructor = body('Keyboard::~Keyboard()');
    expect(destructor, contains('Release();'));
    // Close() tells Dart, which may throw.
    expect(destructor, isNot(matches(r'\b(Close|Disconnect)\(')));
    final release = body('void Keyboard::Release()');
    expect(release, isNot(contains('Close')));
    // Each connection adds the listener again.
    expect(
      release.indexOf('removeInputUiListener('),
      allOf(isNonNegative, lessThan(release.indexOf('->disconnect('))),
    );
  });
}
