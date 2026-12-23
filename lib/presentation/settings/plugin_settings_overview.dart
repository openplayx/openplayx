part of 'settings_page.dart';

class _PluginSettingsOverview extends StatefulWidget {
  const _PluginSettingsOverview({
    required this.embedded,
    required this.onOpenGroup,
    required this.onOpenRecognition,
    required this.onOpenOnlineSubtitles,
    required this.onOpenSources,
    required this.library,
    required this.services,
    this.plugins,
  });

  final bool embedded;
  final Future<void> Function(PluginGroup)? onOpenGroup;
  final Future<void> Function()? onOpenRecognition;
  final Future<void> Function()? onOpenOnlineSubtitles;
  final Future<void> Function()? onOpenSources;
  final LibraryService? library;
  final ExternalServiceRegistry? services;
  final PluginManager? plugins;

  @override
  State<_PluginSettingsOverview> createState() =>
      _PluginSettingsOverviewState();
}

class _PluginSettingsOverviewState extends State<_PluginSettingsOverview> {
  Future<void> _openGroup(PluginGroup group) async {
    await widget.onOpenGroup!(group);
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) => StreamBuilder<void>(
    stream: widget.services?.changes.stream,
    builder: (context, _) {
      final l = AppLocalizations.of(context);
      final hasGroups = widget.onOpenGroup != null;
      final services = widget.services?.services
          .where(ExternalServiceScope.mcp.includesService)
          .length;
      final searchMode = widget.services?.webSearchMode;
      final customSearch =
          searchMode == WebSearchMode.custom &&
          widget.services?.get(WebSearchMode.custom.serviceId) != null;

      SettingsRow groupRow(
        PluginGroup group, {
        required IconData icon,
        required String description,
      }) => SettingsRow(
        key: ValueKey('plugin-group-${group.name}'),
        snapshotPage: 'plugin-group-${group.name}',
        title: group.label,
        icon: icon,
        description: description,
        chevron: true,
        onTap: () => _openGroup(group),
      );

      return _SettingsSubPage(
        title: l.settingsPlugins,
        embedded: widget.embedded,
        showSectionHeaders: true,
        sections: [
          SettingsSection(
            title: l.pluginAiAndVoiceSection,
            children: [
              if (hasGroups)
                SettingsRow(
                  key: const ValueKey('plugin-group-assistant'),
                  snapshotPage: 'plugin-group-assistant',
                  icon: LucideIcons.bot,
                  title: l.pluginAiAndVoiceTitle,
                  description: l.pluginAiAndVoiceSummary,
                  chevron: true,
                  onTap: () => Navigator.of(context).push(
                    assistantServiceSettingsRoute(
                      library: widget.library,
                      onOpenGroup: widget.onOpenGroup!,
                      plugins: widget.plugins,
                    ),
                  ),
                ),
              if (widget.onOpenRecognition case final open?)
                SettingsRow(
                  key: const ValueKey('plugin-group-subtitleRecognition'),
                  snapshotPage: 'settings-speech-recognition',
                  icon: LucideIcons.subtitles,
                  title: l.pluginSubtitleRecognition,
                  description: l.pluginRecognitionSummary,
                  chevron: true,
                  onTap: open,
                ),
              if (widget.onOpenOnlineSubtitles case final open?)
                SettingsRow(
                  key: const ValueKey('plugin-group-opensubtitles'),
                  icon: LucideIcons.captions,
                  title: l.onlineSubtitles,
                  description: l.openSubtitlesSummary,
                  chevron: true,
                  onTap: () async {
                    await open();
                    if (mounted) setState(() {});
                  },
                ),
            ],
          ),
          if (hasGroups) ...[
            SettingsSection(
              title: l.pluginMetadataSection,
              children: [
                groupRow(
                  PluginGroup.metadataLookup,
                  icon: LucideIcons.film,
                  description: 'TMDB · TVmaze · AniList · NFO',
                ),
              ],
            ),
            SettingsSection(
              title: l.pluginNetworkSection,
              children: [
                groupRow(
                  PluginGroup.web,
                  icon: AppIcons.search,
                  description: customSearch
                      ? l.pluginWebCustomTitle
                      : l.pluginWebSummary,
                ),
                groupRow(
                  PluginGroup.mcp,
                  icon: AppIcons.server,
                  description: services == null || services == 0
                      ? l.pluginMcpEmptyTitle
                      : l.pluginMcpServiceCount(services),
                ),
              ],
            ),
            SettingsSection(
              title: l.plgGroupBuiltIn,
              children: [
                SettingsRow(
                  key: const ValueKey('plugin-group-sources'),
                  snapshotPage: 'plugin-group-sources',
                  icon: AppIcons.folder,
                  title: l.pluginMediaSources,
                  description: l.pluginSourcesSummary,
                  chevron: true,
                  onTap:
                      widget.onOpenSources ??
                      () => _openGroup(PluginGroup.sources),
                ),
                groupRow(
                  PluginGroup.mediaProcessing,
                  icon: LucideIcons.film,
                  description: l.pluginMediaProcessingSummary,
                ),
              ],
            ),
          ],
        ],
      );
    },
  );
}

Route<void> assistantServiceSettingsRoute({
  required LibraryService? library,
  required Future<void> Function(PluginGroup) onOpenGroup,
  PluginManager? plugins,
}) => MaterialPageRoute<void>(
  settings: const RouteSettings(name: 'settings_plugin_assistant'),
  builder: (_) => _PluginAssistantOverview(
    library: library,
    onOpenGroup: onOpenGroup,
    plugins: plugins,
  ),
);

class _PluginAssistantOverview extends StatefulWidget {
  const _PluginAssistantOverview({
    required this.library,
    required this.onOpenGroup,
    this.plugins,
  });

  final LibraryService? library;
  final Future<void> Function(PluginGroup) onOpenGroup;
  final PluginManager? plugins;

  @override
  State<_PluginAssistantOverview> createState() =>
      _PluginAssistantOverviewState();
}

class _PluginAssistantOverviewState extends State<_PluginAssistantOverview> {
  Future<void> _open(PluginGroup group) async {
    await widget.onOpenGroup(group);
    if (mounted) setState(() {});
  }

  Future<void> _openPlatform(
    PluginGroup group,
    String description, {
    required bool selected,
  }) async {
    final l = AppLocalizations.of(context);
    final db = widget.library?.configuration;
    var saving = false;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (pageContext) => _SettingsSubPage(
          title: l.pluginPlatformService,
          showSectionHeaders: true,
          sections: [
            SettingsSection(
              children: [
                SettingsRow(title: group.label, description: description),
              ],
            ),
            if (!selected && db != null)
              ShadButton(
                onPressed: () async {
                  if (saving) return;
                  saving = true;
                  try {
                    if (group == PluginGroup.model) {
                      AssistantStore.selectPlatform(db);
                    } else {
                      await VoiceSettings(db).selectPlatform();
                    }
                    if (pageContext.mounted &&
                        ModalRoute.of(pageContext)?.isCurrent == true) {
                      Navigator.of(pageContext).pop();
                    }
                    unawaited(widget.plugins?.refresh());
                  } catch (_) {
                    if (pageContext.mounted) {
                      showAppToast(
                        pageContext,
                        l.actionFailedRetry,
                        kind: FeedbackKind.error,
                      );
                    }
                  } finally {
                    saving = false;
                  }
                },
                child: Text(l.pluginSetAsDefault),
              ),
          ],
        ),
      ),
    );
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    SettingsSection section({
      required PluginGroup group,
      required String heading,
      required String platform,
      required String customTitle,
      required String custom,
    }) {
      final mode = _assistantMode(widget.library, group);
      final usePlatform = mode?.usePlatform ?? true;
      return SettingsSection(
        title: heading,
        children: [
          SettingsRow(
            key: ValueKey('plugin-platform-${group.name}'),
            radioSelected: usePlatform,
            title: l.pluginPlatformService,
            description: [
              if (usePlatform) l.pluginCurrentSelection,
              platform,
            ].join(' · '),
            chevron: true,
            onTap: () => _openPlatform(group, platform, selected: usePlatform),
          ),
          SettingsRow(
            key: ValueKey('plugin-group-${group.name}'),
            snapshotPage: 'plugin-group-${group.name}',
            radioSelected: !usePlatform,
            title: customTitle,
            description: [
              if (!usePlatform)
                [
                  l.pluginCurrentSelection,
                  if (mode!.model.isNotEmpty) mode.model,
                ].join(' · '),
              custom,
            ].join('\n'),
            chevron: true,
            onTap: () => _open(
              group == PluginGroup.model
                  ? PluginGroup.customModel
                  : PluginGroup.customVoice,
            ),
          ),
        ],
      );
    }

    return _SettingsSubPage(
      title: l.pluginAiAndVoiceTitle,
      showSectionHeaders: true,
      sections: [
        section(
          group: PluginGroup.model,
          heading: l.pluginLanguageModelSection,
          platform: l.pluginModelPlatformSummary,
          customTitle: l.pluginCustomServiceTitle,
          custom: l.pluginModelCustomSummary,
        ),
        section(
          group: PluginGroup.whisper,
          heading: l.pluginVoiceInputSection,
          platform: l.pluginVoicePlatformSummary,
          customTitle: l.pluginCustomVoiceTitle,
          custom: l.pluginVoiceCustomSummary,
        ),
      ],
    );
  }
}

class SubtitleRecognitionSettingsPage extends StatefulWidget {
  const SubtitleRecognitionSettingsPage({
    super.key,
    required this.library,
    this.plugins,
    this.toolRegistry,
  });

  final LibraryService library;
  final PluginManager? plugins;
  final ToolRegistry? toolRegistry;

  @override
  State<SubtitleRecognitionSettingsPage> createState() =>
      _SubtitleRecognitionSettingsPageState();
}

class _SubtitleRecognitionSettingsPageState
    extends State<SubtitleRecognitionSettingsPage> {
  late final _registry =
      SubtitleGenerationService.current?.backends ??
      AsrBackendRegistry(
        db: widget.library.configuration,
        models: AsrModelStore(asrModelRoot()),
      );

  Future<void> _open(String title, List<Widget> sections) async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => _SettingsSubPage(
          title: title,
          showSectionHeaders: true,
          sections: sections,
        ),
      ),
    );
    if (mounted) setState(() {});
  }

  Future<void> _openCustomService(AppLocalizations l) async {
    final registry = _registry;
    final services = registry
        .list()
        .where((backend) => backend.kind == 'http')
        .toList();
    if (services.length > 1) {
      await _open(l.pluginAsrCustomTitle, [
        AsrSettingsSection.services(registry: registry),
      ]);
      return;
    }
    await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        settings: const RouteSettings(name: 'AsrHttpServiceSettingsPage'),
        builder: (_) => AsrHttpServiceSettingsPage(
          registry: registry,
          existing: services.firstOrNull,
          verifyBeforeSave: true,
          allowAddService: services.isNotEmpty,
        ),
      ),
    );
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final registry = _registry;
    final selected = registry.get(registry.defaultBackendId);
    final onPlatform = selected?.kind == 'platform';
    final onCustom = selected?.kind == 'http';
    final onLocal = selected?.kind == 'embedded';
    final plugins = widget.plugins;
    return _SettingsSubPage(
      title: l.pluginSubtitleRecognition,
      showSectionHeaders: true,
      sections: [
        SettingsSection(
          title: l.pluginAsrDefaultSection,
          children: [
            SettingsRow(
              key: const ValueKey('asr-mode-platform'),
              radioSelected: onPlatform,
              title: l.asrPlatform,
              description: [
                if (onPlatform) l.pluginCurrentSelection,
                l.asrPlatformHint,
              ].join(' · '),
              chevron: true,
              onTap: () => _open(l.asrPlatform, [
                SettingsSection.cards(
                  children: [
                    SettingsRow(
                      title: l.remoteTabCloud,
                      description: l.asrPlatformHint,
                    ),
                  ],
                ),
                if (!onPlatform)
                  ShadButton(
                    onPressed: () {
                      registry.selectDefault('platform');
                      Navigator.of(context).pop();
                    },
                    child: Text(l.pluginSetAsDefault),
                  ),
              ]),
            ),
            SettingsRow(
              key: const ValueKey('asr-mode-http'),
              radioSelected: onCustom,
              title: l.pluginAsrCustomTitle,
              description: [
                if (onCustom) '${l.pluginCurrentSelection} · ${selected!.name}',
                l.asrCustomHint,
              ].join('\n'),
              chevron: true,
              onTap: () => _openCustomService(l),
            ),
            SettingsRow(
              key: const ValueKey('asr-mode-embedded'),
              radioSelected: onLocal,
              title: l.pluginAsrLocalTitle,
              description: l.pluginAsrLocalSummary,
              chevron: true,
              onTap: () => _open(l.pluginAsrModelsTitle, [
                AsrSettingsSection.models(registry: registry),
              ]),
            ),
          ],
        ),
        if (plugins != null)
          SettingsSection.cards(
            children: [
              SettingsRow(
                title: l.pluginAdvancedInfo,
                description: l.aiTools,
                icon: Icons.settings_outlined,
                chevron: true,
                onTap: () {
                  unawaited(plugins.refresh());
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => AppPage(
                        pageContext: const PageContextData(
                          pageType: 'plugin_diagnostics',
                        ),
                        title: Text(l.pluginAdvancedInfo),
                        body: PluginDetailView(
                          manager: plugins,
                          pluginId: 'asr.whisper',
                          toolRegistry: widget.toolRegistry,
                          advancedOnly: true,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
      ],
    );
  }
}
