import 'package:flutter/material.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../../shared/adaptations/tv/tv_action.dart';
import 'player_notice.dart';

/// Says that the device is too slow for the video and offers an easier
/// version when there is one.
class PlayerStrainNotice extends StatelessWidget {
  const PlayerStrainNotice({
    super.key,
    required this.television,
    required this.onDismiss,
    this.onSwitch,
    this.lines,
    this.focusNode,
  });

  final bool television;
  final VoidCallback onDismiss;

  /// Plays the easier version; null when there is none.
  final VoidCallback? onSwitch;

  /// Lines of the easier version, when known.
  final int? lines;

  /// Of the button that switches. The notice never requests it.
  final FocusNode? focusNode;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final lines = this.lines;
    final label = Text(
      lines == null ? l.plTooSlowSwitchLighter : l.plTooSlowSwitch('${lines}p'),
      style: television ? const TextStyle(fontSize: 20) : null,
    );
    return PlayerNotice(
      television: television,
      text: l.plTooSlow,
      actions: [
        if (television && onSwitch != null)
          TvAction(
            key: const Key('player-strain-switch'),
            focusNode: focusNode,
            onPressed: onSwitch,
            child: label,
          )
        else if (!television) ...[
          if (onSwitch != null)
            TextButton(
              key: const Key('player-strain-switch'),
              focusNode: focusNode,
              onPressed: onSwitch,
              child: label,
            ),
          TextButton(
            key: const Key('player-strain-dismiss'),
            onPressed: onDismiss,
            child: Text(l.plTooSlowDismiss),
          ),
        ],
      ],
    );
  }
}
