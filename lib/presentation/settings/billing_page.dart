import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../capabilities/sources/source_manager.dart';
import '../../data/remote_access/billing_client.dart';
import '../../l10n/l10n.dart';
import '../shared/adaptive/snapshot_navigation.dart';
import 'billing_shared.dart';
import 'usage_page.dart';

class BillingPage extends StatelessWidget {
  const BillingPage({super.key, required this.sources});
  final SourceManager sources;
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return BillingFrame(
      sources: sources,
      title: l.billingTitle,
      builder: (context, client) =>
          _SubscriptionOptions(client: client, sources: sources),
    );
  }
}

class _SubscriptionOptions extends StatefulWidget {
  const _SubscriptionOptions({required this.client, required this.sources});
  final BillingClient client;
  final SourceManager sources;
  @override
  State<_SubscriptionOptions> createState() => _SubscriptionOptionsState();
}

class _SubscriptionOptionsState extends State<_SubscriptionOptions> {
  String? selectedId;
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context),
        theme = ShadTheme.of(context),
        c = widget.client,
        summary = c.summary!,
        entitlement = summary['entitlement'] as Map<Object?, Object?>?,
        currentId =
            (entitlement?['plan'] as Map<Object?, Object?>?)?['id']
                as String? ??
            'free',
        plans = (summary['plans'] as List? ?? [])
            .whereType<Map<Object?, Object?>>()
            .toList(),
        paid = plans.where((p) => p['id'] != 'free').toList(),
        free = plans.where((p) => p['id'] == 'free').firstOrNull,
        currentPlan =
            (entitlement?['plan'] as Map<Object?, Object?>?) ??
            plans.where((p) => p['id'] == currentId).firstOrNull,
        periodEnd = entitlement?['end'] as String?,
            // An App Store downgrade takes effect at renewal; the server reports it.
            nextPlan =
            entitlement?['nextPlan'] as Map<Object?, Object?>?,
        nextId = nextPlan?['id'] as String?;
    final selected =
        paid.where((p) => p['id'] == (selectedId ?? currentId)).firstOrNull ??
        paid.firstOrNull;
    final id = selected?['id'] as String?,
        source = entitlement?['source'] as String?,
        channelSubscription = ['stripe', 'apple', 'google'].contains(source),
        originalChannel =
            channelSubscription && (source == 'stripe' || source != c.provider),
        current = currentId == id,
        scheduled = nextId != null && nextId == id;
    final mapping = (summary['products'] as List? ?? [])
            .whereType<Map<Object?, Object?>>()
            .where(
              (m) =>
                  m['provider'] == (c.provider ?? 'stripe') &&
                  m['planId'] == id,
            )
            .firstOrNull,
        product = mapping == null ? null : c.productFor(mapping),
        canBuy =
            summary['purchasesEnabled'] == true &&
            mapping != null &&
            (c.provider == null || product != null);
    String? price(Map<Object?, Object?> plan) {
      if (c.provider == null)
        return 'US\$${((plan['usdCents'] as num) / 100).toStringAsFixed(2)}';
      final m = (summary['products'] as List? ?? [])
          .whereType<Map<Object?, Object?>>()
          .where(
            (m) => m['provider'] == c.provider && m['planId'] == plan['id'],
          )
          .firstOrNull;
      return m == null ? null : c.productFor(m)?.price;
    }

    // The only way into Usage: it belongs to the plan the account is on.
    void openUsage() => Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => UsagePage(sources: widget.sources),
      ),
    );
    Widget usageEntry() => SnapshotPageLink(
      id: 'billing-usage',
      open: openUsage,
      child: ShadButton.link(
        key: const ValueKey('billing-usage'),
        padding: EdgeInsets.zero,
        onPressed: openUsage,
        trailing: const Icon(Icons.chevron_right_rounded, size: 18),
        child: Text(l.usageTitle),
      ),
    );

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 560),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(l.billingIntro, style: theme.textTheme.muted),
                    const SizedBox(height: 20),
                    if (currentId != 'free' && currentPlan != null)
                      BillingPanel(
                        key: const ValueKey('billing-current-plan'),
                        accent: true,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.verified_outlined,
                                  size: 20,
                                  color: theme.colorScheme.primary,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    billingPlanName(l, currentId),
                                    style: theme.textTheme.large,
                                  ),
                                ),
                                Text(
                                  l.billingCurrentPlan,
                                  style: theme.textTheme.small.copyWith(
                                    color: theme.colorScheme.primary,
                                  ),
                                ),
                              ],
                            ),
                            if (periodEnd != null && periodEnd.isNotEmpty) ...[
                              const SizedBox(height: 12),
                              Text(
                                '${l.billingExpiry} · ${billingDate(context, periodEnd)}',
                                style: theme.textTheme.muted,
                              ),
                              if (nextId != null) ...[
                                const SizedBox(height: 6),
                                Text(
                                  key: const ValueKey('billing-next-plan'),
                                  l.billingNextPlan(
                                    billingPlanName(l, nextId),
                                    billingDate(context, periodEnd),
                                  ),
                                  style: theme.textTheme.small.copyWith(
                                    color: theme.colorScheme.primary,
                                  ),
                                ),
                              ],
                            ],
                            const SizedBox(height: 14),
                            Wrap(
                              spacing: 16,
                              runSpacing: 8,
                              children: [
                                Text(
                                  l.billingMonthlyTraffic(
                                    billingAmount(
                                      currentPlan['allowanceBytes'] as num?,
                                    ),
                                  ),
                                  style: theme.textTheme.small,
                                ),
                                Text(
                                  l.billingSpeed(
                                    '${((currentPlan['sessionBytesPerSecond'] as num) / 1e6).toStringAsFixed(0)}',
                                  ),
                                  style: theme.textTheme.small,
                                ),
                                Text(
                                  l.billingMembers(
                                    currentPlan['memberLimit'] as int,
                                  ),
                                  style: theme.textTheme.small,
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            usageEntry(),
                          ],
                        ),
                      )
                    else if (free != null)
                      BillingPanel(
                        key: const ValueKey('billing-free-plan'),
                        accent: true,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.favorite_border_rounded,
                                  size: 20,
                                  color: theme.colorScheme.primary,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    l.billingPlanFree,
                                    style: theme.textTheme.large,
                                  ),
                                ),
                                Text(
                                  l.billingCurrentPlan,
                                  style: theme.textTheme.small.copyWith(
                                    color: theme.colorScheme.primary,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Text(
                              l.billingFreeDescription,
                              style: theme.textTheme.muted,
                            ),
                            const SizedBox(height: 14),
                            Wrap(
                              spacing: 16,
                              runSpacing: 8,
                              children: [
                                Text(
                                  l.billingMonthlyTraffic(
                                    billingAmount(
                                      free['allowanceBytes'] as num?,
                                    ),
                                  ),
                                  style: theme.textTheme.small,
                                ),
                                Text(
                                  l.billingSpeed(
                                    '${((free['sessionBytesPerSecond'] as num) / 1e6).toStringAsFixed(0)}',
                                  ),
                                  style: theme.textTheme.small,
                                ),
                                Text(
                                  l.billingMembers(free['memberLimit'] as int),
                                  style: theme.textTheme.small,
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            usageEntry(),
                          ],
                        ),
                      ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            l.billingChoosePlan,
                            style: theme.textTheme.large,
                          ),
                        ),
                        Text(l.billingMonthly, style: theme.textTheme.muted),
                      ],
                    ),
                    const SizedBox(height: 12),
                    for (final plan in paid)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: _PlanOption(
                          key: ValueKey('billing-plan-${plan['id']}'),
                          title: billingPlanName(l, plan['id'] as String),
                          detail:
                              '${l.billingMembers(plan['memberLimit'] as int)} · ${l.billingMonthlyTraffic(billingAmount(plan['allowanceBytes'] as num?))}',
                          price: price(plan) ?? l.billingPricePending,
                          selected: plan['id'] == id,
                          current: plan['id'] == currentId,
                          onTap: () =>
                              setState(() => selectedId = plan['id'] as String),
                        ),
                      ),
                    if (summary['purchasesEnabled'] != true)
                      Padding(
                        padding: const EdgeInsets.only(top: 12),
                        child: Text(
                          l.billingNotConfigured,
                          style: theme.textTheme.muted,
                        ),
                      ),
                    const SizedBox(height: 12),
                    Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 12,
                      children: [
                        if (c.provider != null)
                          ShadButton.ghost(
                            onPressed: c.busy ? null : c.restore,
                            child: Text(l.billingRestore),
                          ),
                        if (channelSubscription)
                          ShadButton.ghost(
                            onPressed: c.busy ? null : c.manage,
                            child: Text(l.billingManage),
                          ),
                        ShadButton.ghost(
                          key: const ValueKey('billing-privacy-policy'),
                          onPressed: () => unawaited(
                            launchUrl(
                              _privacyUri(Localizations.localeOf(context)),
                              mode: LaunchMode.externalApplication,
                            ),
                          ),
                          child: Text(l.billingPrivacyPolicy),
                        ),
                        ShadButton.ghost(
                          key: const ValueKey('billing-terms-of-use'),
                          onPressed: () => unawaited(
                            launchUrl(
                              _termsUri,
                              mode: LaunchMode.externalApplication,
                            ),
                          ),
                          child: Text(l.billingTermsOfUse),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        if (selected != null)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 16),
            decoration: BoxDecoration(
              color: theme.colorScheme.background,
              border: Border(top: BorderSide(color: theme.colorScheme.border)),
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 560),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Text(
                            billingPlanName(l, id),
                            style: theme.textTheme.small,
                          ),
                        ),
                        Flexible(
                          child: Wrap(
                            alignment: WrapAlignment.end,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              Text(
                                price(selected) ?? l.billingPricePending,
                                style: theme.textTheme.large,
                              ),
                              if (price(selected) != null)
                                Text(
                                  ' / ${l.billingMonthly}',
                                  style: theme.textTheme.muted,
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    ShadButton(
                      key: const ValueKey('billing-subscribe'),
                      onPressed:
                          c.busy ||
                              current ||
                              scheduled ||
                              !originalChannel && !canBuy
                          ? null
                          : originalChannel
                          ? c.manage
                          : () => c.buy(id!),
                      child: Text(
                        current
                            ? l.billingCurrentPlan
                            : scheduled
                            ? l.billingScheduledPlan
                            : originalChannel
                            ? l.billingManage
                            : canBuy
                            ? l.billingBuy
                            : l.billingNotConfigured,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _PlanOption extends StatelessWidget {
  const _PlanOption({
    super.key,
    required this.title,
    required this.detail,
    required this.price,
    required this.selected,
    required this.current,
    required this.onTap,
  });
  final String title, detail, price;
  final bool selected, current;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    final t = ShadTheme.of(context),
        c = t.colorScheme,
        l = AppLocalizations.of(context);
    return Semantics(
      selected: selected,
      button: true,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: selected
                  ? c.primary.withValues(alpha: .055)
                  : c.background,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: selected ? c.primary : c.border,
                width: selected ? 1.5 : 1,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  selected
                      ? Icons.radio_button_checked_rounded
                      : Icons.radio_button_off_rounded,
                  size: 20,
                  color: selected ? c.primary : c.mutedForeground,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        current ? '$title · ${l.billingCurrentPlan}' : title,
                        style: t.textTheme.small.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        detail,
                        style: t.textTheme.muted.copyWith(fontSize: 12),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      price,
                      style: t.textTheme.small.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.end,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

final Uri _termsUri = Uri.https(
  'www.apple.com',
  '/legal/internet-services/itunes/dev/stdeula/',
);

Uri _privacyUri(Locale locale) {
  if (locale.languageCode == 'zh') {
    final traditional =
        locale.scriptCode == 'Hant' ||
        const {'TW', 'HK', 'MO'}.contains(locale.countryCode);
    return Uri.https(
      'openplayx.com',
      traditional ? '/zh-Hant/privacy/' : '/zh/privacy/',
    );
  }
  return Uri.https('openplayx.com', '/privacy/');
}
