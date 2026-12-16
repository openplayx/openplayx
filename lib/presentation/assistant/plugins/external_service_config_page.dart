import 'package:flutter/material.dart';

import '../../../assistant/plugins/external/external_presets.dart';
import '../../../assistant/plugins/external/external_service_registry.dart';
import '../../../assistant/plugins/external/external_service_setup.dart';
import '../../../assistant/plugins/external/official_provider.dart';
import 'official_provider_dialog.dart';
import '../../shared/adaptive/app_page.dart';
import '../../shared/components/feedback/app_feedback.dart';
import '../../shared/components/forms/form_actions.dart';
import '../../shared/components/forms/secret_input.dart';
import '../../shared/components/forms/settings_text_input.dart';
import '../../shared/components/settings/settings_section.dart';
import '../../shared/foundations/icons/app_icons.dart';
import '../../../l10n/l10n.dart';

/// 外部能力 → 配置: one address and token. The App connects over MCP, reads
/// what the service is and which tools it offers, and saves it as a custom
/// external capability. Presets the user removed are listed first and come
/// back with one tap.
class ExternalServiceConfigPage extends StatefulWidget {
  const ExternalServiceConfigPage({super.key, required this.setup});
  final ExternalServiceSetup setup;

  @override
  State<ExternalServiceConfigPage> createState() =>
      _ExternalServiceConfigPageState();
}

class _ExternalServiceConfigPageState extends State<ExternalServiceConfigPage> {
  final _url = TextEditingController();
  final _token = SecretController();
  final _name = TextEditingController();
  ExternalServiceProbe? _probe;
  String? _error;

  /// What is running (shown in the action bar), or null when idle.
  String? _busyLabel;
  bool get _busy => _busyLabel != null;

  @override
  void dispose() {
    _url.dispose();
    _token.dispose();
    _name.dispose();
    super.dispose();
  }

  void _edited() {
    if (_probe != null || _error != null) {
      setState(() {
        _probe = null;
        _error = null;
      });
    }
  }

  Future<void> _run(String busyLabel, Future<void> Function() task) async {
    if (_busy) return;
    setState(() {
      _busyLabel = busyLabel;
      _error = null;
    });
    try {
      await task();
    } on ExternalServiceException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } on FormatException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } catch (_) {
      if (mounted) setState(() => _error = appStrings.actionFailedRetry);
    } finally {
      if (mounted) setState(() => _busyLabel = null);
    }
  }

  Future<void> _connect() => _run(appStrings.extConnecting, () async {
    final probe = await widget.setup.probe(_url.text, _token.text);
    if (mounted) setState(() => _probe = probe);
  });

  Future<void> _save() => _run(appStrings.saving, () async {
    final probe = _probe;
    if (probe == null) return;
    final saved = await widget.setup.save(probe, _token.text, name: _name.text);
    _added(saved);
  });

  Future<void> _restore(ExternalService preset) =>
      _run(appStrings.saving, () async {
        await ExternalPresets.restore(widget.setup.registry, preset);
        _added(preset);
      });

  Future<void> _configureOfficial(OfficialProvider provider) async {
    if (provider.needsKey) {
      final saved = await showTavilyKeyDialog(context, widget.setup);
      if (saved != null) _added(saved);
      return;
    }
    await _run(appStrings.extConnecting, () async {
      final saved = await widget.setup.connectOfficial(provider);
      _added(saved);
    });
  }

  void _added(ExternalService service) {
    if (!mounted) return;
    showAppToast(
      context,
      appStrings.extAdded(service.displayName),
      kind: FeedbackKind.success,
    );
    Navigator.of(context).pop(true);
  }

  Widget _field(
    String key,
    String label,
    TextEditingController controller, {
    String? placeholder,
    TextInputType? keyboard,
  }) => SettingsRow(
    title: label,
    stacked: true,
    control: controller is SecretController
        ? SecretInput(
            key: ValueKey(key),
            controller: controller,
            enabled: !_busy,
            placeholder: placeholder,
            onChanged: (_) => _edited(),
          )
        : SettingsTextInput(
            key: ValueKey(key),
            controller: controller,
            enabled: !_busy,
            keyboardType: keyboard,
            example: placeholder,
            onChanged: (_) => _edited(),
          ),
  );

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final probe = _probe;
    final presets = ExternalPresets.missing(widget.setup.registry);
    final providers = OfficialProvider.values.where(
      (provider) => widget.setup.registry.get(provider.id) == null,
    );
    return AppPage(
      showAssistant: false,
      pageContext: const PageContextData(
        pageType: 'external_service_configuration',
      ),
      title: Text(l.extConfigureTitle),
      body: SettingsListView(
        children: [
          if (providers.isNotEmpty)
            SettingsSection(
              title: l.extOfficialProviders,
              children: [
                for (final provider in providers)
                  SettingsRow(
                    key: ValueKey('external-${provider.id}'),
                    title: provider.label,
                    description: switch (provider) {
                      OfficialProvider.tvmaze => l.extOfficialTvmaze,
                      OfficialProvider.anilist => l.extOfficialAnilist,
                      OfficialProvider.tavily => l.extOfficialTavily,
                    },
                    control: Text(
                      provider.needsKey
                          ? l.extOfficialConnectTavily
                          : l.extOfficialEnable,
                    ),
                    onTap: _busy ? null : () => _configureOfficial(provider),
                  ),
              ],
            ),
          if (_error != null) AppAlert.error(title: _error!),
          if (presets.isNotEmpty)
            SettingsSection(
              key: const ValueKey('external-presets'),
              title: l.extPresets,
              children: [
                for (final p in presets)
                  SettingsRow(
                    key: ValueKey('external-restore-${p.id}'),
                    title: p.displayName,
                    description: l.extPresetHint,
                    control: const Icon(AppIcons.add),
                    onTap: _busy ? null : () => _restore(p),
                  ),
              ],
            ),
          SettingsSection(
            footer: l.extConfigureFooter,
            children: [
              _field(
                'external-url',
                l.extServiceAddress,
                _url,
                placeholder: 'https://bt.example.com',
                keyboard: TextInputType.url,
              ),
              _field('external-token', l.extAccessToken, _token),
              _field('external-name', l.extNameOptional, _name),
            ],
          ),
          if (probe != null)
            SettingsSection(
              key: const ValueKey('external-detected'),
              title: l.extDetected,
              children: [
                SettingsRow(
                  title: probe.title.isNotEmpty ? probe.title : probe.baseUrl,
                  description: [
                    if (probe.version.isNotEmpty) l.extVersion(probe.version),
                    l.extToolCount(probe.tools.length),
                  ].join(' · '),
                ),
                if (probe.tools.isNotEmpty)
                  SettingsRow(
                    title: l.extTools,
                    description: probe.tools.join(l.listSeparator),
                  ),
              ],
            ),
          // Connecting is the commit until the service is identified; then
          // saving is.
          FormActions(
            status: _busy ? FormStatus.busy(_busyLabel!) : FormStatus.idle,
            [
              if (probe == null)
                FormAction.primary(
                  l.extConnect,
                  _busy ? null : _connect,
                  key: const ValueKey('external-connect'),
                )
              else
                FormAction.primary(
                  l.save,
                  _busy ? null : _save,
                  key: const ValueKey('external-save'),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
