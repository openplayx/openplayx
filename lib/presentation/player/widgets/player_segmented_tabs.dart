import 'package:flutter/material.dart';

import 'player_widgets.dart';

/// Equal-width segmented tabs for the settings panel (design §3.5).
class PlayerSegmentedTabs<T> extends StatelessWidget {
  const PlayerSegmentedTabs({
    required this.values,
    required this.selected,
    required this.label,
    required this.modified,
    required this.onChanged,
  });
  final List<T> values;
  final T selected;
  final String Function(T) label;

  /// Tabs with changed settings carry an accent dot (design §3.5).
  final bool Function(T) modified;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(3),
    decoration: BoxDecoration(
      color: const Color(0x0FFFFFFF),
      borderRadius: BorderRadius.circular(9),
    ),
    child: Row(
      children: [
        for (final value in values)
          Expanded(
            child: Semantics(
              button: true,
              selected: value == selected,
              child: PlayerFocusRing(
                radius: 7,
                child: InkWell(
                  borderRadius: BorderRadius.circular(7),
                  hoverColor: PlayerStyle.hover,
                  onTap: () => onChanged(value),
                  child: Container(
                    height: 28,
                    alignment: Alignment.center,
                    decoration: value == selected
                        ? BoxDecoration(
                            color: const Color(0x1FFFFFFF),
                            borderRadius: BorderRadius.circular(7),
                          )
                        : null,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Flexible(
                          child: Text(
                            label(value),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12.5,
                              color: value == selected
                                  ? PlayerStyle.fg
                                  : PlayerStyle.muted,
                              fontWeight: value == selected
                                  ? FontWeight.w600
                                  : FontWeight.w400,
                            ),
                          ),
                        ),
                        if (modified(value))
                          Container(
                            key: Key('tab-modified-$value'),
                            width: 5,
                            height: 5,
                            margin: const EdgeInsets.only(left: 5, bottom: 6),
                            decoration: BoxDecoration(
                              color: PlayerStyle.accent(context),
                              shape: BoxShape.circle,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    ),
  );
}
