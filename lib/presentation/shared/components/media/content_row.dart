import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../foundations/tokens/app_spacing.dart';
import '../../adaptive/app_experience.dart';
import '../../adaptations/tv/tv_action.dart';

/// A readable media/source row with a full keyboard-accessible action target.
class ContentRow extends StatelessWidget {
  const ContentRow({
    super.key,
    required this.title,
    this.subtitle,
    this.leading,
    this.trailing,
    this.onTap,
    this.onLongPress,
    this.contentPadding,
    this.dense = false,
  });
  final Widget title;
  final Widget? subtitle, leading, trailing;
  final VoidCallback? onTap;

  /// Secondary action, e.g. editing; long press (or long click on desktop).
  final VoidCallback? onLongPress;
  final EdgeInsetsGeometry? contentPadding;
  final bool dense;
  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    // A focused TvAction is filled with the foreground color and gives its
    // content a contrasting one.
    Widget text(BuildContext context, {bool inherit = false}) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DefaultTextStyle(
          style: theme.textTheme.small.copyWith(
            color: inherit
                ? DefaultTextStyle.of(context).style.color
                : theme.colorScheme.foreground,
          ),
          child: title,
        ),
        if (subtitle != null)
          Padding(
            padding: const EdgeInsets.only(top: AppSpacing.xs),
            child: DefaultTextStyle(
              style: theme.textTheme.muted.copyWith(
                color: inherit
                    ? DefaultTextStyle.of(context).style.color
                          ?.withValues(alpha: .7)
                    : theme.colorScheme.mutedForeground,
              ),
              child: subtitle!,
            ),
          ),
      ],
    );
    return Padding(
      padding:
          contentPadding ??
          const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.xs,
          ),
      child: LayoutBuilder(
        builder: (context, box) {
          final primary = AppExperience.isTelevision(context) && onTap != null
              ? TvAction(
                  onPressed: onTap,
                  // Full-width rows must not grow past the page gutters
                  // and cover neighbouring content when focused.
                  focusScale: 1,
                  quiet: true,
                  child: Row(
                    children: [
                      if (leading != null) ...[
                        leading!,
                        const SizedBox(width: 16),
                      ],
                      Expanded(
                        child: Builder(
                          builder: (context) => text(context, inherit: true),
                        ),
                      ),
                    ],
                  ),
                )
              : Semantics(
                  button: onTap != null || onLongPress != null,
                  child: Material(
                    color: theme.colorScheme.card,
                    borderRadius: theme.radius,
                    child: InkWell(
                      onTap: onTap,
                      onLongPress: onLongPress,
                      borderRadius: theme.radius,
                      hoverColor: theme.colorScheme.accent,
                      focusColor: theme.colorScheme.accent,
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(minHeight: 48),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: AppSpacing.md,
                            horizontal: AppSpacing.xs,
                          ),
                          child: Row(
                            children: [
                              if (leading != null) ...[
                                leading!,
                                const SizedBox(width: AppSpacing.md),
                              ],
                              Expanded(child: text(context)),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                );
          if (trailing == null) return primary;
          if (box.maxWidth < 360 ||
              MediaQuery.textScalerOf(context).scale(16) > 24) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                primary,
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: trailing!,
                ),
              ],
            );
          }
          return Row(
            children: [
              Expanded(child: primary),
              trailing!,
            ],
          );
        },
      ),
    );
  }
}
