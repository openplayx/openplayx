import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../l10n/generated/app_localizations.dart';
import '../../assistant/conversation/assistant_store.dart';
import '../shared/adaptive/snapshot_navigation.dart';
import '../shared/components/forms/form_actions.dart';
import '../shared/components/forms/secret_input.dart';
import '../shared/components/forms/settings_text_input.dart';
import '../shared/components/settings/settings_section.dart';
import '../shared/foundations/tokens/app_semantic_colors.dart';
import '../shared/foundations/tokens/app_spacing.dart';
import 'controllers/model_config_controller.dart';
import 'widgets/ai_failure_message.dart';
import '../shared/components/feedback/app_feedback.dart';

/// Platform service by default, with an optional custom provider form.
/// Embedded in the AI page's model settings.
class AssistantModelSettings extends StatefulWidget {
  const AssistantModelSettings({
    super.key,
    required this.store,
    this.onSaved,
    this.probe,
    this.startOnCustom = false,
  });
  final AssistantStore store;
  final bool startOnCustom;

  /// Called after a successful save (e.g. to refresh plugin status).
  final Future<void> Function()? onSaved;

  /// Optional test hook overriding the network model probe.
  final Future<({bool replies, bool tools})> Function(
    AssistantConfig config,
    String secret,
  )?
  probe;
  @override
  State<AssistantModelSettings> createState() => _AssistantModelSettingsState();
}

class _AssistantModelSettingsState extends State<AssistantModelSettings> {
  late final _c = ModelConfigController(
    store: widget.store,
    onSaved: widget.onSaved,
    probe: widget.probe,
    startOnCustom: widget.startOnCustom,
  )..addListener(_changed);

  bool _snapshotPreviewActive = false;
  bool? _snapshotPrevUsePlatform;
  ModelConfigResult? _snapshotPrevResult;

  void _changed() {
    if (mounted) setState(() {});
  }

  void _openTestedUnsavedPreview() {
    _snapshotPrevUsePlatform = _c.usePlatform;
    _snapshotPrevResult = _c.result;
    _c.setUsePlatform(false);
    _c.setSnapshotPreviewResult(
      const ModelConfigResult(ModelConfigOutcome.connectionOk),
    );
    setState(() => _snapshotPreviewActive = true);
  }

  void _closeTestedUnsavedPreview() {
    if (!_snapshotPreviewActive) return;
    final prevUsePlatform = _snapshotPrevUsePlatform;
    final prevResult = _snapshotPrevResult;
    _snapshotPreviewActive = false;
    _snapshotPrevUsePlatform = null;
    _snapshotPrevResult = null;
    if (prevUsePlatform != null) {
      _c.setUsePlatform(prevUsePlatform);
    }
    _c.setSnapshotPreviewResult(prevResult);
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  bool get _busy => _c.busy;

  String _message(ModelConfigResult r, AppLocalizations l) =>
      switch (r.outcome) {
        ModelConfigOutcome.connectionOk => l.aiConnectionOk,
        ModelConfigOutcome.connectionOkNoTools => l.aiConnectionOkNoTools,
        ModelConfigOutcome.saved => l.aiSettingsApplied,
        ModelConfigOutcome.invalidSettings => l.aiInvalidSettings,
        ModelConfigOutcome.keyRequired => l.aiKeyRequired,
        ModelConfigOutcome.modelFailure => aiFailureMessage(r.failureCode!, l),
        ModelConfigOutcome.timeout => l.aiTimeout,
        ModelConfigOutcome.saveFailed => l.aiSaveFailed,
      };

  Future<void> _save() async {
    final l = AppLocalizations.of(context);
    // A plain "saved" is a toast; the action bar keeps test results/errors.
    if (await _c.save() && mounted) {
      showAppToast(context, l.aiSettingsSaved, kind: FeedbackKind.success);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    Widget field(
      String label,
      TextEditingController controller, {
      TextInputType? keyboardType,
      String? example,
    }) {
      // A changed provider or model must be tested again for tools.
      void changed(String _) => _c.edited();
      final input = controller is SecretController
          ? SecretInput(
              controller: controller,
              enabled: !_busy,
              onChanged: changed,
              placeholder: example,
            )
          : SettingsTextInput(
              controller: controller,
              enabled: !_busy,
              keyboardType: keyboardType,
              onChanged: changed,
              example: example,
            );
      return widget.startOnCustom
          ? SettingsFieldRow.form(title: label, field: input)
          : SettingsRow(title: label, stacked: true, control: input);
    }

    if (widget.startOnCustom) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SettingsSection.form(
            key: const ValueKey('ai-model-fields'),
            title: l.pluginLanguageModelSection,
            footer: l.aiCustomServiceHint,
            children: [
              field(
                l.aiEndpoint,
                _c.endpoint,
                keyboardType: TextInputType.url,
                example: AssistantConfig.exampleEndpoint,
              ),
              field(l.aiModel, _c.model, example: AssistantConfig.exampleModel),
              field(
                l.aiApiKey,
                _c.key,
                example: _c.key.hasStored ? l.aiKeySaved : 'sk-…',
              ),
            ],
          ),
          FormActions(
            status: _busy
                ? FormStatus.busy(
                    _c.task == ModelConfigTask.testing
                        ? l.aiCheckingConnection
                        : l.saving,
                  )
                : _c.result == null
                ? FormStatus.idle
                : FormStatus.result(
                    _message(_c.result!, l),
                    failed: !_c.result!.ok,
                  ),
            [
              FormAction.primary(
                l.pluginVerifyAndSave,
                _busy
                    ? null
                    : () => _c.save(
                        verify: true,
                        active: () =>
                            context.mounted &&
                            (ModalRoute.of(context)?.isCurrent ?? true),
                      ),
                key: const ValueKey('ai-save'),
              ),
            ],
          ),
        ],
      );
    }

    final testedUnsaved =
        _c.result?.outcome == ModelConfigOutcome.connectionOk ||
        _c.result?.outcome == ModelConfigOutcome.connectionOkNoTools;
    final semantic = AppSemanticColors.of(context);
    final theme = ShadTheme.of(context);

    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ShadTabs<bool>(
          key: const ValueKey('ai-mode-tabs'),
          value: _c.usePlatform,
          onChanged: _busy ? null : _c.setUsePlatform,
          tabs: [
            for (final cloud in [true, false])
              ShadTab(
                enabled: !_busy,
                key: ValueKey(cloud ? 'ai-tab-cloud' : 'ai-tab-local'),
                value: cloud,
                trailing: _c.activeUsePlatform == cloud
                    ? const Icon(Icons.check, size: 14)
                    : null,
                child: Flexible(
                  child: Text(
                    cloud ? l.remoteTabCloud : l.aiTabCustomApi,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
          ],
        ),
        SettingsSection(
          footer: _c.usePlatform ? l.aiPlatformPrivacy : l.aiCustomServiceHint,
          children: [
            SettingsRow(
              title: _c.activeUsePlatform == _c.usePlatform
                  ? l.remoteModeActive
                  : l.remoteModeInactive,
              control: Icon(
                _c.activeUsePlatform == _c.usePlatform
                    ? Icons.check_circle
                    : Icons.radio_button_unchecked,
                size: 20,
              ),
            ),
          ],
        ),
        if (!_c.usePlatform)
          SettingsSection(
            key: const ValueKey('ai-model-fields'),
            title: l.aiCustomService,
            footer: l.aiProviderDescription,
            children: [
              field(
                l.aiEndpoint,
                _c.endpoint,
                keyboardType: TextInputType.url,
                example: AssistantConfig.exampleEndpoint,
              ),
              field(l.aiModel, _c.model, example: AssistantConfig.exampleModel),
              field(
                l.aiApiKey,
                _c.key,
                example: _c.key.hasStored ? l.aiKeySaved : 'sk-…',
              ),
            ],
          ),
        if (!_c.usePlatform)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: Text(l.aiTestBeforeSaveHint, style: theme.textTheme.muted),
          ),
        if (testedUnsaved)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: Semantics(
              liveRegion: true,
              child: Container(
                key: const ValueKey('ai-model-tested-unsaved-banner'),
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: AppSpacing.sm,
                ),
                decoration: BoxDecoration(
                  color: semantic.warningSurface,
                  borderRadius: BorderRadius.circular(AppSpacing.sm),
                  border: Border.all(
                    color: semantic.warning.withValues(alpha: 0.4),
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: AppSpacing.sm,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Icon(
                        Icons.info_outline,
                        size: 16,
                        color: semantic.warning,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        _message(_c.result!, l),
                        style: theme.textTheme.small.copyWith(
                          color: semantic.warning,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        FormActions(
          secondaryFirstOnCompact: true,
          status: switch (_c.task) {
            ModelConfigTask.testing => FormStatus.busy(l.aiCheckingConnection),
            ModelConfigTask.saving => FormStatus.busy(l.saving),
            null => switch (_c.result) {
              null => FormStatus.idle,
              _ when testedUnsaved => FormStatus.idle,
              final r => FormStatus.result(_message(r, l), failed: !r.ok),
            },
          },
          [
            FormAction(
              l.aiTestConnection,
              _busy ? null : _c.test,
              key: const ValueKey('ai-test'),
            ),
            FormAction.primary(
              _c.activeUsePlatform == _c.usePlatform
                  ? l.save
                  : _c.usePlatform
                  ? l.remoteEnableCloud
                  : l.aiEnableCustomApi,
              _busy ? null : _save,
              key: const ValueKey('ai-save'),
            ),
          ],
        ),
      ],
    );
    if (!snapshotTourRequested) return content;
    return SnapshotPageLink(
      id: 'ai-model-tested-unsaved',
      state: SnapshotState.expanded,
      open: _snapshotPreviewActive || _busy ? null : _openTestedUnsavedPreview,
      child: SnapshotPageContent(
        id: 'ai-model-tested-unsaved',
        active: _snapshotPreviewActive,
        close: _closeTestedUnsavedPreview,
        child: content,
      ),
    );
  }
}
