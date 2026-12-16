import 'package:material_ui/material_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../../shared/foundations/icons/app_icons.dart';
import '../../shared/foundations/tokens/app_semantic_colors.dart';
import '../../shared/foundations/tokens/app_spacing.dart';

/// Structured confirmation body for removing a source or file source:
/// clearly separates local data that will be cleared from remote/original
/// files that remain untouched.
class RemoveSourceConfirmBody extends StatelessWidget {
  const RemoveSourceConfirmBody({
    super.key,
    required this.clearedDetails,
    required this.keptDetails,
  });

  final List<String> clearedDetails;
  final List<String> keptDetails;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = ShadTheme.of(context);
    final colors = theme.colorScheme;
    final semantic = AppSemanticColors.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _ImpactBlock(
          key: const ValueKey('remove-source-cleared-block'),
          icon: AppIcons.delete,
          accent: colors.destructive,
          title: l.removeSourceWillClearTitle,
          items: clearedDetails,
        ),
        const SizedBox(height: AppSpacing.sm),
        _ImpactBlock(
          key: const ValueKey('remove-source-kept-block'),
          icon: AppIcons.success,
          accent: semantic.success,
          title: l.removeSourceWillKeepTitle,
          items: keptDetails,
        ),
      ],
    );
  }
}

class _ImpactBlock extends StatelessWidget {
  const _ImpactBlock({
    super.key,
    required this.icon,
    required this.accent,
    required this.title,
    required this.items,
  });

  final IconData icon;
  final Color accent;
  final String title;
  final List<String> items;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final colors = theme.colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.muted.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: colors.border),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Icon(icon, size: 16, color: accent),
                const SizedBox(width: AppSpacing.xs),
                Expanded(
                  child: Text(
                    title,
                    style: theme.textTheme.small.copyWith(
                      fontWeight: FontWeight.w600,
                      color: accent,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
            for (final (i, item) in items.indexed) ...[
              if (i > 0) const SizedBox(height: AppSpacing.xs),
              Text(item, style: theme.textTheme.muted),
            ],
          ],
        ),
      ),
    );
  }
}
