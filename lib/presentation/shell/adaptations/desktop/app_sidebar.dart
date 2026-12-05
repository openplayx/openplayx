import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../navigation/app_destination.dart';
import '../../../shared/foundations/tokens/app_metrics.dart';
import '../../../shared/foundations/tokens/app_spacing.dart';

class AppSidebar extends StatelessWidget {
  const AppSidebar({
    super.key,
    required this.selected,
    required this.onSelected,
    required this.compact,
  });
  final int selected;
  final ValueChanged<int> onSelected;
  final bool compact;
  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    return Container(
      width: compact ? 80 : 208,
      decoration: BoxDecoration(
        color: theme.colorScheme.card,
        border: BorderDirectional(
          end: BorderSide(color: theme.colorScheme.border),
        ),
      ),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.sm),
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
              child: Text(
                compact ? 'OPX' : 'OpenPlayX',
                textAlign: TextAlign.center,
                style: theme.textTheme.h4,
              ),
            ),
            for (final destination in AppDestination.values)
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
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

class _NavigationItem extends StatelessWidget {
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
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final label = destination.label(context);
    final content = Row(
      mainAxisAlignment: compact
          ? MainAxisAlignment.center
          : MainAxisAlignment.start,
      children: [
        Icon(destination.icon, size: 20),
        if (!compact) ...[
          const SizedBox(width: AppSpacing.md),
          Expanded(child: Text(label)),
        ],
      ],
    );
    return Semantics(
      key: ValueKey('nav-${destination.name}'),
      selected: selected,
      button: true,
      label: compact ? label : null,
      child: Tooltip(
        message: compact ? label : '',
        child: ShadButton.ghost(
          width: double.infinity,
          expands: true,
          height: AppMetrics.touchTarget,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm,
            vertical: AppSpacing.md,
          ),
          backgroundColor: selected ? theme.colorScheme.accent : null,
          foregroundColor: selected ? theme.colorScheme.accentForeground : null,
          onPressed: onPressed,
          child: content,
        ),
      ),
    );
  }
}
