import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../../adaptive/app_experience.dart';

/// On a television the remote navigates fields; Select opens the keyboard.
/// Native keyboard overlays handle their own cursor movement while editing.
class TvTextInput extends StatelessWidget {
  const TvTextInput({super.key, required this.child});
  final Widget child;

  static final _directions = {
    LogicalKeyboardKey.arrowUp: TraversalDirection.up,
    LogicalKeyboardKey.arrowDown: TraversalDirection.down,
    LogicalKeyboardKey.arrowLeft: TraversalDirection.left,
    LogicalKeyboardKey.arrowRight: TraversalDirection.right,
  };

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    final focus = FocusManager.instance.primaryFocus;
    final editable = focus?.context
        ?.findAncestorStateOfType<EditableTextState>();
    // Leave buttons such as password reveal to their existing actions.
    if (editable == null) return KeyEventResult.ignored;
    final direction = _directions[event.logicalKey];
    if (direction != null) {
      if (event is KeyUpEvent) return KeyEventResult.handled;
      // At the edge the page decides, e.g. Left opens the navigation.
      return focus!.focusInDirection(direction)
          ? KeyEventResult.handled
          : KeyEventResult.ignored;
    }
    if ({
      LogicalKeyboardKey.select,
      LogicalKeyboardKey.enter,
      LogicalKeyboardKey.numpadEnter,
      LogicalKeyboardKey.gameButtonA,
    }.contains(event.logicalKey)) {
      if (event is KeyDownEvent) editable.requestKeyboard();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) => AppExperience.isTelevision(context)
      ? Focus(
          canRequestFocus: false,
          skipTraversal: true,
          onKeyEvent: _onKey,
          child: child,
        )
      : child;
}
