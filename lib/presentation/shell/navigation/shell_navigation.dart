import 'package:flutter/widgets.dart';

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
  });

  final ShellLayout layout;
  final int selected;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) => switch (layout.navigation) {
    ShellNavigationLayout.bottom => AppBottomBar(
      selected: selected,
      onSelected: onSelected,
    ),
    ShellNavigationLayout.sidebar => AppSidebar(
      selected: selected,
      onSelected: onSelected,
      compact: !layout.wide,
    ),
    ShellNavigationLayout.tv => TvNavigation(
      selected: selected,
      onSelected: onSelected,
    ),
  };
}
