import 'dart:async';

import 'package:package_info_plus/package_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../shared/adaptive/snapshot_navigation.dart';
import 'app_theme_controller.dart';
import '../shared/adaptive/app_experience.dart';
import '../shared/adaptations/tv/tv_action.dart';
import '../shared/components/surfaces/media_canvas.dart';
import 'server_environment_settings.dart';
import 'app_update_widgets.dart';
import '../../data/updates/app_update_service.dart';
import '../shared/foundations/theme/app_palette.dart';
import 'account_sync_page.dart';
import 'billing_page.dart';
import 'user_feedback.dart';
import 'diagnostics_page.dart';
import 'connector_connection_details.dart';
import '../sources/source_page.dart';
import '../../capabilities/diagnostics/system_health.dart';
import '../../assistant/plugins/external_health.dart';
import '../../assistant/plugins/external/external_service_registry.dart';
import '../../l10n/generated/app_localizations.dart';
import '../shared/adaptive/app_page.dart';
import '../shared/components/feedback/app_feedback.dart';
import '../../capabilities/library/library_service.dart';
import '../shared/components/settings/settings_section.dart';
import '../shared/foundations/icons/app_icons.dart';
import '../../capabilities/sources/source_manager.dart';
import 'scan_extensions_row.dart';
import 'scrape_management_section.dart';
import 'video_cache_section.dart';
import 'tmdb_settings_section.dart';
import 'asr_settings_section.dart';
import '../../capabilities/playback/models/subtitle_state.dart';
import 'web_playback_settings_page.dart';
import '../../capabilities/web_playback/web_playback_service.dart';
import '../assistant/plugins/plugin_management_page.dart';
import '../assistant/plugins/plugin_ai_methods.dart';
import '../../assistant/plugins/tools/tool_registry.dart';
import '../../assistant/conversation/assistant_store.dart';
import '../../assistant/plugins/plugin_manager.dart';
import '../../assistant/voice/voice_settings.dart';
import '../../data/configuration/configuration_database.dart';
import '../../capabilities/speech/asr_backend_config.dart';
import '../../capabilities/speech/asr_model_store.dart';
import '../../capabilities/speech/subtitle_generation_service.dart';

part 'adaptations/settings_split_view.dart';
part 'adaptations/settings_tv.dart';

/// A navigation entry shared by compact and desktop settings layouts.
class _Category {
  const _Category({
    required this.id,
    required this.icon,
    required this.title,
    this.description,
    this.sections = const [],
    this.onOpen,
    this.detailBuilder,
    this.rowKey,
    this.snapshotEnabled = true,
  });
  final String id;
  final bool snapshotEnabled;
  final IconData icon;
  final Key? rowKey;
  final String title;
  final String? description;
  final List<Widget> sections;
  final VoidCallback? onOpen;
  final WidgetBuilder? detailBuilder;
}

class _SettingsGroup {
  const _SettingsGroup(this.id, this.title, this.categories);
  final String id;
  final String title;
  final List<_Category> categories;
}

class SettingsPage extends StatelessWidget {
  const SettingsPage({
    super.key,
    this.library,
    this.sources,
    this.plugins,
    this.toolRegistry,
    this.externalServices,
    this.probeDiagnosticsExternal,
    this.externalServiceDestination,
    this.aiGroupBuilder,
    this.webPlayback,
    this.onSyncResume,
  });

  /// Builds the plugin pages that use the assistant and capability registries.
  final Widget Function(PluginGroup group)? aiGroupBuilder;
  final LibraryService? library;
  final PluginManager? plugins;
  final ToolRegistry? toolRegistry;
  final ExternalServiceRegistry? externalServices;
  final Future<HealthReading> Function()? probeDiagnosticsExternal;
  final WidgetBuilder? Function(ExternalServiceHealthItem)?
  externalServiceDestination;
  final SourceManager? sources;
  final WebPlaybackService? webPlayback;
  final Future<void> Function(Map<String, dynamic>)? onSyncResume;

  List<_SettingsGroup> _groups(BuildContext context) {
    final l = AppLocalizations.of(context);
    Future<void> openAi(PluginGroup group) => Navigator.of(context).push(
      MaterialPageRoute<void>(
        settings: const RouteSettings(name: 'PluginGroupPage'),
        builder: (_) => aiGroupBuilder!(group),
      ),
    );
    AsrBackendRegistry? fallbackAsrRegistry;
    AsrBackendRegistry asrRegistry() =>
        SubtitleGenerationService.current?.backends ??
        (fallbackAsrRegistry ??= AsrBackendRegistry(
          db: library!.configuration,
          models: AsrModelStore(asrModelRoot()),
        ));
    _Category settingsPageCategory({
      required String id,
      required IconData icon,
      required String title,
      required List<Widget> sections,
    }) {
      void open() => Navigator.of(context).push(
        MaterialPageRoute<void>(
          settings: RouteSettings(name: 'settings_$id'),
          builder: (_) => _SettingsSubPage(
            title: title,
            sections: sections,
            showSectionHeaders: true,
          ),
        ),
      );
      return _Category(
        id: 'settings-$id',
        rowKey: ValueKey('settings-$id'),
        icon: icon,
        title: title,
        onOpen: open,
        sections: sections,
      );
    }

    Future<void> openSubtitleRecognition() => Navigator.of(context).push(
      MaterialPageRoute<void>(
        settings: const RouteSettings(name: 'SpeechRecognitionSettingsPage'),
        builder: (_) => _SettingsSubPage(
          title: l.pluginSubtitleRecognition,
          sections: [
            AsrSettingsSection(
              key: const ValueKey('asr'),
              registry: asrRegistry(),
            ),
          ],
          showSectionHeaders: true,
        ),
      ),
    );

    SettingsRow pluginGroupRow(
      BuildContext context,
      StateSetter refresh,
      PluginGroup group,
    ) {
      final mode = _assistantMode(library, group);
      final searchMode = externalServices?.webSearchMode;
      final configuredSearch =
          searchMode != null &&
          externalServices?.get(searchMode.serviceId) != null;
      return SettingsRow(
        key: ValueKey('plugin-group-${group.name}'),
        snapshotPage: 'plugin-group-${group.name}',
        icon: group.icon,
        title: group.label,
        titlePrefix: switch (group) {
          PluginGroup.metadataExtraction => const PluginOriginBadge.local(),
          PluginGroup.web when configuredSearch =>
            searchMode == WebSearchMode.cloud
                ? const PluginOriginBadge.preset()
                : const PluginOriginBadge.custom(),
          _ => switch (mode?.usePlatform) {
            true => const PluginOriginBadge.preset(),
            false => const PluginOriginBadge.custom(),
            null => null,
          },
        },
        description: _assistantModeDescription(mode, l),
        chevron: true,
        onTap: () async {
          await openAi(group);
          if (context.mounted) refresh(() {});
        },
      );
    }

    Widget pluginsOverview(BuildContext context, {bool embedded = false}) =>
        StatefulBuilder(
          builder: (context, refresh) => _SettingsSubPage(
            title: l.settingsPlugins,
            embedded: embedded,
            sections: [
              SettingsSection(
                children: [
                  if (library != null)
                    SettingsRow(
                      key: const ValueKey('plugin-group-subtitleRecognition'),
                      snapshotPage: 'settings-speech-recognition',
                      icon: AppIcons.captions,
                      title: l.pluginSubtitleRecognition,
                      titlePrefix: pluginAiMethodsPrefix(
                        title: l.pluginSubtitleRecognition,
                        names:
                            plugins?.catalog['asr.whisper']?.capabilities
                                .expand(
                                  (capability) => capability.aiToolNames,
                                ) ??
                            const [],
                        registry: toolRegistry,
                        origin: switch (asrRegistry().defaultBackendId) {
                          'platform' => const PluginOriginBadge.preset(),
                          'embedded' => const PluginOriginBadge.local(),
                          _ => const PluginOriginBadge.custom(),
                        },
                      ),
                      description: l.catAsrCapDesc,
                      chevron: true,
                      onTap: () async {
                        await openSubtitleRecognition();
                        if (context.mounted) refresh(() {});
                      },
                    ),
                  if (aiGroupBuilder != null)
                    for (final group in const [
                      PluginGroup.metadataLookup,
                      PluginGroup.metadataExtraction,
                      PluginGroup.web,
                      PluginGroup.mcp,
                      PluginGroup.sources,
                      PluginGroup.mediaProcessing,
                      PluginGroup.model,
                      PluginGroup.whisper,
                    ])
                      pluginGroupRow(context, refresh, group),
                ],
              ),
            ],
          ),
        );

    Widget advancedPage(BuildContext context, {bool includeExternal = false}) =>
        _AssistantAdvancedPage(
          includeExternal: includeExternal,
          library: library,
          onOpenGroup: openAi,
        );

    Widget diagnostics(BuildContext context) => DiagnosticsPage(
      health: SystemHealth(
        sources: sources,
        space: library?.space,
        externalReading: () => externalHealth(plugins),
        externalProbe: probeDiagnosticsExternal,
      ),
      externalServiceDestination: (item) {
        final direct = externalServiceDestination?.call(item);
        if (direct != null) return direct;
        if (aiGroupBuilder == null) return null;
        return switch (item.pluginId) {
          'model.llm' => (_) => aiGroupBuilder!(PluginGroup.model),
          'asr.whisper' => (_) => aiGroupBuilder!(PluginGroup.whisper),
          _ => (_) => aiGroupBuilder!(PluginGroup.external),
        };
      },
      destination: (area) => switch (area) {
        HealthArea.sources when sources != null => (_) =>
            SourcePage(manager: sources!, library: library),
        HealthArea.sync when library != null && sources != null => (_) =>
            AccountSyncPage(library: library!, sources: sources!, onResume: onSyncResume),
        HealthArea.connector when library != null && sources != null => (_) =>
            AccountSyncPage(
              library: library!,
              sources: sources!,
              section: SpaceSettingsSection.connections,
            ),
        HealthArea.relay when sources != null => (_) =>
            _SettingsSubPage(
              title: l.spaceConnectionDetails,
              sections: [SettingsSection(children: [ConnectorConnectionDetails(sources: sources!)])],
            ),
        HealthArea.subscription when sources != null => (_) =>
            BillingPage(sources: sources!, space: library?.space),
        HealthArea.playback => (_) => _SettingsSubPage(
            title: l.settingsPlayer,
            sections: [
              const _PlaybackSection(),
              if (sources != null) VideoCacheSection(sources: sources!),
            ],
            showSectionHeaders: true,
          ),
        HealthArea.external when aiGroupBuilder != null =>
          (context) => advancedPage(context, includeExternal: true),
        _ => null,
      },
    );

    return [
      _SettingsGroup('account', l.settingsAccount, [
        if (library != null && sources != null)
          _Category(
            id: 'settings-space',
            rowKey: const ValueKey('settings-space'),
            icon: AppIcons.family,
            title: l.spaceManagementTitle,
            detailBuilder: (_) => AccountSyncPage(
              library: library!,
              sources: sources!,
              onResume: onSyncResume,
              embedded: true,
            ),
            onOpen: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => AccountSyncPage(
                  library: library!,
                  sources: sources!,
                  onResume: onSyncResume,
                ),
              ),
            ),
          ),
        if (sources != null)
          _Category(
            id: 'settings-billing',
            rowKey: const ValueKey('settings-billing'),
            icon: Icons.receipt_long_outlined,
            title: l.billingTitle,
            detailBuilder: (_) =>
                BillingPage(sources: sources!, space: library?.space),
            onOpen: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) =>
                    BillingPage(sources: sources!, space: library?.space),
              ),
            ),
          ),
      ]),
      _SettingsGroup('general', l.settingsGeneral, [
        _Category(
          id: 'settings-appearance',
          rowKey: const ValueKey('settings-appearance'),
          icon: AppIcons.theme,
          title: l.appearance,
          description: _appearanceSummary(context, l),
          sections: [_AppearanceSection(key: const ValueKey('appearance'))],
        ),
        if (library != null || aiGroupBuilder != null)
          _Category(
            id: 'settings-plugins',
            rowKey: const ValueKey('settings-plugins'),
            icon: AppIcons.tool,
            title: l.settingsPlugins,
            detailBuilder: (context) =>
                pluginsOverview(context, embedded: true),
            onOpen: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                settings: const RouteSettings(name: 'settings_plugins'),
                builder: pluginsOverview,
              ),
            ),
          ),
      ]),
      _SettingsGroup('playback', l.plMenuPlayback, [
        if (sources != null)
          settingsPageCategory(
            id: 'video-cache',
            icon: AppIcons.folder,
            title: l.videoCacheTitle,
            sections: [VideoCacheSection(sources: sources!)],
          ),
        settingsPageCategory(
          id: 'player',
          icon: AppIcons.playMedia,
          title: l.settingsPlayer,
          sections: [const _PlaybackSection()],
        ),
        if (library != null)
          settingsPageCategory(
            id: 'subtitles',
            icon: AppIcons.captions,
            title: l.settingsSubtitles,
            sections: const [
              SettingsSection(
                children: [_SubtitleLanguageRow(), _SubtitleSizeRow()],
              ),
            ],
          ),
      ]),
      _SettingsGroup('library', l.settingsMediaLibrary, [
        if (webPlayback != null)
          _Category(
            id: 'settings-web-playback',
            rowKey: const ValueKey('settings-web-playback'),
            icon: AppIcons.server,
            title: l.webPlaybackTitle,
            detailBuilder: (_) =>
                WebPlaybackSettingsPage(service: webPlayback!),
            onOpen: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                settings: const RouteSettings(name: 'WebPlaybackSettingsPage'),
                builder: (_) => WebPlaybackSettingsPage(service: webPlayback!),
              ),
            ),
          ),
        if (sources != null)
          _Category(
            id: 'settings-sources',
            icon: AppIcons.folder,
            title: l.sources,
            sections: [
              SettingsSection(
                key: const ValueKey('sources'),
                title: l.sources,
                children: [ScanExtensionsRow(sources: sources!)],
              ),
            ],
          ),
        if (library != null && sources != null)
          settingsPageCategory(
            id: 'scrape',
            icon: AppIcons.scan,
            title: l.scrapeManagement,
            sections: [
              ScrapeManagementSection(
                key: const ValueKey('scrape'),
                library: library!,
                sources: sources!,
              ),
            ],
          ),
      ]),
      _SettingsGroup('application', l.settingsApplication, [
        _Category(
          id: 'settings-diagnostics',
          rowKey: const ValueKey('settings-diagnostics'),
          icon: Icons.monitor_heart_outlined,
          title: l.diagTitle,
          detailBuilder: diagnostics,
          onOpen: () => Navigator.of(context).push<void>(
            MaterialPageRoute(
              settings: const RouteSettings(name: 'DiagnosticsPage'),
              builder: diagnostics,
            ),
          ),
        ),
        _Category(
          id: 'settings-user-feedback',
          snapshotEnabled: canOpenUserFeedback,
          rowKey: const ValueKey('settings-user-feedback'),
          icon: AppIcons.chat,
          title: l.userFeedback,
          onOpen: () => openUserFeedback(context),
        ),
        if (AppAppearance.maybeOf(context)?.developerEntryUnlocked ?? false)
          _Category(
            id: 'settings-developer',
            rowKey: const ValueKey('settings-developer'),
            icon: AppIcons.preferences,
            title: l.developerMode,
            sections: [_DeveloperSection(key: const ValueKey('developer'))],
          ),
        _Category(
          id: 'settings-about',
          icon: AppIcons.info,
          title: l.about,
          sections: [_AboutSection(key: const ValueKey('about'))],
        ),
      ]),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final groups = _groups(context)
        .where((g) => g.categories.isNotEmpty)
        .toList(growable: false);
    if (AppExperience.isTelevision(context)) {
      return _TvSettingsView(groups: groups);
    }
    final wide =
        AppExperience.interactionOf(context) == AppInteraction.desktop &&
        MediaQuery.sizeOf(context).width >= 1000;
    if (wide) return _SettingsSplitView(groupsBuilder: _groups);
    final children = [
      for (final group in groups)
        SettingsSection(
          title: group.title,
          children: [
            for (final category in group.categories)
              SettingsRow(
                key: category.rowKey ?? ValueKey('settings-${category.title}'),
                snapshotPage: category.snapshotEnabled ? category.id : null,
                icon: category.icon,
                title: category.title,
                description: category.description,
                chevron: true,
                onTap:
                    category.onOpen ??
                    () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        settings: const RouteSettings(name: 'settings_page'),
                        builder: (_) => _SettingsSubPage(
                          title: category.title,
                          sections: category.sections,
                        ),
                      ),
                    ),
              ),
          ],
        ),
    ];
    return AppPage(
      pageContext: const PageContextData(pageType: 'settings'),
      title: Text(l.settings),
      body: SettingsListView(children: children),
    );
  }
}

({bool usePlatform, String model})? _assistantMode(
  LibraryService? library,
  PluginGroup group,
) {
  final db = library?.configuration;
  if (db == null) return null;
  switch (group) {
    case PluginGroup.model:
      final doc = ConfigurationDatabase.readSetting(db, 'assistant', 'config');
      final config = doc is Map
          ? AssistantConfig.fromJson(Map<String, dynamic>.from(doc))
          : const AssistantConfig(
              usePlatform: true,
              cloudAllowed: true,
              toolsSupported: true,
            );
      return (usePlatform: config.usePlatform, model: config.model);
    case PluginGroup.whisper:
      final config = VoiceSettings(db).load();
      return (usePlatform: config.usePlatform, model: config.model);
    default:
      return null;
  }
}

String? _assistantModeDescription(
  ({bool usePlatform, String model})? mode,
  AppLocalizations l,
) => switch (mode) {
  null => null,
  (usePlatform: true, model: _) => l.advancedModeCloud,
  (usePlatform: false, :final model) => l.advancedModeCustom(model),
};

class _AssistantAdvancedPage extends StatefulWidget {
  const _AssistantAdvancedPage({
    required this.includeExternal,
    required this.library,
    required this.onOpenGroup,
  });

  final bool includeExternal;
  final LibraryService? library;
  final Future<void> Function(PluginGroup group) onOpenGroup;

  @override
  State<_AssistantAdvancedPage> createState() => _AssistantAdvancedPageState();
}

class _AssistantAdvancedPageState extends State<_AssistantAdvancedPage> {
  Future<void> _open(PluginGroup group) async {
    await widget.onOpenGroup(group);
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return AppPage(
      pageContext: const PageContextData(
        pageType: 'assistant_advanced_settings',
      ),
      title: Text(
        widget.includeExternal ? l.diagExternal : l.assistantAdvancedSettings,
      ),
      body: SettingsListView(
        children: [
          SettingsSection(
            footer: l.assistantAdvancedSettingsHint,
            children: [
              for (final group in [
                ...PluginGroup.advanced,
                if (widget.includeExternal) PluginGroup.external,
              ])
                SettingsRow(
                  key: ValueKey('plugin-group-${group.name}'),
                  snapshotPage: 'plugin-group-${group.name}',
                  icon: group.icon,
                  title: group.label,
                  description: _assistantModeDescription(
                    _assistantMode(widget.library, group),
                    l,
                  ),
                  chevron: true,
                  onTap: () => _open(group),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SettingsSubPage extends StatelessWidget {
  const _SettingsSubPage({
    required this.title,
    required this.sections,
    this.showSectionHeaders = false,
    this.embedded = false,
  });
  final bool embedded;
  final String title;
  final List<Widget> sections;
  final bool showSectionHeaders;
  @override
  Widget build(BuildContext context) {
    final body = SettingsHeaderScope(
      hidden: !showSectionHeaders && sections.length == 1,
      child: embedded
          ? ListView(padding: EdgeInsets.zero, children: sections)
          : SettingsListView(children: sections),
    );
    if (embedded) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            title,
            style: ShadTheme.of(context).textTheme.h3.copyWith(fontSize: 22),
          ),
          const SizedBox(height: 18),
          Expanded(child: body),
        ],
      );
    }
    return AppPage(
      pageContext: const PageContextData(pageType: 'settings_detail'),
      title: Text(title),
      body: body,
    );
  }
}

class _AppearanceSection extends StatelessWidget {
  const _AppearanceSection({super.key});
  @override
  Widget build(BuildContext context) {
    final appearance = AppAppearance.of(context);
    final l = AppLocalizations.of(context);
    final modes = {
      for (final palette in AppPalette.values)
        palette: switch (palette) {
          AppPalette.dark => l.dark,
          AppPalette.light => l.light,
          AppPalette.appletv => l.themeAppleTv,
          AppPalette.blueradiance => l.themeBlueRadiance,
          AppPalette.purplehaze => l.themePurpleHaze,
          AppPalette.wmc => l.themeWmc,
          AppPalette.system => l.system,
        },
    };
    final languages = {
      'system': l.system,
      'en': 'English',
      'zh-Hans': '简体中文',
      'zh-Hant': '繁體中文',
    };
    return SettingsSection(
      title: l.appearance,
      children: [
        SettingsChoiceRow<AppPalette>(
          title: l.themeMode,
          value: appearance.palette,
          options: modes,
          onChanged: appearance.setPalette,
        ),
        SettingsChoiceRow<String>(
          title: l.language,
          value: languages.containsKey(appearance.language)
              ? appearance.language
              : 'system',
          options: languages,
          onChanged: appearance.setLanguage,
        ),
        if (appearance.saveError != null)
          AppAlert.error(
            title: l.preferenceSaveFailed,
            description: l.preferenceSaveRetry,
          ),
      ],
    );
  }
}

class _DeveloperSection extends StatelessWidget {
  const _DeveloperSection({super.key});
  @override
  Widget build(BuildContext context) {
    final appearance = AppAppearance.of(context);
    final l = AppLocalizations.of(context);
    return SettingsSection(
      title: l.developerMode,
      children: [
        SettingsRow(
          title: l.debugToolsSwitch,
          description: l.developerModeDescription,
          control: ShadSwitch(
            key: const ValueKey('developer-mode'),
            value: appearance.developerMode,
            onChanged: appearance.setDeveloperMode,
          ),
        ),
        const ServerEnvironmentSettings(),
      ],
    );
  }
}

class _AboutSection extends StatefulWidget {
  const _AboutSection({super.key});
  @override
  State<_AboutSection> createState() => _AboutSectionState();
}

class _AboutSectionState extends State<_AboutSection> {
  static const _website = 'https://openplayx.com';

  late final _version = PackageInfo.fromPlatform();
  int _taps = 0;
  DateTime? _lastTap;

  Future<void> _openWebsite() async {
    try {
      if (await launchUrl(
        Uri.parse(_website),
        mode: LaunchMode.externalApplication,
      )) {
        return;
      }
    } catch (_) {
      // A missing browser and a rejected launch use the same feedback.
    }
    if (!mounted) return;
    showAppToast(
      context,
      AppLocalizations.of(context).aboutWebsiteOpenFailed,
      kind: FeedbackKind.error,
    );
  }

  /// Consecutive taps on the version number unlock the developer entry for
  /// this APP version; a pause longer than two seconds starts over.
  void _tapVersion() {
    final appearance = AppAppearance.maybeOf(context);
    if (appearance == null) return;
    final l = AppLocalizations.of(context);
    if (appearance.developerEntryUnlocked) {
      showAppToast(context, l.developerEntryAlreadyUnlocked);
      return;
    }
    final now = DateTime.now();
    final last = _lastTap;
    _taps = last != null && now.difference(last) < const Duration(seconds: 2)
        ? _taps + 1
        : 1;
    _lastTap = now;
    final remaining = AppThemeController.developerUnlockTaps - _taps;
    if (remaining <= 0) {
      _taps = 0;
      unawaited(appearance.unlockDeveloperEntry());
      showAppToast(
        context,
        l.developerEntryUnlocked,
        kind: FeedbackKind.success,
      );
    } else if (remaining <= 4) {
      showAppToast(context, l.developerUnlockRemaining(remaining));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return SettingsSection(
      title: l.about,
      children: [
        SettingsRow(
          title: l.aboutWebsite,
          description: _website,
          onTap: _openWebsite,
          chevron: true,
        ),
        SettingsRow(
          title: 'OpenPlayX',
          description: l.aboutDescription,
          control: GestureDetector(
            key: const ValueKey('about-version'),
            behavior: HitTestBehavior.opaque,
            onTap: _tapVersion,
            child: FutureBuilder<PackageInfo>(
              future: _version,
              builder: (context, snapshot) =>
                  Text(snapshot.data?.version ?? ''),
            ),
          ),
        ),
        AppUpdateSettings(service: AppUpdateService.instance),
      ],
    );
  }
}

/// Dedicated editors stay the single place their configuration lives; the
/// plugin page links to them instead of keeping a copy.
PluginEditorOpener pluginEditorOpener({
  LibraryService? library,
  SourceManager? sources,
  VoidCallback? onModelSettings,
}) {
  AsrBackendRegistry asrRegistry() =>
      SubtitleGenerationService.current?.backends ??
      AsrBackendRegistry(
        db: library!.configuration,
        models: AsrModelStore(asrModelRoot()),
      );
  return (context, pluginId) async {
    final l = AppLocalizations.of(context);
    Widget page(String title, Widget section) =>
        _SettingsSubPage(title: title, sections: [section]);
    if (pluginId == 'model.llm') {
      onModelSettings?.call();
      return;
    }
    final Widget? target = switch (pluginId) {
      'asr.whisper' when library != null => page(
        l.asrSettingsTitle,
        AsrSettingsSection(registry: asrRegistry()),
      ),
      'metadata.tmdb' when library != null => page(
        'TMDB',
        TmdbSettingsSection(library: library),
      ),
      'metadata.nfo' when library != null && sources != null => page(
        l.scrapeManagement,
        ScrapeManagementSection(library: library, sources: sources),
      ),
      _ => null,
    };
    if (target == null) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        settings: const RouteSettings(name: 'settings_page'),
        builder: (_) => target,
      ),
    );
  };
}

/// Subtitle shown when nothing is remembered for the media, on this device.
class _SubtitleLanguageRow extends StatelessWidget {
  const _SubtitleLanguageRow();

  @override
  Widget build(BuildContext context) {
    final preferences = AppAppearance.of(context);
    final l = AppLocalizations.of(context);
    final value = preferences.subtitleLanguage;
    return SettingsRow(
      icon: AppIcons.captions,
      title: l.subtitleDefaultLanguage,
      description: l.subtitleDefaultLanguageDescription,
      control: DropdownButton<String>(
        key: const ValueKey('settings-subtitle-language'),
        value: value,
        items: [
          DropdownMenuItem(value: 'system', child: Text(l.system)),
          DropdownMenuItem(value: 'off', child: Text(l.subtitleOff)),
          const DropdownMenuItem(value: 'zh', child: Text('中文')),
          const DropdownMenuItem(value: 'en', child: Text('English')),
          if (!const ['system', 'off', 'zh', 'en'].contains(value))
            DropdownMenuItem(value: value, child: Text(value)),
        ],
        onChanged: (v) {
          if (v != null) unawaited(preferences.setSubtitleLanguage(v));
        },
      ),
    );
  }
}

/// Subtitle size on this device; the player offers the same choices.
class _SubtitleSizeRow extends StatelessWidget {
  const _SubtitleSizeRow();

  @override
  Widget build(BuildContext context) {
    final preferences = AppAppearance.of(context);
    final l = AppLocalizations.of(context);
    final theme = ShadTheme.of(context);
    final scale = subtitleScales.contains(preferences.subtitleScale)
        ? preferences.subtitleScale
        : 1.0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SettingsRow(
          icon: AppIcons.captions,
          title: l.subtitleSize,
          control: DropdownButton<double>(
            key: const ValueKey('settings-subtitle-size'),
            value: scale,
            items: [
              for (final s in subtitleScales)
                DropdownMenuItem(value: s, child: Text(formatSubtitleScale(s))),
            ],
            onChanged: (v) {
              if (v != null) unawaited(preferences.setSubtitleScale(v));
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${l.subtitleSizePreviewLabel} (${formatSubtitleScale(scale)})',
                style: theme.textTheme.muted,
              ),
              const SizedBox(height: 6),
              Container(
                key: const ValueKey('settings-subtitle-preview'),
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.85),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: theme.colorScheme.border.withValues(alpha: 0.5),
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  l.subtitleSizePreviewSample,
                  key: const ValueKey('settings-subtitle-preview-text'),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16 * scale,
                    height: 1.3,
                    shadows: const [
                      Shadow(
                        color: Colors.black,
                        blurRadius: 4,
                        offset: Offset(0, 1),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _PlaybackSection extends StatelessWidget {
  const _PlaybackSection();

  @override
  Widget build(BuildContext context) {
    final preferences = AppAppearance.of(context);
    final l = AppLocalizations.of(context);
    return SettingsSection(
      title: l.plMenuPlayback,
      children: [
        SettingsRow(
          title: l.followSystemOrientation,
          description: l.followSystemOrientationDescription,
          control: ShadSwitch(
            key: const ValueKey('follow-system-orientation'),
            value: preferences.followSystemOrientation,
            onChanged: preferences.setFollowSystemOrientation,
          ),
        ),
        if (preferences.saveError != null)
          AppAlert.error(
            title: l.preferenceSaveFailed,
            description: l.preferenceSaveRetry,
          ),
      ],
    );
  }
}

String _appearanceSummary(BuildContext context, AppLocalizations l) {
  final appearance = AppAppearance.maybeOf(context);
  if (appearance == null) return l.settingsAppearanceHint;
  final themeLabel = switch (appearance.palette) {
    AppPalette.dark => l.dark,
    AppPalette.light => l.light,
    AppPalette.appletv => l.themeAppleTv,
    AppPalette.blueradiance => l.themeBlueRadiance,
    AppPalette.purplehaze => l.themePurpleHaze,
    AppPalette.wmc => l.themeWmc,
    AppPalette.system => l.system,
  };
  final languageLabel = switch (appearance.language) {
    'en' => 'English',
    'zh-Hans' => '简体中文',
    'zh-Hant' => '繁體中文',
    _ => l.system,
  };
  return l.settingsAppearanceSummary(themeLabel, languageLabel);
}
