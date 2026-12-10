import 'dart:async';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../capabilities/sources/source_manager.dart';
import '../../data/remote_access/billing_client.dart';
import '../../l10n/l10n.dart';
import '../shared/adaptive/app_page.dart';

String billingPlanName(AppLocalizations l, String? id) => switch (id) {
  'family6' => l.billingPlanFamily6,
  'family12' => l.billingPlanFamily12,
  'relay30' => l.billingPlanRelay30,
  'relay100' => l.billingPlanRelay100,
  'relay500' => l.billingPlanRelay500,
  _ => l.billingPlanFree,
};
String billingAmount(num? bytes) =>
    NumberFormat('0.##').format((bytes ?? 0) / 1e9);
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
    this.trailing = const [],
  });
  final SourceManager sources;
  final String title;
  final bool usage;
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
      final spaceId = remote.account.syncSpaceId,
          account = remote.billingAccount;
      if (spaceId == null || !account.signedIn) {
        if (mounted) setState(() => loginRequired = true);
        return;
      }
      final next = BillingClient(account, expectedSpaceId: spaceId);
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
    if (state == AppLifecycleState.resumed && client != null && !client!.busy)
      unawaited(_reload());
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
    final l = AppLocalizations.of(context),
        c = client,
        colors = ShadTheme.of(context).colorScheme;
    return AppPage(
      title: Text(widget.title),
      pageContext: PageContextData(
        pageType: widget.usage ? 'usage' : 'billing',
      ),
      trailing: [
        ...widget.trailing,
        if (widget.usage)
          Tooltip(
            message: l.billingRefresh,
            child: ShadIconButton.ghost(
              icon: const Icon(Icons.refresh_rounded, size: 20),
              onPressed: c == null || c.busy ? null : _reload,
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
                if (c.errorCode == null && c.restoreNotice != null)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                    child: Semantics(
                      liveRegion: true,
                      child: Text(
                        key: const ValueKey('billing-restore-notice'),
                        c.restoreNotice == 'restored'
                            ? l.billingRestoreDone
                            : l.billingRestoreNothing,
                        style: TextStyle(
                          color: c.restoreNotice == 'restored'
                              ? colors.primary
                              : colors.mutedForeground,
                        ),
                      ),
                    ),
                  ),
                Expanded(child: widget.builder(context, c)),
              ],
            ),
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
