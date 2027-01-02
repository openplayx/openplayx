import 'package:flutter/material.dart';

import '../../shared/adaptations/tv/tv_action.dart';
import '../../shared/adaptive/app_experience.dart';
import 'player_widgets.dart';

/// One picture enhancement mode: what it does in a line below its name, and
/// [inUse] in front of that where the video gets this mode instead of the
/// chosen one. The check marks the choice alone.
class PlayerEnhancementRow extends StatelessWidget {
  const PlayerEnhancementRow({
    super.key,
    required this.label,
    required this.note,
    required this.selected,
    required this.onTap,
    this.inUse,
  });

  final String label, note;
  final String? inUse;
  final bool selected;
  final VoidCallback onTap;

  /// [PlayerStyle.remote] on the light fill of the focused television row.
  static const _inUseOnLight = Color(0xFF8A5300);

  @override
  Widget build(BuildContext context) {
    if (!AppExperience.isTelevision(context)) {
      return PlayerMenuRow(
        label: label,
        subtitle: note,
        subtitleMark: inUse,
        selected: selected,
        height: 52,
        onTap: onTap,
      );
    }
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: TvAction(
        label: label,
        selected: selected,
        onPressed: onTap,
        child: Row(
          children: [
            Expanded(
              child: Builder(
                builder: (context) {
                  // The focused row is light with dark text.
                  final color =
                      DefaultTextStyle.of(context).style.color ??
                      PlayerStyle.fg;
                  final onLight = color.computeLuminance() < 0.5;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(label, style: const TextStyle(fontSize: 20)),
                      Text.rich(
                        markedText(
                          note,
                          mark: inUse,
                          markColor: onLight
                              ? _inUseOnLight
                              : PlayerStyle.remote,
                        ),
                        style: TextStyle(
                          fontSize: 16,
                          color: color.withValues(alpha: 0.75),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            if (selected) const Icon(Icons.check),
          ],
        ),
      ),
    );
  }
}
