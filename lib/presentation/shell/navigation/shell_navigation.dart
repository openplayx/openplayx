import 'package:flutter/widgets.dart';

import '../../shared/components/surfaces/media_canvas.dart';

import '../adaptations/desktop/app_sidebar.dart';
import '../adaptations/mobile/app_bottom_bar.dart';
import '../adaptations/tv/tv_navigation.dart';
import '../state/shell_layout.dart';

/// All variants receive the same selection and action; they only render it.
class ShellNavigation extends StatelessWidget {
  const ShellNavigation({
    super.key,
    required this.layout,
    required this.selected,
    required this.onSelected,
    this.onSearch,
    this.cinematic = false,
    this.onExpandedChanged,
  });

  final ShellLayout layout;
  final int selected;
  final ValueChanged<int> onSelected;
  final VoidCallback? onSearch;
  final bool cinematic;
  final ValueChanged<bool>? onExpandedChanged;

  @override
  Widget build(BuildContext context) => cinematic && !layout.television
      ? MediaCanvas(background: false, child: _navigation(context))
      : _navigation(context);

  Widget _navigation(BuildContext context) => switch (layout.navigation) {
    ShellNavigationLayout.bottom => AppBottomBar(
      selected: selected,
      onSelected: onSelected,
      onSearch: onSearch,
    ),
    ShellNavigationLayout.sidebar => AppSidebar(
      selected: selected,
      onSelected: onSelected,
      onSearch: onSearch,
      compact: !layout.wide,
    ),
    ShellNavigationLayout.tv => TvNavigation(
      selected: selected,
      onSelected: onSelected,
      onSearch: onSearch,
      onExpandedChanged: onExpandedChanged,
    ),
  };
}
