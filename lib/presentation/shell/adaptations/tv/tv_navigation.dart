import 'package:flutter/material.dart';

import '../../navigation/app_destination.dart';
import '../../../shared/adaptations/tv/tv_action.dart';

/// Compact, horizontal navigation shared by every television runner.
class TvNavigation extends StatefulWidget {
  const TvNavigation({
    super.key,
    required this.selected,
    required this.onSelected,
  });
  final int selected;
  final ValueChanged<int> onSelected;

  @override
  State<TvNavigation> createState() => _TvNavigationState();
}

class _TvNavigationState extends State<TvNavigation> {
  final _nodes = [
    for (final destination in AppDestination.values)
      FocusNode(debugLabel: 'TV navigation ${destination.name}'),
  ];

  void _select(int index) {
    widget.onSelected(index);
    // A newly mounted page may autofocus its own controls. Keep the remote
    // on the selected tab until the viewer explicitly moves down to content.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _nodes[index].requestFocus();
    });
  }

  @override
  void dispose() {
    for (final node in _nodes) {
      node.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SafeArea(
    bottom: false,
    child: Padding(
      padding: const EdgeInsets.fromLTRB(48, 20, 48, 12),
      child: FocusTraversalGroup(
        child: Row(
          children: [
            const Text(
              'OpenPlayX',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                letterSpacing: -.8,
              ),
            ),
            const Spacer(),
            for (final destination in AppDestination.values)
              Padding(
                padding: const EdgeInsets.only(left: 10),
                child: TvAction(
                  key: ValueKey('tv-nav-${destination.name}'),
                  focusNode: _nodes[destination.index],
                  selected: widget.selected == destination.index,
                  onPressed: () => _select(destination.index),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 10,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(destination.icon, size: 22),
                      const SizedBox(width: 10),
                      Text(
                        destination.label(context),
                        style: const TextStyle(fontSize: 18),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    ),
  );
}
