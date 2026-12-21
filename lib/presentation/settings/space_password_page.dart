import 'dart:async';

import 'package:flutter/material.dart';

import 'sync_space_page.dart';
import '../../capabilities/space/space_model.dart';
import '../../l10n/l10n.dart';
import '../shared/adaptive/app_page.dart';
import '../shared/adaptive/snapshot_navigation.dart';
import '../shared/components/settings/settings_section.dart';
import '../shared/components/forms/guided_step_header.dart';
import '../shared/components/forms/secret_input.dart';
import '../shared/components/feedback/app_feedback.dart';
import 'platform_login_page.dart';
import '../shared/components/forms/text_context_menu.dart';

/// Also used before anonymous creation, when there is no Space identity yet.
Future<({String? password})?> collectSpacePassword(BuildContext context) =>
    Navigator.of(context).push<({String? password})>(
      MaterialPageRoute(
        builder: (_) => const SpacePasswordPage(allowSkip: true),
      ),
    );

Future<bool> ensureSpacePassword(
  BuildContext context,
  SpaceModel space, {
  bool allowSkip = false,
}) async {
  final owner = space.accountId;
  final Map<String, dynamic> status;
  try {
    status = await space.spacePasswordStatus();
  } catch (_) {
    if (allowSkip && space.accountId == owner) return true;
    rethrow;
  }
  if (!context.mounted || space.accountId != owner) return false;
  if (status['unlocked'] == true &&
      (status['backup'] != null || !space.spaceAdmin))
    return true;
  return await Navigator.of(context).push<bool>(
        MaterialPageRoute(
          builder: (_) => SpacePasswordPage(
            space: space,
            initial: status,
            allowSkip: allowSkip,
          ),
        ),
      ) ??
      false;
}

class SpacePasswordPage extends StatefulWidget {
  const SpacePasswordPage({
    super.key,
    this.space,
    this.initial,
    this.change = false,
    this.recover = false,
    this.allowSkip = false,
  });
  final SpaceModel? space;
  final Map<String, dynamic>? initial;
  final bool change;
  final bool recover;
  final bool allowSkip;
  @override
  State<SpacePasswordPage> createState() => _SpacePasswordPageState();
}

enum _PasswordStep { choice, current, password, confirm, reset, spaceId }

class _SpacePasswordPageState extends State<SpacePasswordPage> {
  final _spaceId = TextEditingController();
  final _spaceIdFocus = FocusNode();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  final _previous = TextEditingController();
  late final _owner = widget.space?.accountId;
  Map<String, dynamic>? _status;
  _PasswordStep _step = _PasswordStep.password;
  bool _busy = false, _reset = false;
  String? _error;
  bool get _changing => widget.change && _status?['backup'] != null;
  bool get _setup =>
      !widget.recover && (_reset || _changing || _status?['backup'] == null);
  bool get _optionalChoice =>
      widget.allowSkip && _setup && !_reset && !_changing;
  bool get _legacyMissing =>
      !_reset &&
      _status?['backup'] == null &&
      _status?['key_id'] != null &&
      _status?['unlocked'] != true;

  void _start() {
    _step = widget.recover
        ? _PasswordStep.spaceId
        : _optionalChoice
        ? _PasswordStep.choice
        : _changing
        ? _PasswordStep.current
        : _PasswordStep.password;
  }

  @override
  void initState() {
    super.initState();
    _status = widget.initial;
    _start();
    if (widget.space != null && !widget.recover && _status == null) {
      unawaited(_load());
    }
  }

  Future<void> _load() async {
    setState(() => _busy = true);
    try {
      final status = await widget.space!.spacePasswordStatus();
      if (mounted && widget.space!.accountId == _owner) {
        setState(() {
          _status = status;
          _start();
        });
      }
    } catch (_) {
      if (mounted)
        setState(
          () => _error = AppLocalizations.of(context).spacePasswordFailed,
        );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _go(_PasswordStep step) {
    FocusScope.of(context).unfocus();
    setState(() {
      _step = step;
      _error = null;
    });
  }

  Future<void> _submit() async {
    if (_busy ||
        !widget.recover &&
            widget.space != null &&
            widget.space!.accountId != _owner)
      return;
    final l = AppLocalizations.of(context);
    if (_step == _PasswordStep.choice) {
      _go(_PasswordStep.password);
      return;
    }
    if (_step == _PasswordStep.spaceId) {
      if (_spaceId.text.trim().isEmpty) {
        setState(() => _error = l.spacePasswordSpaceIdRequired);
        _spaceIdFocus.requestFocus();
        return;
      }
      _go(_PasswordStep.password);
      return;
    }
    if (_step == _PasswordStep.password && _setup) {
      try {
        SpaceModel.validateSpacePassword(_password.text);
      } on FormatException {
        setState(() => _error = l.spacePasswordLength);
        return;
      }
      _go(_PasswordStep.confirm);
      return;
    }
    if (_step == _PasswordStep.confirm && _password.text != _confirm.text) {
      setState(() => _error = l.spacePasswordMismatch);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      if (_step == _PasswordStep.reset) {
        final done = await Navigator.of(context).push<bool>(
          MaterialPageRoute(
            builder: (_) => PlatformLoginPage(
              email: widget.space!.email,
              login: widget.space!.login,
              reauthenticate: true,
            ),
          ),
        );
        if (done == true && mounted && widget.space!.accountId == _owner) {
          _go(_PasswordStep.password);
        }
        return;
      }
      if (_step == _PasswordStep.current) {
        await widget.space!.unlockSpacePassword(_previous.text);
        if (mounted) _go(_PasswordStep.password);
        return;
      }
      if (widget.space == null) {
        Navigator.pop(context, (password: _password.text));
        return;
      }
      if (widget.recover) {
        await widget.space!.recoverSpaceWithPassword(
          _spaceId.text.trim(),
          _password.text,
        );
      } else if (_setup) {
        await widget.space!.setSpacePassword(
          _password.text,
          previous: _changing && !_reset ? _previous.text : null,
          reset: _reset,
          expectedSpace: _owner,
        );
      } else {
        await widget.space!.unlockSpacePassword(_password.text);
      }
      if (mounted && (widget.recover || widget.space!.accountId == _owner)) {
        showAppToast(
          context,
          _reset
              ? l.flowPasswordReset
              : _changing
              ? l.flowPasswordChanged
              : _setup
              ? l.flowPasswordSaved
              : l.flowPasswordUnlocked,
          kind: FeedbackKind.success,
        );
        Navigator.pop(context, true);
      }
    } catch (error) {
      if (mounted)
        setState(
          () =>
              _error = SpaceModel.failureCode(error) == 'invalid_space_password'
              ? l.spacePasswordInvalid
              : l.spacePasswordFailed,
        );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  bool get _hasPrevious =>
      _step == _PasswordStep.confirm ||
      _step == _PasswordStep.password &&
          (widget.recover ||
              _setup && (_optionalChoice || _changing || _reset)) ||
      _reset && _step == _PasswordStep.reset;

  void _back() {
    if (_step == _PasswordStep.confirm) {
      _go(_PasswordStep.password);
    } else if (_reset && _step == _PasswordStep.reset) {
      setState(() {
        _reset = false;
        _start();
        _error = null;
      });
    } else if (_reset) {
      _go(_PasswordStep.reset);
    } else if (widget.recover) {
      _go(_PasswordStep.spaceId);
    } else {
      _go(_changing ? _PasswordStep.current : _PasswordStep.choice);
    }
  }

  void _skip() {
    if (widget.space == null) {
      Navigator.pop(context, (password: null));
    } else {
      Navigator.pop(context, true);
    }
  }

  @override
  void dispose() {
    _spaceIdFocus.dispose();
    _spaceId.dispose();
    _password.dispose();
    _confirm.dispose();
    _previous.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final loading = !widget.recover && widget.space != null && _status == null;
    final choice = _step == _PasswordStep.choice;
    final confirm = _step == _PasswordStep.confirm;
    final current = _step == _PasswordStep.current;
    final reset = _step == _PasswordStep.reset;
    final spaceId = _step == _PasswordStep.spaceId;
    final title = reset
        ? l.flowResetTitle
        : choice
        ? l.flowSyncTitle
        : spaceId
        ? l.flowSpaceIdTitle
        : current
        ? l.flowCurrentTitle
        : confirm
        ? l.flowConfirmTitle
        : _setup
        ? l.flowNewTitle
        : l.flowUnlockTitle;
    final hint = reset
        ? l.flowResetHint
        : choice
        ? l.flowSyncHint
        : spaceId
        ? l.flowSpaceIdHint
        : current
        ? l.flowCurrentHint
        : confirm
        ? l.flowConfirmHint
        : _setup
        ? l.flowNewHint
        : l.flowUnlockHint;
    final total = _reset
        ? 4
        : widget.recover
        ? 2
        : _setup
        ? (_optionalChoice || _changing ? 3 : 2)
        : 1;
    final step = _reset
        ? (reset
              ? 1
              : confirm
              ? 4
              : 3)
        : confirm
        ? total
        : spaceId || choice || current
        ? 1
        : widget.recover
        ? 2
        : total == 3
        ? 2
        : 1;
    final controller = spaceId
        ? _spaceId
        : current
        ? _previous
        : confirm
        ? _confirm
        : _password;
    final key = spaceId
        ? 'space-password-space-id'
        : current
        ? 'space-password-previous'
        : confirm
        ? 'space-password-confirm'
        : 'space-password-input';
    return PopScope(
      canPop: !_busy && !_hasPrevious,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && !_busy && _hasPrevious) _back();
      },
      child: AppPage(
        showAssistant: false,
        title: Text(
          widget.recover
              ? l.syncSpaceRecover
              : _reset
              ? l.spacePasswordReset
              : _changing
              ? l.spacePasswordChange
              : l.spacePasswordTitle,
        ),
        pageContext: const PageContextData(pageType: 'space_password'),
        body: SettingsListView(
          children: [
            if (_busy) const LinearProgressIndicator(),
            if (!loading && !_legacyMissing) ...[
              GuidedStepHeader(
                step: step,
                total: total,
                title: title,
                hint: hint,
              ),
              if (!choice && !reset)
                if (spaceId)
                  TextField(
                    contextMenuBuilder: buildTextContextMenu,
                    key: ValueKey(key),
                    controller: controller,
                    focusNode: _spaceIdFocus,
                    enabled: !_busy,
                    autocorrect: false,
                    enableSuggestions: false,
                    textInputAction: TextInputAction.done,
                    onChanged: (v) {
                      if (_error != null && v.trim().isNotEmpty) {
                        setState(() => _error = null);
                      }
                    },
                    onSubmitted: (_) => _submit(),
                    decoration: InputDecoration(
                      labelText: l.spacePasswordSpaceId,
                      errorText: _error,
                    ),
                  )
                else
                  SecretInput(
                    key: ValueKey(key),
                    controller: controller,
                    enabled: !_busy,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => _submit(),
                    placeholder: current
                        ? l.spacePasswordPrevious
                        : confirm
                        ? l.spacePasswordConfirm
                        : l.spacePasswordTitle,
                  ),
              if (choice && widget.space == null)
                Text(
                  l.flowAnonymousWarning,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              if (_error != null && !spaceId)
                Text(
                  _error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              FilledButton(
                key: const ValueKey('space-password-submit'),
                onPressed: _busy ? null : _submit,
                child: Text(
                  choice
                      ? l.flowEnableSync
                      : reset
                      ? l.flowResetContinue
                      : confirm
                      ? (_reset ? l.spacePasswordReset : l.save)
                      : _setup || spaceId
                      ? l.flowNext
                      : widget.recover
                      ? l.syncSpaceRecoverAction
                      : l.spacePasswordUnlock,
                ),
              ),
              if (choice ||
                  _setup && !confirm && !current && !reset ||
                  widget.recover && spaceId)
                SnapshotExpansionTile(
                  snapshotId: widget.recover
                      ? 'space-recover-details'
                      : 'space-password-details',
                  tilePadding: EdgeInsets.zero,
                  title: Text(l.flowDetails),
                  children: [
                    Text(
                      widget.recover
                          ? l.spacePasswordRecoverHint
                          : choice
                          ? l.spacePasswordSkipHint
                          : l.spacePasswordRemember,
                    ),
                    if (widget.recover) ...[
                      const SizedBox(height: 12),
                      SettingsSection(
                        key: const ValueKey('space-recover-boundaries'),
                        children: [
                          SettingsRow(
                            icon: Icons.sync_outlined,
                            title: l.syncCoverageSummaryAutoTitle,
                            description: l.syncCoverageSummaryAutoBody,
                          ),
                          SettingsRow(
                            icon: Icons.login_outlined,
                            title: l.syncCoverageSummaryReloginTitle,
                            description: l.syncCoverageSummaryReloginBody,
                          ),
                          SettingsRow(
                            icon: Icons.phonelink_lock_outlined,
                            title: l.syncCoverageSummaryLocalTitle,
                            description: l.syncCoverageSummaryLocalBody,
                          ),
                        ],
                      ),
                      TextButton(
                        onPressed: _busy
                            ? null
                            : () async {
                                final done = await recoverSyncSpace(
                                  context,
                                  widget.space!,
                                );
                                if (done && context.mounted) {
                                  Navigator.pop(context, true);
                                }
                              },
                        child: Text(l.spacePasswordLegacyRecovery),
                      ),
                    ],
                  ],
                ),
            ],
            if (_legacyMissing) ...[
              GuidedStepHeader(
                step: 1,
                total: 1,
                title: l.syncSpaceGetKey,
                hint: l.spacePasswordLegacyMissing,
              ),
              OutlinedButton(
                onPressed: _busy
                    ? null
                    : () async {
                        await Navigator.of(context).push<bool>(
                          MaterialPageRoute(
                            builder: (_) => SyncSpaceJoinPage(
                              space: widget.space!,
                              keyOnly: true,
                            ),
                          ),
                        );
                        if (mounted) await _load();
                      },
                child: Text(l.syncSpaceGetKey),
              ),
            ],
            if (widget.allowSkip &&
                !widget.recover &&
                !_reset &&
                (choice || !_setup || _legacyMissing))
              TextButton(
                key: const ValueKey('space-password-skip'),
                onPressed: _busy ? null : _skip,
                child: Text(l.flowNotNow),
              ),
            if (loading && !_busy) ...[
              if (_error != null) Text(_error!),
              TextButton(onPressed: _load, child: Text(l.retry)),
            ],
            if (!_reset &&
                _status?['reset_allowed'] == true &&
                (_status?['backup'] != null || _legacyMissing) &&
                !confirm)
              TextButton(
                onPressed: _busy
                    ? null
                    : () {
                        setState(() {
                          _reset = true;
                          _step = _PasswordStep.reset;
                          _error = null;
                          _password.clear();
                          _confirm.clear();
                        });
                      },
                child: Text(l.spacePasswordForgot),
              ),
          ],
        ),
      ),
    );
  }
}
