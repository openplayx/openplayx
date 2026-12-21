import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../shared/adaptive/snapshot_navigation.dart';
import '../shared/components/settings/settings_section.dart';
import '../shared/components/forms/text_context_menu.dart';

/// Preparation on the other device, scanning here, then explicit review.
/// Camera-less targets start with the manual alternative already open.
class PairingSetupContent extends StatelessWidget {
  const PairingSetupContent({
    super.key,
    required this.icon,
    required this.heading,
    required this.preparation,
    required this.reviewHint,
    required this.scanLabel,
    required this.controller,
    required this.validate,
    required this.onChanged,
    required this.onReview,
    required this.inputKey,
    required this.reviewKey,
    required this.scanKey,
    this.snapshotManualId,
    this.onScan,
    this.scanDisabledReason,
    this.busy = false,
    this.enabled = true,
    this.error,
  });

  final IconData icon;
  final String heading, preparation, reviewHint, scanLabel;
  final TextEditingController controller;
  final String Function(String) validate;
  final ValueChanged<String> onChanged;
  final VoidCallback onReview;
  final VoidCallback? onScan;
  final String? scanDisabledReason;
  final Key inputKey, reviewKey, scanKey;
  final String? snapshotManualId;
  final bool busy, enabled;
  final String? error;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return SettingsListView(
      children: [
        Icon(icon, size: 44, color: theme.colorScheme.primary),
        const SizedBox(height: 16),
        Text(
          heading,
          style: theme.textTheme.headlineSmall,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
        SettingsSection(
          children: [
            SettingsRow(
              title: l.pairingPrepare,
              description: preparation,
              icon: Icons.devices_outlined,
            ),
            SettingsRow(
              title: l.pairingConfirm,
              description: reviewHint,
              icon: Icons.verified_user_outlined,
            ),
          ],
        ),
        if (onScan != null) ...[
          FilledButton.icon(
            key: scanKey,
            onPressed: busy || !enabled ? null : onScan,
            icon: const Icon(Icons.qr_code_scanner),
            label: Text(scanLabel),
          ),
          const SizedBox(height: 8),
          Text(
            !enabled && scanDisabledReason != null
                ? scanDisabledReason!
                : l.pairingScanHint,
            key: !enabled && scanDisabledReason != null
                ? const ValueKey('pairing-scan-disabled-reason')
                : null,
            style: theme.textTheme.bodySmall?.copyWith(
              color: !enabled && scanDisabledReason != null
                  ? theme.colorScheme.error
                  : null,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
        ] else if (scanDisabledReason != null) ...[
          Semantics(
            liveRegion: true,
            child: Text(
              scanDisabledReason!,
              key: const ValueKey('pairing-scan-disabled-reason'),
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 16),
        ],
        SnapshotExpansionTile(
          key: const ValueKey('pairing-manual-entry'),
          snapshotId: snapshotManualId,
          initiallyExpanded: onScan == null,
          title: Text(l.pairingManual),
          leading: const Icon(Icons.keyboard_outlined),
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: ValueListenableBuilder<TextEditingValue>(
                valueListenable: controller,
                builder: (context, value, _) {
                  var valid = false;
                  try {
                    validate(value.text);
                    valid = true;
                  } on FormatException {
                    // Incomplete input stays local; no lookup until valid.
                  }
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      TextField(
                        contextMenuBuilder: buildTextContextMenu,
                        key: inputKey,
                        controller: controller,
                        enabled: !busy && enabled,
                        onChanged: onChanged,
                        onSubmitted: valid && !busy && enabled
                            ? (_) => onReview()
                            : null,
                        autocorrect: false,
                        enableSuggestions: false,
                        textCapitalization: TextCapitalization.characters,
                        decoration: InputDecoration(
                          labelText: l.syncSpaceCode,
                          helperText: l.pairingCodeHint,
                          helperMaxLines: 4,
                        ),
                      ),
                      const SizedBox(height: 16),
                      OutlinedButton.icon(
                        key: reviewKey,
                        onPressed: valid && !busy && enabled ? onReview : null,
                        icon: const Icon(Icons.arrow_forward),
                        label: Text(l.pairingReview),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
        if (busy) ...[
          const SizedBox(height: 16),
          const LinearProgressIndicator(),
          Text(l.loading),
        ],
        if (error != null) ...[
          const SizedBox(height: 16),
          Semantics(
            liveRegion: true,
            child: Text(
              error!,
              style: TextStyle(color: theme.colorScheme.error),
            ),
          ),
        ],
      ],
    );
  }
}
