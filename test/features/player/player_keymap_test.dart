import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/data/configuration/source_configuration_service.dart';
import 'package:openplayx/presentation/player/input/player_keymap.dart';
import 'package:openplayx/presentation/player/state/player_action.dart';
import 'package:openplayx/presentation/player/widgets/player_widgets.dart';
import 'package:openplayx/presentation/settings/app_theme_controller.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx_playback/playback.dart';
import 'package:sqlite3/sqlite3.dart' show sqlite3;

import '../../support/player_harness.dart';

const _m = LogicalKeyboardKey.keyM, _u = LogicalKeyboardKey.keyU;
final _standard = PlayerKeymap.standard;

PlayerAction? _resolve(
  PlayerKeymap keymap,
  LogicalKeyboardKey key, {
  bool shift = false,
}) => keymap.resolve(
  key,
  shift: shift,
  alt: false,
  primary: false,
  otherModifier: false,
);

/// [action] on [key], which must be free.
PlayerKeymap _with(
  PlayerAction action,
  LogicalKeyboardKey key, {
  bool shift = false,
  PlayerKeymap? from,
}) => (from ?? _standard).change(action, key, shift: shift).keymap!;

void main() {
  test('a command moves to its new key and leaves the old one', () {
    final map = _with(PlayerAction.mute, _u);
    expect(_resolve(map, _u), PlayerAction.mute);
    expect(_resolve(map, _m), isNull);
    expect(_resolve(map, _u, shift: true), isNull);
    expect(map.label([PlayerAction.mute]), 'U');
    // Every other key does what it did.
    for (final binding in playerKeyBindings) {
      if (binding.action == PlayerAction.mute) continue;
      expect(
        map.resolve(
          binding.key,
          shift: binding.shift ?? false,
          alt: binding.alt ?? false,
          primary: binding.primary ?? false,
          otherModifier: false,
        ),
        binding.action,
        reason: '${binding.key}',
      );
    }
    final shifted = _with(PlayerAction.mute, _u, shift: true, from: map);
    expect(_resolve(shifted, _u), isNull);
    expect(_resolve(shifted, _u, shift: true), PlayerAction.mute);
    expect(shifted.label([PlayerAction.mute], apple: false), 'Shift+U');
    // All of its keys move, those of remotes stay.
    final faster = _with(PlayerAction.faster, _u);
    expect(_resolve(faster, LogicalKeyboardKey.numpadAdd), isNull);
    expect(
      _resolve(
        _with(PlayerAction.togglePlay, _u),
        LogicalKeyboardKey.mediaPlayPause,
      ),
      PlayerAction.togglePlay,
    );
  });

  test('its own key puts it back', () {
    final map = _with(
      PlayerAction.mute,
      _m,
      from: _with(PlayerAction.mute, _u),
    );
    expect(map.isStandard, isTrue);
    expect(_resolve(map, _m), PlayerAction.mute);
  });

  test('no key of another command can be taken, not even a former one', () {
    for (final (key, owner) in [
      (LogicalKeyboardKey.keyJ, PlayerAction.audioDelayDown),
      (LogicalKeyboardKey.keyK, PlayerAction.audioDelayUp),
      (LogicalKeyboardKey.keyL, PlayerAction.cycleRepeat),
      (LogicalKeyboardKey.keyD, PlayerAction.preciseSeek),
      (LogicalKeyboardKey.digit5, PlayerAction.seek50),
      (LogicalKeyboardKey.space, PlayerAction.togglePlay),
      (LogicalKeyboardKey.arrowLeft, PlayerAction.jumpBackShort),
    ]) {
      final change = _standard.change(PlayerAction.mute, key);
      expect(change.keymap, isNull);
      expect(change.owner, owner);
    }
    final map = _with(PlayerAction.mute, _u);
    expect(map.change(PlayerAction.stop, _u).owner, PlayerAction.mute);
    expect(map.change(PlayerAction.stop, _m).owner, PlayerAction.mute);
    // The question mark opens the help wherever a layout has it.
    expect(
      _standard
          .change(
            PlayerAction.mute,
            LogicalKeyboardKey.comma,
            shift: true,
            character: '?',
          )
          .owner,
      PlayerAction.shortcutHelp,
    );
  });

  test('only letters and signs, alone or with Shift', () {
    for (final key in [
      LogicalKeyboardKey.enter,
      LogicalKeyboardKey.tab,
      LogicalKeyboardKey.escape,
      LogicalKeyboardKey.home,
      LogicalKeyboardKey.end,
      LogicalKeyboardKey.f5,
      LogicalKeyboardKey.goBack,
    ]) {
      final change = _standard.change(PlayerAction.mute, key);
      expect(change.keymap, isNull, reason: '$key');
      expect(change.owner, isNull);
    }
    for (final change in [
      _standard.change(PlayerAction.mute, _u, alt: true),
      _standard.change(PlayerAction.mute, _u, primary: true),
      _standard.change(PlayerAction.mute, _u, otherModifier: true),
    ]) {
      expect(change.keymap, isNull);
    }
    // The arrows also move in lists and on the timeline.
    for (final action in [
      PlayerAction.jumpBackShort,
      PlayerAction.volumeUp,
      PlayerAction.seek50,
      PlayerAction.shortcutHelp,
    ]) {
      expect(canChangeKey(action), isFalse);
      expect(_standard.change(action, _u).keymap, isNull);
    }
  });

  test('is saved, and damaged or unknown data leaves the built-in keys', () {
    final map = _with(
      PlayerAction.stop,
      LogicalKeyboardKey.period,
      shift: true,
      from: _with(PlayerAction.mute, _u),
    );
    final read = PlayerKeymap.decode(map.encode());
    expect(read.encode(), map.encode());
    expect(_resolve(read, _u), PlayerAction.mute);
    expect(
      _resolve(read, LogicalKeyboardKey.period, shift: true),
      PlayerAction.stop,
    );
    for (final damaged in [
      null,
      '',
      '{',
      '12',
      '[]',
      '{"keys":3}',
      '{"keys":{"mute":7,"stop":{"key":"u"},"unknown":{"key":117}}}',
      // Taken, not allowed and not changeable.
      '{"keys":{"mute":{"key":${LogicalKeyboardKey.keyJ.keyId}}}}',
      '{"keys":{"mute":{"key":${LogicalKeyboardKey.enter.keyId}}}}',
      '{"keys":{"mute":{"key":-1}}}',
      '{"keys":{"volumeUp":{"key":${_u.keyId}}}}',
    ]) {
      expect(PlayerKeymap.decode(damaged).isStandard, isTrue, reason: damaged);
    }
    // Each entry for itself; two of the same key are one.
    final mixed = PlayerKeymap.decode(
      jsonEncode({
        'keys': {
          'bogus': {'key': 1},
          'mute': {'key': _u.keyId},
          'stop': {'key': _u.keyId},
        },
      }),
    );
    expect(_resolve(mixed, _u), PlayerAction.mute);
    expect(_resolve(mixed, LogicalKeyboardKey.keyS), PlayerAction.stop);
  });

  Future<(PlayerHarness, AppThemeController)> open(
    WidgetTester tester,
    AppInteraction interaction,
    PlayerKeymap keymap,
  ) async {
    final store = SourceConfigurationService(sqlite3.openInMemory());
    final settings = AppThemeController(configuration: store);
    addTearDown(() {
      settings.dispose();
      store.close();
    });
    await settings.setPlayerKeymap(keymap);
    final h = await PlayerHarness.open(
      tester,
      interaction,
      platform: interaction == AppInteraction.desktop
          ? TargetPlatform.windows
          : null,
      appearance: settings,
    );
    return (h, settings);
  }

  testWidgets('the player, its help and its menu use the changed keys', (
    tester,
  ) async {
    final (h, settings) = await open(
      tester,
      AppInteraction.desktop,
      _with(PlayerAction.togglePlay, _u),
    );
    await h.press(LogicalKeyboardKey.space);
    await tester.pumpAndSettle();
    expect(h.backend.value.status, PlaybackStatus.playing);
    await h.keyDown(_u);
    await h.keyRepeat(_u);
    await h.keyUp(_u);
    await tester.pumpAndSettle();
    expect(h.backend.value.status, PlaybackStatus.paused);
    String? shown() => tester
        .widget<PlayerMenuRow>(
          find.widgetWithText(
            PlayerMenuRow,
            '${h.page.l.play} / ${h.page.l.pause}',
          ),
        )
        .value;
    await h.keyDown(LogicalKeyboardKey.shiftLeft);
    await h.press(LogicalKeyboardKey.slash);
    await h.keyUp(LogicalKeyboardKey.shiftLeft);
    await tester.pumpAndSettle();
    expect(shown(), 'U');
    // Also while it is open.
    await settings.setPlayerKeymap(PlayerKeymap.standard);
    await tester.pumpAndSettle();
    expect(shown(), 'Space');
    await h.press(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    await h.press(LogicalKeyboardKey.space);
    await tester.pumpAndSettle();
    expect(h.backend.value.status, PlaybackStatus.playing);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('a phone with a keyboard keeps the built-in keys', (
    tester,
  ) async {
    final (h, _) = await open(
      tester,
      AppInteraction.mobile,
      _with(PlayerAction.togglePlay, _u),
    );
    await h.press(_u);
    await tester.pumpAndSettle();
    expect(h.backend.value.status, PlaybackStatus.playing);
    await h.press(LogicalKeyboardKey.space);
    await tester.pumpAndSettle();
    expect(h.backend.value.status, PlaybackStatus.paused);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('the precise preview keeps its keys', (tester) async {
    final (h, _) = await open(
      tester,
      AppInteraction.desktop,
      _with(PlayerAction.preciseSeek, _u),
    );
    await h.press(_u);
    await tester.pumpAndSettle();
    await h.press(LogicalKeyboardKey.end);
    await h.press(LogicalKeyboardKey.arrowLeft);
    await tester.pumpAndSettle();
    expect(h.page.previewTarget, const Duration(minutes: 9, seconds: 59));
    await tester.pump(const Duration(milliseconds: 500));
    await h.press(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(h.backend.seeks, [const Duration(minutes: 9, seconds: 59)]);
    await tester.pumpWidget(const SizedBox());
  });
}
