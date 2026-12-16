import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../data/remote_access/connector_binding.dart';
import '../../capabilities/space/space_model.dart';
import '../../l10n/l10n.dart';
import '../shared/adaptive/app_experience.dart';
import '../shared/adaptive/app_page.dart';
import '../shared/components/settings/settings_adaptive.dart';
import 'pairing_scan_page.dart';
import 'pairing_setup_content.dart';

class ConnectorBindingPage extends StatefulWidget {
  const ConnectorBindingPage({super.key, required this.space});
  final SpaceModel space;
  @override
  State<ConnectorBindingPage> createState() => _ConnectorBindingPageState();
}

class _ConnectorBindingPageState extends State<ConnectorBindingPage> {
  final _input = TextEditingController();
  late final String? _space = widget.space.accountId;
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
      widget.space.accountId == _space &&
      widget.space.spaceAdmin;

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
      final approval = await widget.space.lookupConnectorBinding(
        code,
        publicKey: publicKey,
      );
      final keyRequest = approval.keyRequest;
      if (!mounted || !_current) return;
      setState(() => _loading = false);
      final l = AppLocalizations.of(context);
      if (keyRequest &&
          (approval.missingPublicKey || approval.missingSpaceKey)) {
        setState(
          () => _error = approval.missingPublicKey
              ? l.connectorKeyNeedsScan
              : l.connectorKeyMissing,
        );
        return;
      }
      final name = approval.name;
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
      await widget.space.approveConnectorBinding(approval);
      if (mounted && _current) Navigator.pop(context, true);
    } catch (e) {
      if (mounted) {
        final l = AppLocalizations.of(context);
        setState(
          () => _error = e is FormatException
              ? l.connectorBindInvalid
              : SpaceModel.failureCode(e) == 'invalid_challenge'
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
    final l = AppLocalizations.of(context);
    final raw = await Navigator.of(context).push<String>(
      MaterialPageRoute(
        builder: (_) => PairingScanPage(
          validate: ConnectorBindingCode.parse,
          title: l.connectorBindScan,
          instruction: l.pairingConnectorPrepare,
        ),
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
    final isTv = AppExperience.isTelevision(context);
    final canScan =
        !isTv &&
        [
          TargetPlatform.android,
          TargetPlatform.iOS,
          TargetPlatform.macOS,
        ].contains(defaultTargetPlatform);
    final scanDisabledReason = !_current
        ? l.connectorBindAdminRequired
        : isTv
        ? l.pairingScanUnsupportedTv
        : !canScan
        ? l.pairingScanUnsupportedPlatform
        : null;
    return AppPage(
      showAssistant: false,
      title: Text(l.connectorBindTitle),
      pageContext: const PageContextData(pageType: 'connector_binding'),
      body: PairingSetupContent(
        icon: Icons.hub_outlined,
        heading: l.pairingConnectorHeading,
        preparation: l.pairingConnectorPrepare,
        reviewHint: l.pairingConnectorReview,
        scanLabel: l.connectorBindScan,
        controller: _input,
        validate: ConnectorBindingCode.parse,
        onChanged: (_) => _scanned = null,
        busy: _loading,
        enabled: !_busy && _current,
        scanDisabledReason: scanDisabledReason,
        error: !_current ? l.connectorBindAdminRequired : _error,
        inputKey: const ValueKey('connector-binding-code'),
        snapshotManualId: 'space-bind-connector-manual',
        reviewKey: const ValueKey('connector-binding-review'),
        scanKey: const ValueKey('connector-binding-scan'),
        onReview: _bind,
        onScan: canScan ? _scan : null,
      ),
    );
  }
}
