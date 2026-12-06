import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../navigation/app_destination.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../shared/foundations/icons/app_icons.dart';
import '../../../shared/foundations/tokens/app_motion.dart';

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
  });
  final int selected;
  final ValueChanged<int> onSelected;
  final bool compact;
  final VoidCallback? onSearch;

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
        child: ListView(
          padding: EdgeInsets.fromLTRB(10, windowControlsInset, 10, 12),
          children: [
            if (onSearch != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Tooltip(
                  message: AppLocalizations.of(context).searchLibrary,
                  child: InkWell(
                    key: const ValueKey('nav-search'),
                    onTap: onSearch,
                    borderRadius: BorderRadius.circular(8),
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Row(
                        children: [
                          Icon(
                            AppIcons.search,
                            size: 18,
                            color: theme.colorScheme.mutedForeground,
                          ),
                          if (!compact) ...[
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                AppLocalizations.of(context).searchLibrary,
                                style: const TextStyle(fontSize: 13.5),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            for (final destination in AppDestination.values)
              Padding(
                padding: const EdgeInsets.only(bottom: 2),
                child: _NavigationItem(
                  destination: destination,
                  selected: selected == destination.index,
                  compact: compact,
                  onPressed: () => onSelected(destination.index),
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
    required this.destination,
    required this.selected,
    required this.onPressed,
    this.compact = false,
  });
  final AppDestination destination;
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
    final label = widget.destination.label(context);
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
          Icon(widget.destination.icon, size: 18, color: colors.primary),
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
      key: ValueKey('nav-${widget.destination.name}'),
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
