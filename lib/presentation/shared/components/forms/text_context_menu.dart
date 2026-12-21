import 'package:flutter/material.dart';

/// Flutter's default text menu, safe against a selection that changed after the
/// menu opened.
///
/// Replacing the text or an input method can leave the selection at -1 while
/// the menu is still visible. Flutter's share, look up and web search actions
/// then read that selection without checking it and throw a [RangeError].
Widget buildTextContextMenu(BuildContext context, EditableTextState state) {
  if (SystemContextMenu.isSupportedByField(state)) {
    return SystemContextMenu.editableText(editableTextState: state);
  }
  final opened = state.textEditingValue.selection;
  return AdaptiveTextSelectionToolbar.buttonItems(
    anchors: state.contextMenuAnchors,
    buttonItems: [
      for (final item in state.contextMenuButtonItems)
        switch (item.type) {
          ContextMenuButtonType.share ||
          ContextMenuButtonType.lookUp ||
          ContextMenuButtonType.searchWeb ||
          // Text processing actions from other Android apps.
          ContextMenuButtonType.custom => item.copyWith(
            onPressed: item.onPressed == null
                ? null
                : () {
                    final value = state.textEditingValue;
                    final selection = value.selection;
                    final usable =
                        selection.isValid &&
                        !selection.isCollapsed &&
                        selection.end <= value.text.length &&
                        // These actions keep the selection they opened with.
                        (item.type != ContextMenuButtonType.custom ||
                            selection == opened);
                    if (usable) {
                      item.onPressed!();
                    } else {
                      state.hideToolbar();
                    }
                  },
          ),
          _ => item,
        },
    ],
  );
}
