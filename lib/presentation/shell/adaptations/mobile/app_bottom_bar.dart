import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../navigation/app_destination.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../shared/foundations/icons/app_icons.dart';
import '../../../shared/components/surfaces/glass.dart';
import '../../../shared/foundations/tokens/app_spacing.dart';

/// Floating capsule tab bar for phones (the sidebar takes over at 600pt+).
/// Metrics follow the reference design: 16pt side margins, a 60pt frosted
/// capsule, a separate search circle, and a 4pt-inset pill
/// marking the selected tab.
class AppBottomBar extends StatelessWidget {
  const AppBottomBar({
    super.key,
    required this.selected,
    required this.onSelected,
    this.onSearch,
  });
  final int selected;
  final ValueChanged<int> onSelected;
  final VoidCallback? onSearch;

  static const _margin = 16.0;
  static const _inset = 4.0;
  static const _height = 60.0;
  static const _label = 10.0;

  @override
  Widget build(BuildContext context) {
    final colors = ShadTheme.of(context).colorScheme;
    final dark = ShadTheme.of(context).brightness == Brightness.dark;
    final safe = MediaQuery.viewPaddingOf(context).bottom;
    final scale = MediaQuery.textScalerOf(context);
    // Grow with larger text so labels never clip.
    final height = _height + (scale.scale(_label) - _label) * 1.4;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        _margin,
        AppSpacing.sm,
        _margin,
        safe > 0 ? (safe - 12).clamp(12, double.infinity) : 12,
      ),
      child: Row(
        children: [
          Expanded(
            child: DecoratedBox(
              decoration: ShapeDecoration(
                shape: const StadiumBorder(),
                shadows: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: dark ? 0.4 : 0.12),
                    blurRadius: 24,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: ClipPath(
                clipper: const ShapeBorderClipper(shape: StadiumBorder()),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
                  child: Container(
                    height: height,
                    padding: const EdgeInsets.all(_inset),
                    decoration: ShapeDecoration(
                      // Let the blurred artwork supply the glass's colour.
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          colors.card.withValues(alpha: .92),
                          colors.card.withValues(alpha: .82),
                        ],
                      ),
                      shape: StadiumBorder(
                        side: BorderSide(color: colors.border, width: 1),
                      ),
                    ),
                    child: Row(
                      children: [
                        for (final destination in AppDestination.values)
                          Expanded(
                            child: _BottomItem(
                              destination: destination,
                              selected: selected == destination.index,
                              onPressed: () => onSelected(destination.index),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          if (onSearch != null) ...[
            const SizedBox(width: 10),
            GlassIconButton(
              key: const ValueKey('nav-search'),
              icon: AppIcons.search,
              size: height,
              iconSize: 22,
              onMedia: false,
              tooltip: AppLocalizations.of(context).searchLibrary,
              onPressed: onSearch,
            ),
          ],
        ],
      ),
    );
  }
}

class _BottomItem extends StatelessWidget {
  const _BottomItem({
    required this.destination,
    required this.selected,
    required this.onPressed,
  });
  final AppDestination destination;
  final bool selected;
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {
    final colors = ShadTheme.of(context).colorScheme;
    return Semantics(
      key: ValueKey('nav-${destination.name}'),
      selected: selected,
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onPressed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          decoration: ShapeDecoration(
            shape: const StadiumBorder(),
            // A neutral fill marks the current tab, as in the iPhone TV app;
            // the accent colour stays for actions.
            color: selected
                ? colors.foreground.withValues(alpha: 0.12)
                : colors.foreground.withValues(alpha: 0),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                destination.icon,
                size: 24,
                color: selected ? colors.foreground : colors.mutedForeground,
              ),
              const SizedBox(height: 3),
              Text(
                destination.label(context),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: AppBottomBar._label,
                  height: 1.2,
                  fontWeight: FontWeight.w600,
                  color: selected ? colors.foreground : colors.mutedForeground,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
