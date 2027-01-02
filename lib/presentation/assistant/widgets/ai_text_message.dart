import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:markdown/markdown.dart' as md;
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../../shared/adaptations/tv/tv_action.dart';
import '../../shared/adaptive/app_experience.dart';
import '../../shared/foundations/icons/app_icons.dart';
import '../../shared/foundations/tokens/app_metrics.dart';
import '../../shared/components/external_link.dart';
import '../../shared/components/feedback/app_feedback.dart';
import '../../shared/components/forms/text_context_menu.dart';

class AiTextMessage extends StatelessWidget {
  const AiTextMessage({
    super.key,
    required this.text,
    required this.isUser,
    this.streaming = false,
  });
  final String text;
  final bool isUser, streaming;
  Future<void> _link(BuildContext context, String? href) async {
    final uri = Uri.tryParse(href ?? ''), l = AppLocalizations.of(context);
    if (uri == null ||
        !['https', 'http'].contains(uri.scheme) ||
        uri.host.isEmpty ||
        uri.userInfo.isNotEmpty) {
      showAppToast(context, l.aiLinkBlocked, kind: FeedbackKind.warning);
      return;
    }
    // The code already shows the whole address and opens nothing by itself.
    if (AppExperience.isTelevision(context)) {
      await showExternalLinkCode(context, uri, title: l.aiOpenExternal);
      return;
    }
    final accepted = await showShadDialog<bool>(
      context: context,
      builder: (context) => ShadDialog(
        title: Text(l.aiOpenLink),
        description: Text(uri.host),
        actions: [
          ShadButton.outline(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l.cancel),
          ),
          ShadButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l.aiOpenExternal),
          ),
        ],
      ),
    );
    if (accepted == true && context.mounted) {
      await openExternalLink(context, uri, title: l.aiOpenExternal);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context), l = AppLocalizations.of(context);
    final colors = theme.colorScheme;
    final body = theme.textTheme.p.copyWith(height: 1.55);
    // The user's turn: a soft rounded bubble on the right, like mainstream
    // chat apps. The reply: plain text across the page, no bubble.
    if (isUser) {
      return LayoutBuilder(
        builder: (context, box) => Align(
          alignment: AlignmentDirectional.centerEnd,
          child: Container(
            constraints: BoxConstraints(maxWidth: box.maxWidth * 0.8),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: colors.muted,
              borderRadius: BorderRadius.circular(20),
            ),
            child: SelectableText(
              text,
              style: body,
              contextMenuBuilder: buildTextContextMenu,
            ),
          ),
        ),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MarkdownBody(
          data: text,
          selectable: true,
          softLineBreak: true,
          styleSheet: MarkdownStyleSheet(
            p: body,
            listBullet: body,
            a: TextStyle(
              color: colors.primary,
              decoration: TextDecoration.underline,
              decorationColor: colors.primary,
            ),
            h1: theme.textTheme.h3,
            h2: theme.textTheme.h4,
            h3: theme.textTheme.large,
            code: theme.textTheme.small.copyWith(
              fontFamily: 'monospace',
              backgroundColor: colors.muted,
            ),
            blockquote: theme.textTheme.muted,
            blockquoteDecoration: BoxDecoration(
              border: Border(left: BorderSide(color: colors.border, width: 3)),
            ),
            codeblockPadding: const EdgeInsets.all(12),
            codeblockDecoration: BoxDecoration(
              color: colors.muted,
              borderRadius: AppMetrics.panelRadius,
            ),
          ),
          imageBuilder: (uri, title, alt) => Text(
            alt?.isNotEmpty == true
                ? '${l.aiRemoteImageBlocked} · $alt'
                : l.aiRemoteImageBlocked,
            style: theme.textTheme.muted,
          ),
          onTapLink: (_, href, _) => _link(context, href),
        ),
        // A remote cannot reach links inside the text.
        if (!streaming && AppExperience.isTelevision(context))
          for (final MapEntry(key: href, value: label) in _answerLinks(
            text,
          ).entries)
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TvAction(
                key: ValueKey('ai-link-$href'),
                quiet: true,
                onPressed: () => _link(context, href),
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(decoration: TextDecoration.underline),
                ),
              ),
            ),
        // Keep the footer height stable when generation finishes.
        ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 32),
          child: streaming
              ? const SizedBox.shrink()
              : Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Tooltip(
                    message: l.shadCopy,
                    child: Semantics(
                      button: true,
                      label: l.shadCopy,
                      child: ShadIconButton.ghost(
                        width: 32,
                        height: 32,
                        foregroundColor: colors.mutedForeground,
                        icon: const Icon(AppIcons.copy, size: 15),
                        onPressed: () =>
                            Clipboard.setData(ClipboardData(text: text)),
                      ),
                    ),
                  ),
                ),
        ),
      ],
    );
  }
}

/// Web links of a Markdown answer in reading order, address to label, parsed
/// the way [MarkdownBody] does.
Map<String, String> _answerLinks(String text) {
  final links = <String, String>{};
  void visit(md.Node node) {
    if (node is! md.Element) return;
    final href = node.attributes['href'];
    if (node.tag == 'a' && href != null) {
      final uri = Uri.tryParse(href);
      if (uri != null && {'http', 'https'}.contains(uri.scheme)) {
        final label = node.textContent.trim();
        links.putIfAbsent(href, () => label.isEmpty ? href : label);
      }
      return;
    }
    node.children?.forEach(visit);
  }

  md.Document(
    extensionSet: md.ExtensionSet.gitHubFlavored,
    encodeHtml: false,
  ).parse(text).forEach(visit);
  return links;
}
