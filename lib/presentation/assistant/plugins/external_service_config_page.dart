import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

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

enum ExternalServiceScope {
  all,
  metadata,
  mcp;

  bool get acceptsAddress => this == all || this == mcp;
  bool get showsPresets => this == all;

  bool includesProvider(OfficialProvider provider) => switch (this) {
    all => true,
    metadata => provider != OfficialProvider.tavily,
    mcp => false,
  };

  bool includesService(ExternalService service) {
    if (this == all) return true;
    if (service.id == ExternalPresets.tavilyId) return showsPresets;
    final provider = OfficialProvider.forService(service.id);
    return provider == null ? this == mcp : includesProvider(provider);
  }
}

/// 外部能力 → 配置: one address and token. The App connects over MCP, reads
/// what the service is and which tools it offers, and saves it as a custom
/// external capability. Presets the user removed are listed first and come
/// back with one tap.
class ExternalServiceConfigPage extends StatefulWidget {
  const ExternalServiceConfigPage({
    super.key,
    required this.setup,
    this.scope = ExternalServiceScope.all,
    this.provider,
  });
  final ExternalServiceSetup setup;
  final ExternalServiceScope scope;
  final OfficialProvider? provider;

  @override
  State<ExternalServiceConfigPage> createState() =>
      _ExternalServiceConfigPageState();
}

class _ExternalServiceConfigPageState extends State<ExternalServiceConfigPage> {
  final _url = TextEditingController();
  final _token = SecretController();
  final _name = TextEditingController();
  ExternalServiceProbe? _probe;
  String? _urlError;
  String? _tokenError;
  String? _globalError;
  Future<void> Function()? _lastAction;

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

  String _sanitizeError(String raw) {
    var text = raw.replaceAll(
      RegExp(r'Bearer\s+\S+', caseSensitive: false),
      'Bearer [REDACTED]',
    );
    final secret = _token.text.trim();
    if (secret.isNotEmpty) {
      text = text.replaceAll(secret, '[REDACTED]');
    }
    return text.trim().isEmpty ? appStrings.actionFailedRetry : text;
  }

  void _onUrlEdited() {
    if (_probe != null || _urlError != null || _globalError != null) {
      setState(() {
        _probe = null;
        _urlError = null;
        _globalError = null;
      });
    }
  }

  void _onTokenEdited() {
    if (_probe != null || _tokenError != null || _globalError != null) {
      setState(() {
        _probe = null;
        _tokenError = null;
        _globalError = null;
      });
    }
  }

  void _onNameEdited() {
    if (_globalError != null) {
      setState(() => _globalError = null);
    }
  }

  Future<void> _run(String busyLabel, Future<void> Function() task) async {
    if (_busy) return;
    _lastAction = () => _run(busyLabel, task);
    setState(() {
      _busyLabel = busyLabel;
      _urlError = null;
      _tokenError = null;
      _globalError = null;
    });
    try {
      await task();
    } on ExternalServiceException catch (e) {
      if (!mounted) return;
      final message = _sanitizeError(e.message);
      setState(() {
        switch (e.code) {
          case 'invalid_url' || 'https_required':
            _urlError = message;
          case 'token_missing' || 'unauthorized':
            _tokenError = message;
          default:
            _globalError = message;
        }
      });
    } on FormatException catch (e) {
      if (mounted) {
        setState(() => _urlError = _sanitizeError(e.message));
      }
    } catch (_) {
      if (mounted) {
        setState(() => _globalError = appStrings.actionFailedRetry);
      }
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
    final saved = await widget.setup.save(
      probe,
      _token.text,
      name: _name.text,
      allowAiOnInsert: false,
    );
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
    BuildContext context,
    String key,
    String label,
    TextEditingController controller, {
    String? placeholder,
    TextInputType? keyboard,
    String? errorText,
    Key? errorKey,
    VoidCallback? onChanged,
  }) {
    final theme = ShadTheme.of(context);
    final input = controller is SecretController
        ? SecretInput(
            key: ValueKey(key),
            controller: controller,
            enabled: !_busy,
            placeholder: placeholder,
            onChanged: (_) => onChanged?.call(),
          )
        : SettingsTextInput(
            key: ValueKey(key),
            controller: controller,
            enabled: !_busy,
            keyboardType: keyboard,
            example: placeholder,
            onChanged: (_) => onChanged?.call(),
          );
    return SettingsRow(
      title: label,
      stacked: true,
      control: errorText == null
          ? input
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                input,
                const SizedBox(height: 6),
                Text(
                  errorText,
                  key: errorKey,
                  style: theme.textTheme.small.copyWith(
                    color: theme.colorScheme.destructive,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final probe = _probe;
    final scope = widget.scope;
    final mcp = scope == ExternalServiceScope.mcp;
    final confirming = mcp && probe != null;
    final presets = scope.showsPresets && widget.provider == null
        ? ExternalPresets.missing(widget.setup.registry)
        : const <ExternalService>[];
    final providers = OfficialProvider.values.where(
      (provider) =>
          scope.includesProvider(provider) &&
          (widget.provider == null || provider == widget.provider) &&
          widget.setup.registry.get(provider.id) == null,
    );
    return AppPage(
      showAssistant: false,
      pageContext: const PageContextData(
        pageType: 'external_service_configuration',
      ),
      title: Text(
        widget.provider?.label ??
            (scope == ExternalServiceScope.mcp
                ? (confirming ? l.pluginMcpConfirm : l.pluginMcpManualPage)
                : l.extConfigureTitle),
      ),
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
          if (_globalError != null)
            AppAlert.error(
              key: const ValueKey('external-global-error'),
              title: _globalError!,
              action: ShadButton.outline(
                key: const ValueKey('external-global-retry'),
                size: ShadButtonSize.sm,
                enabled: !_busy,
                onPressed: () async {
                  final retry = _lastAction;
                  if (retry != null) {
                    await retry();
                  } else if (_probe == null) {
                    await _connect();
                  } else {
                    await _save();
                  }
                },
                child: Text(l.retry),
              ),
            ),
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
          if (scope.acceptsAddress && !confirming)
            SettingsSection(
              footer: l.extConfigureFooter,
              children: [
                _field(
                  context,
                  'external-name',
                  l.extNameOptional,
                  _name,
                  onChanged: _onNameEdited,
                ),
                _field(
                  context,
                  'external-url',
                  l.extServiceAddress,
                  _url,
                  placeholder: 'https://example.com/mcp',
                  keyboard: TextInputType.url,
                  errorText: _urlError,
                  errorKey: const ValueKey('external-url-error'),
                  onChanged: _onUrlEdited,
                ),
                _field(
                  context,
                  'external-token',
                  l.pluginMcpTokenOptional,
                  _token,
                  errorText: _tokenError,
                  errorKey: const ValueKey('external-token-error'),
                  onChanged: _onTokenEdited,
                ),
              ],
            ),
          if (mcp && probe != null) ...[
            SettingsSection.cards(
              title: l.extDetected,
              children: [
                SettingsRow(
                  title: probe.title.isNotEmpty ? probe.title : probe.baseUrl,
                  description: probe.endpoint,
                ),
              ],
            ),
            if (probe.tools.isNotEmpty)
              SettingsSection.cards(
                key: const ValueKey('external-detected'),
                title: l.extTools,
                children: [
                  for (final tool in probe.tools)
                    SettingsRow(
                      title: tool,
                      description:
                          probe.toolDefs
                                  .where(
                                    (definition) => definition['name'] == tool,
                                  )
                                  .firstOrNull?['description']
                              as String?,
                    ),
                ],
              ),
          ] else if (probe != null)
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
          if (mcp && probe != null)
            SettingsSection.cards(
              children: [
                SettingsRow(
                  title: l.pluginMcpAllowAi,
                  description: l.pluginMcpAllowAiLater,
                  control: ShadSwitch(
                    key: const ValueKey('mcp-confirm-ai-access'),
                    value:
                        widget.setup.registry
                            .byBaseUrl(probe.baseUrl)
                            ?.aiEnabled ??
                        false,
                    enabled: false,
                    onChanged: null,
                  ),
                ),
              ],
            ),
          // Connecting is the commit until the service is identified; then
          // saving is.
          if (scope.acceptsAddress)
            FormActions(
              status: _busy ? FormStatus.busy(_busyLabel!) : FormStatus.idle,
              [
                if (probe == null)
                  FormAction.primary(
                    mcp ? l.pluginMcpDetect : l.extConnect,
                    _busy ? null : _connect,
                    key: const ValueKey('external-connect'),
                  )
                else
                  FormAction.primary(
                    mcp ? l.pluginMcpConfirm : l.save,
                    _busy ? null : _save,
                    key: const ValueKey('external-save'),
                  ),
                if (mcp)
                  FormAction(
                    confirming ? l.pluginMcpEditDetails : l.cancel,
                    _busy
                        ? null
                        : () {
                            if (confirming) {
                              setState(() {
                                _probe = null;
                                _globalError = null;
                                _lastAction = null;
                              });
                            } else {
                              Navigator.of(context).pop(false);
                            }
                          },
                  ),
              ],
            ),
        ],
      ),
    );
  }
}
