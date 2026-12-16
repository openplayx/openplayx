import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../capabilities/speech/asr_backend_config.dart';
import '../../capabilities/speech/http_asr_backend.dart';
import '../../capabilities/speech/openai_asr_backend.dart';
import '../../core/capabilities/speech_recognition_capability.dart';
import '../../l10n/generated/app_localizations.dart';
import '../shared/adaptive/app_page.dart';
import '../shared/components/forms/form_actions.dart';
import '../shared/components/forms/secret_input.dart';
import '../shared/components/forms/settings_text_input.dart';
import '../shared/components/settings/menu_back_scope.dart';
import '../shared/components/settings/settings_section.dart';

class AsrHttpServiceSettingsPage extends StatefulWidget {
  const AsrHttpServiceSettingsPage({
    super.key,
    required this.registry,
    this.existing,
    this.testConnection,
  });

  final AsrBackendRegistry registry;
  final AsrBackendConfig? existing;

  /// Optional test hook overriding the real HTTP probe.
  final Future<AsrBackendStatus> Function(
    AsrBackendConfig config,
    String? token,
  )?
  testConnection;

  @override
  State<AsrHttpServiceSettingsPage> createState() =>
      _AsrHttpServiceSettingsPageState();
}

class _AsrHttpServiceSettingsPageState
    extends State<AsrHttpServiceSettingsPage> {
  late final _name = TextEditingController(text: widget.existing?.name ?? '');
  late final _url = TextEditingController(text: widget.existing?.url ?? '');
  late final _model = DefaultTextController(
    text: widget.existing?.modelId,
    defaultValue: 'whisper-large-v3',
  );
  late final _language = DefaultTextController(
    text: widget.existing?.language,
    defaultValue: 'auto',
  );
  final _token = SecretController();
  final _protocolMenu = ShadPopoverController();
  late bool _insecure = widget.existing?.allowInsecureHttp ?? false;
  late String _protocol = widget.existing?.protocol ?? 'openai';
  bool _testing = false;
  FormStatus? _status;

  @override
  void initState() {
    super.initState();
    final existing = widget.existing;
    if (existing != null) {
      unawaited(_token.loadStored(() => widget.registry.credential(existing)));
    }
    for (final c in [_name, _url, _model, _language, _token]) {
      c.addListener(_clearStatus);
    }
  }

  void _clearStatus() {
    if (mounted && _status != null && !_testing) {
      setState(() => _status = null);
    }
  }

  @override
  void dispose() {
    for (final controller in [_name, _url, _model, _language, _token]) {
      controller.dispose();
    }
    _protocolMenu.dispose();
    super.dispose();
  }

  (AsrBackendConfig?, String?) _validateDraft(AppLocalizations l) {
    final rawUrl = _url.text.trim();
    final uri = Uri.tryParse(rawUrl);
    if (uri == null ||
        !uri.hasAuthority ||
        uri.userInfo.isNotEmpty ||
        uri.hasQuery ||
        !(uri.scheme == 'https' || (uri.scheme == 'http' && _insecure))) {
      return (null, l.asrServiceUrlInvalid);
    }
    final modelId = _model.resolved.trim();
    if (modelId.isEmpty) {
      return (null, l.asrServiceModelRequired);
    }
    final language = _language.resolved.trim();
    if (language != 'auto' && !RegExp(r'^[a-z]{2,3}$').hasMatch(language)) {
      return (null, l.asrServiceLanguageInvalid);
    }
    final existing = widget.existing;
    return (
      AsrBackendConfig(
        id: existing?.id ?? AsrBackendRegistry.newId(),
        kind: 'http',
        protocol: _protocol,
        name: _name.text,
        url: rawUrl,
        modelId: modelId,
        language: language,
        allowInsecureHttp: _insecure,
        uploadConsentAt: existing?.uploadConsentAt,
      ),
      null,
    );
  }

  String _probeFailureMessage(String? reason, AppLocalizations l) =>
      switch (reason) {
        'backend_unauthorized' => l.asrServiceTestUnauthorized,
        'model_not_on_service' => l.asrServiceTestModelMissing,
        'backend_unreachable' => l.asrServiceTestUnreachable,
        'backend_timeout' => l.asrServiceTestTimeout,
        'tls_verification_failed' => l.asrServiceTestTlsFailed,
        _ => l.asrServiceTestFailed,
      };

  Future<void> _test() async {
    if (_testing) return;
    final l = AppLocalizations.of(context);
    final (draft, error) = _validateDraft(l);
    if (draft == null) {
      setState(() => _status = FormStatus.error(error!));
      return;
    }
    setState(() {
      _testing = true;
      _status = FormStatus.busy(l.aiCheckingConnection);
    });
    try {
      final existing = widget.existing;
      final secret = _token.edited.isNotEmpty
          ? _token.edited
          : existing == null
          ? null
          : await widget.registry.credential(existing);
      final AsrBackendStatus result;
      if (widget.testConnection != null) {
        result = await widget.testConnection!(draft, secret);
      } else if (_protocol == 'openplayx') {
        result = await HttpAsrBackend(
          config: draft,
          token: () async => secret,
        ).status();
      } else {
        result = await OpenAiAsrBackend(
          config: draft,
          token: () async => secret,
        ).probe();
      }
      if (!mounted) return;
      setState(() {
        _status = result.available
            ? FormStatus.result(l.asrServiceTestOk, failed: false)
            : FormStatus.error(_probeFailureMessage(result.reason, l));
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _status = FormStatus.error(l.asrServiceTestFailed));
    } finally {
      if (mounted) setState(() => _testing = false);
    }
  }

  void _save() {
    final l = AppLocalizations.of(context);
    final (draft, error) = _validateDraft(l);
    if (draft == null) {
      setState(() => _status = FormStatus.error(error!));
      return;
    }
    try {
      final saved = widget.registry.save(draft);
      widget.registry.selectDefault(saved.id);
      if (_token.edited.isNotEmpty) {
        widget.registry.setToken(saved.id, _token.edited);
      }
      Navigator.of(context).pop(true);
    } on FormatException catch (e) {
      setState(
        () => _status = FormStatus.error(
          e.message == 'url'
              ? l.asrServiceUrlInvalid
              : e.message == 'language'
              ? l.asrServiceLanguageInvalid
              : l.asrServiceInvalid,
        ),
      );
    }
  }

  Future<void> _remove() async {
    await widget.registry.remove(widget.existing!.id);
    if (mounted) Navigator.of(context).pop(true);
  }

  Widget _field(String title, Widget input, {bool requiredField = false}) =>
      SettingsRow(
        title: requiredField ? '$title *' : title,
        stacked: true,
        control: input,
      );

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final isOpenAi = _protocol == 'openai';
    return AppPage(
      showAssistant: false,
      pageContext: const PageContextData(pageType: 'asr_service_settings'),
      title: Text(widget.existing == null ? l.asrAddService : l.asrEditService),
      body: SettingsListView(
        children: [
          SettingsSection(
            footer: l.asrServicePrivacy,
            children: [
              SettingsRow(
                title: l.asrProtocol,
                description: isOpenAi
                    ? l.asrProtocolOpenAiHint
                    : l.asrProtocolOpenPlayXHint,
                control: ListenableBuilder(
                  listenable: _protocolMenu,
                  builder: (_, child) => MenuBackScope(
                    open: _protocolMenu.isOpen,
                    onClose: _protocolMenu.hide,
                    child: child!,
                  ),
                  child: ShadSelect<String>(
                    key: const ValueKey('asr-protocol-select'),
                    popoverController: _protocolMenu,
                    initialValue: _protocol,
                    enabled: !_testing,
                    options: [
                      ShadOption(
                        value: 'openai',
                        child: Text(l.asrOpenAiCompatible),
                      ),
                      const ShadOption(
                        value: 'openplayx',
                        child: Text('OpenPlayX ASR'),
                      ),
                    ],
                    selectedOptionBuilder: (_, value) => Text(
                      value == 'openai'
                          ? l.asrOpenAiCompatible
                          : 'OpenPlayX ASR',
                    ),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() {
                          _protocol = value;
                          _status = null;
                        });
                      }
                    },
                  ),
                ),
              ),
              _field(
                l.asrServiceName,
                SettingsTextInput(controller: _name, enabled: !_testing),
              ),
              _field(
                l.asrServiceUrl,
                SettingsTextInput(
                  key: const ValueKey('asr-service-url'),
                  controller: _url,
                  enabled: !_testing,
                  keyboardType: TextInputType.url,
                  example: isOpenAi
                      ? 'https://api.openai.com/v1'
                      : 'https://asr.example.com',
                ),
                requiredField: true,
              ),
              _field(
                l.asrServiceToken,
                SecretInput(
                  key: const ValueKey('asr-service-token'),
                  controller: _token,
                  enabled: !_testing,
                  placeholder: widget.existing == null
                      ? null
                      : l.metadataTokenStatusSaved,
                ),
              ),
              _field(
                l.asrModel,
                SettingsTextInput(
                  key: const ValueKey('asr-service-model'),
                  controller: _model,
                  enabled: !_testing,
                ),
                requiredField: true,
              ),
              _field(
                l.asrLanguage,
                SettingsTextInput(
                  key: const ValueKey('asr-service-language'),
                  controller: _language,
                  enabled: !_testing,
                ),
              ),
              SettingsRow(
                title: l.asrAllowHttp,
                description: l.asrAllowHttpHint,
                control: ShadSwitch(
                  key: const ValueKey('asr-allow-http'),
                  value: _insecure,
                  enabled: !_testing,
                  onChanged: (value) => setState(() {
                    _insecure = value;
                    _status = null;
                  }),
                ),
              ),
            ],
          ),
          FormActions([
            if (widget.existing != null)
              FormAction.destructive(
                l.asrRemoveService,
                _testing ? null : _remove,
              ),
            FormAction(
              l.aiTestConnection,
              _testing ? null : _test,
              key: const ValueKey('asr-service-test'),
            ),
            FormAction.primary(
              l.save,
              _testing ? null : _save,
              key: const ValueKey('asr-service-save'),
            ),
          ], status: _status),
        ],
      ),
    );
  }
}
