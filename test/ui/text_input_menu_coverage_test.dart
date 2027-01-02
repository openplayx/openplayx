import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/l10n/generated/app_localizations.dart';
import 'package:openplayx/presentation/shared/components/forms/secret_input.dart';
import 'package:openplayx/presentation/shared/components/forms/settings_text_input.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Menus drawn by Flutter read the clipboard from code when Paste is tapped.
/// iOS then asks for permission and lists "Paste from Other Apps" in Settings.
/// The system menu pastes without either.
void main() {
  final reads = <String>[];

  setUp(() {
    reads.clear();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, (call) async {
          if (call.method == 'Clipboard.hasStrings') return {'value': true};
          if (call.method == 'Clipboard.getData') {
            reads.add(call.method);
            return {'text': 'OpenPlayX'};
          }
          return null;
        });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, null);
  });

  Future<void> openMenu(WidgetTester tester, Widget field) async {
    tester.platformDispatcher.supportsShowingSystemContextMenu = true;
    addTearDown(
      tester.platformDispatcher.resetSupportsShowingSystemContextMenu,
    );
    await tester.pumpWidget(
      ShadApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        // The menu opens in the navigator's overlay, so cover that too.
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(supportsShowingSystemContextMenu: true),
          child: child!,
        ),
        home: Scaffold(body: field),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byType(EditableText));
    await tester.pumpAndSettle();
    final state = tester.state<EditableTextState>(find.byType(EditableText));
    expect(state.showToolbar(), isTrue);
    await tester.pump();
  }

  final ios = TargetPlatformVariant.only(TargetPlatform.iOS);

  testWidgets('settings fields open the iOS system menu', (tester) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);
    await openMenu(tester, SettingsTextInput(controller: controller));
    expect(find.byType(SystemContextMenu), findsOneWidget);
    expect(find.text('Paste'), findsNothing);
    expect(reads, isEmpty);
  }, variant: ios);

  testWidgets('secret fields open the iOS system menu', (tester) async {
    final controller = SecretController();
    addTearDown(controller.dispose);
    await openMenu(tester, SecretInput(controller: controller));
    expect(find.byType(SystemContextMenu), findsOneWidget);
    expect(find.text('Paste'), findsNothing);
    expect(reads, isEmpty);
  }, variant: ios);

  test('every text input uses the shared context menu', () {
    final input = RegExp(
      r'(?<![\w.])(ShadInput|ShadTextarea|ShadInputFormField|'
      r'ShadTextareaFormField|TextField|TextFormField|CupertinoTextField|'
      r'EditableText)\(',
    );
    final missing = <String>[];
    var found = 0;
    for (final file in Directory('lib').listSync(recursive: true)) {
      if (file is! File || !file.path.endsWith('.dart')) continue;
      final source = file.readAsStringSync();
      for (final match in input.allMatches(source)) {
        found++;
        var end = match.end;
        for (var depth = 1; depth > 0 && end < source.length; end++) {
          if (source[end] == '(') depth++;
          if (source[end] == ')') depth--;
        }
        final arguments = source.substring(match.end, end);
        if (!arguments.contains('contextMenuBuilder: buildTextContextMenu')) {
          final line = '\n'.allMatches(source.substring(0, match.start)).length;
          missing.add('${file.path}:${line + 1} ${match.group(1)}');
        }
      }
    }
    expect(found, greaterThan(20));
    expect(missing, isEmpty);
  });
}
