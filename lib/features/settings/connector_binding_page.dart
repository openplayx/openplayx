import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../data/remote_access/connector_binding.dart';
import '../../data/remote_access/relay_subscription.dart';
import '../../data/sync/space_crypto.dart';
import '../../data/sync/sync_service.dart';
import '../../l10n/l10n.dart';
import '../../ui/adaptive/app_experience.dart';
import '../../ui/adaptive/app_page.dart';
import '../../ui/components/settings/settings_adaptive.dart';
import '../../ui/components/settings/settings_section.dart';
import 'pairing_scan_page.dart';

class ConnectorBindingPage extends StatefulWidget {
  const ConnectorBindingPage({super.key, required this.sync});
  final AccountSyncService sync;
  @override
  State<ConnectorBindingPage> createState() => _ConnectorBindingPageState();
}

class _ConnectorBindingPageState extends State<ConnectorBindingPage> {
  final _input = TextEditingController();
  late final String? _space = widget.sync.accountId;
  bool _busy = false, _loading = false;
  String? _error;

  /// The last scanned QR code; its public key is used while the field still
  /// holds that code.
  ({String code, String? publicKey})? _scanned;

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  bool get _current =>
      _space != null &&
      widget.sync.accountId == _space &&
      widget.sync.spaceAdmin;

  Future<void> _bind() async {
    final space = _space;
    if (_busy || !_current || space == null) return;
    setState(() {
      _busy = true;
      _loading = true;
      _error = null;
    });
    try {
      final read = ConnectorBindingCode.read(_input.text);
      final code = read.code;
      final publicKey =
          read.publicKey ??
          (_scanned?.code == code ? _scanned?.publicKey : null);
      final details = await widget.sync.account.connectorBinding(
        code,
        expectedSpace: space,
      );
      // The Connector's QR public key receives the space key, so it can seal
      // the passwords of the services it publishes.
      final keyRequest = details['purpose'] == 'space_key';
      final key = publicKey == null
          ? null
          : await widget.sync.spaces.spaceKey(space);
      if (!mounted || !_current) return;
      setState(() => _loading = false);
      final l = AppLocalizations.of(context);
      if (keyRequest && (publicKey == null || key == null)) {
        setState(
          () => _error = publicKey == null
              ? l.connectorKeyNeedsScan
              : l.connectorKeyMissing,
        );
        return;
      }
      final name = details['name'] as String;
      final confirmed = await showSettingsConfirm(
        context,
        title: keyRequest ? l.connectorKeyTitle : l.connectorBindTitle,
        message: keyRequest
            ? l.connectorKeyConfirm(name)
            : l.connectorBindConfirm(name, space, code),
        confirmLabel: keyRequest
            ? l.connectorKeyApprove
            : l.connectorBindApprove,
        cancelLabel: l.cancel,
      );
      if (!confirmed || !mounted || !_current) return;
      setState(() => _loading = true);
      await widget.sync.account.connectorBinding(
        code,
        expectedSpace: space,
        approve: true,
        keyEnvelope: key == null || publicKey == null
            ? null
            : await SpaceCrypto.envelope(key, publicKey, space),
      );
      if (mounted && _current) Navigator.pop(context, true);
    } catch (e) {
      if (mounted) {
        final l = AppLocalizations.of(context);
        setState(
          () => _error = e is FormatException
              ? l.connectorBindInvalid
              : e is RelayApiException && e.code == 'invalid_challenge'
              ? l.connectorBindExpired
              : l.connectorBindFailed,
        );
      }
    } finally {
      if (mounted)
        setState(() {
          _busy = false;
          _loading = false;
        });
    }
  }

  Future<void> _scan() async {
    final raw = await Navigator.of(context).push<String>(
      MaterialPageRoute(
        builder: (_) => PairingScanPage(validate: ConnectorBindingCode.parse),
      ),
    );
    if (!mounted || raw == null || !_current) return;
    _scanned = ConnectorBindingCode.read(raw);
    _input.text = _scanned!.code;
    await _bind();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final canScan =
        !AppExperience.isTelevision(context) &&
        [
          TargetPlatform.android,
          TargetPlatform.iOS,
          TargetPlatform.macOS,
        ].contains(defaultTargetPlatform);
    return AppPage(
      title: Text(l.connectorBindTitle),
      pageContext: const PageContextData(pageType: 'connector_binding'),
      body: SettingsListView(
        children: [
          Text(l.connectorBindHint),
          const SizedBox(height: 16),
          SelectableText(_space ?? ''),
          const SizedBox(height: 16),
          TextField(
            key: const ValueKey('connector-binding-code'),
            controller: _input,
            enabled: !_busy && _current,
            autocorrect: false,
            enableSuggestions: false,
            textCapitalization: TextCapitalization.characters,
            decoration: InputDecoration(labelText: l.syncSpaceCode),
          ),
          if (_loading) const LinearProgressIndicator(),
          if (_error != null) Text(_error!),
          if (!_current) Text(l.connectorBindAdminRequired),
          if (canScan)
            OutlinedButton(
              key: const ValueKey('connector-binding-scan'),
              onPressed: _busy || !_current ? null : _scan,
              child: Text(l.connectorBindScan),
            ),
          FilledButton(
            key: const ValueKey('connector-binding-review'),
            onPressed: _busy || !_current ? null : _bind,
            child: Text(l.connectorBindApprove),
          ),
        ],
      ),
    );
  }
}
