import 'package:material_ui/material_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../../assistant/conversation/conversation_coordinator.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../state/ai_tool_labels.dart';
import 'ai_disclosure.dart';

/// A compact visual heartbeat when no tool disclosure conveys activity.
class AiActivityRow extends StatelessWidget {
  const AiActivityRow({
    super.key,
    required this.turn,
    required this.activity,
    this.tool,
    this.step = 0,
    this.updates,
  });
  final ConversationTurn turn;
  final String activity;
  final String? tool;
  final int step;
  final Listenable? updates;

  @override
  Widget build(BuildContext context) => Semantics(
    liveRegion: true,
    label: AiToolLabels.activity(context, activity, tool),
    child: Align(
      alignment: AlignmentDirectional.centerStart,
      heightFactor: 1,
      child: AiShimmer(
        enabled: activity != 'confirm',
        child: const _AiActivityBand(),
      ),
    ),
  );
}

/// Shared shape so thinking and other running states use the same sweep.
class _AiActivityBand extends StatelessWidget {
  const _AiActivityBand();

  @override
  Widget build(BuildContext context) => Container(
    width: 40,
    height: 3,
    margin: const EdgeInsets.symmetric(vertical: 7),
    decoration: BoxDecoration(
      color: ShadTheme.of(context).colorScheme.mutedForeground,
      borderRadius: BorderRadius.circular(2),
    ),
  );
}

/// While thinking, show only the same sweep as other running states.
/// The disclosure keeps reasoning available without a visible status label.
class AiReasoningBlock extends StatelessWidget {
  const AiReasoningBlock({
    super.key,
    required this.text,
    this.streaming = false,
    this.duration,
  });
  final String text;
  final bool streaming;
  final Duration? duration;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final body = text.trim();
    return AiDisclosure(
      active: streaming,
      label: streaming
          ? Semantics(
              label: AiToolLabels.activity(context, 'thinking', null),
              child: const _AiActivityBand(),
            )
          : Text(AppLocalizations.of(context).aiReasoningDetails),
      body: body.isEmpty
          ? null
          : Container(
              margin: const EdgeInsets.only(top: 2, bottom: 6),
              padding: const EdgeInsetsDirectional.only(start: 12),
              decoration: BoxDecoration(
                border: BorderDirectional(
                  start: BorderSide(color: theme.colorScheme.border, width: 2),
                ),
              ),
              child: SelectableText(
                body,
                style: theme.textTheme.muted.copyWith(height: 1.5),
              ),
            ),
    );
  }
}
