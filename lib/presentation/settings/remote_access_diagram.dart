import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../l10n/l10n.dart';

/// The remote service path, with the home boundary shown explicitly.
class RemoteAccessDiagram extends StatelessWidget {
  const RemoteAccessDiagram({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = ShadTheme.of(context);
    final colors = theme.colorScheme;
    Widget node(IconData icon, String title, String hint) => Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 28, color: colors.primary),
        const SizedBox(height: 6),
        Text(title, textAlign: TextAlign.center, style: theme.textTheme.small),
        if (hint.isNotEmpty)
          Text(
            hint,
            textAlign: TextAlign.center,
            style: theme.textTheme.muted.copyWith(fontSize: 12),
          ),
      ],
    );
    Widget arrow() => Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Icon(Icons.swap_vert, size: 22, color: colors.mutedForeground),
    );
    return Semantics(
      label: l.spaceDiagramAccessible,
      child: ExcludeSemantics(
        child: Container(
          key: const ValueKey('space-remote-diagram'),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: colors.card,
            border: Border.all(color: colors.border),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              node(Icons.smartphone_outlined, l.spaceDiagramPhone, ''),
              arrow(),
              node(Icons.cloud_outlined, 'Relay', l.spaceDiagramForward),
              arrow(),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: colors.primary.withValues(alpha: .45),
                  ),
                  borderRadius: BorderRadius.circular(12),
                  color: colors.primary.withValues(alpha: .04),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.home_outlined,
                          size: 16,
                          color: colors.mutedForeground,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          l.spaceDiagramHome,
                          style: theme.textTheme.muted.copyWith(fontSize: 12),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: node(
                            Icons.hub_outlined,
                            'Connector',
                            l.spaceDiagramConnect,
                          ),
                        ),
                        Icon(
                          Icons.swap_horiz,
                          size: 22,
                          color: colors.mutedForeground,
                        ),
                        Expanded(
                          child: node(
                            Icons.dns_outlined,
                            l.spaceDiagramServices,
                            l.spaceDiagramExamples,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Text(
                l.spaceDiagramAutomatic,
                textAlign: TextAlign.center,
                style: theme.textTheme.muted.copyWith(fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
