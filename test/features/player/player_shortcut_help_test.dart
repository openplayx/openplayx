import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/l10n/generated/app_localizations.dart';
import 'package:openplayx/presentation/player/input/player_keymap.dart';
import 'package:openplayx/presentation/player/player_page.dart';
import 'package:openplayx/presentation/player/state/player_action.dart';
import 'package:openplayx/presentation/player/state/player_prefs.dart';
import 'package:openplayx/presentation/player/widgets/player_widgets.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';

import '../../support/player_harness.dart';

PlayerAction? _resolve(PlayerKeyBinding binding) =>
    PlayerKeymap.standard.resolve(
      binding.key,
      shift: binding.shift ?? false,
      alt: binding.alt ?? false,
      primary: binding.primary ?? false,
      otherModifier: false,
    );

void main() {
  test('every key does what its entry says', () {
    for (final binding in playerKeyBindings) {
      expect(_resolve(binding), binding.action, reason: '${binding.key}');
    }
    // A key that types a question mark keeps the command it has.
    expect(
      PlayerKeymap.standard.resolve(
        LogicalKeyboardKey.keyM,
        shift: false,
        alt: false,
        primary: false,
        otherModifier: false,
        character: '?',
      ),
      PlayerAction.mute,
    );
    expect(
      PlayerKeymap.standard.resolve(
        LogicalKeyboardKey.comma,
        shift: true,
        alt: false,
        primary: false,
        otherModifier: true,
        character: '?',
      ),
      isNull,
    );
  });

  test('the help has every action once, each with a key', () {
    final shown = [
      for (final rows in playerKeyHelp.values)
        for (final row in rows) ...row,
    ];
    expect(shown.toSet(), PlayerAction.values.toSet());
    expect(shown, hasLength(PlayerAction.values.length));
    for (final action in shown) {
      expect(
        PlayerKeymap.standard.label([action]),
        isNotEmpty,
        reason: action.name,
      );
    }
  });

  test('labels are unique, so none hides a conflict', () {
    for (final apple in [true, false]) {
      final labels = [
        for (final action in PlayerAction.values)
          PlayerKeymap.standard.label([action], apple: apple),
      ];
      expect(labels.toSet(), hasLength(labels.length));
    }
  });

  test('rows name shared modifiers once', () {
    const medium = [
      PlayerAction.jumpBackMedium,
      PlayerAction.jumpForwardMedium,
    ];
    const long = [PlayerAction.jumpBackLong, PlayerAction.jumpForwardLong];
    const zoom = [PlayerAction.cycleZoom, PlayerAction.cycleZoomReverse];
    expect(PlayerKeymap.standard.label(medium, apple: true), '⌘← / →');
    expect(PlayerKeymap.standard.label(medium, apple: false), 'Ctrl+← / →');
    expect(PlayerKeymap.standard.label(long, apple: true), '⌘⌥← / →');
    expect(PlayerKeymap.standard.label(long, apple: false), 'Ctrl+Alt+← / →');
    expect(PlayerKeymap.standard.label(zoom, apple: false), 'Z / Shift+Z');
  });

  /// Reads "Ctrl+Alt+← / →" back into the keys to press.
  List<(List<LogicalKeyboardKey>, LogicalKeyboardKey)> parse(String label) {
    const modifiers = {
      'Ctrl+': LogicalKeyboardKey.controlLeft,
      'Alt+': LogicalKeyboardKey.altLeft,
      'Shift+': LogicalKeyboardKey.shiftLeft,
      '⌘': LogicalKeyboardKey.metaLeft,
      '⌥': LogicalKeyboardKey.altLeft,
      '⇧': LogicalKeyboardKey.shiftLeft,
    };
    final result = <(List<LogicalKeyboardKey>, LogicalKeyboardKey)>[];
    var held = <LogicalKeyboardKey>[];
    for (var part in label.split(' / ')) {
      final own = <LogicalKeyboardKey>[];
      for (var found = true; found;) {
        found = false;
        for (final MapEntry(:key, :value) in modifiers.entries) {
          if (part.startsWith(key)) {
            own.add(value);
            part = part.substring(key.length);
            found = true;
          }
        }
      }
      if (own.isNotEmpty || result.isEmpty) held = own;
      result.add((
        held,
        playerKeyBindings
            .map((b) => b.key)
            .firstWhere((key) => playerKeyName(key) == part),
      ));
    }
    return result;
  }

  for (final platform in [
    TargetPlatform.macOS,
    TargetPlatform.windows,
    TargetPlatform.linux,
    TargetPlatform.iOS,
  ]) {
    testWidgets('the jump rows do what they say (${platform.name})', (
      tester,
    ) async {
      final h = await PlayerHarness.open(
        tester,
        platform == TargetPlatform.iOS
            ? AppInteraction.mobile
            : AppInteraction.desktop,
        platform: platform,
        position: const Duration(minutes: 6),
        size: const Size(1180, 820),
        prefs: const PlayerPrefs(
          jumpBack: Duration(seconds: 15),
          jumpForward: Duration(seconds: 15),
        ),
      );
      await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.slash);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
      await tester.pumpAndSettle();
      final rows = tester
          .widgetList<PlayerMenuRow>(
            find.descendant(
              of: find.byKey(const Key('panel-help')),
              matching: find.byType(PlayerMenuRow),
            ),
          )
          .toList();
      for (final row in rows) {
        expect(row.value, isNotEmpty, reason: row.label);
      }
      await h.press(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      final l = AppLocalizations.of(tester.element(find.byType(PlayerPage)));
      for (final seconds in [3, 15, 60, 300]) {
        final time = Duration(seconds: seconds);
        final row = rows.singleWhere(
          (row) => row.label == l.plShortcutJump(formatTime(time)),
        );
        for (final (index, (modifiers, key)) in parse(row.value!).indexed) {
          await tester.pump(const Duration(seconds: 2));
          final from = h.tools.position;
          for (final modifier in modifiers) {
            await h.keyDown(modifier);
          }
          await h.press(key);
          for (final modifier in modifiers.reversed) {
            await h.keyUp(modifier);
          }
          await tester.pump();
          expect(
            h.backend.seeks.last,
            from + (index == 0 ? -time : time),
            reason: row.value,
          );
        }
      }
      await tester.pump(const Duration(seconds: 2));
    });
  }
}
