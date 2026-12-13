import 'dart:async';

import 'device_enrollment_page.dart';
import 'space_password_page.dart';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';

import 'pairing_scan_page.dart';
import 'pairing_setup_content.dart';
import 'watch_group_dialog.dart';

import '../../capabilities/space/space_model.dart';
import '../../l10n/l10n.dart';
import '../shared/adaptive/app_experience.dart';
import '../shared/adaptive/app_page.dart';
import '../shared/components/settings/settings_adaptive.dart';
import '../shared/components/feedback/app_feedback.dart';
import '../shared/components/settings/settings_section.dart';

Future<void> showSyncRecoveryKey(
  BuildContext context,
  SpaceModel sync, {
  String? initialKey,
}) async {
  final owner = sync.accountId;
  final key = initialKey ?? await sync.recoveryKey();
  if (!context.mounted || sync.accountId != owner) return;
  await showDialog<void>(
    context: context,
    builder: (_) => _RecoveryKeyDialog(space: sync, initialKey: key),
  );
}

class _RecoveryKeyDialog extends StatefulWidget {
  const _RecoveryKeyDialog({required this.space, this.initialKey});
  final SpaceModel space;
  final String? initialKey;
  @override
  State<_RecoveryKeyDialog> createState() => _RecoveryKeyDialogState();
}

class _RecoveryKeyDialogState extends State<_RecoveryKeyDialog> {
  late String? _key = widget.initialKey;
  late final String? _owner = widget.space.accountId;
  bool _busy = false, _failed = false;
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(l.syncSpaceRecoveryKey),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l.syncSpaceRecoveryWarning),
            const SizedBox(height: 16),
            if (_key != null) SelectableText(_key!) else Text(l.syncSpaceNoKey),
            if (_failed) Text(l.syncSpaceRequestFailed),
          ],
        ),
      ),
      actions: [
        if (_key != null)
          TextButton(
            onPressed: () async {
              await Clipboard.setData(ClipboardData(text: _key!));
            },
            child: Text(l.syncSpaceCopyKey),
          ),
        TextButton(
          onPressed: _busy
              ? null
              : () async {
                  final confirmed = await showSettingsConfirm(
                    context,
                    title: l.syncSpaceRotateKey,
                    message: l.syncSpaceRotateWarning,
                    confirmLabel: l.syncSpaceRotateKey,
                    cancelLabel: l.cancel,
                  );
                  if (!confirmed ||
                      !mounted ||
                      widget.space.accountId != _owner) {
                    return;
                  }
                  setState(() {
                    _busy = true;
                    _failed = false;
                  });
                  try {
                    final key = await widget.space.rotateRecovery();
                    if (mounted && widget.space.accountId == _owner) {
                      setState(() => _key = key);
                    }
                  } catch (_) {
                    if (mounted) setState(() => _failed = true);
                  } finally {
                    if (mounted) setState(() => _busy = false);
                  }
                },
          child: Text(l.syncSpaceRotateKey),
        ),
        FilledButton(
          onPressed: _busy ? null : () => Navigator.pop(context),
          child: Text(l.syncSpaceSavedKey),
        ),
      ],
    );
  }
}

Future<bool> recoverSyncSpace(
  BuildContext context,
  SpaceModel sync, {
  bool reactivate = false,
}) async {
  final l = AppLocalizations.of(context), input = TextEditingController();
  final owner = sync.accountId;
  try {
    final key = await showDialog<String>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(l.syncSpaceRecover),
        content: TextField(
          key: const ValueKey('sync-space-recovery-input'),
          controller: input,
          minLines: 3,
          maxLines: 5,
          autocorrect: false,
          enableSuggestions: false,
          decoration: InputDecoration(labelText: l.syncSpaceRecoveryKey),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c), child: Text(l.cancel)),
          FilledButton(
            onPressed: () => Navigator.pop(c, input.text.trim()),
            child: Text(l.syncSpaceRecover),
          ),
        ],
      ),
    );
    if (key == null) return false;
    await sync.recover(key, reactivate: reactivate, expectedSpace: owner);
    return true;
  } finally {
    input.dispose();
  }
}

class SyncSpaceSetupPage extends StatefulWidget {
  const SyncSpaceSetupPage({
    super.key,
    required this.space,
    required this.loginWithEmail,
    this.registerWithEmail,
  });
  final SpaceModel space;
  final Future<bool> Function() loginWithEmail;
  final Future<bool> Function()? registerWithEmail;
  @override
  State<SyncSpaceSetupPage> createState() => _SyncSpaceSetupPageState();
}

class _SyncSpaceSetupPageState extends State<SyncSpaceSetupPage> {
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return AppPage(
      title: Text(l.syncSpaceTitle),
      pageContext: const PageContextData(pageType: 'sync_space_setup'),
      body: SettingsListView(
        children: [
          Text(l.syncSpaceDescription),
          const SizedBox(height: 20),
          SyncSpaceSetupOptions(
            space: widget.space,
            loginWithEmail: widget.loginWithEmail,
            registerWithEmail: widget.registerWithEmail,
            onConnected: () {
              if (mounted) Navigator.pop(context, true);
            },
          ),
        ],
      ),
    );
  }
}

/// The ways into a space, easiest first: create one, join one this person
/// already has (another device approves, or the recovery key), or use an
/// email account. [confirm] runs once before the first action so the user
/// agrees to what syncing uploads.
class SyncSpaceSetupOptions extends StatefulWidget {
  const SyncSpaceSetupOptions({
    super.key,
    required this.space,
    required this.loginWithEmail,
    required this.onConnected,
    this.registerWithEmail,
    this.confirm,
    this.onActiveChanged,
  });
  final SpaceModel space;
  final Future<bool> Function() loginWithEmail;
  final Future<bool> Function()? registerWithEmail;
  final Future<bool> Function()? confirm;

  /// True while an action runs. A host that swaps this widget out once the
  /// space exists must keep it until false, so the recovery key still shows.
  final ValueChanged<bool>? onActiveChanged;
  final FutureOr<void> Function() onConnected;
  @override
  State<SyncSpaceSetupOptions> createState() => _SyncSpaceSetupOptionsState();
}

class _SyncSpaceSetupOptionsState extends State<SyncSpaceSetupOptions> {
  bool _busy = false, _failed = false, _confirmed = false;
  String? _stage, _createdKey;
  Future<void> _run(Future<bool> Function() action) async {
    if (_busy) return;
    if (!_confirmed && widget.confirm != null) {
      setState(() => _busy = true);
      try {
        _confirmed = await widget.confirm!();
      } finally {
        if (mounted) setState(() => _busy = false);
      }
      if (!_confirmed || !mounted) return;
    }
    setState(() {
      _busy = true;
      _failed = false;
    });
    final onActive = widget.onActiveChanged;
    onActive?.call(true);
    try {
      var connected = false;
      try {
        connected =
            await withDeviceEnrollment<bool>(context, widget.space, action) ??
            false;
      } catch (_) {
        if (mounted) setState(() => _failed = true);
      } finally {
        if (mounted) {
          setState(() {
            _busy = false;
            _stage = null;
          });
        }
      }
      if (connected && mounted) await widget.onConnected();
    } finally {
      onActive?.call(false);
    }
  }

  Future<bool> _create() async {
    final l = AppLocalizations.of(context);
    final choice = await collectSpacePassword(context);
    if (choice == null || !mounted) return false;
    final password = choice.password;
    if (_createdKey == null) {
      setState(() => _stage = l.syncSpaceCreating);
      _createdKey = await widget.space.createSpace();
    }
    if (!mounted) return false;
    setState(() => _stage = l.syncSpacePreparingDevice);
    await widget.space.prepareCreatedSpace(_createdKey!);
    if (!mounted) return false;
    if (password != null) {
      final status = await widget.space.spacePasswordStatus();
      if (status['backup'] == null) {
        await widget.space.setSpacePassword(password);
      } else {
        await widget.space.unlockSpacePassword(password);
      }
      if (mounted)
        showAppToast(context, l.flowPasswordSaved, kind: FeedbackKind.success);
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (_busy && _stage != null) ...[
          const LinearProgressIndicator(),
          Semantics(
            liveRegion: true,
            child: Text(_stage!, key: const ValueKey('sync-space-progress')),
          ),
        ],
        if (_failed) Text(l.syncSpaceRequestFailed),
        SettingsSection(
          title: l.syncSpaceEmailSection,
          children: [
            SettingsRow(
              title: l.syncSpaceEmailLogin,
              icon: Icons.mail_outline,
              control: OutlinedButton(
                key: const ValueKey('sync-space-email-login'),
                onPressed: _busy ? null : () => _run(widget.loginWithEmail),
                child: Text(l.syncSpaceEmailLoginAction),
              ),
            ),
            if (widget.registerWithEmail case final register?)
              SettingsRow(
                title: l.syncSpaceEmailRegister,
                icon: Icons.person_add_alt_outlined,
                control: OutlinedButton(
                  key: const ValueKey('sync-space-email-register'),
                  onPressed: _busy ? null : () => _run(register),
                  child: Text(l.syncSpaceEmailRegisterAction),
                ),
              ),
          ],
        ),
        SettingsSection(
          key: const ValueKey('sync-space-recommended'),
          title: l.syncSpaceRecommended,
          children: [
            SettingsRow(
              title: l.syncSpaceCreate,
              icon: Icons.auto_awesome_outlined,
              accent: true,
              control: FilledButton(
                key: const ValueKey('sync-space-create'),
                onPressed: _busy ? null : () => _run(_create),
                child: Text(l.syncSpaceCreateAction),
              ),
            ),
          ],
        ),
        SettingsSection(
          title: l.syncSpaceJoinExisting,
          children: [
            SettingsRow(
              title: l.syncSpaceJoinByDevice,
              icon: Icons.qr_code_2,
              control: OutlinedButton(
                key: const ValueKey('sync-space-join'),
                onPressed: _busy
                    ? null
                    : () => _run(
                        () async =>
                            await Navigator.of(context).push<bool>(
                              MaterialPageRoute(
                                builder: (_) =>
                                    SyncSpaceJoinPage(space: widget.space),
                              ),
                            ) ??
                            false,
                      ),
                child: Text(l.syncSpaceJoinAction),
              ),
            ),
            SettingsRow(
              title: l.syncSpaceRecover,
              icon: Icons.key_outlined,
              control: OutlinedButton(
                key: const ValueKey('sync-space-recover'),
                onPressed: _busy
                    ? null
                    : () => _run(
                        () async =>
                            await Navigator.of(context).push<bool>(
                              MaterialPageRoute(
                                builder: (_) => SpacePasswordPage(
                                  space: widget.space,
                                  recover: true,
                                ),
                              ),
                            ) ??
                            false,
                      ),
                child: Text(l.syncSpaceRecoverAction),
              ),
            ),
          ],
        ),
        ExpansionTile(
          tilePadding: EdgeInsets.zero,
          title: Text(l.flowDetails),
          children: [
            Text(l.syncSpaceCreateHint),
            const SizedBox(height: 12),
            Text(l.syncSpaceJoinHint),
          ],
        ),
      ],
    );
  }
}

class SyncSpaceJoinPage extends StatefulWidget {
  const SyncSpaceJoinPage({
    super.key,
    required this.space,
    this.keyOnly = false,
  });
  final SpaceModel space;

  /// A device already in the space asks another device for the space key.
  final bool keyOnly;
  @override
  State<SyncSpaceJoinPage> createState() => _SyncSpaceJoinPageState();
}

class _SyncSpaceJoinPageState extends State<SyncSpaceJoinPage> {
  Map<String, dynamic>? _pair;
  String? _safety;
  Timer? _timer;
  bool _polling = false, _failed = false, _done = false;
  @override
  void initState() {
    super.initState();
    unawaited(_start());
  }

  Future<void> _start() async {
    try {
      final pair = await widget.space.startPairing(keyOnly: widget.keyOnly);
      final safety = pair['safety_code'] as String?;
      if (!mounted) {
        await widget.space.cancelPairing();
        return;
      }
      setState(() {
        _pair = pair;
        _safety = safety;
        _failed = false;
      });
      _timer = Timer.periodic(
        const Duration(seconds: 3),
        (_) => unawaited(_poll()),
      );
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    }
  }

  Future<void> _poll() async {
    if (_polling || _done || !mounted) return;
    _polling = true;
    try {
      if (await withDeviceEnrollment<bool>(
            context,
            widget.space,
            () => widget.space.claimPairing(keyOnly: widget.keyOnly),
          ) ==
          true) {
        _done = true;
        _timer?.cancel();
        if (mounted) Navigator.pop(context, true);
      }
    } catch (_) {
      _timer?.cancel();
      if (mounted) setState(() => _failed = true);
    } finally {
      _polling = false;
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    if (!_done) {
      unawaited(widget.space.cancelPairing().catchError((Object _) {}));
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context), code = _pair?['code'] as String?;
    return AppPage(
      title: Text(l.syncSpaceJoin),
      pageContext: const PageContextData(pageType: 'sync_space_join'),
      body: SettingsListView(
        children: [
          Text(widget.keyOnly ? l.syncSpaceKeyWaiting : l.syncSpaceWaiting),
          const SizedBox(height: 24),
          if (code != null)
            Center(
              child: Column(
                children: [
                  Container(
                    color: Colors.white,
                    padding: const EdgeInsets.all(16),
                    child: QrImageView(
                      data: SpaceModel.pairingQr(
                        code,
                        _pair?['public_key'] as String?,
                      ),
                      size: 200,
                    ),
                  ),
                  const SizedBox(height: 16),
                  SelectableText(
                    '${code.substring(0, 5)} ${code.substring(5)}',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  if (_safety != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      l.syncSpaceSafetyCode(_safety!),
                      key: const ValueKey('sync-space-safety-code'),
                    ),
                  ],
                  const SizedBox(height: 16),
                  Text(l.syncSpaceExpires),
                ],
              ),
            )
          else if (!_failed)
            const Center(child: CircularProgressIndicator()),
          if (_failed) ...[
            Text(l.syncSpaceRequestFailed),
            FilledButton(
              onPressed: () async {
                _timer?.cancel();
                await widget.space.cancelPairing().catchError((Object _) {});
                if (mounted) {
                  setState(() {
                    _pair = null;
                    _failed = false;
                  });
                  await _start();
                }
              },
              child: Text(l.syncSpaceRetry),
            ),
          ],
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l.cancel),
          ),
        ],
      ),
    );
  }
}

class SyncSpaceApprovePage extends StatefulWidget {
  const SyncSpaceApprovePage({super.key, required this.space});
  final SpaceModel space;
  @override
  State<SyncSpaceApprovePage> createState() => _SyncSpaceApprovePageState();
}

class _SyncSpaceApprovePageState extends State<SyncSpaceApprovePage> {
  final _input = TextEditingController();
  bool _busy = false, _failed = false;
  late final String? _owner = widget.space.accountId;
  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  /// The joining device's key as the scanned QR shows it.
  String? _scannedKey;

  Future<void> _lookup() async {
    if (_busy || widget.space.accountId != _owner || !widget.space.spaceAdmin)
      return;
    setState(() {
      _busy = true;
      _failed = false;
    });
    try {
      final pair = await widget.space.lookupPairing(
        _input.text,
        scannedKey: _scannedKey,
      );
      final safety = pair['safety_code'] as String?;
      if (!mounted || widget.space.accountId != _owner) return;
      final l = AppLocalizations.of(context);
      setState(() => _busy = false);
      final group = await showWatchGroupDialog(
        context,
        space: widget.space,
        deviceName: pair['name'] as String,
        title: l.syncSpaceApprove,
        details:
            '${l.syncSpaceVerify}\n\n${pair['name']} (${pair['platform']})\n${pair['code']}'
            '${safety == null ? '' : '\n${l.syncSpaceSafetyCode(safety)}'}',
        confirmLabel: l.syncSpaceApprove,
      );
      if (!mounted ||
          widget.space.accountId != _owner ||
          !widget.space.spaceAdmin ||
          group == null)
        return;
      setState(() => _busy = true);
      await widget.space.approvePairing(
        pair['code'] as String,
        publicKey: pair['public_key'] as String?,
        watchGroupId: group.id,
        watchGroupName: group.name,
      );
      if (mounted) Navigator.pop(context);
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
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
      title: Text(l.syncSpaceApprove),
      pageContext: const PageContextData(pageType: 'sync_space_approve'),
      body: PairingSetupContent(
        icon: Icons.devices_outlined,
        heading: l.pairingDeviceHeading,
        preparation: l.pairingDevicePrepare,
        reviewHint: l.pairingDeviceReview,
        scanLabel: l.syncSpaceScan,
        controller: _input,
        validate: SpaceModel.pairingCode,
        onChanged: (_) => _scannedKey = null,
        busy: _busy,
        enabled: widget.space.accountId == _owner && widget.space.spaceAdmin,
        error: _failed ? l.syncSpaceRequestFailed : null,
        inputKey: const ValueKey('sync-space-pair-code'),
        reviewKey: const ValueKey('sync-space-lookup'),
        scanKey: const ValueKey('sync-space-approve-scan'),
        onReview: _lookup,
        onScan: !canScan
            ? null
            : () async {
                final code = await Navigator.of(context).push<String>(
                  MaterialPageRoute(
                    builder: (_) => PairingScanPage(
                      validate: SpaceModel.pairingCode,
                      title: l.syncSpaceScan,
                      instruction: l.pairingDevicePrepare,
                    ),
                  ),
                );
                if (mounted &&
                    code != null &&
                    widget.space.accountId == _owner &&
                    widget.space.spaceAdmin) {
                  _input.text = SpaceModel.pairingCode(code);
                  _scannedKey = SpaceModel.pairingKey(code);
                  await _lookup();
                }
              },
      ),
    );
  }
}
