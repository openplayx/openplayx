import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../navigation/app_destination.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../shared/foundations/icons/app_icons.dart';
import '../../../shared/foundations/tokens/app_motion.dart';

class SidebarLink {
  const SidebarLink({
    required this.id,
    required this.label,
    required this.icon,
    required this.onPressed,
    this.selected = false,
  });
  final String id, label;
  final IconData icon;
  final VoidCallback onPressed;
  final bool selected;
}

/// Desktop sidebar in the manner of the Mac TV app: full height and flush
/// with the window's leading edge (only the window's own corner is rounded),
/// a hairline divider on the trailing side, tinted icons, and a quiet rounded
/// fill for the current page. On macOS the window controls sit at its top.
class AppSidebar extends StatelessWidget {
  const AppSidebar({
    super.key,
    required this.selected,
    required this.onSelected,
    required this.compact,
    this.onSearch,
    this.searchSelected = false,
    this.libraryLinks = const [],
    this.sourceLinks = const [],
    this.onAccount,
  });
  final int selected;
  final ValueChanged<int> onSelected;
  final bool compact, searchSelected;
  final VoidCallback? onSearch;
  final List<SidebarLink> libraryLinks, sourceLinks;
  final VoidCallback? onAccount;

  /// Room for the macOS traffic lights drawn over the full-size content view.
  static double get windowControlsInset =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.macOS ? 52 : 14;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final dark = theme.brightness == Brightness.dark;
    // A leading cutout (a phone on its side) widens the bar instead of
    // squeezing its items.
    final inset = MediaQuery.paddingOf(context).left;
    Widget shortcut(SidebarLink link) => _NavigationItem(
      id: link.id,
      label: link.label,
      icon: link.icon,
      selected: link.selected,
      compact: compact,
      onPressed: link.onPressed,
    );
    Widget destination(AppDestination d, {bool active = true}) =>
        _NavigationItem(
          id: d.name,
          label: d.label(context),
          icon: d.icon,
          selected: active && selected == d.index,
          compact: compact,
          onPressed: () => onSelected(d.index),
        );
    Widget heading(String text) => compact
        ? const SizedBox(height: 14)
        : Padding(
            padding: const EdgeInsets.fromLTRB(10, 20, 10, 7),
            child: Text(
              text,
              style: TextStyle(
                fontSize: 11,
                color: theme.colorScheme.mutedForeground,
              ),
            ),
          );
    return Container(
      width: (compact ? 76 : 220) + inset,
      decoration: BoxDecoration(
        color: Color.alphaBlend(
          theme.colorScheme.foreground.withValues(alpha: dark ? .05 : .035),
          theme.colorScheme.background,
        ),
        border: BorderDirectional(
          end: BorderSide(color: theme.colorScheme.border, width: .5),
        ),
      ),
      child: SafeArea(
        right: false,
        child: Column(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Flexible(
                    child: ListView(
                      shrinkWrap: true,
                      padding: EdgeInsets.fromLTRB(
                        10,
                        windowControlsInset,
                        10,
                        12,
                      ),
                      children: [
                        if (onSearch != null)
                          _NavigationItem(
                            id: 'search',
                            icon: AppIcons.search,
                            label: AppLocalizations.of(context).searchLibrary,
                            selected: searchSelected,
                            compact: compact,
                            onPressed: onSearch!,
                          ),
                        const SizedBox(height: 8),
                        destination(
                          AppDestination.home,
                          active:
                              !searchSelected &&
                              libraryLinks.every((e) => !e.selected),
                        ),
                        for (final link in libraryLinks) shortcut(link),
                        heading(AppLocalizations.of(context).sources),
                        for (final link in sourceLinks) shortcut(link),
                        destination(AppDestination.sources),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        heading('OpenPlayX'),
                        destination(AppDestination.plugins),
                        destination(AppDestination.settings),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            if (onAccount != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 8, 10, 16),
                child: _NavigationItem(
                  id: 'account',
                  icon: AppIcons.family,
                  label: AppLocalizations.of(context).settingsAccount,
                  selected: false,
                  compact: compact,
                  onPressed: onAccount!,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _NavigationItem extends StatefulWidget {
  const _NavigationItem({
    required this.id,
    required this.label,
    required this.icon,
    required this.selected,
    required this.onPressed,
    this.compact = false,
  });
  final String id, label;
  final IconData icon;
  final bool selected, compact;
  final VoidCallback onPressed;

  @override
  State<_NavigationItem> createState() => _NavigationItemState();
}

class _NavigationItemState extends State<_NavigationItem> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final colors = ShadTheme.of(context).colorScheme;
    final label = widget.label;
    final selected = widget.selected;
    final item = AnimatedContainer(
      duration: AppMotion.duration(context, AppMotion.feedback),
      height: widget.compact ? 44 : 34,
      padding: EdgeInsets.symmetric(horizontal: widget.compact ? 0 : 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: selected
            ? colors.foreground.withValues(alpha: .1)
            : _hover
            ? colors.foreground.withValues(alpha: .05)
            : Colors.transparent,
      ),
      child: Row(
        mainAxisAlignment: widget.compact
            ? MainAxisAlignment.center
            : MainAxisAlignment.start,
        children: [
          if (widget.id == 'account')
            Container(
              width: 26,
              height: 26,
              decoration: const BoxDecoration(
                color: Color(0xffff8b24),
                shape: BoxShape.circle,
              ),
              child: Icon(widget.icon, size: 16, color: Colors.white),
            )
          else
            Icon(widget.icon, size: 18, color: const Color(0xffffa800)),
          if (!widget.compact) ...[
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 13.5,
                  color: colors.foreground,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ),
          ],
        ],
      ),
    );
    return Semantics(
      key: ValueKey('nav-${widget.id}'),
      selected: selected,
      button: true,
      label: widget.compact ? label : null,
      child: Tooltip(
        message: widget.compact ? label : '',
        child: FocusableActionDetector(
          mouseCursor: SystemMouseCursors.click,
          onShowHoverHighlight: (v) => setState(() => _hover = v),
          onShowFocusHighlight: (v) => setState(() => _hover = v),
          actions: {
            ActivateIntent: CallbackAction<ActivateIntent>(
              onInvoke: (_) {
                widget.onPressed();
                return null;
              },
            ),
          },
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: widget.onPressed,
            child: item,
          ),
        ),
      ),
    );
  }
}
