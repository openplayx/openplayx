import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../capabilities/sources/source_manager.dart';
import '../../l10n/l10n.dart';
import 'billing_page.dart';
import 'billing_shared.dart';

class UsagePage extends StatelessWidget {
  const UsagePage({
    super.key,
    required this.sources,
    this.returnToSubscription = false,
  });
  final SourceManager sources;
  final bool returnToSubscription;
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return BillingFrame(
      sources: sources,
      title: l.usageTitle,
      usage: true,
      builder: (context, c) {
        final t = ShadTheme.of(context),
            summary = c.summary!,
            p = summary['period'] as Map?,
            e = summary['entitlement'] as Map?,
            plan = e?['plan'] as Map?,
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
                  Text(l.usageIntro, style: t.textTheme.muted),
                  const SizedBox(height: 24),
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
                                : '${billingAmount(available)} GB',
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
                            l.usageTotal(billingAmount(total)),
                            style: t.textTheme.muted,
                          ),
                          const SizedBox(height: 24),
                          Semantics(
                            label: l.usageProgress(
                              billingAmount(used),
                              billingAmount(total),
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
                            l.usageUsed(billingAmount(used)),
                            style: t.textTheme.small,
                          ),
                          if (e?['end'] != null) ...[
                            const SizedBox(height: 20),
                            Divider(
                              height: 1,
                              color: t.colorScheme.primary.withValues(
                                alpha: .15,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Row(
                              children: [
                                Icon(
                                  Icons.calendar_today_outlined,
                                  size: 15,
                                  color: t.colorScheme.mutedForeground,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    e?['source'] == 'free'
                                        ? l.usageRenews(
                                            billingDate(
                                              context,
                                              e!['end'] as String,
                                            ),
                                          )
                                        : l.usageEnds(
                                            billingDate(
                                              context,
                                              e!['end'] as String,
                                            ),
                                          ),
                                    style: t.textTheme.muted,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),
                  const SizedBox(height: 16),
                  BillingPanel(
                    child: Row(
                      children: [
                        Icon(
                          Icons.people_outline_rounded,
                          size: 22,
                          color: t.colorScheme.primary,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                billingPlanName(l, plan?['id'] as String?),
                                style: t.textTheme.small.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              if (plan != null) ...[
                                const SizedBox(height: 4),
                                Text(
                                  '${l.billingMembers(plan['memberLimit'] as int)} · ${l.billingSpeed('${((plan['sessionBytesPerSecond'] as num) / 1e6).toStringAsFixed(0)}')}',
                                  style: t.textTheme.muted,
                                ),
                              ],
                            ],
                          ),
                        ),
                        ShadButton.ghost(
                          onPressed: () async {
                            if (returnToSubscription) {
                              Navigator.of(context).pop();
                              return;
                            }
                            await Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => BillingPage(sources: sources),
                              ),
                            );
                            if (context.mounted)
                              await c.load(includeStore: false);
                          },
                          child: Text(l.usageViewPlans),
                        ),
                      ],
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
  factory UsageDisplay.fromPeriod(Map? p) {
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
