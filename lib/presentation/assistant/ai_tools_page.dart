import 'package:flutter/material.dart';

import '../../assistant/plugins/external/external_service_registry.dart';
import '../../assistant/plugins/external/external_tools.dart';
import '../../assistant/plugins/external/official_provider.dart';
import '../../assistant/plugins/plugin_catalog.dart';
import '../../core/models/text_model.dart';
import '../../l10n/generated/app_localizations.dart';
import '../shared/adaptive/app_page.dart';
import '../shared/components/settings/settings_section.dart';
import 'plugins/plugin_ai_methods.dart';
import 'plugins/plugin_management_page.dart';

class AiToolsPage extends StatelessWidget {
  const AiToolsPage({
    super.key,
    required this.catalog,
    required this.external,
    required this.openPlugin,
    required this.openLibrarySearch,
    required this.openSources,
  });

  final PluginCatalog catalog;
  final ExternalTools external;
  final Widget Function(PluginGroup) openPlugin;
  final ValueChanged<BuildContext> openLibrarySearch;
  final ValueChanged<BuildContext> openSources;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return AppPage(
      pageContext: const PageContextData(pageType: 'ai_tools'),
      showAssistant: false,
      title: Text(l.aiTools),
      body: StreamBuilder<void>(
        stream: external.services.changes.stream,
        builder: (context, _) {
          final registry = external.services;
          final search = registry.get(registry.webSearchMode.serviceId);
          final customPlugins = registry.services.where(
            (service) =>
                service.id != WebSearchMode.cloudServiceId &&
                OfficialProvider.forService(service.id) == null,
          );
          final mediaCapabilities =
              catalog['media.ffmpeg']?.capabilities ?? const [];
          return SettingsListView(
            children: [
              SettingsSection(
                title: l.pluginMetadataLookup,
                children: [
                  _row(
                    context,
                    title: l.aiToolsTvLookup,
                    description: l.extOfficialTvmaze,
                    names: external.registeredNames(OfficialProvider.tvmaze.id),
                    settings: PluginGroup.metadataLookup,
                  ),
                  _row(
                    context,
                    title: l.aiToolsAnimeLookup,
                    description: l.extOfficialAnilist,
                    names: external.registeredNames(
                      OfficialProvider.anilist.id,
                    ),
                    settings: PluginGroup.metadataLookup,
                  ),
                ],
              ),
              SettingsSection(
                title: l.pluginWebExploration,
                children: [
                  _row(
                    context,
                    title: l.webSearchPresetName,
                    description: search?.displayName == l.webSearchPresetName
                        ? null
                        : search?.displayName,
                    names: search == null
                        ? const []
                        : external.registeredNames(search.id),
                    settings: PluginGroup.web,
                  ),
                  if (external.registry['web_fetch'] != null)
                    _row(
                      context,
                      title: l.aiToolWebFetch,
                      names: const ['web_fetch'],
                    ),
                ],
              ),
              if (mediaCapabilities.isNotEmpty)
                SettingsSection(
                  title: l.pluginMediaProcessing,
                  children: [
                    for (final capability in mediaCapabilities)
                      _row(
                        context,
                        title: capability.label,
                        description: capability.description,
                        names: capability.aiToolNames,
                        settings: PluginGroup.mediaProcessing,
                      ),
                  ],
                ),
              SettingsSection(
                title: l.aiToolsLibrary,
                children: [
                  _row(
                    context,
                    title: l.aiToolSearchMedia,
                    names: const ['library_query', 'search_media', 'media_get'],
                    open: openLibrarySearch,
                  ),
                  _row(
                    context,
                    title: l.aiToolSourceBrowse,
                    names: const [
                      'source_list',
                      'source_browse',
                      'playback_open',
                    ],
                    open: openSources,
                    settings: PluginGroup.sources,
                  ),
                  if (external.registry['playback_get'] != null)
                    _row(
                      context,
                      title: l.plMenuPlayback,
                      names: const [
                        'playback_get',
                        'playback_pause',
                        'playback_resume',
                        'playback_stop',
                        'playback_seek',
                        'playback_set_speed',
                        'playback_set_volume',
                        'playback_set_subtitle',
                      ],
                    ),
                ],
              ),
              if (customPlugins.isNotEmpty)
                SettingsSection(
                  title: l.pluginCustomPlugins,
                  children: [
                    for (final service in customPlugins)
                      _row(
                        context,
                        title: service.displayName,
                        description: service.label == service.displayName
                            ? null
                            : service.label,
                        names: external.registeredNames(service.id),
                        settings: PluginGroup.mcp,
                      ),
                  ],
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _row(
    BuildContext context, {
    required String title,
    String? description,
    required Iterable<String> names,
    PluginGroup? settings,
    ValueChanged<BuildContext>? open,
  }) {
    final methods = [
      for (final name in names.toSet())
        if (external.registry[name] case final tool?) tool.model,
    ];
    return SettingsRow(
      title: title,
      description: description,
      chevron: true,
      onTap: () =>
          _showTool(context, title, description, methods, settings, open),
    );
  }

  Future<void> _showTool(
    BuildContext context,
    String title,
    String? description,
    List<ModelTool> methods,
    PluginGroup? settings,
    ValueChanged<BuildContext>? open,
  ) async {
    final l = AppLocalizations.of(context);
    final available = external.registry.available
        .map((tool) => tool.name)
        .toSet();
    final canAsk = methods.any((method) => available.contains(method.name));
    final draft = await Navigator.of(context).push<String>(
      MaterialPageRoute(
        settings: const RouteSettings(name: 'AiToolDetails'),
        builder: (detailContext) => AppPage(
          pageContext: const PageContextData(pageType: 'ai_tool_details'),
          showAssistant: false,
          title: Text(title),
          body: SettingsListView(
            children: [
              if (open != null || settings != null || canAsk)
                SettingsSection(
                  footer: description,
                  children: [
                    if (open != null)
                      SettingsRow(
                        title: l.aiToolsOpen,
                        chevron: true,
                        onTap: () => open(detailContext),
                      ),
                    if (canAsk)
                      SettingsRow(
                        title: l.aiToolsUse,
                        chevron: true,
                        onTap: () =>
                            Navigator.of(detailContext)
                                .pop(l.aiToolsDraft(title)),
                      ),
                    if (settings != null)
                      SettingsRow(
                        title: l.aiToolsSettings,
                        chevron: true,
                        onTap: () =>
                            Navigator.of(detailContext)
                                .pushReplacement<void, String>(
                                  MaterialPageRoute(
                                    settings: const RouteSettings(
                                      name: 'PluginGroupPage',
                                    ),
                                    builder: (_) => openPlugin(settings),
                                  ),
                                ),
                      ),
                  ],
                ),
              if (methods.isNotEmpty)
                AiToolMethodsSection(
                  title: l.pluginAiMethods,
                  methods: methods,
                ),
            ],
          ),
        ),
      ),
    );
    if (context.mounted && draft != null) Navigator.of(context).pop(draft);
  }
}
