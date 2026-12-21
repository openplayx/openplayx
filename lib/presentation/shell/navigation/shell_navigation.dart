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
    this.onSearch,
    this.searchSelected = false,
    this.libraryLinks = const [],
    this.sourceLinks = const [],
    this.onAccount,
    this.onExpandedChanged,
    this.tvKey,
  });

  final ShellLayout layout;
  final int selected;
  final ValueChanged<int> onSelected;
  final VoidCallback? onSearch;
  final bool searchSelected;
  final List<SidebarLink> libraryLinks, sourceLinks;
  final VoidCallback? onAccount;
  final ValueChanged<bool>? onExpandedChanged;
  final GlobalKey<TvNavigationState>? tvKey;

  @override
  Widget build(BuildContext context) => _navigation(context);

  Widget _navigation(BuildContext context) => switch (layout.navigation) {
    ShellNavigationLayout.bottom => AppBottomBar(
      selected: selected,
      onSelected: onSelected,
      onSearch: onSearch,
    ),
    ShellNavigationLayout.sidebar => AppSidebar(
      libraryLinks: libraryLinks,
      sourceLinks: sourceLinks,
      onAccount: onAccount,
      selected: selected,
      onSelected: onSelected,
      onSearch: onSearch,
      compact: !layout.wide,
      searchSelected: searchSelected,
    ),
    ShellNavigationLayout.tv => TvNavigation(
      key: tvKey,
      selected: selected,
      onSelected: onSelected,
      onSearch: onSearch,
      onExpandedChanged: onExpandedChanged,
    ),
  };
}
