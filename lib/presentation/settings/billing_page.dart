import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../capabilities/sources/source_manager.dart';
import '../../capabilities/space/space_model.dart';
import '../../data/remote_access/billing_client.dart';
import '../../l10n/l10n.dart';
import '../../data/remote_access/relay_subscription.dart';
import '../shared/adaptive/app_page.dart';
import '../shared/adaptive/snapshot_navigation.dart';
import '../shared/components/settings/settings_adaptive.dart';
import 'billing_shared.dart';
import 'usage_page.dart';

class BillingPage extends StatelessWidget {
  const BillingPage({
    super.key,
    required this.sources,
    this.space,
    this.fromMemberLimit = false,
  });

  final SourceManager sources;
  final SpaceModel? space;
  final bool fromMemberLimit;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return BillingFrame(
      sources: sources,
      space: space,
      title: l.billingTitle,
      builder: (context, client) {
        final billing = _BillingView(client);
        final canManage =
            !client.readOnly &&
            (client is SnapshotBillingClient || space?.spaceAdmin != false);
        final isMember = space?.deviceRole == 'member';
        void openPlans() => Navigator.of(context).push<void>(
          MaterialPageRoute(
            builder: (_) => _PlanPicker(
              client: client,
              space: client is SnapshotBillingClient ? null : space,
            ),
          ),
        );
        return _BillingScroll(
          children: [
            if (fromMemberLimit)
              _BillingNotice(
                icon: Icons.people_outline_rounded,
                text: canManage ? l.billingMemberLimit : l.billingContactAdmin,
              ),
            if (billing.currentPlan case final plan?)
              _PlanOverview(billing: billing, plan: plan),
            if (billing.usage.exhausted)
              _BillingNotice(
                icon: Icons.data_usage_rounded,
                text: canManage
                    ? l.billingQuotaExhausted
                    : l.billingRelayContactAdmin,
              ),
            if (canManage) ...[
              if (billing.paymentIssue)
                _BillingNotice(
                  icon: Icons.credit_card_off_outlined,
                  text: l.billingPaymentIssue,
                ),
              SnapshotPageLink(
                id: 'billing-plans',
                open: openPlans,
                child: ShadButton(
                  key: const ValueKey('billing-open-plans'),
                  onPressed: openPlans,
                  trailing: const Icon(Icons.chevron_right_rounded, size: 18),
                  child: Text(l.billingChoosePlan),
                ),
              ),
              _BillingLinks(billing: billing, space: space),
            ] else
              Text(
                isMember ? l.billingContactAdmin : l.billingLoginRequired,
                style: ShadTheme.of(context).textTheme.muted,
              ),
          ],
        );
      },
    );
  }
}

/// Explains a managed Relay denial without losing the media or page in progress.
Future<bool> showRelayQuotaIfNeeded(
  BuildContext context,
  Object error, {
  required SourceManager sources,
  required SpaceModel? space,
}) async {
  if (error is! RelayApiException || error.code != 'relay_quota_exhausted') {
    return false;
  }
  final l = AppLocalizations.of(context);
  final viewPlans = await showAppConfirmDialog(
    context,
    title: l.billingRelayTraffic,
    description: space?.spaceAdmin == true
        ? l.billingQuotaExhausted
        : l.billingRelayContactAdmin,
    cancelLabel: l.close,
    confirmLabel: space?.spaceAdmin == true ? l.usageViewPlans : null,
  );
  if (viewPlans && context.mounted) {
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => BillingPage(sources: sources, space: space),
      ),
    );
  }
  return true;
}

typedef _Plan = Map<Object?, Object?>;

class _BillingView {
  _BillingView(this.client)
    : summary = client.summary!,
      entitlement = client.summary!['entitlement'] as _Plan?,
      plans = (client.summary!['plans'] as List? ?? []).whereType<_Plan>(),
      mappings = (client.summary!['products'] as List? ?? [])
          .whereType<_Plan>();

  final BillingClient client;
  final Map<String, dynamic> summary;
  final _Plan? entitlement;
  final Iterable<_Plan> plans, mappings;

  String get currentId => currentPlan?['id'] as String? ?? 'free';
  _Plan? get currentPlan =>
      (entitlement?['plan'] as _Plan?) ?? plans.firstOrNull;
  String? get nextId => (entitlement?['nextPlan'] as _Plan?)?['id'] as String?;
  String? get periodEnd => entitlement?['end'] as String?;
  String? get resetDate => (summary['period'] as Map?)?['end'] as String?;
  int? get memberCount => (summary['memberCount'] as num?)?.toInt();
  String? get source => entitlement?['source'] as String?;
  bool get paymentIssue => entitlement?['paymentIssue'] == true;
  bool get differentStore =>
      client.provider != null && hasSubscription && source != client.provider;
  bool get hasSubscription =>
      const ['apple', 'google', 'stripe'].contains(source);
  bool get originalChannel =>
      hasSubscription && (source == 'stripe' || source != client.provider);
  UsageDisplay get usage =>
      UsageDisplay.fromPeriod(summary['period'] as _Plan?);

  _Plan? mappingFor(_Plan plan) => mappings
      .where(
        (mapping) =>
            mapping['provider'] == (client.provider ?? 'stripe') &&
            mapping['planId'] == plan['id'],
      )
      .firstOrNull;

  String? price(_Plan plan) {
    if (plan['id'] == 'free') return null;
    final mapping = mappingFor(plan);
    if (mapping == null) return null;
    if (client.provider != null) return client.productFor(mapping)?.price;
    final cents = plan['usdCents'] as num?;
    return cents == null ? null : 'US\$${(cents / 100).toStringAsFixed(2)}';
  }
}

class _PlanOverview extends StatelessWidget {
  const _PlanOverview({required this.billing, required this.plan});

  final _BillingView billing;
  final _Plan plan;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = ShadTheme.of(context);
    final free = billing.currentId == 'free';
    final price =
        billing.hasSubscription &&
            billing.source != (billing.client.provider ?? 'stripe')
        ? null
        : billing.price(plan);
    final usage = billing.usage;
    final hasQuota = billing.summary['period'] != null && usage.total > 0;
    final allowanceBytes = plan['allowanceBytes'];
    final hasAllowance = allowanceBytes is num && allowanceBytes > 0;
    final limit = plan['memberLimit'] as int;
    final count = billing.memberCount;
    final end = billing.periodEnd;
    final reset = billing.resetDate ?? end;
    return BillingPanel(
      key: ValueKey(free ? 'billing-free-plan' : 'billing-current-plan'),
      accent: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l.billingCurrentPlan, style: theme.textTheme.muted),
          const SizedBox(height: 4),
          Text(
            billingPlanName(l, billing.currentId),
            style: theme.textTheme.h2,
          ),
          const SizedBox(height: 4),
          if (free)
            Text(l.billingNoSubscription, style: theme.textTheme.muted)
          else if (price != null)
            Text('$price / ${l.billingMonthly}', style: theme.textTheme.small),
          const SizedBox(height: 18),
          BillingMeter(
            label: l.billingMemberCount,
            icon: Icons.people_outline_rounded,
            value: count == null ? l.billingMembers(limit) : '$count / $limit',
            fraction: count == null || limit <= 0 ? null : count / limit,
          ),
          if (hasQuota) ...[
            const SizedBox(height: 14),
            BillingMeter(
              label: l.billingRelayTraffic,
              icon: Icons.data_usage_rounded,
              value: l.billingRelayUsage(
                billingAmount(usage.used, l.localeName),
                billingAmount(usage.total, l.localeName),
              ),
              fraction: usage.used / usage.total,
            ),
            const SizedBox(height: 6),
            Text(
              usage.exhausted
                  ? l.usageExhausted
                  : l.billingRelayRemaining(
                      billingAmount(usage.available, l.localeName),
                    ),
              key: const ValueKey('billing-remaining-quota'),
              style: theme.textTheme.muted,
            ),
          ] else if (hasAllowance) ...[
            const SizedBox(height: 14),
            BillingMeter(
              label: l.billingRelayTraffic,
              icon: Icons.data_usage_rounded,
              value: l.billingMonthlyTraffic(
                billingAmount(allowanceBytes, l.localeName),
              ),
            ),
          ],
          const SizedBox(height: 6),
          Text(_speed(l, plan), style: theme.textTheme.muted),
          const SizedBox(height: 12),
          if (reset != null)
            Text(
              l.usageRenews(billingDate(context, reset)),
              style: theme.textTheme.muted,
            ),
          if (!free && end != null) ...[
            const SizedBox(height: 4),
            Text(switch (billing.entitlement?['autoRenew']) {
              true => l.billingRenewsOn(billingDate(context, end)),
              false => l.billingAccessEnds(billingDate(context, end)),
              _ => l.usageEnds(billingDate(context, end)),
            }, style: theme.textTheme.muted),
            if (billing.nextId case final nextId?)
              Text(
                key: const ValueKey('billing-next-plan'),
                l.billingNextPlan(
                  billingPlanName(l, nextId),
                  billingDate(context, end),
                ),
                style: theme.textTheme.small.copyWith(
                  color: theme.colorScheme.primary,
                ),
              ),
          ],
        ],
      ),
    );
  }
}

class _PlanPicker extends StatefulWidget {
  const _PlanPicker({required this.client, required this.space});
  final BillingClient client;
  final SpaceModel? space;

  @override
  State<_PlanPicker> createState() => _PlanPickerState();
}

class _PlanPickerState extends State<_PlanPicker> {
  late String? selectedId = widget.client is SnapshotBillingClient
      ? 'relay100'
      : null;
  bool confirming = false;

  @override
  Widget build(BuildContext context) {
    final client = widget.client;
    final l = AppLocalizations.of(context);
    final theme = ShadTheme.of(context);
    final windows = switch (Theme.of(context).platform) {
      TargetPlatform.windows ||
      TargetPlatform.macOS ||
      TargetPlatform.linux => true,
      _ => false,
    };
    return AppPage(
      title: Text(l.billingChoosePlan),
      pageContext: const PageContextData(pageType: 'billing-plans'),
      trailing: [
        if (client.provider == null)
          ListenableBuilder(
            listenable: client,
            builder: (context, _) => Tooltip(
              message: l.billingRefresh,
              child: ShadIconButton.ghost(
                icon: const Icon(Icons.refresh_rounded, size: 20),
                onPressed: client.busy ? null : client.refresh,
              ),
            ),
          ),
      ],
      body: ListenableBuilder(
        listenable: Listenable.merge([client, widget.space]),
        builder: (context, _) {
          if (client.summary == null || widget.space?.spaceAdmin == false) {
            return BillingMessage(
              icon: Icons.lock_outline_rounded,
              text: client.summary == null
                  ? l.billingLoginRequired
                  : l.billingContactAdmin,
            );
          }
          final billing = _BillingView(client);
          final selected = billing.plans
              .where((plan) => plan['id'] == selectedId)
              .firstOrNull;
          final price = selected == null || billing.differentStore
              ? null
              : billing.price(selected);
          final current = selectedId == billing.currentId;
          final scheduled = selectedId != null && selectedId == billing.nextId;
          final manage =
              billing.originalChannel ||
              selectedId == 'free' && billing.hasSubscription;
          final canBuy =
              billing.summary['purchasesEnabled'] == true &&
              price != null &&
              billing.mappingFor(selected!) != null;
          final canContinue =
              selected != null &&
              !current &&
              !scheduled &&
              (manage || canBuy) &&
              !client.busy &&
              !confirming;
          return Column(
            children: [
              BillingStatus(client: client),
              Expanded(
                child: _BillingScroll(
                  maxWidth: windows ? 1080 : 560,
                  children: [
                    Text(l.billingLocalPlayback, style: theme.textTheme.muted),
                    if (billing.differentStore)
                      Text(
                        l.billingOriginalChannel,
                        style: theme.textTheme.muted,
                      ),
                    for (final (title, plans) in [
                      (
                        l.billingPlanFree,
                        billing.plans.where((p) => p['id'] == 'free'),
                      ),
                      (
                        l.billingFamilyPlans,
                        billing.plans.where(
                          (p) => (p['id'] as String).startsWith('family'),
                        ),
                      ),
                      (
                        l.billingRelayTraffic,
                        billing.plans.where((p) {
                          final id = p['id'] as String;
                          return id != 'free' && !id.startsWith('family');
                        }),
                      ),
                    ])
                      if (plans.isNotEmpty)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            if (title != l.billingPlanFree) ...[
                              Text(title, style: theme.textTheme.large),
                              const SizedBox(height: 8),
                            ],
                            LayoutBuilder(
                              builder: (context, constraints) {
                                final columns =
                                    windows &&
                                        MediaQuery.textScalerOf(context)
                                                .scale(16) <=
                                            20
                                    ? (constraints.maxWidth / 300)
                                          .floor()
                                          .clamp(1, 3)
                                    : 1;
                                const gap = 8.0;
                                final width =
                                    (constraints.maxWidth -
                                        gap * (columns - 1)) /
                                    columns;
                                return Wrap(
                                  spacing: gap,
                                  runSpacing: gap,
                                  children: [
                                    for (final plan in plans)
                                      SizedBox(
                                        width: width,
                                        child: _PlanOption(
                                          key: ValueKey(
                                            'billing-plan-${plan['id']}',
                                          ),
                                          title: billingPlanName(
                                            l,
                                            plan['id'] as String,
                                          ),
                                          detail: _benefits(
                                            l,
                                            plan,
                                          ).join(' · '),
                                          price: billing.differentStore
                                              ? null
                                              : billing.price(plan),
                                          priceFallback: plan['id'] == 'free'
                                              ? l.billingNoSubscription
                                              : billing.differentStore
                                              ? _channelName(billing.source)
                                              : l.billingPricePending,
                                          selected: plan['id'] == selectedId,
                                          current:
                                              plan['id'] == billing.currentId,
                                          onTap: client.busy
                                              ? null
                                              : () => setState(
                                                  () => selectedId =
                                                      plan['id'] as String,
                                                ),
                                        ),
                                      ),
                                  ],
                                );
                              },
                            ),
                          ],
                        ),
                    if (billing.summary['purchasesEnabled'] != true)
                      Text(
                        l.billingNotConfigured,
                        style: theme.textTheme.muted,
                      ),
                  ],
                ),
              ),
              if (selected != null)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
                  decoration: BoxDecoration(
                    border: Border(
                      top: BorderSide(color: theme.colorScheme.border),
                    ),
                  ),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 560),
                      child: SizedBox(
                        width: double.infinity,
                        child: SnapshotPageLink(
                          id: 'billing-confirm',
                          open: client is SnapshotBillingClient && canContinue
                              ? () => _confirm(billing, selected, price, manage)
                              : null,
                          child: ShadButton(
                            key: const ValueKey('billing-subscribe'),
                            onPressed: canContinue
                                ? () =>
                                      _confirm(billing, selected, price, manage)
                                : null,
                            child: Text(
                              windows && canContinue && !manage && price != null
                                  ? '${billingPlanName(l, selectedId)} · $price / ${l.billingMonthly} · ${l.billingContinue}'
                                  : current
                                  ? l.billingCurrentPlan
                                  : scheduled
                                  ? l.billingScheduledPlan
                                  : manage
                                  ? l.billingManage
                                  : canBuy
                                  ? l.billingContinue
                                  : l.billingPricePending,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _confirm(
    _BillingView billing,
    _Plan plan,
    String? price,
    bool manage,
  ) async {
    setState(() => confirming = true);
    try {
      final l = AppLocalizations.of(context);
      final client = widget.client;
      final id = plan['id'] as String;
      final channel = _channelName(manage ? billing.source : client.provider);
      final continueLabel = manage || client.provider == null
          ? l.billingContinue
          : l.billingBuy;
      final accepted = await showShadDialog<bool>(
        context: context,
        builder: (dialogContext) => ShadDialog.alert(
          title: Text(manage ? l.billingManage : l.billingConfirmPlan),
          actions: [
            ShadButton.outline(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(l.cancel),
            ),
            if (!billing.differentStore)
              id == 'free'
                  ? ShadButton.destructive(
                      key: const ValueKey('billing-confirm-subscription'),
                      onPressed: () => Navigator.pop(dialogContext, true),
                      child: Text(continueLabel),
                    )
                  : ShadButton(
                      key: const ValueKey('billing-confirm-subscription'),
                      onPressed: () => Navigator.pop(dialogContext, true),
                      child: Text(continueLabel),
                    ),
          ],
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 360, maxHeight: 420),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    billingPlanName(l, id),
                    style: ShadTheme.of(dialogContext).textTheme.large,
                  ),
                  if (price != null) Text('$price / ${l.billingMonthly}'),
                  const SizedBox(height: 12),
                  for (final benefit in _benefits(l, plan)) Text(benefit),
                  const SizedBox(height: 16),
                  Text(l.billingChannel(channel)),
                  const SizedBox(height: 8),
                  Text(
                    id == 'free'
                        ? l.billingCancelTerms
                        : billing.hasSubscription
                        ? l.billingChangeTerms
                        : l.billingRenewalTerms,
                  ),
                  if (billing.differentStore) Text(l.billingOriginalChannel),
                  if (client.provider != null && !manage)
                    ShadButton.link(
                      onPressed: () => Navigator.pop(dialogContext, false),
                      child: Text(l.billingRestore),
                    ),
                ],
              ),
            ),
          ),
        ),
      );
      if (!mounted || widget.space?.spaceAdmin == false || client.busy) return;
      if (accepted == true) {
        if (manage) {
          await client.manage();
        } else {
          final latest = client.summary == null ? null : _BillingView(client);
          if (latest == null ||
              id == latest.currentId ||
              id == latest.nextId ||
              latest.originalChannel ||
              latest.price(plan) != price) {
            return;
          }
          await client.buy(id);
        }
      } else if (accepted == false) {
        await _restorePurchases(context, client);
      }
    } finally {
      if (mounted) setState(() => confirming = false);
    }
  }
}

Future<void> _restorePurchases(
  BuildContext context,
  BillingClient client,
) async {
  if (client.busy) return;
  await client.restore();
  if (!context.mounted ||
      ModalRoute.of(context)?.isCurrent == false ||
      client.errorCode != null ||
      client.restoreNotice != 'restored') {
    return;
  }
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(AppLocalizations.of(context).billingRestoreDone),
      behavior: SnackBarBehavior.floating,
      duration: const Duration(seconds: 4),
    ),
  );
}

Future<void> _manageSubscription(
  BuildContext context,
  _BillingView billing,
  SpaceModel? space,
) async {
  final l = AppLocalizations.of(context);
  final confirmed = await showAppConfirmDialog(
    context,
    title: l.billingManage,
    description:
        '${l.billingChannel(_channelName(billing.source))}\n\n${l.billingManageTerms}',
    cancelLabel: l.cancel,
    confirmLabel: !billing.differentStore ? l.billingContinue : null,
  );
  if (confirmed && context.mounted && space?.spaceAdmin != false) {
    await billing.client.manage();
  }
}

String _channelName(String? source) => switch (source) {
  'apple' => 'App Store',
  'google' => 'Google Play',
  _ => 'Stripe',
};

String _speed(AppLocalizations l, _Plan plan) => l.billingSpeed(
  ((plan['sessionBytesPerSecond'] as num) / 1e6).toStringAsFixed(0),
);

List<String> _benefits(AppLocalizations l, _Plan plan) => [
  l.billingMembers(plan['memberLimit'] as int),
  l.billingMonthlyTraffic(
    billingAmount(plan['allowanceBytes'] as num?, l.localeName),
  ),
  _speed(l, plan),
];

class _BillingScroll extends StatelessWidget {
  const _BillingScroll({required this.children, this.maxWidth = 560});
  final List<Widget> children;
  final double maxWidth;

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    padding: const EdgeInsets.all(20),
    child: Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Column(
          spacing: 14,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: children,
        ),
      ),
    ),
  );
}

class _BillingNotice extends StatelessWidget {
  const _BillingNotice({required this.icon, required this.text});
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) => BillingPanel(
    padding: const EdgeInsets.all(14),
    child: Row(
      children: [
        Icon(icon, size: 20),
        const SizedBox(width: 12),
        Expanded(child: Text(text)),
      ],
    ),
  );
}

class _BillingLinks extends StatelessWidget {
  const _BillingLinks({required this.billing, required this.space});
  final _BillingView billing;
  final SpaceModel? space;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final client = billing.client;
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 8,
      children: [
        if (billing.hasSubscription)
          ShadButton.link(
            onPressed: client.busy
                ? null
                : () => _manageSubscription(context, billing, space),
            child: Text(l.billingManage),
          ),
        if (client.provider != null)
          ShadButton.link(
            onPressed: client.busy
                ? null
                : () {
                    if (space?.spaceAdmin != false) {
                      unawaited(_restorePurchases(context, client));
                    }
                  },
            child: Text(l.billingRestore),
          ),
        ShadButton.link(
          key: const ValueKey('billing-privacy-policy'),
          onPressed: () => unawaited(
            launchUrl(
              _privacyUri(Localizations.localeOf(context)),
              mode: LaunchMode.externalApplication,
            ),
          ),
          child: Text(l.billingPrivacyPolicy),
        ),
        ShadButton.link(
          key: const ValueKey('billing-terms-of-use'),
          onPressed: () => unawaited(
            launchUrl(_termsUri, mode: LaunchMode.externalApplication),
          ),
          child: Text(l.billingTermsOfUse),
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
    required this.priceFallback,
    required this.selected,
    required this.current,
    required this.onTap,
  });
  final String title, detail, priceFallback;
  final String? price;
  final bool selected, current;
  final VoidCallback? onTap;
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
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          price ?? priceFallback,
                          style: t.textTheme.small.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                          textAlign: TextAlign.end,
                        ),
                        if (price != null)
                          Text(
                            l.billingMonthly,
                            style: t.textTheme.muted.copyWith(fontSize: 12),
                            textAlign: TextAlign.end,
                          ),
                      ],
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
