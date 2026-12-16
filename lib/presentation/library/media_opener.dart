import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../capabilities/playback/playback_launcher.dart';
import '../../capabilities/sources/source_manager.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../data/remote_access/relay_subscription.dart';
import '../../capabilities/artwork/artwork_service.dart';
import '../../capabilities/library/library_service.dart';
import '../../capabilities/library/media_models.dart';
import 'media_detail_page.dart';
import '../settings/billing_page.dart';
import '../settings/diagnostics_page.dart';
import '../../capabilities/diagnostics/system_health.dart';
import '../sources/source_page.dart';

/// Opening a library item's detail page and playing one of its versions,
/// shared by the home shelves and the library poster wall.
mixin MediaOpener<T extends StatefulWidget> on State<T> {
  SourceManager get openerSources;
  LibraryService? get openerService;
  ArtworkService get openerArtwork;
  ValueChanged<SourceSelection>? get openerPlay;

  bool _resolvingResource = false;

  String resourceLabel(MediaVersion version) {
    final l = AppLocalizations.of(context);
    final service = openerService!;
    final watched = service.progressOf(version.id);
    final progress = watched == null
        ? ''
        : watched.completed
        ? l.watchedSuffix
        : l.watchedMinutes(watched.position.inMinutes);
    final source = version.ref.instanceId;
    if (source == '@local') return l.localResource(progress);
    final config = openerSources.configs
        .where((c) => c.id == source && c.enabled)
        .firstOrNull;
    if (config == null) return l.setupResource(progress);
    return '${config.displayName} · ${service.observedMissing(version.id) ? l.missingOnScan : l.verifyOnPlay}$progress';
  }

  /// Movies and plain videos open the movie page, series the episode page.
  Future<void> openDetail(dynamic media, {BuildContext? from}) async {
    await Navigator.of(from ?? context).push<void>(
      MaterialPageRoute(
        settings: const RouteSettings(name: 'MediaDetailPage'),
        builder: (_) => MediaDetailPage(
          service: openerService!,
          sources: openerSources,
          artwork: openerArtwork,
          media: media,
          play: playResource,
          playFromBeginning: (detail, version) =>
              playResource(detail, version, startFromBeginning: true),
          resourceLabel: resourceLabel,
        ),
      ),
    );
    if (mounted) setState(() {});
  }

  Future<void> playResource(
    BuildContext detail,
    MediaVersion version, {
    bool startFromBeginning = false,
  }) async {
    if (_resolvingResource) return;
    _resolvingResource = true;
    try {
      final health = SystemHealth(
        sources: openerSources,
        space: openerService?.space,
      );
      final launcher = PlaybackLauncher(openerSources);
      var attemptedAutoRetry = false;
      while (mounted && detail.mounted) {
        final partition = openerSources.partition;
        final source = openerSources.visibleConfigs
            .where((item) => item.id == version.ref.instanceId).firstOrNull;
        SourceSelection? selection;
        try {
          selection = await launcher.select(
            version.ref,
            version.name,
            startFromBeginning: startFromBeginning,
            wanted: () => mounted && detail.mounted,
          );
        } catch (error) {
          if (!mounted || !detail.mounted) return;
          final failure = HealthEvidence.fromFailure(error);
          if (!attemptedAutoRetry && failure.transient &&
              source != null && health.canCheckSource(source)) {
            attemptedAutoRetry = true;
            await Future<void>.delayed(const Duration(milliseconds: 350));
            if (!mounted || !detail.mounted || openerSources.partition != partition) return;
            final current = openerSources.visibleConfigs
                .where((item) => item.id == source.id).firstOrNull;
            if (current != null && current.revision == source.revision &&
                health.canCheckSource(current)) {
              continue;
            }
          }
          if (error is RelayApiException &&
              error.code == 'relay_quota_exhausted' &&
              await showRelayQuotaIfNeeded(
                detail,
                error,
                sources: openerSources,
                space: openerService?.space,
              )) {
            return;
          }
          if (!mounted || !detail.mounted) return;
          final l = AppLocalizations.of(detail);
          final action = await showShadDialog<String>(
            context: detail,
            builder: (dialog) => ShadDialog(
              title: Text(l.versionOpenFailed),
              actions: [
                ShadButton.ghost(
                  onPressed: () => Navigator.pop(dialog),
                  child: Text(l.cancel),
                ),
                ShadButton.outline(
                  key: const ValueKey('media-open-diagnose'),
                  onPressed: () => Navigator.pop(dialog, 'diagnose'),
                  child: Text(l.diagTitle),
                ),
                ShadButton(
                  key: const ValueKey('media-open-retry'),
                  onPressed: () => Navigator.pop(dialog, 'retry'),
                  child: Text(l.retry),
                ),
              ],
            ),
          );
          if (action == 'diagnose' && mounted && detail.mounted) {
            final retry = await Navigator.of(detail).push<bool>(
              MaterialPageRoute(
                builder: (_) => DiagnosticsPage(
                  health: health,
                  playbackFailure: failure,
                  resource: version.ref,
                  destination: (area) => area == HealthArea.sources
                      ? (_) => SourcePage(manager: openerSources, library: openerService)
                      : null,
                ),
              ),
            );
            if (retry == true) continue;
          }
          if (action == 'retry') continue;
          return;
        }
        if (selection == null) return;
        if (!mounted || !detail.mounted) {
          await selection.stream.release();
          return;
        }
        if (openerPlay != null) {
          openerPlay!(selection);
        } else {
          Navigator.pop(detail);
          Navigator.pop(context, selection);
        }
        return;
      }
    } finally {
      _resolvingResource = false;
    }
  }
}
