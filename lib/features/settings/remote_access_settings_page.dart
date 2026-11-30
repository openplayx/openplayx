import 'dart:async';

import 'package:flutter/material.dart';

import 'account_sync_page.dart';
import '../../capabilities/library/library_service.dart';

import '../../data/remote_access/remote_access_service.dart';
import '../../capabilities/sources/source_manager.dart';
import '../sources/view/hidden_connector_sources.dart';
import '../../ui/adaptive/app_page.dart';
import '../../ui/components/forms/form_actions.dart';
import '../../ui/components/settings/settings_section.dart';
import '../../ui/components/feedback/app_feedback.dart';
import '../../l10n/l10n.dart';

/// The App's network layer: one Relay connection (sing-box outbound) and the
/// frpc proxies it offers. Sources pick a proxy in their own settings.
class RemoteAccessSettingsPage extends StatefulWidget {
  const RemoteAccessSettingsPage({
    super.key,
    required this.sources,
    this.library,
  });
  final SourceManager sources;
  final LibraryService? library;
  @override
  State<RemoteAccessSettingsPage> createState() =>
      _RemoteAccessSettingsPageState();
}

class _RemoteAccessSettingsPageState extends State<RemoteAccessSettingsPage> {
  bool _loaded = false;
  bool _expandedDetails = false;
  RemoteAccessService? _service;

  /// What is running (shown in the action bar), or null when idle.
  String? _busyLabel;
  bool get _busy => _busyLabel != null;

  /// The last failure, shown in the action bar until the next action.
  String? _error;

  RemoteNetwork get _network => widget.sources.remoteNetwork;

  @override
  void initState() {
    super.initState();
    unawaited(
      _run(appStrings.loading, () async {
        await widget.sources.load();
        _service = await widget.sources.remoteSettings;
        _loaded = true;
      }),
    );
  }

  Future<void> _run(
    String busyLabel,
    Future<void> Function() action, {
    String? done,
  }) async {
    if (_busy) return;
    setState(() {
      _busyLabel = busyLabel;
      _error = null;
    });
    try {
      await action();
      // Success is a toast; the action bar keeps only failures.
      if (mounted && done != null) {
        showAppToast(context, done, kind: FeedbackKind.success);
      }
    } catch (error) {
      if (mounted) {
        _error = error is FormatException ? error.message : '$error';
      }
    } finally {
      if (mounted) setState(() => _busyLabel = null);
    }
  }

  Future<void> _manageSpace() async {
    final library = widget.library;
    if (_busy || library == null) return;
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        settings: const RouteSettings(name: 'AccountSyncPage'),
        builder: (_) =>
            AccountSyncPage(library: library, sources: widget.sources),
      ),
    );
    if (!mounted) return;
    await _run(AppLocalizations.of(context).loading, () async {
      _service!.account.load();
      if (_service!.account.signedIn) await _service!.refreshPlatform();
    });
  }

  String _nodeLabel(Map<String, dynamic> node, AppLocalizations l) {
    final id = node['nodeId'] as String;
    final name = node['name'] as String;
    final results = _service!.nodeLatencyMs;
    if (!results.containsKey(id)) return name;
    return '$name · ${results[id] == null ? l.remoteNodeUnreachable : l.remoteNodeLatency(results[id]!)}';
  }

  Widget _platform(AppLocalizations l) {
    final service = _service!;
    final profile = service.platformProfile;
    final active = service.activeNode;
    return SettingsSection(
      footer: service.account.signedIn
          ? l.remoteSpaceHint
          : l.remoteSpaceJoinHint,
      children: [
        SettingsRow(
          key: const ValueKey('remote-manage-space'),
          title: l.syncSpaceTitle,
          onTap: widget.library == null || _busy ? null : _manageSpace,
        ),
        if (service.account.signedIn) ...[
          if (profile == null) SettingsRow(title: l.remotePlatformNotLoaded),
          if (profile != null && !profile.valid)
            SettingsRow(title: l.remotePlatformExpired),
          if (profile != null && profile.nodes.isEmpty)
            SettingsRow(title: l.remotePlatformEmpty),
          if (profile != null && profile.proxies.isEmpty)
            SettingsRow(title: l.remotePlatformNoServices),
          if (active != null)
            SettingsRow(
              key: const ValueKey('relay-platform-node'),
              title: l.remotePlatformNode,
              description:
                  '${_nodeLabel(active, l)} · ${service.followsConnector ? l.remotePlatformAutomatic : l.remotePlatformNodeUnavailable}',
            ),
        ],
        if (service.platformError != null)
          SettingsRow(
            title: l.remotePlatformRequestFailed(service.platformError!),
          ),
        // Restoring hidden connector sources lives here, so the Sources page
        // stays free of connector controls when nothing is pending.
        if (service.account.signedIn)
          SettingsRow(
            key: const ValueKey('remote-hidden-sources'),
            title: l.connectorSourcesHidden,
            control: Text(
              '${widget.sources.discoveredSources.where(widget.sources.sourceHidden).length}',
            ),
            onTap: _busy
                ? null
                : () async {
                    await showHiddenConnectorSources(context, widget.sources);
                    if (mounted) setState(() {});
                  },
          ),
        FormActions([
          if (service.account.signedIn)
            FormAction(
              l.refresh,
              _busy ? null : () => _run(l.loading, service.refreshPlatform),
              key: const ValueKey('relay-platform-refresh'),
            ),
        ]),
      ],
    );
  }

  List<Widget> _connection(AppLocalizations l, RemoteNetwork network) {
    final out = network.outbound;
    if (out == null) return const [];
    final tls = out['tls'] as Map? ?? const {};
    return [
      SettingsRow(
        key: const ValueKey('remote-server'),
        title: l.server,
        control: Text('${out['server']}:${out['server_port']}'),
      ),
      SettingsRow(
        title: l.remoteServerName,
        control: Text('${tls['server_name'] ?? ''}'),
      ),
      SettingsRow(
        title: l.remoteCredentials,
        control: Text(l.remoteCredentialsSecure),
      ),
    ];
  }

  List<Widget> _proxies(AppLocalizations l, RemoteNetwork network) {
    final sources = widget.sources.configs;
    return [
      for (final proxy in network.proxies)
        SettingsRow(
          key: ValueKey('remote-proxy-${proxy.name}'),
          title: proxy.displayName,
          description: () {
            final users = sources
                .where((s) => s.remote?.proxy == proxy.name)
                .map((s) => s.titleName)
                .toList();
            return users.isEmpty
                ? l.remoteProxyUnused
                : l.remoteProxyUsedBy(users.join(l.listSeparator));
          }(),
          control: Text(l.remoteProxyPort(proxy.remotePort)),
        ),
    ];
  }

  /// Keep services visible; reveal technical and destructive controls on demand.
  List<Widget> _networkSections(AppLocalizations l, RemoteNetwork network) {
    if (!network.configured) return [];
    final expanded = _expandedDetails;
    final service = _service!;
    return [
      if (network.proxies.isNotEmpty)
        SettingsSection(
          title: l.remoteAvailableServices,
          footer: l.remoteAvailableServicesFooter,
          children: _proxies(l, network),
        ),
      SettingsSection(
        footer: expanded ? l.remoteRelayFooter : null,
        children: [
          SettingsRow(
            key: const ValueKey('remote-connection-details'),
            title: l.remoteConnectionDetails,
            control: Icon(
              expanded ? Icons.expand_less : Icons.expand_more,
              size: 20,
            ),
            onTap: () => setState(() => _expandedDetails = !expanded),
          ),
          if (expanded) ...[
            ..._connection(l, network),
            if (service.platformProfile?.nodes.isNotEmpty == true) ...[
              SettingsRow(title: l.remoteNodeTestHint),
              FormActions([
                FormAction(
                  l.remoteNodeTest,
                  _busy
                      ? null
                      : () => _run(l.loading, service.testPlatformNodes),
                  key: const ValueKey('relay-platform-test'),
                ),
              ]),
            ],
          ],
        ],
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final network = _network;
    final service = _service;
    final missing = widget.sources.configs
        .where(
          (s) => s.remote != null && network.proxy(s.remote!.proxy) == null,
        )
        .toList();
    final status = _busy
        ? FormStatus.busy(_busyLabel!)
        : _error == null
        ? FormStatus.idle
        : FormStatus.error(_error!);
    return AppPage(
      pageContext: const PageContextData(pageType: 'remote_access_settings'),
      title: Text(l.remoteAccess),
      body: SettingsListView(
        children: [
          if (_loaded && service != null) ...[
            _platform(l),
            if (service.account.signedIn) ..._networkSections(l, network),
            if (network.configured && missing.isNotEmpty)
              SettingsSection(
                title: l.remoteNeedsAttention,
                children: [
                  for (final source in missing)
                    SettingsRow(
                      title: source.titleName,
                      description: l.remoteSourceProxyMissing,
                    ),
                ],
              ),
          ],
          FormActions(status: status, const []),
        ],
      ),
    );
  }
}
