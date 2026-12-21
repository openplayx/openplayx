import 'dart:async';

import 'device_enrollment_page.dart';
import 'space_password_page.dart';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';

import 'pairing_scan_page.dart';
import 'platform_login_page.dart';
import 'pairing_setup_content.dart';
import 'space_device_review_page.dart';
import 'sync_coverage_page.dart';

import '../../capabilities/space/space_model.dart';
import '../../data/remote_access/social_sign_in.dart';
import '../../l10n/l10n.dart';
import '../shared/adaptive/app_experience.dart';
import '../shared/adaptive/app_page.dart';
import '../shared/adaptive/snapshot_navigation.dart';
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
/// email account.
class SyncSpaceSetupOptions extends StatefulWidget {
  const SyncSpaceSetupOptions({
    super.key,
    required this.space,
    required this.loginWithEmail,
    required this.onConnected,
    this.registerWithEmail,
    this.socialLogin,
    this.onActiveChanged,
  });
  final SpaceModel space;
  final Future<bool> Function() loginWithEmail;
  final Future<bool> Function()? registerWithEmail;
  final Future<bool> Function(SocialProvider)? socialLogin;

  /// True while an action runs. A host that swaps this widget out once the
  /// space exists must keep it until false, so the recovery key still shows.
  final ValueChanged<bool>? onActiveChanged;
  final FutureOr<void> Function() onConnected;
  @override
  State<SyncSpaceSetupOptions> createState() => _SyncSpaceSetupOptionsState();
}

class _SyncSpaceSetupOptionsState extends State<SyncSpaceSetupOptions> {
  bool _busy = false;
  String? _stage, _createdKey, _error;
  Future<void> _run(
    Future<bool> Function() action, {
    bool social = false,
  }) async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    final onActive = widget.onActiveChanged;
    onActive?.call(true);
    try {
      var connected = false;
      try {
        connected =
            await withDeviceEnrollment<bool>(context, widget.space, action) ??
            false;
      } catch (error) {
        if (mounted) {
          final l = AppLocalizations.of(context);
          setState(() {
            _error = social
                ? platformSocialError(l, error)
                : l.syncSpaceRequestFailed;
          });
        }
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

  Future<bool> _join({bool snapshotPreview = false}) => openSyncSpaceJoin(
    context,
    widget.space,
    snapshotPreview: snapshotPreview,
  );

  Future<bool> _recover() async =>
      await Navigator.of(context).push<bool>(
        MaterialPageRoute(
          builder: (_) => SpacePasswordPage(space: widget.space, recover: true),
        ),
      ) ??
      false;

  @override
  Widget build(BuildContext context) {
    final links = <String, VoidCallback?>{
      'space-email-login': widget.loginWithEmail,
      'space-email-register': widget.registerWithEmail,
      'space-create-password': () => collectSpacePassword(context),
      'space-join': () => _join(snapshotPreview: true),
      'space-recover': _recover,
    };
    Widget content = _buildOptions(context);
    for (final entry in links.entries) {
      content = SnapshotPageLink(
        id: entry.key,
        open: _busy ? null : entry.value,
        child: content,
      );
    }
    return content;
  }

  Widget _buildOptions(BuildContext context) {
    final l = AppLocalizations.of(context);
    final windows = Theme.of(context).platform == TargetPlatform.windows;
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
        if (_error case final error?)
          Semantics(liveRegion: true, child: Text(error)),
        if (windows) ...[
          const SyncCoverageEntry(),
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text(
              '${l.syncCoverageSummaryAutoBody} ${l.syncCoverageSummaryLocalBody}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
        ],
        SettingsSection(
          title: l.welcomeAccount,
          children: [
            if (widget.socialLogin case final login?)
              for (final provider in SocialProvider.values.where(
                SocialSignIn.available,
              ))
                PlatformSocialButton(
                  key: ValueKey('sync-space-${provider.name}'),
                  provider: provider,
                  onPressed: _busy
                      ? null
                      : () => _run(() => login(provider), social: true),
                ),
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
          title: l.syncSpaceJoinExisting,
          children: [
            SettingsRow(
              title: l.syncSpaceJoinByDevice,
              icon: Icons.qr_code_2,
              control: OutlinedButton(
                key: const ValueKey('sync-space-join'),
                onPressed: _busy ? null : () => _run(_join),
                child: Text(l.syncSpaceJoinAction),
              ),
            ),
            SettingsRow(
              title: l.syncSpaceRecover,
              icon: Icons.key_outlined,
              control: OutlinedButton(
                key: const ValueKey('sync-space-recover'),
                onPressed: _busy ? null : () => _run(_recover),
                child: Text(l.syncSpaceRecoverAction),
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
              control: OutlinedButton(
                key: const ValueKey('sync-space-create'),
                onPressed: _busy ? null : () => _run(_create),
                child: Text(l.syncSpaceCreateAction),
              ),
            ),
          ],
        ),
        if (!windows)
          SnapshotExpansionTile(
            snapshotId: 'space-setup-details',
            tilePadding: EdgeInsets.zero,
            title: Text(l.flowDetails),
            children: const [SyncCoverageEntry()],
          ),
      ],
    );
  }
}

Future<bool> openSyncSpaceJoin(
  BuildContext context,
  SpaceModel space, {
  bool snapshotPreview = false,
}) async =>
    await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        settings: const RouteSettings(name: 'sync_space_join'),
        builder: (_) =>
            SyncSpaceJoinPage(space: space, snapshotPreview: snapshotPreview),
      ),
    ) ??
    false;

class SyncSpaceJoinPage extends StatefulWidget {
  const SyncSpaceJoinPage({
    super.key,
    required this.space,
    this.keyOnly = false,
    this.snapshotPreview = false,
  });
  final SpaceModel space;
  final bool snapshotPreview;

  /// A device already in the space asks another device for the space key.
  final bool keyOnly;
  @override
  State<SyncSpaceJoinPage> createState() => _SyncSpaceJoinPageState();
}

class _SyncSpaceJoinPageState extends State<SyncSpaceJoinPage>
    with WidgetsBindingObserver {
  bool get _snapshotPreview => widget.snapshotPreview && !kReleaseMode;
  Map<String, dynamic>? _pair;
  String? _safety;
  bool _copiedCode = false;
  Timer? _timer;
  Timer? _countdownTimer;
  Duration? _remaining;
  Future<void>? _pollTask;
  bool _refreshing = false, _approved = false, _done = false;
  String? _failure;

  bool get _needsNewCode =>
      !_approved &&
      (_pair == null ||
          const {
            'pairing_expired',
            'pairing_cancelled',
            'invalid_pairing',
          }.contains(_failure));

  DateTime? _parseExpiresAt(Object? raw) {
    if (raw is num) {
      return DateTime.fromMillisecondsSinceEpoch(raw.toInt());
    }
    if (raw is String && raw.isNotEmpty) {
      return DateTime.tryParse(raw);
    }
    return null;
  }

  String _formatRemaining(Duration remaining) {
    final totalSeconds = (remaining.inMilliseconds + 999) ~/ 1000;
    final clamped = totalSeconds.clamp(0, 86400 * 365);
    final minutes = clamped ~/ 60;
    final seconds = clamped % 60;
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }

  void _syncCountdown({bool startTimer = false}) {
    final expiresAt = _parseExpiresAt(_pair?['expiresAt']);
    if (expiresAt == null || _approved || _done || _failure != null) {
      _countdownTimer?.cancel();
      _countdownTimer = null;
      if (_remaining != null) {
        if (mounted) {
          setState(() => _remaining = null);
        } else {
          _remaining = null;
        }
      }
      return;
    }
    final remaining = expiresAt.difference(DateTime.now());
    if (remaining <= Duration.zero) {
      _timer?.cancel();
      _countdownTimer?.cancel();
      _countdownTimer = null;
      if (mounted) {
        setState(() {
          _remaining = null;
          _failure = 'pairing_expired';
        });
      }
      return;
    }
    if (mounted) {
      setState(() => _remaining = remaining);
    } else {
      _remaining = remaining;
    }
    if (startTimer || _countdownTimer == null) {
      _countdownTimer?.cancel();
      _countdownTimer = Timer.periodic(
        const Duration(seconds: 1),
        (_) => _syncCountdown(),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    if (_snapshotPreview) {
      _pair = const {'code': 'SNAPSHOT00'};
      _safety = '5824';
    } else {
      unawaited(_start());
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _syncCountdown();
    }
  }

  Future<void> _start() async {
    try {
      final pair = await widget.space.startPairing(keyOnly: widget.keyOnly);
      final safety = pair['safety_code'] as String?;
      if (!mounted) return;
      setState(() {
        _pair = pair;
        _safety = safety;
        _copiedCode = false;
        _failure = null;
      });
      _syncCountdown(startTimer: true);
      if (_failure == null) {
        _startPolling();
      }
    } catch (error) {
      if (mounted) setState(() => _failure = SpaceModel.failureCode(error));
    }
  }

  void _startPolling() {
    _timer?.cancel();
    _timer = Timer.periodic(
      const Duration(seconds: 3),
      (_) => unawaited(_poll()),
    );
  }

  Future<void> _retry() async {
    final needsNewCode = _needsNewCode;
    if (needsNewCode) {
      _countdownTimer?.cancel();
      _countdownTimer = null;
    }
    setState(() {
      _failure = null;
      if (needsNewCode) {
        _pair = null;
        _safety = null;
        _remaining = null;
      }
    });
    if (needsNewCode) {
      await _start();
    } else {
      _syncCountdown(startTimer: true);
      if (_failure == null) {
        _startPolling();
        await _poll();
      }
    }
  }

  Future<void> _refreshCode() async {
    if (_refreshing || _approved) return;
    setState(() => _refreshing = true);
    _timer?.cancel();
    _countdownTimer?.cancel();
    _countdownTimer = null;
    try {
      await _pollTask;
      if (!mounted || _approved) return;
      setState(() {
        _pair = null;
        _safety = null;
        _remaining = null;
        _failure = null;
      });
      try {
        await widget.space.cancelPairing();
      } catch (_) {
        // The old local request is cleared even if the server is unreachable.
      }
      if (mounted) await _start();
    } finally {
      if (mounted) setState(() => _refreshing = false);
    }
  }

  Future<void> _poll() async {
    if (_done || !mounted) return;
    if (_pollTask case final task?) return task;
    final task = _claim();
    _pollTask = task;
    try {
      await task;
    } finally {
      _pollTask = null;
    }
  }

  Future<void> _claim() async {
    try {
      if (await withDeviceEnrollment<bool>(
            context,
            widget.space,
            () => widget.space.claimPairing(
              keyOnly: widget.keyOnly,
              onApproved: () {
                _countdownTimer?.cancel();
                _countdownTimer = null;
                if (mounted && !_approved) {
                  setState(() {
                    _approved = true;
                    _remaining = null;
                  });
                }
              },
            ),
          ) ==
          true) {
        _done = true;
        _timer?.cancel();
        _countdownTimer?.cancel();
        _countdownTimer = null;
        if (mounted) Navigator.pop(context, true);
      } else if (_parseExpiresAt(_pair?['expiresAt']) case final expiresAt?
          when !_approved && !expiresAt.isAfter(DateTime.now())) {
        throw StateError('pairing_expired');
      }
    } catch (error) {
      _timer?.cancel();
      _countdownTimer?.cancel();
      _countdownTimer = null;
      if (mounted) {
        setState(() {
          _remaining = null;
          _failure = SpaceModel.failureCode(error);
        });
      }
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _timer?.cancel();
    _countdownTimer?.cancel();
    if (!_approved && !_snapshotPreview) {
      unawaited(widget.space.cancelPairing().catchError((Object _) {}));
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final code = _needsNewCode || _approved ? null : _pair?['code'] as String?;
    final theme = Theme.of(context);
    final preparing = _approved && _failure == null;
    return PopScope(
      canPop: !preparing,
      child: AppPage(
        showAssistant: false,
        title: Text(widget.keyOnly ? l.syncSpaceJoin : l.syncSpaceJoinExisting),
        pageContext: const PageContextData(pageType: 'sync_space_join'),
        body: SettingsListView(
          children: [
            if (code != null) ...[
              Semantics(
                liveRegion: true,
                child: Text(
                  _failure == null ? l.welcomeWaitingApproval : l.welcomeShowQr,
                  style: theme.textTheme.headlineSmall,
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                widget.keyOnly ? l.syncSpaceKeyWaiting : l.syncSpaceWaiting,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              Center(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: QrImageView(
                      semanticsLabel: l.welcomeShowQr,
                      data: _snapshotPreview
                          ? 'OpenPlayX snapshot preview'
                          : SpaceModel.pairingQr(
                              code,
                              _pair?['public_key'] as String?,
                            ),
                      size: 192,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(l.syncSpaceCode, textAlign: TextAlign.center),
              SelectableText(
                code.length > 5
                    ? '${code.substring(0, 5)} ${code.substring(5)}'
                    : code,
                style: theme.textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
              if (_failure == null && !_snapshotPreview)
                Center(
                  child: TextButton.icon(
                    key: const ValueKey('space-join-copy-code'),
                    onPressed: _refreshing
                        ? null
                        : () async {
                            await Clipboard.setData(ClipboardData(text: code));
                            if (mounted && _pair?['code'] == code) {
                              setState(() => _copiedCode = true);
                            }
                          },
                    icon: Icon(_copiedCode ? Icons.check : Icons.copy_outlined),
                    label: Text(l.shadCopy),
                  ),
                ),
              if (_safety != null)
                Text(
                  l.syncSpaceSafetyCode(_safety!),
                  key: const ValueKey('sync-space-safety-code'),
                  textAlign: TextAlign.center,
                ),
              const SizedBox(height: 12),
              Text(
                _remaining != null
                    ? l.syncSpaceExpiresIn(_formatRemaining(_remaining!))
                    : l.syncSpaceExpiresFallback,
                key: const ValueKey('sync-space-expires'),
                style: theme.textTheme.bodySmall,
                textAlign: TextAlign.center,
              ),
            ] else if (_failure == null) ...[
              const Center(child: CircularProgressIndicator()),
              const SizedBox(height: 16),
              Semantics(
                liveRegion: true,
                child: Text(
                  _approved ? l.syncSpaceJoining : l.loading,
                  textAlign: TextAlign.center,
                ),
              ),
            ],
            if (_failure case final failure?) ...[
              const SizedBox(height: 12),
              Semantics(
                liveRegion: true,
                child: Text(
                  switch (failure) {
                    'pairing_expired' => l.welcomePairExpired,
                    'pairing_cancelled' ||
                    'invalid_pairing' => l.welcomePairDeclined,
                    _ => l.syncSpaceRequestFailed,
                  },
                  textAlign: TextAlign.center,
                  style: TextStyle(color: theme.colorScheme.error),
                ),
              ),
              const SizedBox(height: 8),
              FilledButton(
                onPressed: _retry,
                child: Text(_needsNewCode ? l.syncSpaceRetry : l.retry),
              ),
            ],
            if (code != null && _failure == null)
              OutlinedButton(
                key: const ValueKey('space-join-refresh-code'),
                onPressed: _refreshing || _snapshotPreview
                    ? null
                    : _refreshCode,
                child: Text(l.syncSpaceRetry),
              ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: preparing ? null : () => Navigator.pop(context, false),
              child: Text(l.cancel),
            ),
          ],
        ),
      ),
    );
  }
}

class SyncSpaceApprovePage extends StatefulWidget {
  const SyncSpaceApprovePage({super.key, required this.space, this.openPlans});
  final VoidCallback? openPlans;
  final SpaceModel space;
  @override
  State<SyncSpaceApprovePage> createState() => _SyncSpaceApprovePageState();
}

class _SyncSpaceApprovePageState extends State<SyncSpaceApprovePage> {
  final _input = TextEditingController();
  bool _busy = false;
  String? _failure;
  late final String? _owner = widget.space.accountId;
  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  /// The joining device's key as the scanned QR shows it.
  String? _scannedKey;

  bool get _canApprove =>
      widget.space.accountId == _owner && widget.space.spaceAdmin;

  Future<bool?> _review(
    Map<String, dynamic> pair, {
    bool snapshotPreview = false,
  }) => Navigator.of(context).push<bool>(
    MaterialPageRoute(
      builder: (_) => SpaceDeviceReviewPage(
        space: widget.space,
        pair: pair,
        snapshotPreview: snapshotPreview,
        openPlans: widget.openPlans,
      ),
    ),
  );

  Future<void> _lookup() async {
    if (_busy || !_canApprove) return;
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() {
      _busy = true;
      _failure = null;
    });
    try {
      final pair = await widget.space.lookupPairing(
        _input.text,
        scannedKey: _scannedKey ?? SpaceModel.pairingKey(_input.text),
      );
      if (!mounted || !_canApprove) return;
      await widget.space.loadWatchGroups();
      if (!mounted || !_canApprove) return;
      final approved = await _review(pair);
      if (mounted && approved != null) {
        if (approved) {
          final l = AppLocalizations.of(context);
          showAppToast(
            context,
            l.spaceDeviceApproved,
            kind: FeedbackKind.success,
          );
        }
        Navigator.pop(context, approved);
      }
    } catch (error) {
      if (mounted) setState(() => _failure = SpaceModel.failureCode(error));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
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
    final scanDisabledReason = !_canApprove
        ? l.pairingApproveAdminRequired
        : isTv
        ? l.pairingScanUnsupportedTv
        : !canScan
        ? l.pairingScanUnsupportedPlatform
        : null;
    return AppPage(
      showAssistant: false,
      title: Text(l.syncSpaceApprove),
      pageContext: const PageContextData(pageType: 'sync_space_approve'),
      body: SnapshotPageLink(
        id: 'space-device-review',
        open: () => _review(const {
          'name': 'Living Room TV',
          'platform': 'tvOS',
          'code': 'ABCDEGHJ23',
          'safety_code': '5824',
        }, snapshotPreview: true),
        child: PairingSetupContent(
          icon: Icons.devices_outlined,
          heading: l.pairingDeviceHeading,
          preparation: l.pairingDevicePrepare,
          reviewHint: l.pairingDeviceReview,
          scanLabel: l.syncSpaceScan,
          controller: _input,
          validate: SpaceModel.pairingCode,
          onChanged: (_) => _scannedKey = null,
          busy: _busy,
          enabled: _canApprove,
          scanDisabledReason: scanDisabledReason,
          error: _failure == null ? null : spacePairingError(l, _failure!),
          inputKey: const ValueKey('sync-space-pair-code'),
          snapshotManualId: 'space-approve-device-manual',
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
      ),
    );
  }
}
