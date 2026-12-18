import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../capabilities/sources/source_manager.dart';
import '../../capabilities/space/space_model.dart';
import '../../l10n/l10n.dart';
import 'billing_shared.dart';

class UsagePage extends StatelessWidget {
  const UsagePage({
    super.key,
    required this.sources,
    this.space,
    this.openPlans,
  });
  final SourceManager sources;
  final SpaceModel? space;
  final VoidCallback? openPlans;
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return BillingFrame(
      sources: sources,
      space: space,
      title: l.usageTitle,
      usage: true,
      builder: (context, c) {
        final t = ShadTheme.of(context),
            summary = c.summary!,
            p = summary['period'] as Map?,
            e = summary['entitlement'] as Map?,
            plan = e?['plan'] as Map?,
            count = summary['memberCount'] as num?,
            limit = plan?['memberLimit'] as int?,
            reset = (p?['end'] ?? e?['end']) as String?,
            shown = UsageDisplay.fromPeriod(p),
            used = shown.used,
            total = shown.total,
            available = shown.available;
        return SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (p == null)
                    BillingMessage(
                      icon: Icons.data_usage_rounded,
                      text: l.usageNotEnabled,
                    )
                  else
                    BillingPanel(
                      accent: true,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  l.billingAvailable,
                                  style: t.textTheme.small,
                                ),
                              ),
                              Icon(
                                Icons.data_usage_rounded,
                                size: 20,
                                color: t.colorScheme.primary,
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            shown.exhausted
                                ? l.usageExhausted
                                : l.usageAmount(
                                    billingAmount(available, l.localeName),
                                  ),
                            key: const ValueKey('usage-remaining'),
                            style: t.textTheme.h1.copyWith(
                              fontSize: 44,
                              fontWeight: FontWeight.w600,
                              letterSpacing: -1.5,
                              color: t.colorScheme.primary,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            l.usageTotal(billingAmount(total, l.localeName)),
                            style: t.textTheme.muted,
                          ),
                          const SizedBox(height: 24),
                          Semantics(
                            label: l.usageProgress(
                              billingAmount(used, l.localeName),
                              billingAmount(total, l.localeName),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: LinearProgressIndicator(
                                value: total > 0
                                    ? (used / total).clamp(0, 1).toDouble()
                                    : 0,
                                minHeight: 7,
                                color: t.colorScheme.primary,
                                backgroundColor: t.colorScheme.primary
                                    .withValues(alpha: .12),
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            l.usageUsed(billingAmount(used, l.localeName)),
                            style: t.textTheme.small,
                          ),
                          if (reset != null) ...[
                            const SizedBox(height: 12),
                            Text(
                              l.usageRenews(billingDate(context, reset)),
                              style: t.textTheme.muted,
                            ),
                          ],
                          if (shown.exhausted) ...[
                            const SizedBox(height: 12),
                            Text(
                              space?.deviceRole == 'member'
                                  ? l.billingRelayContactAdmin
                                  : l.billingQuotaExhausted,
                              style: t.textTheme.muted,
                            ),
                            if (openPlans != null && space?.spaceAdmin == true)
                              ShadButton.link(
                                onPressed: openPlans,
                                child: Text(l.usageViewPlans),
                              ),
                          ],
                        ],
                      ),
                    ),
                  const SizedBox(height: 16),
                  if (limit != null)
                    BillingPanel(
                      child: BillingMeter(
                        label: l.billingMemberCount,
                        icon: Icons.people_outline_rounded,
                        value: count == null
                            ? l.billingMembers(limit)
                            : '${count.toInt()} / $limit',
                        fraction: count == null || limit <= 0
                            ? null
                            : count / limit,
                      ),
                    ),
                  const SizedBox(height: 24),
                  Text(l.usageScope, style: t.textTheme.muted),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

/// What the user sees. Internal accounting may briefly run past the plan
/// (in-flight reservations, unsettled transfers); the platform absorbs that,
/// so the page never shows more than the plan or any pending allowance.
class UsageDisplay {
  const UsageDisplay({
    required this.total,
    required this.used,
    required this.exhausted,
  });
  factory UsageDisplay.fromPeriod(Map<Object?, Object?>? p) {
    final total = (p?['grantedBytes'] as num? ?? 0),
        rawUsed = (p?['usedBytes'] as num? ?? 0),
        serverAvailable = p?['availableBytes'] as num?;
    // Anything that would round to "0 GB" left counts as used up.
    final exhausted =
        total > 0 &&
        (rawUsed >= total - 5e6 ||
            (serverAvailable != null && serverAvailable <= 0));
    return UsageDisplay(
      total: total,
      used: exhausted ? total : rawUsed.clamp(0, total),
      exhausted: exhausted,
    );
  }
  final num total, used;
  final bool exhausted;
  num get available => total - used;
}
