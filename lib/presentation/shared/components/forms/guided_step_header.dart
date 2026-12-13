import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../../../l10n/l10n.dart';

/// A short prompt and a quiet progress marker, shared by account flows.
class GuidedStepHeader extends StatelessWidget {
  const GuidedStepHeader({
    super.key,
    required this.step,
    required this.total,
    required this.title,
    required this.hint,
  });
  final int step, total;
  final String title, hint;
  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (total > 1) ...[
            Text(
              AppLocalizations.of(context).flowStep(step, total),
              style: theme.textTheme.muted,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                for (var i = 1; i <= total; i++)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: Container(
                      width: 28,
                      height: 4,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        color: i <= step
                            ? theme.colorScheme.primary
                            : theme.colorScheme.muted,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 28),
          ],
          Text(title, style: theme.textTheme.h3),
          const SizedBox(height: 10),
          Text(hint, style: theme.textTheme.muted),
        ],
      ),
    );
  }
}
