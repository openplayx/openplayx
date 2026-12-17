import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../assistant/plugins/external/external_presets.dart';
import '../../../assistant/plugins/external/external_service_registry.dart';
import '../../../assistant/plugins/external/external_service_setup.dart';
import '../../../assistant/plugins/external/external_tools.dart';
import '../../../assistant/plugins/external/official_provider.dart';
import '../../../assistant/plugins/tools/tool_registry.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../shared/components/forms/form_actions.dart';
import '../../shared/components/forms/secret_input.dart';
import '../../shared/components/settings/settings_section.dart';
import 'plugin_ai_methods.dart';

class WebSearchSettings extends StatefulWidget {
  const WebSearchSettings({
    super.key,
    required this.setup,
    this.externalTools,
    this.toolRegistry,
  });

  final ExternalServiceSetup setup;
  final ExternalTools? externalTools;
  final ToolRegistry? toolRegistry;

  @override
  State<WebSearchSettings> createState() => _WebSearchSettingsState();
}

class _WebSearchSettingsState extends State<WebSearchSettings> {
  ExternalServiceRegistry get _registry => widget.setup.registry;
  late WebSearchMode _mode = _registry.webSearchMode;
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

  void _choose(WebSearchMode mode) => setState(() {
    _mode = mode;
    _status = FormStatus.idle;
  });

  Future<void> _run({required bool testing}) async {
    if (_busy) return;
    final l = AppLocalizations.of(context);
    setState(() {
      _busy = true;
      _status = FormStatus.busy(testing ? l.aiCheckingConnection : l.saving);
    });
    try {
      if (testing) {
        await _test();
      } else {
        await _save();
      }
      if (!mounted) return;
      setState(() {
        _status = FormStatus.success(
          testing ? l.extConnectionOk : l.aiSettingsSaved,
        );
      });
    } on ExternalServiceException catch (error) {
      if (mounted) setState(() => _status = FormStatus.error(error.message));
    } catch (_) {
      if (mounted) {
        setState(() => _status = FormStatus.error(l.actionFailedRetry));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _getKey() async {
    try {
      if (await launchUrl(
        OfficialProvider.tavilyKeyPage,
        mode: LaunchMode.externalApplication,
      )) {
        return;
      }
    } catch (_) {
      // Use the same feedback slot as the other form actions.
    }
    if (mounted) {
      setState(
        () => _status = FormStatus.error(
          AppLocalizations.of(context).actionFailedRetry,
        ),
      );
    }
  }

  Future<void> _test() async {
    if (_mode == WebSearchMode.custom) {
      final key = _key.edited.isNotEmpty
          ? _key.edited
          : await _registry.token(_mode.serviceId) ?? '';
      await widget.setup.verifyOfficial(OfficialProvider.tavily, key);
      return;
    }
    final service = _registry.get(_mode.serviceId);
    if (service != null) {
      await widget.setup.recheck(service);
    } else {
      await widget.setup.probe(
        ExternalPresets.tavily.baseUrl,
        InstallId(_registry.db).value,
      );
    }
  }

  Future<void> _save() async {
    if (_mode == WebSearchMode.custom && _key.edited.isNotEmpty) {
      await widget.setup.connectOfficial(
        OfficialProvider.tavily,
        key: _key.edited,
        active: () => mounted && (ModalRoute.of(context)?.isCurrent ?? true),
      );
      if (mounted) _key.markSaved();
      return;
    }
    if (_mode == WebSearchMode.cloud &&
        _registry.get(_mode.serviceId) == null) {
      await ExternalPresets.restore(_registry, ExternalPresets.tavily);
    }
    if (mounted) _registry.selectWebSearchMode(_mode);
  }

  @override
  Widget build(BuildContext context) => StreamBuilder<void>(
    stream: _registry.changes.stream,
    builder: (context, _) {
      final l = AppLocalizations.of(context);
      final cloud = _mode == WebSearchMode.cloud;
      final activeMode = _registry.webSearchMode;
      final active =
          _mode == activeMode && _registry.get(_mode.serviceId) != null;
      final canUseSelected =
          cloud ||
          _key.edited.isNotEmpty ||
          _registry.get(WebSearchMode.custom.serviceId) != null;
      final title = active ? l.remoteModeActive : l.remoteModeInactive;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ShadTabs<WebSearchMode>(
            key: const ValueKey('web-search-mode-tabs'),
            value: _mode,
            onChanged: _busy ? null : _choose,
            tabs: [
              for (final mode in WebSearchMode.values)
                ShadTab(
                  key: ValueKey('web-search-${mode.name}'),
                  value: mode,
                  enabled: !_busy,
                  trailing:
                      mode == activeMode &&
                          _registry.get(mode.serviceId) != null
                      ? const Icon(Icons.check, size: 14)
                      : null,
                  child: Text(
                    mode == WebSearchMode.cloud
                        ? l.remoteTabCloud
                        : l.aiTabCustomApi,
                  ),
                ),
            ],
          ),
          SettingsSection(
            footer: cloud ? l.webSearchCloudHint : l.extOfficialTavily,
            children: [
              SettingsRow(
                key: const ValueKey('web-search-active-mode'),
                title: title,
                titlePrefix: active
                    ? pluginAiMethodsPrefix(
                        title: l.webSearchPresetName,
                        names:
                            widget.externalTools?.registeredNames(
                              _mode.serviceId,
                            ) ??
                            const [],
                        registry: widget.toolRegistry,
                      )
                    : null,
                control: Icon(
                  active ? Icons.check_circle : Icons.radio_button_unchecked,
                  size: 20,
                ),
              ),
            ],
          ),
          if (!cloud)
            SettingsSection(
              footer: l.extOfficialKeyNotice,
              children: [
                SettingsRow(
                  title: l.extOfficialKey,
                  stacked: true,
                  control: SecretInput(
                    key: const ValueKey('web-search-tavily-key'),
                    controller: _key,
                    enabled: !_busy,
                    onChanged: (_) => setState(() => _status = FormStatus.idle),
                  ),
                ),
                SettingsRow(
                  title: l.extOfficialGetKey,
                  accent: true,
                  onTap: _busy ? null : _getKey,
                  chevron: true,
                ),
              ],
            ),
          FormActions(secondaryFirstOnCompact: true, status: _status, [
            FormAction(
              l.aiTestConnection,
              !_busy && canUseSelected ? () => _run(testing: true) : null,
              key: const ValueKey('web-search-test'),
            ),
            FormAction.primary(
              l.save,
              !_busy && canUseSelected ? () => _run(testing: false) : null,
              key: const ValueKey('web-search-save'),
            ),
          ]),
        ],
      );
    },
  );
}
