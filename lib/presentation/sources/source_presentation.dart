import 'package:flutter/widgets.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../data/configuration/source_credential_broker.dart';
import '../../capabilities/sources/source_manager.dart';
import '../../l10n/generated/app_localizations.dart';
import '../shared/foundations/icons/app_icons.dart';
import '../shared/foundations/tokens/app_semantic_colors.dart';

enum SourceStatusKind { ready, awaitingVerification, offline, disabled }

/// Host-owned status translations; source services stay independent of Widgets.
abstract final class SourcePresentation {
  static SourceStatusKind statusKind(
    SourceApplicationStatus application,
    SourceAuthorization authorization, {
    String? discoveredStatus,
    bool? localPath,
  }) {
    if (discoveredStatus == 'removed') return SourceStatusKind.offline;
    if (discoveredStatus == 'disabled' ||
        application == SourceApplicationStatus.disabled) {
      return SourceStatusKind.disabled;
    }
    if (needsAttention(application, authorization)) {
      return SourceStatusKind.offline;
    }
    if (localPath != null || application == SourceApplicationStatus.ready) {
      return SourceStatusKind.ready;
    }
    return SourceStatusKind.awaitingVerification;
  }

  static IconData statusIcon(SourceStatusKind kind) => switch (kind) {
    SourceStatusKind.ready => AppIcons.success,
    SourceStatusKind.awaitingVerification => AppIcons.clock,
    SourceStatusKind.offline => AppIcons.error,
    SourceStatusKind.disabled => AppIcons.pause,
  };

  static Color statusColor(BuildContext context, SourceStatusKind kind) {
    final colors = ShadTheme.of(context).colorScheme;
    final semantic = AppSemanticColors.of(context);
    return switch (kind) {
      SourceStatusKind.ready => semantic.success,
      SourceStatusKind.awaitingVerification => semantic.warning,
      SourceStatusKind.offline => colors.destructive,
      SourceStatusKind.disabled => colors.mutedForeground,
    };
  }

  static bool needsAttention(
    SourceApplicationStatus application,
    SourceAuthorization authorization,
  ) =>
      application != SourceApplicationStatus.disabled &&
      (application == SourceApplicationStatus.failed ||
          const {
            SourceAuthorization.missing,
            SourceAuthorization.expiring,
            SourceAuthorization.expired,
            SourceAuthorization.rejected,
          }.contains(authorization));

  /// Saved credentials alone must never be presented as a live connection.
  static String summary(
    AppLocalizations l,
    SourceApplicationStatus status,
    SourceAuthorization authorization,
  ) {
    if (status == SourceApplicationStatus.disabled) return l.disabled;
    if (needsAttention(status, authorization)) {
      return status == SourceApplicationStatus.failed
          ? l.sourceConnectionFailed
          : credential(l, authorization);
    }
    return status == SourceApplicationStatus.ready
        ? l.sourceReady
        : l.sourceAwaitingVerification;
  }

  static String application(
    AppLocalizations l,
    SourceApplicationStatus status,
  ) => switch (status) {
    SourceApplicationStatus.disabled => l.disabled,
    SourceApplicationStatus.ready => l.sourceReady,
    SourceApplicationStatus.failed => l.sourceConnectionFailed,
    SourceApplicationStatus.initialized => l.sourceInitialized,
    SourceApplicationStatus.saved => l.sourceSaved,
  };
  static String credential(AppLocalizations l, SourceAuthorization status) =>
      switch (status) {
        SourceAuthorization.notRequired => l.credentialsNotRequired,
        SourceAuthorization.missing => l.credentialsMissing,
        SourceAuthorization.configured => l.credentialsUnverified,
        SourceAuthorization.expiring => l.credentialsExpiring,
        SourceAuthorization.expired => l.credentialsExpired,
        SourceAuthorization.rejected => l.credentialsRejected,
        SourceAuthorization.verified => l.credentialsVerified,
      };
}
