import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../capabilities/sources/source_manager.dart';
import '../../capabilities/space/space_model.dart';
import '../../data/remote_access/billing_client.dart';
import '../../l10n/l10n.dart';
import '../shared/adaptive/app_page.dart';
import '../shared/adaptive/snapshot_navigation.dart';

String billingPlanName(AppLocalizations l, String? id) => switch (id) {
  'family6' => l.billingPlanFamily6,
  'family12' => l.billingPlanFamily12,
  'relay30' => l.billingPlanRelay30,
  'relay100' => l.billingPlanRelay100,
  'relay500' => l.billingPlanRelay500,
  _ => l.billingPlanFree,
};
String billingAmount(num? bytes, [String? locale]) =>
    NumberFormat('0.##', locale).format((bytes ?? 0) / 1e9);
String billingDate(BuildContext context, String value) =>
    DateFormat.MMMd(Localizations.localeOf(context).toLanguageTag())
        .format(DateTime.parse(value).toLocal());
String billingError(AppLocalizations l, String? code) => switch (code) {
  'billing_space_mismatch' ||
  'login_required' ||
  'unauthorized' => l.billingLoginRequired,
  'payments_not_enabled' || 'product_not_configured' => l.billingNotConfigured,
  'restore_before_change' => l.billingRestoreBeforeChange,
  'purchase_in_progress' => l.billingPurchaseInProgress,
  'store_unavailable' ||
  'store_products_unavailable' => l.billingStoreUnavailable,
  'manage_subscription_in_original_channel' ||
  'subscription_conflict' => l.billingOriginalChannel,
  'purchase_failed' ||
  'purchase_verification_failed' ||
  'payment_provider_unavailable' ||
  'invalid_provider_response' ||
  'invalid_payment_signature' ||
  'payment_environment_mismatch' ||
  'subscription_not_found' ||
  'invalid_transaction' ||
  'purchase_owner_unresolved' ||
  'purchase_owner_mismatch' => l.billingPurchaseFailed,
  _ => l.billingUnavailable,
};

/// Both pages share account scoping and refresh, while Usage never opens a store.
class BillingFrame extends StatefulWidget {
  const BillingFrame({
    super.key,
    required this.sources,
    required this.title,
    required this.builder,
    this.usage = false,
    this.space,
    this.trailing = const [],
  });
  final SourceManager sources;
  final String title;
  final bool usage;
  final SpaceModel? space;
  final List<Widget> trailing;
  final Widget Function(BuildContext, BillingClient) builder;
  @override
  State<BillingFrame> createState() => _BillingFrameState();
}

class _BillingFrameState extends State<BillingFrame>
    with WidgetsBindingObserver {
  BillingClient? client;
  bool loginRequired = false;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    unawaited(_open());
  }

  Future<void> _open() async {
    try {
      final remote = await widget.sources.remoteSettings;
      if (!mounted) return;
      if (snapshotTourRequested) {
        client = SnapshotBillingClient(remote.billingAccount);
        setState(() {});
        return;
      }
      final spaceAccount = remote.account;
      final spaceId = spaceAccount.syncSpaceId;
      final payer = remote.billingAccount;
      final readOnly = widget.space?.spaceAdmin == false || !payer.signedIn;
      final account = readOnly ? spaceAccount : payer;
      if (spaceId == null || !account.signedIn) {
        if (mounted) setState(() => loginRequired = true);
        return;
      }
      final next = BillingClient(
        account,
        expectedSpaceId: spaceId,
        readOnly: readOnly,
      );
      if (!mounted) {
        next.dispose();
        return;
      }
      client = next;
      next.addListener(_changed);
      await _reload();
    } catch (_) {
      if (mounted) setState(() => loginRequired = true);
    }
  }

  Future<void> _reload() => client!.load(includeStore: !widget.usage);
  void _changed() {
    if (mounted) setState(() {});
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      unawaited(client?.refresh(includeStore: !widget.usage));
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    client?.removeListener(_changed);
    client?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = client;
    return AppPage(
      title: Text(widget.title),
      pageContext: PageContextData(
        pageType: widget.usage ? 'usage' : 'billing',
      ),
      trailing: [
        ...widget.trailing,
        Tooltip(
          message: l.billingRefresh,
          child: ShadIconButton.ghost(
            icon: const Icon(Icons.refresh_rounded, size: 20),
            onPressed: c == null || c.busy
                ? null
                : () => c.refresh(includeStore: !widget.usage),
          ),
        ),
      ],
      body: loginRequired
          ? BillingMessage(
              icon: Icons.lock_outline_rounded,
              text: l.billingLoginRequired,
            )
          : c == null || c.summary == null && c.busy
          ? const Center(child: CircularProgressIndicator())
          : c.summary == null
          ? BillingMessage(
              icon: Icons.cloud_off_rounded,
              text: billingError(l, c.errorCode),
              action: ShadButton.outline(
                onPressed: _reload,
                child: Text(l.retry),
              ),
            )
          : Column(
              children: [
                BillingStatus(client: c),
                Expanded(child: widget.builder(context, c)),
              ],
            ),
    );
  }
}

class BillingStatus extends StatelessWidget {
  const BillingStatus({super.key, required this.client});
  final BillingClient client;

  @override
  Widget build(BuildContext context) {
    final c = client;
    final l = AppLocalizations.of(context);
    final colors = ShadTheme.of(context).colorScheme;
    return Column(
      children: [
        if (c.busy)
          LinearProgressIndicator(
            minHeight: 2,
            color: colors.primary,
            backgroundColor: colors.muted,
          ),
        if (c.errorCode != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
            child: Semantics(
              liveRegion: true,
              child: Text(
                billingError(l, c.errorCode),
                style: TextStyle(color: colors.destructive),
              ),
            ),
          ),
        if (c.errorCode == null && c.restoreNotice == 'nothing_to_restore')
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
            child: Semantics(
              liveRegion: true,
              child: Text(
                key: const ValueKey('billing-restore-notice'),
                l.billingRestoreNothing,
                style: TextStyle(color: colors.mutedForeground),
              ),
            ),
          ),
        if (c.errorCode == null &&
            c.restoreNotice == null &&
            (c.purchasePending || c.purchaseConfirmed))
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
            child: Semantics(
              liveRegion: true,
              child: Text(
                c.purchasePending ? l.billingProcessing : l.billingConfirmed,
                style: TextStyle(color: colors.primary),
              ),
            ),
          ),
      ],
    );
  }
}

class BillingPanel extends StatelessWidget {
  const BillingPanel({
    super.key,
    required this.child,
    this.accent = false,
    this.padding = const EdgeInsets.all(20),
  });
  final Widget child;
  final bool accent;
  final EdgeInsetsGeometry padding;
  @override
  Widget build(BuildContext context) {
    final c = ShadTheme.of(context).colorScheme;
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: accent ? c.primary.withValues(alpha: .055) : c.background,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: accent ? c.primary.withValues(alpha: .22) : c.border,
        ),
      ),
      child: child,
    );
  }
}

class BillingMessage extends StatelessWidget {
  const BillingMessage({
    super.key,
    required this.icon,
    required this.text,
    this.action,
  });
  final IconData icon;
  final String text;
  final Widget? action;
  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 32,
            color: ShadTheme.of(context).colorScheme.mutedForeground,
          ),
          const SizedBox(height: 16),
          Text(text, textAlign: TextAlign.center),
          if (action != null) ...[const SizedBox(height: 20), action!],
        ],
      ),
    ),
  );
}

class BillingMeter extends StatelessWidget {
  const BillingMeter({
    super.key,
    required this.label,
    required this.icon,
    required this.value,
    this.fraction,
  });
  final String label, value;
  final IconData icon;
  final double? fraction;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final colors = theme.colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Icon(icon, size: 17, color: colors.mutedForeground),
            const SizedBox(width: 8),
            Expanded(child: Text(label, style: theme.textTheme.small)),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                value,
                style: theme.textTheme.small.copyWith(
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.end,
              ),
            ),
          ],
        ),
        if (fraction case final fraction?) ...[
          const SizedBox(height: 8),
          ExcludeSemantics(
            child: LinearProgressIndicator(
              value: fraction.clamp(0, 1),
              minHeight: 5,
              borderRadius: BorderRadius.circular(4),
              color: colors.primary,
              backgroundColor: colors.primary.withValues(alpha: .13),
            ),
          ),
        ],
      ],
    );
  }
}

/// The screenshot tour uses a local example and never calls a payment channel.
class SnapshotBillingClient extends BillingClient {
  SnapshotBillingClient(super.account)
    : super(
        expectedSpaceId: 'snapshot-space',
        providerOverride: defaultTargetPlatform == TargetPlatform.windows
            ? 'stripe'
            : 'apple',
      ) {
    final plans = [
      for (final (id, cents, members, gb, speed) in [
        ('free', 0, 2, 2, 1),
        ('family6', 199, 6, 10, 2),
        ('family12', 399, 12, 10, 2),
        ('relay30', 799, 12, 30, 5),
        ('relay100', 1299, 12, 100, 5),
        ('relay500', 4499, 12, 500, 5),
      ])
        {
          'id': id,
          'usdCents': cents,
          'memberLimit': members,
          'allowanceBytes': gb * 1000000000,
          'sessionBytesPerSecond': speed * 1000000,
        },
    ];
    const end = '2027-01-01T00:00:00Z';
    final isStore = provider != null;
    summary = {
      'spaceId': expectedSpaceId,
      'memberCount': 3,
      'entitlement': {
        'source': provider ?? 'free',
        'plan': isStore ? plans[3] : plans.first,
        'end': end,
        'autoRenew': isStore,
      },
      'period': {
        'grantedBytes': isStore ? 30e9 : 2e9,
        'usedBytes': isStore ? 18e9 : .6e9,
        'end': end,
      },
      'plans': plans,
      'purchasesEnabled': true,
      'products': [
        for (final plan in plans.skip(1))
          {
            'provider': provider ?? 'stripe',
            'planId': plan['id'],
            'productId': plan['id'],
          },
      ],
    };
    storeProducts = [
      for (final plan in plans.skip(1))
        ProductDetails(
          id: plan['id'] as String,
          title: plan['id'] as String,
          description: '',
          price: 'US\$${((plan['usdCents'] as int) / 100).toStringAsFixed(2)}',
          rawPrice: (plan['usdCents'] as int) / 100,
          currencyCode: 'USD',
        ),
    ];
  }

  @override
  Future<void> load({bool includeStore = true}) async {}

  @override
  Future<void> buy(String planId) async {}

  @override
  Future<void> restore() async {}

  @override
  Future<void> manage() async {}
}
