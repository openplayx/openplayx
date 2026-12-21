import 'package:material_ui/material_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../../assistant/conversation/conversation_coordinator.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../state/ai_tool_labels.dart';
import 'ai_disclosure.dart';
import '../../shared/components/forms/text_context_menu.dart';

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
        child: ExcludeSemantics(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Text(
              activity == 'thinking'
                  ? AppLocalizations.of(context).aiReasoningStreaming
                  : AppLocalizations.of(context).aiActivityRunningDefault,
              style: ShadTheme.of(context).textTheme.small.copyWith(
                color: ShadTheme.of(context).colorScheme.mutedForeground,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

/// Thinking uses a light sweep across its label, like running tool titles.
/// The reasoning remains folded until the user opens the disclosure.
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
              child: ExcludeSemantics(
                child: Text(AppLocalizations.of(context).aiReasoningStreaming),
              ),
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
                contextMenuBuilder: buildTextContextMenu,
                body,
                style: theme.textTheme.muted.copyWith(height: 1.5),
              ),
            ),
    );
  }
}
