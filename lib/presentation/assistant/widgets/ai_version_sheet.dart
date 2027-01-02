import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../../capabilities/library/media_models.dart';
import '../../../core/format/byte_size.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../library/state/detail_summary.dart';
import '../../shared/adaptive/app_experience.dart';
import '../../shared/components/settings/settings_adaptive.dart';
import '../../shared/foundations/icons/app_icons.dart';
import '../../shared/foundations/tokens/app_metrics.dart';

/// The version to play, and whether to ignore how far it was watched.
typedef AiVersionChoice = ({MediaVersion version, bool fromBeginning});

/// Lists the versions of a title, each with its own progress: from the bottom
/// on phones, as a dialog elsewhere.
Future<AiVersionChoice?> showAiVersionSheet(
  BuildContext context, {
  required String title,
  required List<MediaVersion> versions,
  required WatchProgress? Function(MediaVersion version) progressOf,
}) {
  final body = AiVersionList(versions: versions, progressOf: progressOf);
  if (!isCompactSettings(context)) {
    return showShadDialog<AiVersionChoice>(
      context: context,
      builder: (context) => ShadDialog(
        title: Text(title, maxLines: 2, overflow: TextOverflow.ellipsis),
        scrollable: true,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Material(type: MaterialType.transparency, child: body),
        ),
      ),
    );
  }
  return showModalBottomSheet<AiVersionChoice>(
    context: context,
    useSafeArea: true,
    isScrollControlled: true,
    showDragHandle: true,
    backgroundColor: ShadTheme.of(context).colorScheme.card,
    builder: (context) => SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: ShadTheme.of(context).textTheme.large,
            ),
            const SizedBox(height: 12),
            body,
          ],
        ),
      ),
    ),
  );
}

class AiVersionList extends StatelessWidget {
  const AiVersionList({
    super.key,
    required this.versions,
    required this.progressOf,
  });

  final List<MediaVersion> versions;
  final WatchProgress? Function(MediaVersion version) progressOf;

  /// "1080p · MKV" when that tells the versions apart, else the file name.
  static String label(MediaVersion version, List<MediaVersion> versions) {
    String? short(MediaVersion v) {
      final quality = DetailSummary.qualityOf(v.name);
      final type = RegExp(r'\.([A-Za-z0-9]{2,4})$')
          .firstMatch(v.name)
          ?.group(1);
      return quality == null
          ? null
          : [quality, ?type?.toUpperCase()].join(' · ');
    }

    final own = short(version);
    final unique =
        own != null && versions.where((v) => short(v) == own).length == 1;
    return unique ? own : version.name;
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context), theme = ShadTheme.of(context);
    final colors = theme.colorScheme;
    void choose(MediaVersion version, {bool fromBeginning = false}) =>
        Navigator.pop(context, (
          version: version,
          fromBeginning: fromBeginning,
        ));

    String detail(MediaVersion version) {
      final p = progressOf(version), size = version.size;
      return [
        if (p == null || !p.completed && !p.inProgress)
          l.libraryBrowseUnwatched
        else if (p.completed)
          l.watched
        else
          l.aiVersionProgress(
            p.position.inMinutes,
            (p.duration.inSeconds / 60).ceil(),
          ),
        if (size != null) formatBytes(size, locale: l.localeName),
      ].join(' · ');
    }

    // What was watched last comes first; the others keep their order.
    final started =
        [
          for (final v in this.versions)
            if (progressOf(v)?.inProgress ?? false) v,
        ]..sort(
          (a, b) =>
              progressOf(b)!.updatedAt.compareTo(progressOf(a)!.updatedAt),
        );
    final versions = [
      ...started,
      for (final v in this.versions)
        if (!started.contains(v)) v,
    ];
    final television = AppExperience.isTelevision(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: AppMetrics.panelRadius,
            border: Border.all(color: colors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final (index, version) in versions.indexed) ...[
                if (index > 0)
                  Divider(height: 1, thickness: 1, color: colors.border),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              label(version, versions),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.small,
                            ),
                            const SizedBox(height: 2),
                            Text(detail(version), style: theme.textTheme.muted),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      if (progressOf(version)?.inProgress ?? false)
                        ShadButton(
                          key: ValueKey('ai-version-$index'),
                          autofocus: television && index == 0,
                          leading: const Icon(AppIcons.play, size: 16),
                          onPressed: () => choose(version),
                          child: Text(l.detailResume),
                        )
                      else
                        ShadButton.outline(
                          key: ValueKey('ai-version-$index'),
                          autofocus: television && index == 0,
                          leading: const Icon(AppIcons.play, size: 16),
                          onPressed: () => choose(version),
                          child: Text(l.play),
                        ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
        if (started.firstOrNull case final version?) ...[
          const SizedBox(height: 12),
          ShadButton.outline(
            key: const ValueKey('ai-version-from-beginning'),
            onPressed: () => choose(version, fromBeginning: true),
            child: Flexible(
              child: Text(
                '${l.detailPlayFromBeginning} · ${label(version, versions)}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
