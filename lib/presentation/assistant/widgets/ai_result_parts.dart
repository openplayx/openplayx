import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../../capabilities/artwork/artwork_service.dart';
import '../../../core/capabilities/metadata_capability.dart';
import '../../library/media_tiles.dart';
import '../../library/metadata_artwork.dart';
import '../../shared/foundations/icons/app_icons.dart';
import '../../shared/foundations/tokens/app_metrics.dart';
import '../../shared/foundations/tokens/app_semantic_colors.dart';
import '../state/ai_results.dart';

/// Where a picture is missing; visible on a card in every theme.
Color aiEmptyColor(BuildContext context) =>
    ShadTheme.of(context).colorScheme.mutedForeground.withValues(alpha: 0.16);

/// Rows in one outlined card, separated by lines.
class AiPanel extends StatelessWidget {
  const AiPanel({super.key, required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final colors = ShadTheme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.card,
        borderRadius: AppMetrics.panelRadius,
        border: Border.all(color: colors.border),
      ),
      child: ClipRRect(
        borderRadius: AppMetrics.panelRadius,
        child: Material(
          type: MaterialType.transparency,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final (index, child) in children.indexed) ...[
                if (index > 0)
                  Divider(height: 1, thickness: 1, color: colors.border),
                child,
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// The still of a video, or an icon when its platform offers none.
class AiStill extends StatelessWidget {
  const AiStill({super.key, required this.page, this.artwork});
  final AiWebResult page;
  final ArtworkService? artwork;

  @override
  Widget build(BuildContext context) {
    final colors = ShadTheme.of(context).colorScheme;
    final icon = ColoredBox(
      color: aiEmptyColor(context),
      child: Center(
        child: Icon(LucideIcons.globe, size: 20, color: colors.mutedForeground),
      ),
    );
    final service = artwork, still = page.thumbnail;
    return service == null || still == null
        ? icon
        : MetadataArtwork(
            service: service,
            artwork: ArtworkDescriptor(
              id: '$still',
              type: 'thumbnail',
              remote: still,
            ),
            placeholder: icon,
          );
  }
}

class AiLength extends StatelessWidget {
  const AiLength(this.duration, {super.key});
  final Duration duration;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: AppSemanticColors.playerOverlay,
      borderRadius: BorderRadius.circular(4),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
      child: Text(
        MediaTileInfo.clock(duration.inMilliseconds),
        style: const TextStyle(
          color: AppSemanticColors.playerForeground,
          fontSize: 11,
        ),
      ),
    ),
  );
}

/// One warning inside a sheet.
class AiResultNoticeRow extends StatelessWidget {
  const AiResultNoticeRow({super.key, required this.text});
  final String text;

  @override
  Widget build(BuildContext context) => Semantics(
    liveRegion: true,
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          AppIcons.error,
          size: 18,
          color: AppSemanticColors.of(context).warning,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(text, style: ShadTheme.of(context).textTheme.small),
        ),
      ],
    ),
  );
}
