import 'dart:async';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../data/remote_access/remote_access_service.dart';
import '../../data/remote_access/relay_subscription.dart';
import '../../capabilities/sources/source_manager.dart';
import '../sources/hidden_connector_sources.dart';
import '../shared/components/forms/form_actions.dart';
import '../shared/components/settings/settings_section.dart';
import '../../l10n/l10n.dart';

/// Connection information and diagnostics for the Space's Connectors.
class ConnectorConnectionDetails extends StatefulWidget
    with SettingsRowContent {
  const ConnectorConnectionDetails({super.key, required this.sources});
  final SourceManager sources;

  @override
  State<ConnectorConnectionDetails> createState() =>
      _ConnectorConnectionDetailsState();
}

class _ConnectorConnectionDetailsState
    extends State<ConnectorConnectionDetails> {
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

  Future<void> _run(String busyLabel, Future<void> Function() action) async {
    if (_busy) return;
    setState(() {
      _busyLabel = busyLabel;
      _error = null;
    });
    try {
      await action();
    } catch (error) {
      if (mounted) {
        final l = AppLocalizations.of(context);
        _error = switch (error) {
          RelayApiException(:final code) => l.remotePlatformRequestFailed(code),
          FormatException(:final message) => message,
          _ => l.remoteRelayCheckFailed,
        };
      }
    } finally {
      if (mounted) setState(() => _busyLabel = null);
    }
  }

  String _nodeLabel(Map<String, dynamic> node, AppLocalizations l) {
    final id = node['nodeId'] as String;
    final name = node['name'] as String;
    final results = _service!.nodeLatencyMs;
    if (!results.containsKey(id)) return name;
    return '$name · ${results[id] == null ? l.remoteNodeUnreachable : l.remoteNodeLatency(results[id]!)}';
  }

  String _formatCheckTime(BuildContext context, DateTime value) {
    final time = value.toLocal();
    final locale = Localizations.localeOf(context).toLanguageTag();
    final date = time.year == DateTime.now().year
        ? DateFormat.MMMd(locale)
        : DateFormat.yMMMd(locale);
    return '${date.format(time)} ${DateFormat.Hm(locale).format(time)}';
  }

  List<Widget> _platform(AppLocalizations l) {
    final service = _service!;
    final profile = service.platformProfile;
    final active = service.activeNode;
    final String lastCheckDescription;
    if (!service.account.signedIn) {
      lastCheckDescription = l.remoteRelayUnconfigured;
    } else if (service.platformError != null) {
      lastCheckDescription = l.remoteRelayCheckFailed;
    } else if (service.platformCheckedAt case final checkedAt?) {
      lastCheckDescription = l.remoteRelayLastCheckedAt(
        _formatCheckTime(context, checkedAt),
      );
    } else {
      lastCheckDescription = l.remoteRelayNotChecked;
    }
    return [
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
      SettingsRow(
        key: const ValueKey('relay-last-check'),
        title: l.remoteRelayLastCheck,
        description: lastCheckDescription,
      ),
      if (service.platformError != null)
        SettingsRow(
          title: l.remotePlatformRequestFailed(service.platformError!),
        ),
      // Hidden sources are managed alongside their Space Connectors.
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
    ];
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
                .map((s) => s.displayName)
                .toList();
            return users.isEmpty
                ? l.remoteProxyUnused
                : l.remoteProxyUsedBy(users.join(l.listSeparator));
          }(),
          control: Text(l.remoteProxyPort(proxy.remotePort)),
        ),
    ];
  }

  List<Widget> _networkRows(AppLocalizations l, RemoteNetwork network) {
    if (!network.configured) return [];
    final expanded = _expandedDetails;
    final service = _service!;
    return [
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
        ..._proxies(l, network),
        if (service.platformProfile?.nodes.isNotEmpty == true) ...[
          SettingsRow(title: l.remoteNodeTestHint),
          FormActions([
            FormAction(
              l.remoteNodeTest,
              _busy ? null : () => _run(l.loading, service.testPlatformNodes),
              key: const ValueKey('relay-platform-test'),
            ),
          ]),
        ],
      ],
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (_loaded && service != null) ...[
          ..._platform(l),
          if (service.account.signedIn) ..._networkRows(l, network),
          if (network.configured && missing.isNotEmpty)
            for (final source in missing)
              SettingsRow(
                title: source.displayName,
                description: l.remoteSourceProxyMissing,
              ),
        ],
        FormActions(status: status, const []),
      ],
    );
  }
}
