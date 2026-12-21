import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../capabilities/space/space_model.dart';
import '../../data/remote_access/social_sign_in.dart';
import '../../l10n/l10n.dart';
import '../settings/platform_login_page.dart';
import '../settings/sync_space_page.dart';
import '../shared/adaptive/page_context_scope.dart';
import '../shared/adaptive/snapshot_navigation.dart';
import '../shared/components/settings/settings_adaptive.dart';
import '../shared/foundations/theme/app_background.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({
    super.key,
    required this.space,
    required this.onContinue,
    this.onOpenFile,
    this.onAddSource,
    this.snapshotPreview = false,
    this.recovering = false,
  });

  final SpaceModel space;
  final void Function({required bool joinedSpace}) onContinue;
  final bool snapshotPreview, recovering;
  final VoidCallback? onOpenFile, onAddSource;

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  bool _busy = false;
  String? _error;

  Future<void> _run(
    Future<bool> Function() action, {
    bool joinedSpace = false,
    bool social = false,
  }) async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      if (await action() && mounted) {
        widget.onContinue(joinedSpace: joinedSpace);
      }
    } catch (error) {
      if (!mounted) return;
      final l = AppLocalizations.of(context);
      setState(() {
        _error = social
            ? platformSocialError(l, error)
            : l.syncSpaceRequestFailed;
      });
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<bool> _join() => openSyncSpaceJoin(
    context,
    widget.space,
    snapshotPreview: widget.snapshotPreview,
  );

  Future<bool> _disconnect() async {
    if (widget.snapshotPreview) return false;
    final l = AppLocalizations.of(context);
    final confirmed = await showSettingsConfirm(
      context,
      title: l.syncSpaceLeave,
      message: l.syncSpaceLeaveWarning,
      confirmLabel: l.syncSpaceLeave,
      cancelLabel: l.cancel,
      destructive: true,
    );
    if (confirmed && mounted) await widget.space.leaveSpace();
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = ShadTheme.of(context);
    return PopScope(
      canPop: !_busy,
      child: PageContextScope(
        data: const PageContextData(pageType: 'welcome'),
        child: AppBackground(
          child: Scaffold(
            backgroundColor: Colors.transparent,
            body: SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) => SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 420),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 28),
                          child: _content(l, theme),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _content(AppLocalizations l, ShadThemeData theme) {
    final recovering =
        widget.recovering &&
        (widget.snapshotPreview || widget.space.usesSpaceSession);
    final mediaFirst = Theme.of(context).platform == TargetPlatform.windows;
    return FocusTraversalGroup(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Center(
            child: Container(
              decoration: BoxDecoration(
                color: theme.colorScheme.primary,
                borderRadius: BorderRadius.circular(18),
              ),
              padding: const EdgeInsets.all(13),
              child: Icon(
                Icons.play_arrow_rounded,
                size: 34,
                color: theme.colorScheme.primaryForeground,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            recovering ? l.welcomeSyncRecoveryTitle : l.welcome,
            style: theme.textTheme.h2,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            recovering ? l.welcomeSyncRecoveryHint : l.welcomeStartDescription,
            style: theme.textTheme.muted,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 28),
          if (recovering) ...[
            ShadButton(
              key: const ValueKey('welcome-retry-sync'),
              onPressed: _busy
                  ? null
                  : () => _run(() async => true, joinedSpace: true),
              child: Text(l.welcomeSyncRecoveryAction),
            ),
            const SizedBox(height: 12),
            ShadButton.ghost(
              key: const ValueKey('welcome-disconnect-space'),
              onPressed: _busy ? null : () => _run(_disconnect),
              child: Text(l.syncSpaceLeave),
            ),
          ] else ...[
            if (mediaFirst) ...[
              if (widget.onOpenFile case final open?)
                ShadButton(
                  key: const ValueKey('welcome-open-local-file'),
                  leading: const Icon(Icons.video_file_outlined),
                  onPressed: _busy ? null : open,
                  child: Text(l.openFile),
                ),
              if (widget.onAddSource case final add?)
                ShadButton.outline(
                  key: const ValueKey('welcome-add-source'),
                  leading: const Icon(Icons.create_new_folder_outlined),
                  onPressed: _busy ? null : add,
                  child: Text(l.addSource),
                ),
              ShadButton.outline(
                key: const ValueKey('welcome-skip'),
                onPressed: _busy ? null : () => _run(() async => true),
                child: Text(l.welcomeSkip),
              ),
              const SizedBox(height: 16),
            ],
            ShadCard(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(l.welcomeAccount, style: theme.textTheme.small),
                  const SizedBox(height: 10),
                  for (final provider in SocialProvider.values.where(
                    SocialSignIn.available,
                  )) ...[
                    PlatformSocialButton(
                      key: ValueKey('welcome-${provider.name}'),
                      provider: provider,
                      onPressed: _busy || widget.snapshotPreview
                          ? null
                          : () => _run(
                              () => signInWithPlatformProvider(
                                widget.space,
                                provider,
                              ),
                              social: true,
                            ),
                    ),
                    const SizedBox(height: 8),
                  ],
                  SnapshotPageLink(
                    id: 'space-email-login',
                    open: () => openPlatformLogin(context, widget.space),
                    child: ShadButton.outline(
                      key: const ValueKey('welcome-email'),
                      leading: const Icon(Icons.mail_outline),
                      onPressed: _busy
                          ? null
                          : () => _run(
                              () => openPlatformLogin(context, widget.space),
                            ),
                      child: Text(l.welcomeEmail),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            ShadCard(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(l.syncSpaceJoinExisting, style: theme.textTheme.small),
                  const SizedBox(height: 4),
                  Text(l.welcomeJoinHint, style: theme.textTheme.muted),
                  const SizedBox(height: 10),
                  SnapshotPageLink(
                    id: 'space-join',
                    open: _join,
                    child: ShadButton.outline(
                      key: const ValueKey('welcome-join'),
                      leading: const Icon(Icons.qr_code_2),
                      onPressed: _busy
                          ? null
                          : () => _run(_join, joinedSpace: true),
                      child: Text(l.welcomeShowQr),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            if (!mediaFirst)
              ShadButton.ghost(
                key: const ValueKey('welcome-skip'),
                onPressed: _busy ? null : () => _run(() async => true),
                child: Text(l.welcomeSkip),
              ),
          ],
          if (_busy) const LinearProgressIndicator(),
          if (_error case final error?)
            Semantics(
              liveRegion: true,
              child: Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  error,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: theme.colorScheme.destructive),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
