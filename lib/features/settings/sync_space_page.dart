import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../data/remote_access/relay_subscription.dart';
import '../../data/sync/space_crypto.dart';
import '../../data/sync/sync_service.dart';
import '../../data/sync/sync_space_identity.dart';
import '../../l10n/l10n.dart';
import '../../ui/adaptive/app_experience.dart';
import '../../ui/adaptive/app_page.dart';
import '../../ui/components/settings/settings_adaptive.dart';
import '../../ui/components/settings/settings_section.dart';

Future<void> showSyncRecoveryKey(
  BuildContext context,
  AccountSyncService sync, {
  String? initialKey,
}) async {
  final owner = sync.accountId;
  final key = initialKey ?? await sync.spaces.recoveryKey();
  if (!context.mounted || sync.accountId != owner) return;
  await showDialog<void>(
    context: context,
    builder: (_) => _RecoveryKeyDialog(sync: sync, initialKey: key),
  );
}

class _RecoveryKeyDialog extends StatefulWidget {
  const _RecoveryKeyDialog({required this.sync, this.initialKey});
  final AccountSyncService sync;
  final String? initialKey;
  @override
  State<_RecoveryKeyDialog> createState() => _RecoveryKeyDialogState();
}

class _RecoveryKeyDialogState extends State<_RecoveryKeyDialog> {
  late String? _key = widget.initialKey;
  late final String? _owner = widget.sync.accountId;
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
                      widget.sync.accountId != _owner) {
                    return;
                  }
                  setState(() {
                    _busy = true;
                    _failed = false;
                  });
                  try {
                    String key;
                    try {
                      key = await widget.sync.spaces.rotateRecovery();
                    } on RelayApiException catch (error) {
                      if (error.code != 'sync_device_required') rethrow;
                      // Older persisted sessions may not have registered a device.
                      // Repair the binding without enabling background sync.
                      widget.sync.checkAccount(_owner!);
                      await widget.sync.registerDevice(_owner);
                      key = await widget.sync.spaces.rotateRecovery();
                    }
                    if (mounted && widget.sync.accountId == _owner) {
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
  AccountSyncService sync, {
  bool reactivate = false,
}) async {
  final l = AppLocalizations.of(context), input = TextEditingController();
  final current = sync.accountId;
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
    if (reactivate && SyncSpaceIdentity.parseRecovery(key).$1 != current) {
      throw StateError('account_changed');
    }
    await sync.spaces.recover(key);
    sync.accountChanged();
    if (reactivate) {
      await sync.reactivateDevice();
    } else {
      await sync.registerDevice(sync.accountId!);
    }
    return true;
  } finally {
    input.dispose();
  }
}

class SyncSpaceSetupPage extends StatefulWidget {
  const SyncSpaceSetupPage({
    super.key,
    required this.sync,
    required this.loginWithEmail,
  });
  final AccountSyncService sync;
  final Future<bool> Function() loginWithEmail;
  @override
  State<SyncSpaceSetupPage> createState() => _SyncSpaceSetupPageState();
}

class _SyncSpaceSetupPageState extends State<SyncSpaceSetupPage> {
  bool _busy = false, _failed = false;
  String? _stage, _createdKey, _createdOwner;
  Future<void> _run(Future<bool> Function() action) async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _failed = false;
    });
    try {
      if (await action() && mounted) Navigator.pop(context, true);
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
  }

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
          if (_busy) ...[
            const LinearProgressIndicator(),
            Semantics(
              liveRegion: true,
              child: Text(
                _stage ?? l.loading,
                key: const ValueKey('sync-space-progress'),
              ),
            ),
          ],
          if (_failed) Text(l.syncSpaceRequestFailed),
          SettingsSection(
            title: l.syncSpaceTitle,
            children: [
              SettingsRow(
                title: l.syncSpaceCreate,
                control: FilledButton(
                  key: const ValueKey('sync-space-create'),
                  onPressed: _busy
                      ? null
                      : () => _run(() async {
                          if (_createdKey == null) {
                            setState(() => _stage = l.syncSpaceCreating);
                            _createdKey = await widget.sync.spaces.create();
                            _createdOwner = SyncSpaceIdentity.parseRecovery(
                              _createdKey!,
                            ).$1;
                          }
                          if (!mounted) return false;
                          setState(() => _stage = l.syncSpacePreparingDevice);
                          widget.sync.checkAccount(_createdOwner!);
                          await widget.sync.registerDevice(_createdOwner!);
                          widget.sync.checkAccount(_createdOwner!);
                          widget.sync.accountChanged();
                          if (!mounted) return false;
                          setState(() => _busy = false);
                          await showSyncRecoveryKey(
                            this.context,
                            widget.sync,
                            initialKey: _createdKey,
                          );
                          return true;
                        }),
                  child: Text(l.syncSpaceCreate),
                ),
              ),
              SettingsRow(
                title: l.syncSpaceJoin,
                control: OutlinedButton(
                  key: const ValueKey('sync-space-join'),
                  onPressed: _busy
                      ? null
                      : () => _run(
                          () async =>
                              await Navigator.of(context).push<bool>(
                                MaterialPageRoute(
                                  builder: (_) =>
                                      SyncSpaceJoinPage(sync: widget.sync),
                                ),
                              ) ??
                              false,
                        ),
                  child: Text(l.syncSpaceJoin),
                ),
              ),
              SettingsRow(
                title: l.syncSpaceRecover,
                control: OutlinedButton(
                  onPressed: _busy
                      ? null
                      : () =>
                            _run(() => recoverSyncSpace(context, widget.sync)),
                  child: Text(l.syncSpaceRecover),
                ),
              ),
              SettingsRow(
                title: l.syncSpaceEmail,
                control: TextButton(
                  onPressed: _busy ? null : () => _run(widget.loginWithEmail),
                  child: Text(l.syncSpaceEmail),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class SyncSpaceJoinPage extends StatefulWidget {
  const SyncSpaceJoinPage({
    super.key,
    required this.sync,
    this.keyOnly = false,
  });
  final AccountSyncService sync;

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
      final pair = await widget.sync.spaces.startPairing(
        keyOnly: widget.keyOnly,
      );
      final key = pair['public_key'] as String?;
      final safety = key == null ? null : await SpaceCrypto.safetyCode(key);
      if (!mounted) {
        await widget.sync.spaces.cancelPairing();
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
      if (await widget.sync.spaces.claimPairing()) {
        await widget.sync.registerDevice(widget.sync.accountId!);
        _done = true;
        _timer?.cancel();
        widget.sync.spaceKeyChanged();
        widget.sync.accountChanged();
        if (widget.keyOnly) unawaited(widget.sync.synchronize());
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
      unawaited(widget.sync.spaces.cancelPairing().catchError((Object _) {}));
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
                      data: SyncSpaceIdentity.pairingQr(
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
                await widget.sync.spaces.cancelPairing().catchError(
                  (Object _) {},
                );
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
  const SyncSpaceApprovePage({super.key, required this.sync});
  final AccountSyncService sync;
  @override
  State<SyncSpaceApprovePage> createState() => _SyncSpaceApprovePageState();
}

class _SyncSpaceApprovePageState extends State<SyncSpaceApprovePage> {
  final _input = TextEditingController();
  bool _busy = false, _failed = false;
  late final String? _owner = widget.sync.accountId;
  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  /// The joining device's key as the scanned QR shows it.
  String? _scannedKey;

  Future<void> _lookup() async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _failed = false;
    });
    try {
      final pair = await widget.sync.spaces.lookup(_input.text);
      final key = pair['public_key'] as String?;
      // The API must forward the key this device scanned, or nothing at all.
      if (_scannedKey != null && key != _scannedKey) {
        throw StateError('pairing_key_mismatch');
      }
      final safety = key == null ? null : await SpaceCrypto.safetyCode(key);
      if (!mounted || widget.sync.accountId != _owner) return;
      final l = AppLocalizations.of(context);
      setState(() => _busy = false);
      final confirmed = await showSettingsConfirm(
        context,
        title: l.syncSpaceApprove,
        message:
            '${l.syncSpaceVerify}\n\n${pair['name']} (${pair['platform']})\n${pair['code']}'
            '${safety == null ? '' : '\n${l.syncSpaceSafetyCode(safety)}'}',
        confirmLabel: l.syncSpaceApprove,
        cancelLabel: l.syncSpaceReject,
      );
      if (widget.sync.accountId != _owner) return;
      if (confirmed) {
        await widget.sync.spaces.approve(
          pair['code'] as String,
          publicKey: key,
        );
      } else {
        await widget.sync.spaces.reject(pair['code'] as String);
      }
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
      body: SettingsListView(
        children: [
          Text(l.syncSpaceVerify),
          const SizedBox(height: 16),
          TextField(
            key: const ValueKey('sync-space-pair-code'),
            controller: _input,
            onChanged: (_) => _scannedKey = null,
            autocorrect: false,
            enableSuggestions: false,
            textCapitalization: TextCapitalization.characters,
            decoration: InputDecoration(labelText: l.syncSpaceCode),
          ),
          if (_busy) const LinearProgressIndicator(),
          if (_failed) Text(l.syncSpaceRequestFailed),
          if (canScan)
            OutlinedButton(
              onPressed: _busy
                  ? null
                  : () async {
                      final code = await Navigator.of(context).push<String>(
                        MaterialPageRoute(
                          builder: (_) => const _ScanPairingPage(),
                        ),
                      );
                      if (mounted && code != null) {
                        _input.text = SyncSpaceIdentity.pairingCode(code);
                        _scannedKey = SyncSpaceIdentity.pairingKey(code);
                        await _lookup();
                      }
                    },
              child: Text(l.syncSpaceScan),
            ),
          FilledButton(
            key: const ValueKey('sync-space-lookup'),
            onPressed: _busy ? null : _lookup,
            child: Text(l.syncSpaceApprove),
          ),
        ],
      ),
    );
  }
}

class _ScanPairingPage extends StatefulWidget {
  const _ScanPairingPage();
  @override
  State<_ScanPairingPage> createState() => _ScanPairingPageState();
}

class _ScanPairingPageState extends State<_ScanPairingPage>
    with WidgetsBindingObserver {
  final _controller = MobileScannerController(formats: [BarcodeFormat.qrCode]);
  bool _done = false;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!_controller.value.hasCameraPermission) return;
    if (state == AppLifecycleState.resumed && !_done) {
      unawaited(_controller.start().catchError((Object _) {}));
    } else if (state == AppLifecycleState.inactive ||
        state == AppLifecycleState.paused) {
      unawaited(_controller.stop().catchError((Object _) {}));
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    unawaited(_controller.dispose());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l.syncSpaceScan)),
      body: MobileScanner(
        controller: _controller,
        errorBuilder: (_, _) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(l.syncSpaceCameraFallback),
          ),
        ),
        onDetect: (capture) {
          if (_done) return;
          for (final barcode in capture.barcodes) {
            try {
              final raw = barcode.rawValue ?? '';
              SyncSpaceIdentity.pairingCode(raw);
              _done = true;
              // The whole QR: it also carries the joining device's key.
              Navigator.pop(context, raw);
              return;
            } on FormatException {
              continue;
            }
          }
        },
      ),
    );
  }
}
