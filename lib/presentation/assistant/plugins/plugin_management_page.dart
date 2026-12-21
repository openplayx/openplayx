import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../../capabilities/sources/source_manager.dart';
import '../../../data/sources/source_config.dart';
import '../../sources/widgets/source_kind_icon.dart';
import '../../../assistant/conversation/assistant_store.dart';
import '../../../assistant/plugins/plugin_catalog.dart';
import '../../../assistant/plugins/plugin_manager.dart';
import '../../shared/adaptive/app_page.dart';
import '../../shared/adaptive/snapshot_navigation.dart';
import '../../shared/foundations/icons/app_icons.dart';
import '../../shared/components/settings/settings_section.dart';
import '../../shared/foundations/tokens/app_metrics.dart';
import '../../shared/foundations/tokens/app_semantic_colors.dart';
import '../../shared/foundations/tokens/app_spacing.dart';
import '../../../assistant/plugins/external/connector_mcp.dart';
import '../../../assistant/plugins/external/external_tools.dart';
import '../../../assistant/plugins/tools/tool_registry.dart';
import '../../../assistant/plugins/external/external_service_setup.dart';
import '../../../assistant/plugins/external/external_presets.dart';
import '../../../assistant/plugins/external/official_provider.dart';
import '../assistant_settings_page.dart';
import '../voice_settings_section.dart';
import '../../../assistant/voice/voice_settings.dart';
import '../../../assistant/plugins/external/external_service_registry.dart';
import 'external_service_config_page.dart';
import 'external_service_detail_view.dart';
import 'plugin_detail_view.dart';
import 'plugin_ai_methods.dart';
import 'web_search_settings.dart';
import '../../shared/components/feedback/app_feedback.dart';
import '../../../l10n/l10n.dart';

/// Opens the dedicated editor of a non-source plugin (TMDB, ASR,
/// model). Those forms stay the single place their configuration is edited.
typedef PluginEditorOpener = Future<void> Function(
  BuildContext context,
  String pluginId,
);

/// Navigates to the Sources page to manage connections for a source capability.
typedef PluginSourcesOpener = Future<void> Function(
  BuildContext context,
  SourceKind kind,
);

/// Plugin settings by purpose, with aggregate views for in-chat shortcuts.
enum PluginGroup {
  model,
  whisper,
  customModel,
  customVoice,
  external,
  builtIn,
  metadataLookup,
  metadataExtraction,
  web,
  mcp,
  sources,
  mediaProcessing;

  String get label => switch (this) {
    model => appStrings.pluginAskModel,
    whisper => appStrings.pluginAskVoiceInput,
    customModel => appStrings.pluginCustomServiceTitle,
    customVoice => appStrings.pluginCustomVoiceTitle,
    external => appStrings.plgGroupExternal,
    builtIn => appStrings.plgGroupBuiltIn,
    metadataLookup => appStrings.pluginMetadataLookup,
    metadataExtraction => appStrings.pluginMetadataExtraction,
    web => appStrings.pluginWebExploration,
    mcp => appStrings.pluginCustomPlugins,
    sources => appStrings.sources,
    mediaProcessing => appStrings.pluginMediaProcessing,
  };

  IconData get icon => switch (this) {
    model || customModel => AppIcons.assistant,
    whisper || customVoice => AppIcons.mic,
    external => AppIcons.server,
    builtIn || mediaProcessing => AppIcons.tool,
    metadataLookup => AppIcons.movie,
    metadataExtraction => AppIcons.scan,
    web => AppIcons.search,
    mcp => AppIcons.server,
    sources => AppIcons.folder,
  };

  bool get isAssistantEditor => switch (this) {
    model || whisper || customModel || customVoice => true,
    _ => false,
  };

  ExternalServiceScope? get externalScope => switch (this) {
    external => ExternalServiceScope.all,
    metadataLookup => ExternalServiceScope.metadata,
    mcp => ExternalServiceScope.mcp,
    _ => null,
  };

  /// Groups reached from 高级设置.
  static const advanced = [model, whisper];

  static PluginGroup of(PluginDefinition d) {
    if (d.category == PluginCategory.model) return model;
    // Source adapters (local, SMB, Plex, Jellyfin, Emby, DLNA…) ship with the
    // App even when they talk to a server: they are built-in sources.
    if (d.sourceKind != null) return builtIn;
    // Metadata (NFO, TMDB) is App-provided scraping, even when TMDB calls a
    // cloud API.
    if (d.category == PluginCategory.metadata) return builtIn;
    return switch (d.location) {
      ExecutionLocation.selfHosted || ExecutionLocation.cloudApi => external,
      ExecutionLocation.device || ExecutionLocation.network => builtIn,
    };
  }
}

/// One group's page, opened straight from Settings: the model settings form,
/// the external services, or the read-only built-in capabilities. Phones use list → detail; wide
/// windows show list and detail side by side.
class PluginGroupPage extends StatefulWidget {
  const PluginGroupPage({
    super.key,
    required this.group,
    required this.manager,
    required this.setup,
    this.sources,
    this.openEditor,
    this.tmdbUsesPlatform,
    this.toolRegistry,
    this.externalTools,
    this.onManageSources,
    this.assistantStore,
    this.initialSelected,
  });
  final PluginGroup group;
  final PluginManager manager;
  final ExternalServiceSetup setup;
  final SourceManager? sources;
  final PluginEditorOpener? openEditor;
  final bool Function()? tmdbUsesPlatform;
  final ToolRegistry? toolRegistry;
  final ExternalTools? externalTools;
  final PluginSourcesOpener? onManageSources;
  final AssistantStore? assistantStore;
  final String? initialSelected;

  @override
  State<PluginGroupPage> createState() => _PluginGroupPageState();
}

class _PluginGroupPageState extends State<PluginGroupPage> {
  static const _ext = 'ext:';
  late String? _selected = widget.initialSelected;
  bool _showUnconfigured = false;
  StreamSubscription<void>? _externalChanges;

  PluginGroup get _group => widget.group;
  PluginManager get manager => widget.manager;
  ExternalServiceSetup get _setup => widget.setup;

  @override
  void initState() {
    super.initState();
    manager.addListener(_changed);
    unawaited(manager.refresh());
    _externalChanges = _setup.registry.changes.stream.listen((_) => _changed());
    if (!_setup.registry.loaded)
      unawaited(_setup.registry.load().then((_) => _changed()));
    // Connector services that were unavailable get another try each time
    // the list opens; the registry stream redraws the rows.
    final refresh = ConnectorMcpServices.current?.refresh;
    if ((_group == PluginGroup.external || _group == PluginGroup.mcp) &&
        refresh != null) {
      unawaited(refresh().catchError((_) {}));
    }
  }

  @override
  void dispose() {
    manager.removeListener(_changed);
    unawaited(_externalChanges?.cancel());
    super.dispose();
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  // Deprecated plugins are not shown at all.
  bool _matches(PluginSnapshot s) {
    final definition = s.definition;
    if (definition.deprecated) return false;
    return switch (_group) {
      PluginGroup.metadataLookup ||
      PluginGroup.metadataExtraction => definition.id == 'metadata.nfo',
      PluginGroup.sources => definition.sourceKind != null,
      PluginGroup.mediaProcessing =>
        definition.category == PluginCategory.mediaProcessing,
      _ => PluginGroup.of(definition) == _group,
    };
  }

  Future<void> _open(BuildContext context, PluginSnapshot s, bool wide) async {
    if (wide) {
      setState(() => _selected = s.id);
      return;
    }
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        settings: const RouteSettings(name: 'AppPage'),
        builder: (_) => AppPage(
          pageContext: PageContextData(
            pageType: 'plugin_detail',
            entity: {'plugin_id': s.id},
          ),
          title: Text(s.definition.name),
          body: PluginDetailView(
            manager: manager,
            pluginId: s.id,
            toolRegistry: widget.toolRegistry,
            sources: widget.sources,
            openEditor: widget.openEditor,
            onManageSources: widget.onManageSources,
          ),
        ),
      ),
    );
  }

  Future<void> _configureExternal(
    BuildContext context, {
    OfficialProvider? provider,
  }) async {
    await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        settings: const RouteSettings(name: 'ExternalServiceConfigPage'),
        builder: (_) => _group == PluginGroup.mcp
            ? _McpConnectionMethodPage(setup: _setup)
            : ExternalServiceConfigPage(
                setup: _setup,
                scope: _group.externalScope!,
                provider: provider,
              ),
      ),
    );
    _changed();
  }

  Future<void> _openExternal(
    BuildContext context,
    ExternalService s,
    bool wide,
  ) async {
    if (wide) {
      setState(() => _selected = '$_ext${s.id}');
      return;
    }
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        settings: const RouteSettings(name: 'AppPage'),
        builder: (route) => AppPage(
          pageContext: PageContextData(
            pageType: 'external_service_detail',
            entity: {'service_id': s.id},
          ),
          title: Text(s.displayName),
          body: ExternalServiceDetailView(
            setup: _setup,
            serviceId: s.id,
            externalTools: widget.externalTools,
            onRemoved: () => Navigator.of(route).pop(),
          ),
        ),
      ),
    );
  }

  Widget _externalRow(BuildContext context, ExternalService s, bool wide) {
    final provider = OfficialProvider.forService(s.id);
    final isScoped =
        _group == PluginGroup.metadataLookup || _group == PluginGroup.mcp;
    return SettingsRow(
      key: ValueKey('external-service-${s.id}'),
      snapshotPage: wide ? null : 'external-service-detail',
      title: s.displayName,
      icon: isScoped
          ? switch (provider) {
              OfficialProvider.tvmaze => LucideIcons.tv,
              OfficialProvider.anilist => LucideIcons.film,
              _ => AppIcons.server,
            }
          : null,
      titlePrefix: isScoped
          ? null
          : pluginAiMethodsPrefix(
              title: s.displayName,
              names: widget.externalTools?.registeredNames(s.id) ?? const [],
              registry: widget.toolRegistry,
              origin: s.id == ExternalPresets.tavilyId
                  ? const PluginOriginBadge.preset()
                  : null,
            ),
      description: switch (provider) {
        OfficialProvider.tvmaze => _metadataProviderSummary(
          OfficialProvider.tvmaze,
        ),
        OfficialProvider.anilist => _metadataProviderSummary(
          OfficialProvider.anilist,
        ),
        _ => [
          if (s.label.isNotEmpty && s.label != s.displayName) s.label,
          if (_group == PluginGroup.mcp) externalServiceStatusLabel(s.status),
          appStrings.extToolCount(s.tools.length),
        ].join(' · '),
      },
      accent: wide && _selected == '$_ext${s.id}',
      chevron: !wide,
      onTap: () => _openExternal(context, s, wide),
      control: isScoped || provider?.isPublic == true
          ? null
          : Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                StatusBadge(label: appStrings.statusConfigured, positive: true),
                const SizedBox(width: AppSpacing.xs),
                ExternalServiceStatusBadge(
                  key: ValueKey('external-status-${s.id}'),
                  status: s.status,
                ),
              ],
            ),
    );
  }

  Widget _row(BuildContext context, PluginSnapshot s, bool wide) {
    final d = s.definition;
    final originBadge = switch (d.id) {
      'metadata.tmdb' when s.platformSupported => _tmdbBadge(),
      'source.local' || 'metadata.nfo' || 'media.ffmpeg'
          when s.platformSupported =>
        const PluginOriginBadge.local(),
      _ => null,
    };
    final instances = d.multiInstance
        ? appStrings.plgInstanceCount(s.instances.length)
        : null;
    return SettingsRow(
      key: ValueKey('plugin-row-${s.id}'),
      snapshotPage: wide ? null : 'plugin-detail-${s.id.replaceAll('.', '-')}',
      leading: PluginLeadingIcon(d),
      title: d.name,
      titlePrefix: pluginAiMethodsPrefix(
        title: d.name,
        names: d.capabilities.expand((capability) => capability.aiToolNames),
        registry: widget.toolRegistry,
        origin: originBadge,
      ),
      description: [
        d.summary,
        ?instances,
        if (!s.available) unavailableReason(s),
      ].join(' · '),
      accent: wide && _selected == s.id,
      chevron: !wide,
      onTap: () => _open(context, s, wide),
      control: PluginStatusBadges(
        snapshot: s,
        showBuiltInSupport: originBadge == null,
      ),
    );
  }

  static Map<PluginCategory, List<PluginSnapshot>> _byCategory(
    List<PluginSnapshot> snapshots,
  ) {
    final groups = <PluginCategory, List<PluginSnapshot>>{};
    for (final s in snapshots) {
      (groups[s.definition.category] ??= []).add(s);
    }
    return groups;
  }

  Widget _hint(BuildContext context, String text) => Padding(
    padding: const EdgeInsetsDirectional.only(
      start: AppSpacing.lg,
      end: AppSpacing.lg,
      bottom: AppSpacing.md,
    ),
    child: Text(text, style: ShadTheme.of(context).textTheme.muted),
  );

  List<Widget> _external(BuildContext context, bool wide) => [
    _hint(context, appStrings.plgExternalHint),
    SettingsSection(
      key: const ValueKey('external-services'),
      children: [
        for (final s in _setup.registry.services)
          _externalRow(context, s, wide),
      ],
    ),
  ];

  PluginOriginBadge _tmdbBadge() => widget.tmdbUsesPlatform?.call() == false
      ? const PluginOriginBadge.custom()
      : const PluginOriginBadge.preset();

  String _metadataProviderSummary(OfficialProvider provider) => [
    provider == OfficialProvider.tvmaze
        ? appStrings.extOfficialTvmaze
        : appStrings.extOfficialAnilist,
    appStrings.pluginPublicService,
  ].join(' · ');

  void _openAdvanced(BuildContext context, String pluginId) =>
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => AppPage(
            pageContext: PageContextData(
              pageType: 'plugin_diagnostics',
              entity: {'plugin_id': pluginId},
            ),
            title: Text(appStrings.pluginAdvancedInfo),
            body: PluginDetailView(
              manager: manager,
              pluginId: pluginId,
              toolRegistry: widget.toolRegistry,
              advancedOnly: true,
            ),
          ),
        ),
      );

  List<Widget> _metadata(BuildContext context, bool wide) {
    final registry = _setup.registry;
    const scope = ExternalServiceScope.metadata;
    final nfo = manager.snapshot('metadata.nfo');
    return [
      SettingsSection(
        title: appStrings.pluginMetadataOnline,
        children: [
          if (widget.openEditor != null)
            SettingsRow(
              key: const ValueKey('settings-tmdb'),
              snapshotPage: 'settings-tmdb',
              icon: LucideIcons.film,
              title: 'TMDB',
              description: [
                appStrings.pluginMetadataTmdbSummary,
                widget.tmdbUsesPlatform?.call() == false
                    ? appStrings.pluginCustomServiceTitle
                    : appStrings.pluginPlatformPreset,
              ].join(' · '),
              chevron: true,
              onTap: () async {
                await widget.openEditor!(context, 'metadata.tmdb');
                _changed();
              },
            ),
          for (final provider in OfficialProvider.values.where(
            scope.includesProvider,
          ))
            if (registry.get(provider.id) case final service?)
              _externalRow(context, service, wide)
            else
              SettingsRow(
                key: ValueKey('plugin-provider-${provider.name}'),
                icon: provider == OfficialProvider.tvmaze
                    ? LucideIcons.tv
                    : LucideIcons.film,
                title: provider.label,
                description: _metadataProviderSummary(provider),
                chevron: true,
                onTap: () => _configureExternal(context, provider: provider),
              ),
        ],
      ),
      if (nfo != null)
        SettingsSection.cards(
          title: appStrings.pluginMetadataLocal,
          footer: appStrings.pluginMetadataFooter,
          children: [
            SettingsRow(
              key: const ValueKey('plugin-row-metadata.nfo'),
              snapshotPage: wide ? null : 'plugin-detail-metadata-nfo',
              icon: AppIcons.folder,
              title: 'NFO',
              description:
                  '${appStrings.pluginMetadataNfoSummary} · ${appStrings.plgGroupBuiltIn}',
              chevron: true,
              accent: wide && _selected == nfo.id,
              onTap: () => _open(context, nfo, wide),
            ),
          ],
        ),
    ];
  }

  List<Widget> _mcp(BuildContext context, bool wide) {
    final services = _setup.registry.services
        .where(ExternalServiceScope.mcp.includesService)
        .toList();
    final theme = ShadTheme.of(context);
    return [
      if (services.isEmpty)
        Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.sm),
          child: Material(
            color: Color.alphaBlend(
              theme.colorScheme.primary.withValues(alpha: 0.12),
              theme.colorScheme.background,
            ),
            borderRadius: AppMetrics.panelRadius,
            child: SettingsRow(
              title: appStrings.pluginMcpEmptyTitle,
              description: appStrings.pluginMcpEmptySummary,
            ),
          ),
        )
      else
        SettingsSection(
          title: appStrings.pluginMcpServicesTitle,
          children: [
            for (final service in services)
              _externalRow(context, service, wide),
          ],
        ),
      _externalConfigLink(
        context,
        ShadButton(
          key: ValueKey(
            services.isEmpty
                ? 'external-configure-empty'
                : 'external-configure',
          ),
          height: 48,
          onPressed: () => _configureExternal(context),
          child: Text(appStrings.pluginConnectMcp),
        ),
      ),
      if (services.isEmpty)
        Padding(
          padding: const EdgeInsets.only(top: AppSpacing.sm),
          child: Text(
            appStrings.pluginMcpTrustFooter,
            style: theme.textTheme.muted.copyWith(fontSize: 12),
          ),
        ),
    ];
  }

  List<Widget> _scopedBuiltIn(BuildContext context, bool wide) {
    final visible = manager.snapshots.where(_matches).toList();
    return [
      if (manager.snapshots.isEmpty)
        const Center(child: CircularProgressIndicator()),
      if (_group == PluginGroup.mediaProcessing && visible.isNotEmpty) ...[
        SettingsSection.cards(
          children: [
            SettingsRow(
              title: appStrings.pluginMediaProcessingSummary,
              description: visible.first.platformSupported
                  ? appStrings.pluginMediaProcessingAvailability
                  : unavailableReason(visible.first),
            ),
          ],
        ),
        SettingsSection(
          title: appStrings.pluginSupportedCapabilities,
          children: [
            for (final plugin in visible)
              for (final capability in plugin.definition.capabilities)
                SettingsRow(
                  key: ValueKey('plugin-capability-${capability.id}'),
                  title: capability.label,
                  description: capability.description,
                ),
          ],
        ),
        SettingsSection.cards(
          children: [
            SettingsRow(
              title: appStrings.pluginAdvancedInfo,
              description: appStrings.aiTools,
              icon: Icons.settings_outlined,
              chevron: true,
              onTap: () => _openAdvanced(context, visible.first.id),
            ),
          ],
        ),
      ],
      if (_group != PluginGroup.mediaProcessing && visible.isNotEmpty)
        SettingsSection(
          children: [for (final plugin in visible) _row(context, plugin, wide)],
        ),
    ];
  }

  /// Header button (top right, next to the assistant), same look as the
  /// 来源 page's add button.
  Widget _externalConfigLink(BuildContext context, Widget child) =>
      SnapshotPageLink(
        id: 'external-service-config',
        open: () => _configureExternal(context),
        child: child,
      );

  /// Header button next to the assistant.
  Widget _configureExternalButton(BuildContext context) => _externalConfigLink(
    context,
    Tooltip(
      message: appStrings.extConfigureTitle,
      child: Semantics(
        label: appStrings.extConfigureTitle,
        button: true,
        excludeSemantics: true,
        child: ShadIconButton.ghost(
          key: const ValueKey('external-configure'),
          width: 40,
          height: 40,
          icon: const Icon(AppIcons.add),
          onPressed: () => _configureExternal(context),
        ),
      ),
    ),
  );

  Widget _emptyExternalButton(BuildContext context) => _externalConfigLink(
    context,
    ShadButton(
      key: const ValueKey('external-configure-empty'),
      onPressed: () => _configureExternal(context),
      leading: const Icon(AppIcons.add),
      child: Text(appStrings.extConfigureTitle),
    ),
  );

  Widget _emptyExternal(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [_emptyExternalButton(context)],
      ),
    ),
  );

  List<Widget> _builtIn(BuildContext context, bool wide) {
    final visible = manager.snapshots.where(_matches).toList();
    // Only configured capabilities are shown up front; the rest fold behind
    // one toggle (kept open while one of them is selected on wide layouts).
    final configured = [
      for (final s in visible)
        if (s.configured) s,
    ];
    final unconfigured = [
      for (final s in visible)
        if (!s.configured) s,
    ];
    final expanded =
        _showUnconfigured || unconfigured.any((s) => s.id == _selected);
    return [
      // Counted per catalog entry: connections and tools never inflate it.
      _hint(context, appStrings.plgBuiltInHint(visible.length)),
      if (manager.snapshots.isEmpty)
        const Padding(
          padding: EdgeInsets.all(AppSpacing.xl),
          child: Center(child: CircularProgressIndicator()),
        )
      else if (visible.isEmpty)
        SettingsSection(
          children: [
            SettingsRow(title: appStrings.plgGroupEmpty(_group.label)),
          ],
        )
      else ...[
        if (configured.isEmpty)
          SettingsSection(
            children: [SettingsRow(title: appStrings.plgNoneConfigured)],
          ),
        ..._sections(context, configured, wide, 'plugin-builtin'),
        if (unconfigured.isNotEmpty) ...[
          Builder(
            builder: (context) {
              final toggleSection = SettingsSection(
                key: const ValueKey('plugin-unconfigured-toggle'),
                children: [
                  SettingsRow(
                    title: expanded
                        ? appStrings.plgHideUnconfigured
                        : appStrings.plgShowUnconfigured(unconfigured.length),
                    accent: true,
                    control: Icon(
                      expanded ? AppIcons.collapse : AppIcons.expand,
                    ),
                    onTap: () => setState(() => _showUnconfigured = !expanded),
                  ),
                ],
              );
              if (!snapshotTourRequested) return toggleSection;
              return SnapshotPageLink(
                id: 'plugin-builtin-unconfigured',
                state: SnapshotState.expanded,
                open: _showUnconfigured
                    ? null
                    : () => setState(() => _showUnconfigured = true),
                child: SnapshotPageContent(
                  id: 'plugin-builtin-unconfigured',
                  active: _showUnconfigured,
                  close: () => setState(() => _showUnconfigured = false),
                  child: toggleSection,
                ),
              );
            },
          ),
        ],
        if (expanded)
          ..._sections(context, unconfigured, wide, 'plugin-unconfigured'),
      ],
    ];
  }

  Iterable<Widget> _sections(
    BuildContext context,
    List<PluginSnapshot> snapshots,
    bool wide,
    String keyPrefix,
  ) => [
    for (final entry in _byCategory(snapshots).entries)
      SettingsSection(
        key: ValueKey('$keyPrefix-${entry.key.name}'),
        title: entry.key.label,
        children: [for (final s in entry.value) _row(context, s, wide)],
      ),
  ];

  Widget _modelSettings(BuildContext context) {
    final store = widget.assistantStore;
    if (store == null) {
      return SettingsSection(
        children: [SettingsRow(title: appStrings.plgNoAssistant)],
      );
    }
    if (_group == PluginGroup.whisper || _group == PluginGroup.customVoice) {
      return VoiceSettingsSection(
        key: const ValueKey('plugin-whisper-settings'),
        settings: VoiceSettings(store.configuration),
        startOnCustom: _group == PluginGroup.customVoice,
      );
    }
    return AssistantModelSettings(
      key: const ValueKey('plugin-model-settings'),
      store: store,
      onSaved: manager.refresh,
      startOnCustom: _group == PluginGroup.customModel,
    );
  }

  Widget _list(BuildContext context, bool wide) =>
      _group == PluginGroup.external && _setup.registry.services.isEmpty
      ? _emptyExternal(context)
      : SettingsListView(
          children: switch (_group) {
            PluginGroup.model ||
            PluginGroup.whisper ||
            PluginGroup.customModel ||
            PluginGroup.customVoice => [_modelSettings(context)],
            PluginGroup.external => _external(context, wide),
            PluginGroup.builtIn => _builtIn(context, wide),
            PluginGroup.web => [
              WebSearchOverview(
                setup: _setup,
                externalTools: widget.externalTools,
              ),
            ],
            PluginGroup.metadataLookup => _metadata(context, wide),
            PluginGroup.mcp => _mcp(context, wide),
            PluginGroup.metadataExtraction ||
            PluginGroup.sources ||
            PluginGroup.mediaProcessing => _scopedBuiltIn(context, wide),
          },
        );

  Widget _detail(BuildContext context) {
    final selected = manager.snapshot(_selected ?? '');
    final external = _selected?.startsWith(_ext) == true
        ? _setup.registry.get(_selected!.substring(_ext.length))
        : null;
    if (external != null &&
        (_group.externalScope?.includesService(external) ?? false)) {
      return ExternalServiceDetailView(
        key: ValueKey('external-detail-${external.id}'),
        setup: _setup,
        serviceId: external.id,
        externalTools: widget.externalTools,
        onRemoved: () => setState(() => _selected = null),
      );
    }
    if (selected == null || !_matches(selected)) {
      return Center(
        key: const ValueKey('plugin-detail-empty'),
        child: Text(
          AppLocalizations.of(context).plgSelectForDetail,
          style: ShadTheme.of(context).textTheme.muted,
        ),
      );
    }
    return PluginDetailView(
      key: ValueKey('plugin-detail-${selected.id}'),
      manager: manager,
      pluginId: selected.id,
      toolRegistry: widget.toolRegistry,
      sources: widget.sources,
      openEditor: widget.openEditor,
      onManageSources: widget.onManageSources,
    );
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final wide = constraints.maxWidth >= AppMetrics.wideBreakpoint;
      final title = Text(_group.label);
      final trailing = [
        if (_group == PluginGroup.external) _configureExternalButton(context),
      ];
      // Forms and the media capability list open their own pages.
      if (!wide ||
          _group.isAssistantEditor ||
          _group == PluginGroup.web ||
          _group == PluginGroup.mediaProcessing) {
        return AppPage(
          pageContext: PageContextData(
            pageType: 'plugin_group',
            state: {'group': _group.name, 'selectedId': _selected},
          ),
          title: title,
          trailing: trailing,
          body: _list(context, wide),
        );
      }
      return AppPage(
        pageContext: PageContextData(
          pageType: 'plugin_group',
          state: {'group': _group.name, 'selectedId': _selected},
        ),
        title: title,
        trailing: trailing,
        body: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(width: 400, child: _list(context, true)),
            const VerticalDivider(width: 1),
            Expanded(child: _detail(context)),
          ],
        ),
      );
    },
  );
}

class _McpConnectionMethodPage extends StatelessWidget {
  const _McpConnectionMethodPage({required this.setup});

  final ExternalServiceSetup setup;

  void _openConnectors(BuildContext context) => Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) => AppPage(
        pageContext: const PageContextData(pageType: 'plugin_mcp_connectors'),
        title: Text(appStrings.pluginMcpConnectorTitle),
        body: StreamBuilder<void>(
          stream: setup.registry.changes.stream,
          builder: (context, _) {
            final services = setup.registry.services
                .where((s) => ConnectorMcpServices.owns(s.id))
                .toList();
            return SettingsListView(
              children: [
                SettingsSection(
                  title: appStrings.pluginMcpPublishedServices,
                  children: [
                    if (services.isEmpty)
                      SettingsRow(
                        title: appStrings.pluginMcpEmptyTitle,
                        description: appStrings.pluginMcpConnectorEmpty,
                      ),
                    for (final s in services)
                      SettingsRow(
                        key: ValueKey('mcp-connector-${s.id}'),
                        icon: AppIcons.server,
                        title: s.displayName,
                        description: [
                          ConnectorMcpServices.current
                              ?.entryFor(s.id)
                              ?.connectorName,
                          externalServiceStatusLabel(s.status),
                        ].nonNulls.where((text) => text.isNotEmpty).join(' · '),
                        chevron: true,
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => AppPage(
                              pageContext: PageContextData(
                                pageType: 'external_service',
                                entity: {'service_id': s.id},
                              ),
                              title: Text(s.displayName),
                              body: ExternalServiceDetailView(
                                setup: setup,
                                serviceId: s.id,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return AppPage(
      pageContext: const PageContextData(
        pageType: 'plugin_mcp_connection_method',
      ),
      title: Text(l.pluginConnectMcp),
      showAssistant: false,
      body: SettingsListView(
        children: [
          SettingsSection(
            title: l.pluginMcpConnectionMethod,
            footer: l.pluginMcpConnectionFooter,
            children: [
              SettingsRow(
                key: const ValueKey('mcp-connect-manual'),
                icon: AppIcons.server,
                title: l.pluginMcpManualTitle,
                description: l.pluginMcpManualSummary,
                chevron: true,
                onTap: () async {
                  final saved = await Navigator.of(context).push<bool>(
                    MaterialPageRoute<bool>(
                      builder: (_) => ExternalServiceConfigPage(
                        setup: setup,
                        scope: ExternalServiceScope.mcp,
                      ),
                    ),
                  );
                  if (saved == true && context.mounted) {
                    Navigator.of(context).pop(true);
                  }
                },
              ),
              SettingsRow(
                key: const ValueKey('mcp-connect-connector'),
                icon: LucideIcons.link,
                title: l.pluginMcpConnectorTitle,
                description: l.pluginMcpConnectorSummary,
                chevron: true,
                onTap: () => _openConnectors(context),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Whether one instance can run now.
bool instanceAvailable(PluginInstanceView i) =>
    i.enabled &&
    const {
      PluginRuntimeState.ready,
      PluginRuntimeState.validating,
      PluginRuntimeState.starting,
    }.contains(i.state);

/// Why a plugin is not available, in one short phrase.
String unavailableReason(PluginSnapshot s) {
  if (!s.platformSupported) return s.reason ?? appStrings.plgDeviceUnsupported;
  return s.reason ??
      (s.enabled
          ? appStrings.plgTemporarilyUnavailable
          : appStrings.plgDisabled);
}

/// Status dimensions: built-in support (when applicable), instance/config
/// readiness, and current availability. Text carries the state so it never
/// relies on color alone.
class PluginStatusBadges extends StatelessWidget {
  const PluginStatusBadges({
    super.key,
    required this.snapshot,
    this.showBuiltInSupport = true,
  });
  final PluginSnapshot snapshot;
  final bool showBuiltInSupport;

  @override
  Widget build(BuildContext context) {
    final s = snapshot;
    final needsAttention = s.state.needsAttention;
    final builtIn = PluginGroup.of(s.definition) == PluginGroup.builtIn;
    final configuredLabel = s.definition.multiInstance
        ? (s.configured
              ? appStrings.statusInstanceConfigured
              : appStrings.statusNoInstanceConfigured)
        : (s.configured
              ? appStrings.statusConfigured
              : appStrings.statusNotConfigured);
    // Wrap, not Row: the row caps its trailing control's width, so on narrow
    // phones the badges stack instead of overflowing.
    return Wrap(
      alignment: WrapAlignment.end,
      spacing: AppSpacing.xs,
      runSpacing: AppSpacing.xs,
      children: [
        if (showBuiltInSupport && builtIn && s.platformSupported)
          StatusBadge(
            key: ValueKey('plugin-builtin-${s.id}'),
            label: appStrings.statusBuiltInSupported,
            positive: false,
          ),
        if (s.platformSupported)
          StatusBadge(
            key: ValueKey('plugin-configured-${s.id}'),
            label: configuredLabel,
            positive: s.configured,
          ),
        if (needsAttention && s.platformSupported && s.configured)
          StatusBadge(
            key: ValueKey('plugin-health-${s.id}'),
            label: s.state.label,
            positive: false,
            warning: true,
          ),
        StatusBadge(
          key: ValueKey('plugin-available-${s.id}'),
          label: !s.available
              ? appStrings.statusUnavailable
              : s.connectionUnverified
              ? appStrings.statusConnectionUnverified
              : appStrings.statusCurrentlyAvailable,
          positive: s.available && !s.connectionUnverified,
          warning: s.connectionUnverified,
        ),
      ],
    );
  }
}

enum _PluginOrigin { preset, local, custom }

/// Shows the origin of a capability or its currently selected mode.
class PluginOriginBadge extends StatelessWidget {
  const PluginOriginBadge.preset({super.key}) : _origin = _PluginOrigin.preset;
  const PluginOriginBadge.local({super.key}) : _origin = _PluginOrigin.local;
  const PluginOriginBadge.custom({super.key}) : _origin = _PluginOrigin.custom;

  final _PluginOrigin _origin;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return StatusBadge._origin(
      label: switch (_origin) {
        _PluginOrigin.preset => l.pluginPresetBadge,
        _PluginOrigin.local => l.pluginLocalBadge,
        _PluginOrigin.custom => l.pluginCustomBadge,
      },
    );
  }
}

class StatusBadge extends StatelessWidget {
  const StatusBadge({
    super.key,
    required this.label,
    required this.positive,
    this.warning = false,
  }) : _isOrigin = false;

  const StatusBadge._origin({required this.label})
    : positive = false,
      warning = false,
      _isOrigin = true;

  final String label;
  final bool positive;
  final bool warning;
  final bool _isOrigin;

  @override
  Widget build(BuildContext context) {
    final colors = ShadTheme.of(context).colorScheme;
    final semantic = AppSemanticColors.of(context);
    final (fg, bg) = _isOrigin
        ? (
            colors.cardForeground,
            Color.lerp(colors.card, colors.cardForeground, .12)!,
          )
        : warning
        ? (semantic.warning, semantic.warningSurface)
        : positive
        ? (semantic.success, semantic.successSurface)
        : (colors.mutedForeground, colors.muted);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: bg,
        border: _isOrigin
            ? Border.all(color: Color.lerp(colors.card, fg, .5)!)
            : null,
        borderRadius: const BorderRadius.all(Radius.circular(999)),
      ),
      child: Text(
        label,
        style: ShadTheme.of(context).textTheme.small.copyWith(
          color: fg,
          fontSize: 12,
          fontWeight: _isOrigin ? FontWeight.w600 : null,
        ),
      ),
    );
  }
}

/// Localized status label for an [ExternalServiceStatus].
String externalServiceStatusLabel(ExternalServiceStatus status) =>
    switch (status) {
      ExternalServiceStatus.available => appStrings.statusAvailable,
      ExternalServiceStatus.needsAuth => appStrings.extStatusNeedsAuth,
      ExternalServiceStatus.connectionFailed =>
        appStrings.extStatusConnectFailed,
      ExternalServiceStatus.unknown => appStrings.extStatusUnknown,
    };

/// Status badge for an external service reflecting [ExternalServiceStatus].
class ExternalServiceStatusBadge extends StatelessWidget {
  const ExternalServiceStatusBadge({super.key, required this.status});
  final ExternalServiceStatus status;

  @override
  Widget build(BuildContext context) {
    final colors = ShadTheme.of(context).colorScheme;
    final semantic = AppSemanticColors.of(context);
    final (fg, bg) = switch (status) {
      ExternalServiceStatus.available => (
        semantic.success,
        semantic.successSurface,
      ),
      ExternalServiceStatus.needsAuth => (
        semantic.warning,
        semantic.warningSurface,
      ),
      ExternalServiceStatus.connectionFailed => (
        colors.destructive,
        colors.destructive.withValues(alpha: 0.12),
      ),
      ExternalServiceStatus.unknown => (colors.mutedForeground, colors.muted),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: const BorderRadius.all(Radius.circular(999)),
      ),
      child: Text(
        externalServiceStatusLabel(status),
        style: ShadTheme.of(context).textTheme.small
            .copyWith(color: fg, fontSize: 12),
      ),
    );
  }
}

/// Leading brand mark or icon of a plugin, reusing [SourceKindIcon] for
/// source capabilities so Plex/Jellyfin/Emby/cloud logos stay consistent.
class PluginLeadingIcon extends StatelessWidget {
  const PluginLeadingIcon(this.definition, {super.key, this.size = 32});
  final PluginDefinition definition;
  final double size;

  @override
  Widget build(BuildContext context) {
    final kind = definition.sourceKind;
    if (kind != null) return SourceKindIcon(kind, size: size);
    if (definition.id == 'metadata.tmdb') return TmdbBrandIcon(size: size);
    final colors = ShadTheme.of(context).colorScheme;
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: colors.muted,
        borderRadius: BorderRadius.circular(size * 0.25),
      ),
      child: Icon(
        pluginIcon(definition),
        size: size * 0.56,
        color: colors.foreground,
      ),
    );
  }
}

/// Icon of a plugin, chosen by the view (the catalog holds no UI).
IconData pluginIcon(PluginDefinition d) => switch (d.sourceKind) {
  final kind? => kind.files ? AppIcons.folder : AppIcons.server,
  null => switch (d.id) {
    'metadata.nfo' => AppIcons.info,
    'metadata.tmdb' => AppIcons.movie,
    'media.ffmpeg' => AppIcons.openFile,
    'asr.whisper' => AppIcons.captions,
    'model.llm' => AppIcons.assistant,
    _ => AppIcons.plugins,
  },
};

void showPluginError(BuildContext context, String message) =>
    showAppToast(context, message, kind: FeedbackKind.error);
