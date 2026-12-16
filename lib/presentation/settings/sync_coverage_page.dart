import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../shared/adaptive/app_page.dart';
import '../shared/adaptive/snapshot_navigation.dart';
import '../shared/components/settings/settings_section.dart';

/// What a Space syncs for each kind of media source, as a table.
///
/// With [askConsent] it is the step before the first Space action and pops
/// `true` only when the person agrees.
class SyncCoveragePage extends StatelessWidget {
  const SyncCoveragePage({super.key, this.askConsent = false});
  final bool askConsent;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context), scheme = theme.colorScheme;
    final small = theme.textTheme.bodySmall;
    Widget header(String text, {bool center = true}) => Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
      child: Text(
        text,
        textAlign: center ? TextAlign.center : TextAlign.start,
        style: small?.copyWith(
          fontWeight: FontWeight.w600,
          color: scheme.onSurfaceVariant,
        ),
      ),
    );
    Widget source(String text) => Padding(
      padding: const EdgeInsets.fromLTRB(12, 10, 6, 10),
      child: Text(text, style: theme.textTheme.bodyMedium),
    );
    // Icon above a short label keeps narrow phone columns from breaking words.
    Widget cell(String text, bool yes) => Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            yes ? Icons.check_circle : Icons.remove_circle_outline,
            size: 18,
            color: yes ? scheme.primary : scheme.onSurfaceVariant,
          ),
          const SizedBox(height: 4),
          Text(
            text,
            textAlign: TextAlign.center,
            style: small?.copyWith(
              color: yes ? scheme.onSurface : scheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
    final rows = [
      (
        l.syncCoverageNetwork,
        (l.syncCoverageAuto, true),
        (l.syncCoverageEncrypted, true),
        (l.syncCoverageSynced, true),
      ),
      (
        l.syncCoverageMediaServers,
        (l.syncCoverageAuto, true),
        (l.syncCoverageEncrypted, true),
        (l.syncCoverageSynced, true),
      ),
      (
        l.syncCoverageCloudDrives,
        (l.syncCoverageAccountFolder, true),
        (l.syncCoverageSignInEach, false),
        (l.syncCoverageSynced, true),
      ),
      (
        l.syncCoverageLocal,
        (l.syncCoverageStaysLocal, false),
        (l.syncCoverageNotSynced, false),
        (l.syncCoverageNotSynced, false),
      ),
    ];
    final divider = BorderSide(color: scheme.outlineVariant);
    return AppPage(
      title: Text(l.syncCoverageTitle),
      pageContext: const PageContextData(pageType: 'sync_coverage'),
      body: Column(
        children: [
          Expanded(
            child: SettingsListView(
              children: [
                Text(l.syncCoverageIntro),
                const SizedBox(height: 16),
                SettingsSection(
                  key: const ValueKey('sync-coverage-summary'),
                  children: [
                    SettingsRow(
                      icon: Icons.sync_outlined,
                      title: l.syncCoverageSummaryAutoTitle,
                      description: l.syncCoverageSummaryAutoBody,
                    ),
                    SettingsRow(
                      icon: Icons.login_outlined,
                      title: l.syncCoverageSummaryReloginTitle,
                      description: l.syncCoverageSummaryReloginBody,
                    ),
                    SettingsRow(
                      icon: Icons.phonelink_lock_outlined,
                      title: l.syncCoverageSummaryLocalTitle,
                      description: l.syncCoverageSummaryLocalBody,
                    ),
                  ],
                ),
                SnapshotExpansionTile(
                  key: const ValueKey('sync-coverage-details'),
                  snapshotId: 'sync-coverage-details',
                  tilePadding: EdgeInsets.zero,
                  title: Text(l.syncCoverageDetailsTitle),
                  children: [
                    const SizedBox(height: 8),
                    Container(
                      key: const ValueKey('sync-coverage-table'),
                      clipBehavior: Clip.antiAlias,
                      decoration: BoxDecoration(
                        border: Border.fromBorderSide(divider),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Table(
                        columnWidths: const {
                          0: FlexColumnWidth(1.3),
                          1: FlexColumnWidth(),
                          2: FlexColumnWidth(),
                          3: FlexColumnWidth(),
                        },
                        border: TableBorder(horizontalInside: divider),
                        defaultVerticalAlignment:
                            TableCellVerticalAlignment.middle,
                        children: [
                          TableRow(
                            decoration: BoxDecoration(
                              color: scheme.surfaceContainerHighest,
                            ),
                            children: [
                              header(l.syncCoverageSource, center: false),
                              header(l.syncCoverageConnection),
                              header(l.syncCoverageSecret),
                              header(l.syncCoverageLibrary),
                            ],
                          ),
                          for (final row in rows)
                            TableRow(
                              children: [
                                source(row.$1),
                                cell(row.$2.$1, row.$2.$2),
                                cell(row.$3.$1, row.$3.$2),
                                cell(row.$4.$1, row.$4.$2),
                              ],
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    for (final note in [
                      l.syncCoverageNoteSecrets,
                      l.syncCoverageNoteWebdav,
                      l.syncCoverageNoteHistory,
                      l.syncCoverageNoteJoin,
                      l.syncCoverageNoteDelete,
                    ])
                      Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Text(
                          '• $note',
                          style: small?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
          if (askConsent)
            DecoratedBox(
              decoration: BoxDecoration(
                color: scheme.surface,
                border: Border(top: divider),
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        key: const ValueKey('sync-coverage-cancel'),
                        onPressed: () => Navigator.pop(context, false),
                        child: Text(l.cancel),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 2,
                      child: FilledButton(
                        key: const ValueKey('sync-coverage-accept'),
                        autofocus: true,
                        onPressed: () => Navigator.pop(context, true),
                        child: Text(l.syncCoverageAccept),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
