import 'package:material_ui/material_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../../assistant/conversation/conversation_coordinator.dart';
import '../../../assistant/plugins/external/external_video_capabilities.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../shared/foundations/icons/app_icons.dart';
import '../state/ai_chat_part.dart';
import 'ai_disclosure.dart';
import 'ai_tool_execution_card.dart';

/// Consecutive calls share one collapsed header. Each child can then disclose
/// its own inputs and results. Confirmations are rendered outside this group.
class AiToolExecutionGroup extends StatelessWidget {
  const AiToolExecutionGroup({
    super.key,
    required this.parts,
    required this.coordinator,
    this.onOpenMedia,
    this.onCreateDownload,
    this.onAddToLibrary,
    this.videoCapabilities,
  });

  final List<AiChatPart> parts;
  final ConversationCoordinator coordinator;
  final OpenChatMedia? onOpenMedia;
  final CreateExternalDownload? onCreateDownload;
  final AddTransferToLibrary? onAddToLibrary;
  final ExternalVideoCapabilities? videoCapabilities;

  @override
  Widget build(BuildContext context) {
    Widget card(AiChatPart part) => AiToolExecutionCard(
      key: ValueKey(part.id),
      part: part,
      coordinator: coordinator,
      onOpenMedia: onOpenMedia,
      onCreateDownload: onCreateDownload,
      onAddToLibrary: onAddToLibrary,
      videoCapabilities: videoCapabilities,
    );
    final colors = ShadTheme.of(context).colorScheme;
    final active = parts.any(
      (p) => p.phase == AiToolPhase.preparing || p.phase == AiToolPhase.running,
    );
    final failed = parts.any((p) => p.phase == AiToolPhase.failed);
    return AiDisclosure(
      key: const ValueKey('tool-group-disclosure'),
      fill: true,
      active: active,
      leading: Icon(
        failed ? AppIcons.failed : AppIcons.tool,
        size: 15,
        color: failed ? colors.destructive : colors.mutedForeground,
      ),
      label: Text(
        AppLocalizations.of(context).aiToolCallsSummary(parts.length),
      ),
      body: Container(
        margin: const EdgeInsetsDirectional.only(start: 7, top: 2),
        padding: const EdgeInsetsDirectional.only(start: 14),
        decoration: BoxDecoration(
          border: BorderDirectional(start: BorderSide(color: colors.border)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: parts.map(card).toList(),
        ),
      ),
    );
  }
}
