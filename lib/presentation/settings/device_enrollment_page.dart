import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../capabilities/space/space_model.dart';
import '../../data/remote_access/social_sign_in.dart';
import '../../l10n/l10n.dart';
import '../shared/adaptive/app_page.dart';
import '../shared/components/settings/settings_section.dart';
import 'platform_login_page.dart';

/// Authentication may succeed before this device can obtain a slot.
Future<T?> withDeviceEnrollment<T>(
  BuildContext context,
  SpaceModel space,
  Future<T> Function() action,
) async {
  try {
    return await action();
  } catch (e) {
    if (!{
      'device_limit',
      'sync_device_revoked',
    }.contains(SpaceModel.failureCode(e))) {
      rethrow;
    }
    if (!context.mounted) return null;
    final done = await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (_) => DeviceEnrollmentPage(space: space)),
    );
    if (done != true || !context.mounted) {
      throw StateError('device_enrollment_cancelled');
    }
    return action();
  }
}

class DeviceEnrollmentPage extends StatefulWidget {
  const DeviceEnrollmentPage({super.key, required this.space});
  final SpaceModel space;
  @override
  State<DeviceEnrollmentPage> createState() => _DeviceEnrollmentPageState();
}

class _DeviceEnrollmentPageState extends State<DeviceEnrollmentPage> {
  late final String? _owner;
  Map<String, dynamic>? _data;
  String? _selected, _error;
  bool _busy = false;
  bool get _needsAuthentication =>
      {'reauthentication_required', 'space_admin_required'}.contains(_error);

  Future<void> _authenticate() async {
    final l = AppLocalizations.of(context);
    setState(() => _busy = true);
    try {
      if (widget.space.usesSpaceSession) {
        final input = TextEditingController();
        String? key;
        try {
          key = await showDialog<String>(
            context: context,
            builder: (c) => AlertDialog(
              title: Text(l.syncSpaceRecover),
              content: TextField(
                controller: input,
                minLines: 3,
                maxLines: 5,
                autocorrect: false,
                enableSuggestions: false,
                decoration: InputDecoration(labelText: l.syncSpaceRecoveryKey),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(c),
                  child: Text(l.cancel),
                ),
                FilledButton(
                  onPressed: () => Navigator.pop(c, input.text.trim()),
                  child: Text(l.syncSpaceRecover),
                ),
              ],
            ),
          );
        } finally {
          input.dispose();
        }
        if (key == null) return;
        if (SpaceModel.recoverySpaceId(key) != _owner) {
          throw StateError('account_changed');
        }
        try {
          await widget.space.recover(key);
          if (mounted) Navigator.pop(context, true);
          return;
        } catch (e) {
          if (!{
            'device_limit',
            'sync_device_revoked',
          }.contains(SpaceModel.failureCode(e))) {
            rethrow;
          }
        }
      } else {
        final done = await Navigator.of(context).push<bool>(
          MaterialPageRoute(
            builder: (_) => PlatformLoginPage(
              email: widget.space.email,
              login: widget.space.login,
              socialProviders: SocialProvider.values
                  .where(SocialSignIn.available)
                  .toList(),
              socialLogin: (provider) async {
                final credential = await SocialSignIn.signIn(provider);
                if (credential == null) return false;
                await widget.space.loginWithProvider(credential);
                return true;
              },
            ),
          ),
        );
        if (done != true || !mounted) return;
      }
      if (mounted) await _load();
    } catch (e) {
      if (mounted) setState(() => _error = SpaceModel.failureCode(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  String _details(Map<String, dynamic> device) {
    final raw = device['updated_at'];
    final date = raw is int
        ? DateTime.fromMillisecondsSinceEpoch(raw)
        : DateTime.tryParse(raw?.toString() ?? '')?.toLocal();
    final localizations = MaterialLocalizations.of(context);
    return [
      if (device['platform'] != null) device['platform'],
      if (date != null)
        '${localizations.formatCompactDate(date)} ${localizations.formatTimeOfDay(TimeOfDay.fromDateTime(date))}',
    ].join(' · ');
  }

  @override
  void initState() {
    super.initState();
    _owner = widget.space.accountId;
    unawaited(_load());
  }

  Future<void> _load() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final data = await widget.space.deviceEnrollment();
      if (widget.space.accountId != _owner) {
        throw StateError('account_changed');
      }
      if (mounted) {
        setState(() {
          _data = data;
          _selected = null;
        });
      }
    } catch (e) {
      if (mounted) setState(() => _error = SpaceModel.failureCode(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _submit() async {
    final l = AppLocalizations.of(context);
    if (_selected != null) {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (c) => AlertDialog(
          title: Text(l.deviceEnrollmentReplace),
          content: Text(l.deviceEnrollmentConfirm),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(c, false),
              child: Text(l.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(c, true),
              child: Text(l.deviceEnrollmentReplace),
            ),
          ],
        ),
      );
      if (confirmed != true || !mounted) return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await widget.space.enrollDevice(_owner!, replaceDeviceId: _selected);
      if (mounted) Navigator.pop(context, true);
    } catch (e) {
      if (mounted) setState(() => _error = SpaceModel.failureCode(e));
      // A concurrent login or replacement may have changed available slots.
      if (mounted &&
          {'device_limit', 'device_replacement_unavailable'}.contains(_error)) {
        await _load();
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final items = (_data?['items'] as List<dynamic>? ?? const <dynamic>[])
        .cast<Map<String, dynamic>>()
        .where(
      (d) => d['device_id'] != widget.space.localDeviceId,
    );
    final used = _data?['used'] as int? ?? 0,
        limit = _data?['limit'] as int? ?? 0;
    final full = _data != null && used >= limit;
    return PopScope(
      canPop: !_busy,
      child: AppPage(
        title: Text(l.deviceEnrollmentTitle),
        pageContext: const PageContextData(pageType: 'device_enrollment'),
        body: SettingsListView(
          children: [
            if (_busy) const LinearProgressIndicator(),
            if (_data != null) ...[
              Text(l.deviceEnrollmentCount(used, limit)),
              Text(full ? l.deviceEnrollmentFull : l.deviceEnrollmentAvailable),
              SettingsSection(
                children: [
                  for (final device in items)
                    SettingsRow(
                      key: ValueKey('replace-device-${device['device_id']}'),
                      title: device['name'] as String? ?? '',
                      description: _details(device),
                      accent: device['device_id'] == _selected,
                      icon: device['device_id'] == _selected
                          ? Icons.radio_button_checked
                          : Icons.radio_button_unchecked,
                      onTap: _busy
                          ? null
                          : () => setState(
                              () => _selected = _selected == device['device_id']
                                  ? null
                                  : device['device_id'] as String,
                            ),
                    ),
                ],
              ),
              ShadButton(
                key: const ValueKey('device-enrollment-submit'),
                onPressed:
                    _busy || _needsAuthentication || (full && _selected == null)
                    ? null
                    : _submit,
                child: Text(
                  _selected == null
                      ? l.deviceEnrollmentContinue
                      : l.deviceEnrollmentReplace,
                ),
              ),
            ],
            if (_error != null)
              Text(
                {
                      'reauthentication_required',
                      'space_admin_required',
                    }.contains(_error)
                    ? l.deviceEnrollmentAuthRequired
                    : l.syncSpaceRequestFailed,
              ),
            if (!_busy)
              if (_needsAuthentication)
                ShadButton.outline(
                  onPressed: _authenticate,
                  child: Text(
                    widget.space.usesSpaceSession
                        ? l.syncSpaceRecover
                        : l.remotePlatformLogin,
                  ),
                ),
            if (!_busy)
              TextButton(
                onPressed: _load,
                child: Text(l.deviceEnrollmentRefresh),
              ),
            if (!_busy)
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: Text(l.cancel),
              ),
          ],
        ),
      ),
    );
  }
}
