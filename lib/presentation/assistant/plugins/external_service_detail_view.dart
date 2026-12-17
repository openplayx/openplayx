import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../../assistant/plugins/tools/json_schema_lite.dart';
import '../../../assistant/plugins/external/connector_mcp.dart';
import '../../../assistant/plugins/external/external_service_registry.dart';
import '../../../assistant/plugins/external/external_service_setup.dart';
import '../../shared/components/feedback/app_feedback.dart';
import '../../shared/components/settings/settings_section.dart';
import '../../shared/components/forms/secret_input.dart';
import '../../shared/foundations/icons/app_icons.dart';
import 'official_provider_dialog.dart';
import '../../../assistant/plugins/external/official_provider.dart';
import 'plugin_management_page.dart';
import '../../../l10n/l10n.dart';

/// One custom external capability: what the service is, its tools, and
/// re-check / remove. Re-adding a custom address from 配置 updates it.
/// Connector services follow their directory; their local access token can
/// be entered here without enabling shared credential recovery.
class ExternalServiceDetailView extends StatefulWidget {
  const ExternalServiceDetailView({
    super.key,
    required this.setup,
    required this.serviceId,
    this.onRemoved,
  });
  final ExternalServiceSetup setup;
  final String serviceId;
  final VoidCallback? onRemoved;

  @override
  State<ExternalServiceDetailView> createState() =>
      _ExternalServiceDetailViewState();
}

class _ExternalServiceDetailViewState extends State<ExternalServiceDetailView> {
  bool _busy = false;
  bool _toolsExpanded = false;
  String? _error;

  ExternalServiceRegistry get registry => widget.setup.registry;

  @override
  void didUpdateWidget(covariant ExternalServiceDetailView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.serviceId != widget.serviceId) {
      _toolsExpanded = false;
      _error = null;
    }
  }

  Future<void> _configureToken(ExternalService service) async {
    final stored = await registry.token(service.id);
    if (!mounted) return;
    final token = await showDialog<String>(
      context: context,
      builder: (_) => _ConnectorTokenDialog(initial: stored ?? ''),
    );
    if (token == null || !mounted) return;
    final current = registry.get(service.id);
    if (current == null) return;
    await registry.save(current.copyWith(available: false), token: token);
    if (mounted) await _recheck(registry.get(service.id)!);
  }

  Future<void> _recheck(ExternalService s) async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await widget.setup.recheck(s);
      if (mounted) {
        showAppToast(
          context,
          appStrings.extConnectionOk,
          kind: FeedbackKind.success,
        );
      }
    } on ExternalServiceException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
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

  static String _aiSummary(ExternalService s) {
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

  @override
  Widget build(BuildContext context) => StreamBuilder<void>(
    stream: registry.changes.stream,
    builder: (context, _) {
      final s = registry.get(widget.serviceId);
      if (s == null) {
        return Center(child: Text(appStrings.extRemoved));
      }
      final publicProvider =
          OfficialProvider.forService(s.id)?.isPublic == true;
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
                control: publicProvider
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
                title: appStrings.extAiCalls,
                description: _aiSummary(s),
              ),
            ],
          ),
          SettingsSection(
            key: const ValueKey('external-tools'),
            title: appStrings.extToolsTitle(s.tools.length),
            children: [
              if (s.tools.isEmpty)
                SettingsRow(title: appStrings.extNoTools)
              else ...[
                SettingsRow(
                  key: const ValueKey('external-tools-toggle'),
                  title: _toolsExpanded
                      ? appStrings.extHideRawTools
                      : appStrings.extShowRawTools,
                  accent: true,
                  control: Icon(
                    _toolsExpanded ? AppIcons.collapse : AppIcons.expand,
                  ),
                  onTap: () => setState(() => _toolsExpanded = !_toolsExpanded),
                ),
                if (_toolsExpanded)
                  for (final t in s.tools)
                    SettingsRow(title: t, description: _toolNote(s, t)),
              ],
            ],
          ),
          SettingsSection(
            children: [
              if (s.id == OfficialProvider.tavily.id)
                SettingsRow(
                  title: appStrings.extOfficialUpdateKey,
                  description: appStrings.extOfficialKeyNotice,
                  onTap: _busy
                      ? null
                      : () => showTavilyKeyDialog(context, widget.setup),
                ),
              if (fromConnector)
                SettingsRow(
                  key: const ValueKey('external-local-token'),
                  title: appStrings.extLocalToken,
                  description: appStrings.extLocalTokenHint,
                  onTap: _busy ? null : () => _configureToken(s),
                ),
              SettingsRow(
                key: const ValueKey('external-recheck'),
                title: appStrings.extRecheck,
                accent: true,
                onTap: _busy ? null : () => _recheck(s),
              ),
              if (!fromConnector)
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
    },
  );
}

class _ConnectorTokenDialog extends StatefulWidget {
  const _ConnectorTokenDialog({required this.initial});
  final String initial;
  @override
  State<_ConnectorTokenDialog> createState() => _ConnectorTokenDialogState();
}

class _ConnectorTokenDialogState extends State<_ConnectorTokenDialog> {
  late final _token = TextEditingController(text: widget.initial);
  @override
  void dispose() {
    _token.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(appStrings.extLocalToken),
    content: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(appStrings.extLocalTokenHint),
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
        onPressed: _token.text.trim().isEmpty
            ? null
            : () => Navigator.pop(context, _token.text.trim()),
        child: Text(appStrings.save),
      ),
    ],
  );
}
