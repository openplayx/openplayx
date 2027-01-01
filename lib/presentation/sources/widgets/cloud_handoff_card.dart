import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../../l10n/l10n.dart';
import '../../shared/components/settings/settings_section.dart';
import '../../shared/foundations/icons/app_icons.dart';
import '../../shared/foundations/tokens/app_semantic_colors.dart';
import '../../shared/foundations/tokens/app_spacing.dart';
import '../controllers/cloud_handoff_controller.dart';

/// What a television shows under the drive's name while a phone signs in for
/// it. Each step has its own keys, so the remote's focus moves to the action
/// that matters next.
List<Widget> cloudHandoffRows(
  BuildContext context, {
  required CloudHandoffController handoff,
  required String service,
  required VoidCallback onJoinSpace,
}) {
  final l = AppLocalizations.of(context);
  final colors = ShadTheme.of(context).colorScheme;
  final warning = AppSemanticColors.of(context).warning;
  final step = handoff.step;
  Widget action(String title, IconData icon, VoidCallback onTap) => SettingsRow(
    key: ValueKey('cloud-handoff-action-${step.name}'),
    title: title,
    icon: icon,
    accent: true,
    autofocus: true,
    onTap: onTap,
  );
  Widget cancel({bool autofocus = false}) => SettingsRow(
    key: ValueKey('cloud-handoff-cancel-${step.name}'),
    title: l.cancel,
    icon: AppIcons.close,
    autofocus: autofocus,
    onTap: handoff.cancel,
  );
  Widget again() =>
      action(l.cloudPhoneRegenerate, AppIcons.refresh, handoff.retry);
  return switch (step) {
    CloudHandoffStep.idle => const [],
    CloudHandoffStep.needsSpace => [
      _Notice(
        icon: AppIcons.tv,
        color: colors.primary,
        title: l.cloudPhoneSpaceTitle,
        detail: l.cloudPhoneSpaceHint(service),
      ),
      action(l.cloudPhoneSpaceJoin, AppIcons.signIn, onJoinSpace),
      cancel(),
    ],
    CloudHandoffStep.preparing => [
      _Notice(
        icon: AppIcons.loading,
        color: colors.primary,
        title: l.cloudPhonePreparing,
        detail: l.cloudPhonePreparingHint,
      ),
      cancel(autofocus: true),
    ],
    CloudHandoffStep.waiting => [
      _ScanGuide(handoff: handoff, service: service),
      cancel(autofocus: true),
    ],
    CloudHandoffStep.scanned => [
      _Notice(
        icon: AppIcons.phone,
        color: colors.primary,
        title: l.cloudPhoneConnected,
        safetyCode: handoff.request?.safetyCode,
        detail: l.cloudPhoneConnectedHint(service),
      ),
      cancel(autofocus: true),
    ],
    CloudHandoffStep.expired => [
      _Notice(
        icon: AppIcons.clock,
        color: warning,
        title: l.cloudPhoneExpired,
        detail: l.cloudPhoneExpiredHint,
      ),
      again(),
      cancel(),
    ],
    CloudHandoffStep.rejected => [
      _Notice(
        icon: AppIcons.warning,
        color: warning,
        title: l.cloudPhoneRejected,
        detail: l.cloudPhoneRejectedHint,
      ),
      again(),
      cancel(),
    ],
    CloudHandoffStep.failed => [
      _Notice(
        icon: AppIcons.warning,
        color: colors.destructive,
        title: l.cloudPhoneFailed,
        detail: l.cloudPhoneFailedHint,
      ),
      action(l.retry, AppIcons.refresh, handoff.retry),
      cancel(),
    ],
  };
}

class _Notice extends StatelessWidget {
  const _Notice({
    required this.icon,
    required this.color,
    required this.title,
    required this.detail,
    this.safetyCode,
  });
  final IconData icon;
  final Color color;
  final String title, detail;
  final String? safetyCode;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = ShadTheme.of(context);
    return Semantics(
      liveRegion: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
        child: Column(
          spacing: AppSpacing.sm,
          children: [
            Icon(icon, size: 40, color: color),
            Text(
              title,
              textAlign: TextAlign.center,
              style: theme.textTheme.large.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            if (safetyCode case final code?)
              Text(
                l.syncSpaceSafetyCode(code),
                key: const ValueKey('cloud-handoff-safety-code'),
                textAlign: TextAlign.center,
                style: theme.textTheme.h3,
              ),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Text(
                detail,
                textAlign: TextAlign.center,
                style: theme.textTheme.muted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ScanGuide extends StatelessWidget {
  const _ScanGuide({required this.handoff, required this.service});
  final CloudHandoffController handoff;
  final String service;

  static String _clock(Duration left) {
    final seconds = (left.inMilliseconds + 999) ~/ 1000;
    return '${'${seconds ~/ 60}'.padLeft(2, '0')}:'
        '${'${seconds % 60}'.padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = ShadTheme.of(context);
    final request = handoff.request;
    if (request == null) return const SizedBox.shrink();
    final body = theme.textTheme.p.copyWith(height: 1.4);
    final code = request.code;
    final steps = [
      l.cloudPhoneStepOpen,
      l.cloudPhoneStepScan,
      l.cloudPhoneStepSignIn(service),
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Row(
        spacing: AppSpacing.xl,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: QrImageView(
                key: const ValueKey('cloud-handoff-qr'),
                data: request.qr,
                size: 184,
                semanticsLabel: l.cloudPhoneTitle,
              ),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.sm,
              children: [
                Text(
                  l.cloudPhoneTitle,
                  style: theme.textTheme.large.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                for (final (index, step) in steps.indexed)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: AppSpacing.sm,
                    children: [
                      Text(
                        '${index + 1}',
                        style: body.copyWith(
                          color: theme.colorScheme.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Expanded(child: Text(step, style: body)),
                    ],
                  ),
                Text(l.cloudPhoneCodeHint, style: theme.textTheme.muted),
                Text(
                  '${code.substring(0, 5)} ${code.substring(5)}',
                  key: const ValueKey('cloud-handoff-code'),
                  textDirection: TextDirection.ltr,
                  style: theme.textTheme.h3.copyWith(
                    letterSpacing: 2,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  l.syncSpaceSafetyCode(request.safetyCode),
                  key: const ValueKey('cloud-handoff-safety-code'),
                  style: theme.textTheme.large,
                ),
                Text(
                  l.cloudPhoneExpiresIn(_clock(handoff.remaining)),
                  key: const ValueKey('cloud-handoff-expires'),
                  style: theme.textTheme.muted,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
