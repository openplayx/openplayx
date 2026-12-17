import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../../assistant/plugins/tools/json_schema_lite.dart';
import '../../../assistant/plugins/external/connector_mcp.dart';
import '../../../assistant/plugins/external/external_service_registry.dart';
import '../../../assistant/plugins/external/external_service_setup.dart';
import '../../../assistant/plugins/external/external_tools.dart';
import '../../shared/components/feedback/app_feedback.dart';
import '../../shared/components/settings/settings_section.dart';
import '../../shared/components/forms/form_actions.dart';
import '../../shared/components/forms/secret_input.dart';
import '../../shared/foundations/tokens/app_spacing.dart';
import 'plugin_ai_methods.dart';
import '../../../assistant/plugins/external/official_provider.dart';
import 'plugin_management_page.dart';
import '../../../l10n/l10n.dart';

/// One custom external capability: what the service is, its tools, and
/// re-check / remove. Re-adding a custom address from 配置 updates it.
/// Unavailable Connector services can be recovered here with a local token.
class ExternalServiceDetailView extends StatefulWidget {
  const ExternalServiceDetailView({
    super.key,
    required this.setup,
    required this.serviceId,
    this.externalTools,
    this.onRemoved,
  });
  final ExternalServiceSetup setup;
  final String serviceId;
  final ExternalTools? externalTools;
  final VoidCallback? onRemoved;

  @override
  State<ExternalServiceDetailView> createState() =>
      _ExternalServiceDetailViewState();
}

class _ExternalServiceDetailViewState extends State<ExternalServiceDetailView> {
  bool _busy = false;
  bool _toolsExpanded = false;
  String? _error;
  FormStatus? _accessStatus;

  ExternalServiceRegistry get registry => widget.setup.registry;

  @override
  void didUpdateWidget(covariant ExternalServiceDetailView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.serviceId != widget.serviceId) {
      _busy = false;
      _toolsExpanded = false;
      _error = null;
      _accessStatus = null;
    }
  }

  Future<void> _configureToken(ExternalService service) async {
    final fromConnector = ConnectorMcpServices.owns(service.id);
    final token = await showDialog<String>(
      context: context,
      builder: (_) => _ExternalTokenDialog(
        title: fromConnector
            ? appStrings.extLocalToken
            : appStrings.pluginMcpUpdateToken,
        hint: fromConnector ? appStrings.extLocalTokenHint : null,
        allowEmpty: !fromConnector,
      ),
    );
    if (token == null || !mounted) return;
    final current = registry.get(service.id);
    if (current == null) return;
    if (fromConnector) {
      await registry.save(current.copyWith(available: false), token: token);
      if (registry.get(service.id) case final updated? when mounted) {
        await _recheck(updated);
      }
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final probe = await widget.setup.probe(current.endpoint, token);
      if (registry.get(current.id) == null) return;
      await widget.setup.save(probe, token);
      if (mounted) {
        showAppToast(
          context,
          appStrings.extConnectionOk,
          kind: FeedbackKind.success,
        );
      }
    } on ExternalServiceException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } catch (_) {
      if (mounted) setState(() => _error = appStrings.actionFailedRetry);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _recheck(ExternalService s) async {
    if (_busy) return;
    final fromConnector = ConnectorMcpServices.owns(s.id);
    setState(() {
      _busy = true;
      _error = null;
      if (fromConnector) {
        _accessStatus = FormStatus.busy(appStrings.aiCheckingConnection);
      }
    });
    FormStatus result;
    try {
      await widget.setup.recheck(s);
      result = FormStatus.success(appStrings.extConnectionOk);
    } on ExternalServiceException catch (e) {
      result = FormStatus.error(e.message);
    } catch (_) {
      result = FormStatus.error(appStrings.actionFailedRetry);
    }
    if (!mounted || widget.serviceId != s.id) return;
    setState(() {
      _busy = false;
      if (fromConnector) {
        _accessStatus = result;
      } else if (result.kind == FormStatusKind.error) {
        _error = result.message;
      }
    });
    if (!fromConnector && result.kind == FormStatusKind.success) {
      showAppToast(context, result.message, kind: FeedbackKind.success);
    }
  }

  Future<void> _remove(ExternalService s) async {
    final ok = await showShadDialog<bool>(
      context: context,
      builder: (context) => ShadDialog(
        title: Text(appStrings.extRemoveConfirmTitle(s.displayName)),
        actions: [
          ShadButton.ghost(
            onPressed: () => Navigator.pop(context, false),
            child: Text(appStrings.cancel),
          ),
          ShadButton(
            key: const ValueKey('external-remove-confirm'),
            onPressed: () => Navigator.pop(context, true),
            child: Text(appStrings.remove),
          ),
        ],
        child: Text(appStrings.extRemoveConfirmMessage),
      ),
    );
    if (ok != true) return;
    await registry.remove(s.id);
    widget.onRemoved?.call();
  }

  /// Why a listed tool is not offered to the AI, or its description.
  static String? _toolNote(ExternalService s, String tool) {
    final def = s.toolDefs.where((d) => d['name'] == tool).firstOrNull;
    if (def == null) return appStrings.extNeedsRecheck;
    final schema = def['inputSchema'] is Map
        ? def['inputSchema'] as Map
        : const {'type': 'object'};
    final problem = JsonSchemaLite.unsupported(schema);
    if (problem != null) return appStrings.extToolAiUnavailable(problem);
    final readOnly =
        def['annotations'] is Map &&
        (def['annotations'] as Map)['readOnlyHint'] == true;
    final text = def['description'] as String?;
    return [?text, if (!readOnly) appStrings.extToolNeedsConfirm].join(' · ');
  }

  String _aiSummary(ExternalService s) {
    if (!registry.allowsAi(s.id)) return appStrings.remoteModeInactive;
    if (!s.available) return appStrings.extAiServiceUnavailable;
    if (s.toolDefs.isEmpty && s.tools.isNotEmpty) {
      return appStrings.extAiNeedsRecheck;
    }
    final usable = s.toolDefs.where((d) {
      final schema = d['inputSchema'] is Map
          ? d['inputSchema'] as Map
          : const {'type': 'object'};
      return JsonSchemaLite.unsupported(schema) == null;
    }).length;
    return appStrings.extAiSummary(usable, s.tools.length);
  }

  Widget _presetDetail(ExternalService s, OfficialProvider? provider) {
    final canRemove = provider == OfficialProvider.tavily;
    final (title, description) = switch (provider) {
      OfficialProvider.tvmaze => (
        appStrings.pluginPublicService,
        appStrings.extOfficialTvmaze,
      ),
      OfficialProvider.anilist => (
        appStrings.pluginPublicService,
        appStrings.extOfficialAnilist,
      ),
      OfficialProvider.tavily => (
        appStrings.pluginWebCustomTitle,
        appStrings.pluginWebCustomSummary,
      ),
      null => (appStrings.pluginPlatformService, appStrings.webSearchCloudHint),
    };
    final tools = widget.externalTools;
    final names = tools?.registeredNames(s.id).toSet() ?? const <String>{};
    final methods = provider?.isPublic == true
        ? tools?.registry.available
              .where((tool) => names.contains(tool.name))
              .toList()
        : tools?.availableWebTools(serviceId: s.id);
    return SettingsListView(
      children: [
        if (_error != null)
          AppAlert.error(key: const ValueKey('external-error'), title: _error!),
        SettingsSection(
          title: appStrings.detailOverview,
          children: [SettingsRow(title: title, description: description)],
        ),
        AiToolMethodsSection(
          key: ValueKey(s.id),
          title: appStrings.aiTools,
          methods: methods ?? [],
          emptyLabel: !s.available ? appStrings.extAiServiceUnavailable : null,
          collapsible: provider?.isPublic == true,
        ),
        if (!s.available || canRemove)
          SettingsSection(
            children: [
              if (!s.available)
                SettingsRow(
                  key: const ValueKey('external-recheck'),
                  title: appStrings.plgRefreshStatus,
                  accent: true,
                  onTap: _busy ? null : () => _recheck(s),
                ),
              if (canRemove)
                SettingsRow(
                  key: const ValueKey('external-remove'),
                  title: appStrings.remove,
                  destructive: true,
                  onTap: _busy ? null : () => _remove(s),
                ),
            ],
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) => StreamBuilder<void>(
    stream: registry.changes.stream,
    builder: (context, _) {
      final s = registry.get(widget.serviceId);
      if (s == null) {
        return Center(child: Text(appStrings.extRemoved));
      }
      final provider = OfficialProvider.forService(s.id);
      if (provider != null || s.id == WebSearchMode.cloudServiceId) {
        return _presetDetail(s, provider);
      }
      final fromConnector = ConnectorMcpServices.owns(s.id);
      final connectorName = fromConnector
          ? ConnectorMcpServices.current?.entryFor(s.id)?.connectorName ?? ''
          : '';
      return SettingsListView(
        children: [
          if (_error != null)
            AppAlert.error(
              key: const ValueKey('external-error'),
              title: _error!,
            ),
          SettingsSection(
            key: const ValueKey('external-overview'),
            title: appStrings.detailOverview,
            children: [
              SettingsRow(
                title: s.displayName,
                description: [
                  if (s.label.isNotEmpty) s.label,
                  if (s.version.isNotEmpty) appStrings.extVersion(s.version),
                ].join(' · '),
                control: fromConnector
                    ? null
                    : Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          StatusBadge(
                            label: appStrings.statusConfigured,
                            positive: true,
                          ),
                          const SizedBox(width: 4),
                          ExternalServiceStatusBadge(
                            key: ValueKey('external-detail-status-${s.id}'),
                            status: s.status,
                          ),
                        ],
                      ),
              ),
              if (fromConnector)
                SettingsRow(
                  key: const ValueKey('external-connector'),
                  title: appStrings.connectorSources,
                  description: [
                    if (connectorName.isNotEmpty) connectorName,
                    Uri.parse(s.endpoint).path,
                  ].join(' · '),
                )
              else
                SettingsRow(title: appStrings.address, description: s.endpoint),
              SettingsRow(
                key: const ValueKey('external-ai'),
                title: appStrings.pluginMcpAllowAi,
                description: _aiSummary(s),
                control: ShadSwitch(
                  key: const ValueKey('external-ai-switch'),
                  value: registry.allowsAi(s.id),
                  onChanged: (value) => registry.setAiEnabled(s.id, value),
                ),
              ),
            ],
          ),
          if (fromConnector)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.lg),
              child: FormActions(status: _accessStatus, [
                FormAction(
                  appStrings.extCheckAccess,
                  _busy ? null : () => _recheck(s),
                  key: const ValueKey('external-check-access'),
                ),
              ]),
            ),
          SettingsSection(
            key: const ValueKey('external-tools'),
            title: appStrings.extToolsTitle(s.tools.length),
            children: [
              if (s.tools.isEmpty)
                SettingsRow(title: appStrings.extNoTools)
              else ...[
                aiToolDetailsToggle(
                  context,
                  key: const ValueKey('external-tools-toggle'),
                  expanded: _toolsExpanded,
                  onTap: () => setState(() => _toolsExpanded = !_toolsExpanded),
                ),
                if (_toolsExpanded)
                  for (final t in s.tools)
                    SettingsRow(title: t, description: _toolNote(s, t)),
              ],
            ],
          ),
          if (!fromConnector || !s.available)
            SettingsSection(
              children: [
                SettingsRow(
                  key: const ValueKey('external-local-token'),
                  title: fromConnector
                      ? appStrings.extLocalToken
                      : appStrings.pluginMcpUpdateToken,
                  description: fromConnector
                      ? appStrings.extLocalTokenHint
                      : null,
                  onTap: _busy ? null : () => _configureToken(s),
                ),
                if (!fromConnector) ...[
                  SettingsRow(
                    key: const ValueKey('external-recheck'),
                    title: appStrings.extRecheck,
                    accent: true,
                    onTap: _busy ? null : () => _recheck(s),
                  ),
                  SettingsRow(
                    key: const ValueKey('external-remove'),
                    title: appStrings.remove,
                    destructive: true,
                    onTap: _busy ? null : () => _remove(s),
                  ),
                ],
              ],
            ),
        ],
      );
    },
  );
}

class _ExternalTokenDialog extends StatefulWidget {
  const _ExternalTokenDialog({
    required this.title,
    this.hint,
    required this.allowEmpty,
  });
  final String title;
  final String? hint;
  final bool allowEmpty;
  @override
  State<_ExternalTokenDialog> createState() => _ExternalTokenDialogState();
}

class _ExternalTokenDialogState extends State<_ExternalTokenDialog> {
  final _token = TextEditingController();
  @override
  void dispose() {
    _token.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(widget.title),
    content: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.hint case final hint?) Text(hint),
        SecretInput(
          key: const ValueKey('external-local-token-input'),
          controller: _token,
          placeholder: appStrings.extAccessToken,
          onChanged: (_) => setState(() {}),
        ),
      ],
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: Text(appStrings.cancel),
      ),
      FilledButton(
        onPressed: !widget.allowEmpty && _token.text.trim().isEmpty
            ? null
            : () => Navigator.pop(context, _token.text.trim()),
        child: Text(appStrings.save),
      ),
    ],
  );
}
