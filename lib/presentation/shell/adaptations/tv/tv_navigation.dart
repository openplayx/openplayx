import 'package:flutter/material.dart';

import '../../navigation/app_destination.dart';
import '../../../shared/adaptations/tv/tv_action.dart';
import '../../../shared/foundations/tokens/app_motion.dart';

/// Sidebar shared by every television runner, after tvOS: a slim rail of
/// icons at the leading edge that opens over the page, with labels, while
/// the remote is in it (← from the page's first column reaches it). Pages
/// reserve [reserved] at their leading edge; full-bleed art may run under it.
class TvNavigation extends StatefulWidget {
  const TvNavigation({
    super.key,
    required this.selected,
    required this.onSelected,
  });
  final int selected;
  final ValueChanged<int> onSelected;

  static const _railWidth = 76.0;
  static const _openWidth = 264.0;
  static const _margin = 14.0;

  /// Leading space the collapsed rail occupies.
  static const reserved = _railWidth + _margin;

  @override
  State<TvNavigation> createState() => _TvNavigationState();
}

class _TvNavigationState extends State<TvNavigation> {
  final _nodes = [
    for (final destination in AppDestination.values)
      FocusNode(debugLabel: 'TV navigation ${destination.name}'),
  ];
  bool _open = false;

  void _select(int index) {
    widget.onSelected(index);
    // A newly mounted page may autofocus its own controls. Keep the remote
    // on the selected tab until the viewer explicitly moves to the content.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _nodes[index].requestFocus();
    });
  }

  /// Entering the sidebar lands on the current page's item, wherever the
  /// remote came from, as on tvOS.
  void _focusChanged(bool focused) {
    if (focused && !_open) {
      final current = _nodes[widget.selected];
      if (!current.hasPrimaryFocus) current.requestFocus();
    }
    setState(() => _open = focused);
  }

  @override
  void dispose() {
    for (final node in _nodes) {
      node.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final duration = AppMotion.duration(context, AppMotion.panel);
    return SafeArea(
      right: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(TvNavigation._margin, 24, 0, 24),
        child: Focus(
          canRequestFocus: false,
          skipTraversal: true,
          onFocusChange: _focusChanged,
          child: FocusTraversalGroup(
            child: AnimatedContainer(
              duration: duration,
              curve: Curves.easeOutCubic,
              width: _open ? TvNavigation._openWidth : TvNavigation._railWidth,
              padding: const EdgeInsets.all(10),
              decoration: ShapeDecoration(
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(30)),
                ),
                color: _open
                    ? const Color(0xEB1E1E22)
                    : const Color(0x00000000),
                shadows: _open
                    ? const [
                        BoxShadow(
                          color: Color(0x80000000),
                          blurRadius: 40,
                          offset: Offset(0, 12),
                        ),
                      ]
                    : const [],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final destination in AppDestination.values)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: TvAction(
                        key: ValueKey('tv-nav-${destination.name}'),
                        focusNode: _nodes[destination.index],
                        selected: widget.selected == destination.index,
                        label: destination.label(context),
                        shape: const StadiumBorder(),
                        onPressed: () => _select(destination.index),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        child: Row(
                          children: [
                            Icon(
                              destination.icon,
                              size: 24,
                              shadows: const [
                                Shadow(blurRadius: 8, color: Color(0x99000000)),
                              ],
                            ),
                            Flexible(
                              child: AnimatedOpacity(
                                opacity: _open ? 1 : 0,
                                duration: duration,
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 16),
                                  child: Text(
                                    destination.label(context),
                                    maxLines: 1,
                                    softWrap: false,
                                    overflow: TextOverflow.fade,
                                    style: const TextStyle(
                                      fontSize: 19,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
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
  }
}
