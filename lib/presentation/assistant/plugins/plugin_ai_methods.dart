import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../../assistant/plugins/tools/tool_registry.dart';
import '../../../core/models/text_model.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../shared/adaptive/app_page.dart';
import '../../shared/components/settings/settings_section.dart';
import '../../shared/foundations/icons/app_icons.dart';
import '../../shared/foundations/tokens/app_spacing.dart';
import '../state/ai_tool_labels.dart';

/// Adds the AI link when the capability has methods registered with Ask.
Widget? pluginAiMethodsPrefix({
  required String title,
  required Iterable<String> names,
  required ToolRegistry? registry,
  Widget? origin,
}) {
  final methods = [
    for (final name in names.toSet())
      if (registry?[name] case final tool?) tool.model,
  ];
  if (methods.isEmpty) return origin;
  final badge = _AiMethodsBadge(title: title, methods: methods);
  if (origin == null) return badge;
  return Wrap(
    spacing: AppSpacing.xs,
    runSpacing: AppSpacing.xs,
    crossAxisAlignment: WrapCrossAlignment.center,
    children: [origin, badge],
  );
}

class _AiMethodsBadge extends StatelessWidget {
  const _AiMethodsBadge({required this.title, required this.methods});

  final String title;
  final List<ModelTool> methods;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Tooltip(
      message: l.pluginAiMethods,
      child: ShadButton.outline(
        size: ShadButtonSize.sm,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
        onPressed: () => Navigator.of(context).push<void>(
          MaterialPageRoute(
            settings: const RouteSettings(name: 'PluginAiMethodsPage'),
            builder: (context) => AppPage(
              pageContext: const PageContextData(pageType: 'plugin_ai_methods'),
              showAssistant: false,
              title: Text(l.pluginAiMethods),
              body: SettingsListView(
                children: [
                  AiToolMethodsSection(title: title, methods: methods),
                ],
              ),
            ),
          ),
        ),
        child: const Text('AI'),
      ),
    );
  }
}

SettingsRow aiToolDetailsToggle(
  BuildContext context, {
  required Key key,
  required bool expanded,
  required VoidCallback onTap,
}) {
  final l = AppLocalizations.of(context);
  return SettingsRow(
    key: key,
    title: expanded ? l.aiToolsCollapseDetails : l.aiToolsExpandDetails,
    accent: true,
    control: Icon(expanded ? AppIcons.collapse : AppIcons.expand),
    onTap: onTap,
  );
}

/// Read-only method details shared by the settings badges and Ask's tools.
class AiToolMethodsSection extends StatefulWidget {
  const AiToolMethodsSection({
    super.key,
    required this.title,
    required this.methods,
    this.emptyLabel,
    this.collapsible = false,
  });

  final String title;
  final List<ModelTool> methods;
  final String? emptyLabel;
  final bool collapsible;

  @override
  State<AiToolMethodsSection> createState() => _AiToolMethodsSectionState();
}

class _AiToolMethodsSectionState extends State<AiToolMethodsSection> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return SettingsSection(
      title: widget.title,
      children: [
        if (widget.methods.isEmpty)
          SettingsRow(title: widget.emptyLabel ?? l.extNoTools)
        else if (widget.collapsible)
          aiToolDetailsToggle(
            context,
            key: const ValueKey('ai-tools-details-toggle'),
            expanded: _expanded,
            onTap: () => setState(() => _expanded = !_expanded),
          ),
        if (!widget.collapsible || _expanded)
          for (final method in widget.methods)
            SettingsRow(
              title: AiToolLabels.tool(context, method.name),
              description: [
                method.name,
                if (method.description.isNotEmpty) method.description,
                if (method.schema['properties'] case final Map<Object?, Object?> fields
                    when fields.isNotEmpty)
                  '${l.aiToolInput} · ${fields.keys.join(l.listSeparator)}',
              ].join('\n'),
            ),
      ],
    );
  }
}
