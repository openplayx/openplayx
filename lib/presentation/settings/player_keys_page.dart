import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter/services.dart';

import '../../l10n/generated/app_localizations.dart';
import '../player/input/player_keymap.dart';
import '../player/state/player_action.dart';
import '../shared/adaptive/app_page.dart';
import '../shared/components/settings/settings_adaptive.dart';
import '../shared/components/settings/settings_section.dart';
import 'app_theme_controller.dart';

/// Changes the keys of the player's commands, one press each.
class PlayerKeysPage extends StatefulWidget {
  const PlayerKeysPage({super.key});

  @override
  State<PlayerKeysPage> createState() => _PlayerKeysPageState();
}

class _PlayerKeysPageState extends State<PlayerKeysPage> {
  final _keys = FocusNode(debugLabel: 'player-keys', skipTraversal: true);

  /// Waits for its new key.
  PlayerAction? _changing;

  /// The row to go back to.
  FocusNode? _row;

  /// Why the last key was refused, below its command.
  (PlayerAction, String)? _refused;

  @override
  void dispose() {
    _keys.dispose();
    super.dispose();
  }

  void _begin(PlayerAction action) {
    final focus = FocusManager.instance.primaryFocus;
    if (focus != _keys) _row = focus;
    setState(() {
      _changing = action;
      _refused = null;
    });
    _keys.requestFocus();
  }

  void _finish([String? refused]) {
    final action = _changing!;
    setState(() {
      _changing = null;
      _refused = refused == null ? null : (action, refused);
    });
    final row = _row;
    if (row?.context != null && row!.canRequestFocus) row.requestFocus();
  }

  static final _modifiers = {
    LogicalKeyboardKey.shiftLeft,
    LogicalKeyboardKey.shiftRight,
    LogicalKeyboardKey.controlLeft,
    LogicalKeyboardKey.controlRight,
    LogicalKeyboardKey.altLeft,
    LogicalKeyboardKey.altRight,
    LogicalKeyboardKey.metaLeft,
    LogicalKeyboardKey.metaRight,
    LogicalKeyboardKey.capsLock,
    LogicalKeyboardKey.fn,
  };

  KeyEventResult _handleKey(FocusNode _, KeyEvent event) {
    final action = _changing;
    if (action == null) return KeyEventResult.ignored;
    // The key that chose the command may still be held.
    if (event is! KeyDownEvent || _modifiers.contains(event.logicalKey)) {
      return KeyEventResult.handled;
    }
    if (event.logicalKey == LogicalKeyboardKey.escape) {
      _finish();
      return KeyEventResult.handled;
    }
    final settings = AppAppearance.of(context);
    final l = AppLocalizations.of(context);
    final keyboard = HardwareKeyboard.instance;
    final apple = isApplePlatform;
    final control = keyboard.isControlPressed, meta = keyboard.isMetaPressed;
    final (:keymap, :owner) = settings.playerKeymap.change(
      action,
      event.logicalKey,
      shift: keyboard.isShiftPressed,
      alt: keyboard.isAltPressed,
      primary: apple ? meta : control,
      otherModifier: apple ? control : meta,
      character: event.character,
    );
    if (keymap != null) {
      unawaited(settings.setPlayerKeymap(keymap));
      _finish();
      return KeyEventResult.handled;
    }
    final name =
        PlayerKeyBinding(
          action,
          event.logicalKey,
          shift: keyboard.isShiftPressed,
          alt: keyboard.isAltPressed,
          primary: apple ? meta : control,
        ).modifiers(apple: apple) +
        playerKeyName(event.logicalKey);
    _finish(
      owner == null
          ? l.plKeyUnusable(name)
          : l.plKeyTaken(name, playerActionName(l, owner)),
    );
    return KeyEventResult.handled;
  }

  Future<void> _reset() async {
    final l = AppLocalizations.of(context);
    final settings = AppAppearance.of(context);
    final confirmed = await showSettingsConfirm(
      context,
      title: l.scanExtensionsRestoreDefaults,
      message: l.plKeyResetMessage,
      confirmLabel: l.scanExtensionsRestoreDefaults,
      cancelLabel: l.cancel,
    );
    if (!confirmed) return;
    await settings.setPlayerKeymap(PlayerKeymap.standard);
    if (mounted) setState(() => _refused = null);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final keymap = AppAppearance.of(context).playerKeymap;
    Widget row(PlayerAction action) => Semantics(
      liveRegion: _refused?.$1 == action,
      child: SettingsRow(
        title: playerActionName(l, action),
        description: _refused?.$1 == action ? _refused!.$2 : null,
        control: Text(
          _changing == action ? l.plKeyPress : keymap.label([action]) ?? '',
        ),
        onTap: () => _begin(action),
      ),
    );
    return AppPage(
      pageContext: const PageContextData(pageType: 'settings_form'),
      title: Text(l.plShortcuts),
      body: Focus(
        focusNode: _keys,
        onKeyEvent: _handleKey,
        // A click elsewhere gives up.
        onFocusChange: (focused) {
          if (!focused && _changing != null) setState(() => _changing = null);
        },
        child: SettingsListView(
          children: [
            for (final MapEntry(key: group, value: rows)
                in playerKeyHelp.entries)
              SettingsSection(
                title: playerKeyGroupName(l, group),
                footer: group == playerKeyHelp.keys.first ? l.plKeyHint : null,
                children: [
                  for (final actions in rows)
                    for (final action in actions)
                      if (canChangeKey(action)) row(action),
                ],
              ),
            SettingsSection(
              children: [
                SettingsRow(
                  key: const ValueKey('player-keys-reset'),
                  title: l.scanExtensionsRestoreDefaults,
                  accent: true,
                  onTap: _reset,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
