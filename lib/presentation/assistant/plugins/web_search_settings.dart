import 'dart:async';

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../assistant/plugins/external/external_presets.dart';
import '../../../assistant/plugins/external/external_service_registry.dart';
import '../../../assistant/plugins/external/external_service_setup.dart';
import '../../../assistant/plugins/external/external_tools.dart';
import '../../../assistant/plugins/external/official_provider.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../shared/adaptive/app_page.dart';
import '../../shared/components/feedback/app_feedback.dart';
import '../../shared/components/forms/form_actions.dart';
import '../../shared/components/forms/secret_input.dart';
import '../../shared/components/settings/settings_section.dart';
import 'external_service_detail_view.dart';
import 'plugin_ai_methods.dart';

class WebSearchOverview extends StatelessWidget {
  const WebSearchOverview({super.key, required this.setup, this.externalTools});

  final ExternalServiceSetup setup;
  final ExternalTools? externalTools;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final registry = setup.registry;
    void openEditor(WebSearchMode mode) => Navigator.of(context).push(
      MaterialPageRoute<void>(
        settings: const RouteSettings(name: 'WebSearchSettings'),
        builder: (_) => AppPage(
          pageContext: const PageContextData(
            pageType: 'plugin_web_search_service',
          ),
          title: Text(
            mode == WebSearchMode.custom
                ? l.pluginWebCustomTitle
                : l.pluginPlatformService,
          ),
          body: SettingsListView(
            children: [WebSearchSettings(setup: setup, initialMode: mode)],
          ),
        ),
      ),
    );

    return StreamBuilder<void>(
      stream: registry.changes.stream,
      builder: (context, _) {
        final activeMode = registry.webSearchMode;
        final service = registry.get(activeMode.serviceId);
        final webTools = externalTools?.availableWebTools() ?? [];
        final platformActive =
            service != null && activeMode == WebSearchMode.cloud;
        final customActive =
            service != null && activeMode == WebSearchMode.custom;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SettingsSection(
              title: l.pluginWebServiceSection,
              children: [
                SettingsRow(
                  key: const ValueKey('web-search-open-cloud'),
                  radioSelected: platformActive,
                  title: l.pluginPlatformService,
                  description: [
                    if (platformActive) l.pluginCurrentSelection,
                    l.webSearchCloudHint,
                  ].join(' · '),
                  chevron: true,
                  onTap: () => openEditor(WebSearchMode.cloud),
                ),
                SettingsRow(
                  key: const ValueKey('web-search-open-custom'),
                  radioSelected: customActive,
                  title: l.pluginWebCustomTitle,
                  description: [
                    if (customActive) l.pluginCurrentSelection,
                    l.pluginWebCustomSummary,
                  ].join(' · '),
                  chevron: true,
                  onTap: () => openEditor(WebSearchMode.custom),
                ),
              ],
            ),
            if (service != null || webTools.isNotEmpty)
              SettingsSection.cards(
                children: [
                  SettingsRow(
                    title: l.pluginAdvancedInfo,
                    description: l.aiTools,
                    icon: Icons.settings_outlined,
                    chevron: true,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (pageContext) => AppPage(
                          pageContext: const PageContextData(
                            pageType: 'plugin_diagnostics',
                          ),
                          title: Text(l.pluginAdvancedInfo),
                          body: service == null
                              ? SettingsListView(
                                  children: [
                                    AiToolMethodsSection(
                                      title: l.aiTools,
                                      methods: webTools,
                                    ),
                                  ],
                                )
                              : ExternalServiceDetailView(
                                  setup: setup,
                                  serviceId: service.id,
                                  externalTools: externalTools,
                                  onRemoved: () {
                                    if (pageContext.mounted &&
                                        ModalRoute.of(pageContext)?.isCurrent ==
                                            true) {
                                      Navigator.of(pageContext).pop();
                                    }
                                  },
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
    );
  }
}

class WebSearchSettings extends StatefulWidget {
  const WebSearchSettings({
    super.key,
    required this.setup,
    required this.initialMode,
  });

  final ExternalServiceSetup setup;
  final WebSearchMode initialMode;

  @override
  State<WebSearchSettings> createState() => _WebSearchSettingsState();
}

class _WebSearchSettingsState extends State<WebSearchSettings> {
  ExternalServiceRegistry get _registry => widget.setup.registry;
  final _key = SecretController();
  FormStatus _status = FormStatus.idle;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    unawaited(
      _key.loadStored(() => _registry.token(WebSearchMode.custom.serviceId)),
    );
  }

  @override
  void dispose() {
    _key.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_busy) return;
    final mode = widget.initialMode;
    final l = AppLocalizations.of(context);
    setState(() {
      _busy = true;
      _status = FormStatus.busy(
        mode == WebSearchMode.custom ? l.aiCheckingConnection : l.saving,
      );
    });
    try {
      if (mode == WebSearchMode.custom) {
        final key = _key.edited.isNotEmpty
            ? _key.edited
            : await _registry.token(mode.serviceId) ?? '';
        await widget.setup.connectOfficial(
          OfficialProvider.tavily,
          key: key,
          active: () => mounted && (ModalRoute.of(context)?.isCurrent ?? true),
        );
      } else {
        if (_registry.get(mode.serviceId) == null) {
          await ExternalPresets.restore(_registry, ExternalPresets.tavily);
        }
        if (mounted) _registry.selectWebSearchMode(mode);
      }
      if (mounted) {
        showAppToast(
          context,
          mode == WebSearchMode.custom ? l.extConnectionOk : l.aiSettingsSaved,
          kind: FeedbackKind.success,
        );
        Navigator.of(context).pop();
      }
    } on ExternalServiceException catch (error) {
      if (mounted) setState(() => _status = FormStatus.error(error.message));
    } catch (_) {
      if (mounted)
        setState(() => _status = FormStatus.error(l.actionFailedRetry));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _getKey() async {
    try {
      if (await launchUrl(
        OfficialProvider.tavilyKeyPage,
        mode: LaunchMode.externalApplication,
      ))
        return;
    } catch (_) {
      // Report browser failures in the same action area.
    }
    if (mounted) {
      setState(
        () => _status = FormStatus.error(
          AppLocalizations.of(context).actionFailedRetry,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final custom = widget.initialMode == WebSearchMode.custom;
    final platformActive =
        _registry.webSearchMode == WebSearchMode.cloud &&
        _registry.get(WebSearchMode.cloud.serviceId) != null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (custom)
          SettingsSection.form(
            title: l.pluginWebCustomTitle,
            footer: l.extOfficialKeyNotice,
            children: [
              SettingsFieldRow.form(
                title: l.extOfficialKey,
                field: SecretInput(
                  key: const ValueKey('web-search-tavily-key'),
                  controller: _key,
                  enabled: !_busy,
                  onChanged: (_) => setState(() => _status = FormStatus.idle),
                ),
              ),
            ],
          )
        else
          SettingsSection.cards(
            children: [
              SettingsRow(
                title: l.pluginPlatformService,
                description: l.webSearchCloudHint,
              ),
            ],
          ),
        if (custom || !platformActive)
          FormActions(status: _status, [
            FormAction.primary(
              custom ? l.extOfficialVerify : l.pluginSetAsDefault,
              _busy ? null : _save,
              key: const ValueKey('web-search-save'),
            ),
          ]),
        if (custom)
          SettingsSection(
            title: l.pluginSetupSteps,
            children: [
              SettingsRow(
                key: const ValueKey('web-search-get-key'),
                title: l.tavilyGetKeyStep,
                description: l.tavilyGetKeyStepHint,
                chevron: true,
                onTap: _busy ? null : _getKey,
              ),
              SettingsRow(
                title: l.tavilyConnectStep,
                description: l.tavilyConnectStepHint,
              ),
            ],
          ),
      ],
    );
  }
}
