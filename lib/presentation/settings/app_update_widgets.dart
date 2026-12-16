import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../data/updates/app_update_service.dart';
import '../../l10n/generated/app_localizations.dart';
import '../shared/components/feedback/app_feedback.dart';
import '../shared/components/settings/settings_section.dart';

Future<void> _openRelease(BuildContext context, AppRelease release) async {
  try {
    if (await launchUrl(release.url, mode: LaunchMode.externalApplication)) {
      return;
    }
  } catch (_) {
    // Report launch failures through the same feedback as a rejected launch.
  }
  if (context.mounted) {
    showAppToast(
      context,
      AppLocalizations.of(context).updateOpenFailed,
      kind: FeedbackKind.error,
    );
  }
}

class AppUpdateReminder extends StatefulWidget {
  const AppUpdateReminder({
    super.key,
    required this.service,
    this.visible = true,
  });
  final AppUpdateService service;
  final bool visible;

  @override
  State<AppUpdateReminder> createState() => _AppUpdateReminderState();
}

class _AppUpdateReminderState extends State<AppUpdateReminder> {
  AppUpdateService get service => widget.service;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: service,
    builder: (context, _) {
      final release = service.reminder;
      if (release == null || !widget.visible) return const SizedBox.shrink();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && widget.visible) {
          unawaited(service.markReminded(release.tag));
        }
      });
      final l = AppLocalizations.of(context);
      return SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: AppAlert(
            title: l.updateAvailable(release.tag),
            action: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ShadButton(
                  onPressed: () => _openRelease(context, release),
                  child: Text(l.updateViewRelease),
                ),
                ShadButton.ghost(
                  onPressed: service.dismiss,
                  child: Text(l.updateLater),
                ),
                ShadButton.ghost(
                  onPressed: service.ignore,
                  child: Text(l.updateIgnore),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

class AppUpdateSettings extends StatefulWidget {
  const AppUpdateSettings({super.key, required this.service});
  final AppUpdateService service;

  @override
  State<AppUpdateSettings> createState() => _AppUpdateSettingsState();
}

class _AppUpdateSettingsState extends State<AppUpdateSettings> {
  UpdateCheckResult? _result;

  Future<void> _check() async {
    final result = await widget.service.check(manual: true);
    if (mounted) setState(() => _result = result);
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: widget.service,
    builder: (context, _) {
      final l = AppLocalizations.of(context);
      final service = widget.service;
      final release = service.available;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SettingsRow(
            title: l.updateAppTitle,
            description: service.checking
                ? l.updateChecking
                : switch (_result) {
                    UpdateCheckResult.failed => l.updateCheckFailed,
                    UpdateCheckResult.current => l.updateCurrent,
                    _ =>
                      release == null
                          ? l.updateNotChecked
                          : l.updateAvailable(release.tag),
                  },
            control: ShadButton.outline(
              key: const ValueKey('check-app-update'),
              onPressed: service.checking ? null : _check,
              child: Text(service.checking ? l.updateChecking : l.updateCheck),
            ),
          ),
          if (release != null)
            SettingsRow(
              title: l.updateAvailable(release.tag),
              control: ShadButton(
                onPressed: () => _openRelease(context, release),
                child: Text(l.updateViewRelease),
              ),
            ),
        ],
      );
    },
  );
}
