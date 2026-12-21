import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../capabilities/space/space_model.dart';
import '../../l10n/l10n.dart';
import '../shared/adaptive/app_page.dart';
import '../shared/components/settings/settings_section.dart';
import '../shared/foundations/tokens/app_metrics.dart';
import '../shared/foundations/tokens/app_spacing.dart';
import '../shared/components/forms/text_context_menu.dart';

String spacePairingError(AppLocalizations l, String failure) =>
    switch (failure) {
      'pairing_expired' => l.welcomePairExpired,
      'pairing_cancelled' ||
      'pairing_unavailable' ||
      'invalid_pairing' => l.spacePairingUnavailable,
      'pairing_key_mismatch' => l.spacePairingKeyMismatch,
      'member_limit' => l.billingMemberLimit,
      _ => l.syncSpaceRequestFailed,
    };

class SpaceDeviceReviewPage extends StatefulWidget {
  const SpaceDeviceReviewPage({
    super.key,
    required this.space,
    required this.pair,
    this.snapshotPreview = false,
    this.openPlans,
  });

  final SpaceModel space;
  final Map<String, dynamic> pair;
  final bool snapshotPreview;
  final VoidCallback? openPlans;

  @override
  State<SpaceDeviceReviewPage> createState() => _SpaceDeviceReviewPageState();
}

class _SpaceDeviceReviewPageState extends State<SpaceDeviceReviewPage> {
  late final _owner = widget.space.accountId;
  late final _name = TextEditingController(text: widget.pair['name'] as String);
  final _newGroup = SpaceModel.newWatchGroupId();
  String? _group, _failure;
  bool? _rejected;
  bool _busy = false;

  bool get _preview => widget.snapshotPreview && !kReleaseMode;
  bool get _canApprove =>
      _preview || (widget.space.accountId == _owner && widget.space.spaceAdmin);
  bool get _requestClosed => const {
    'pairing_expired',
    'pairing_cancelled',
    'pairing_unavailable',
    'invalid_pairing',
  }.contains(_failure);

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _submit({required bool reject}) async {
    if (_preview || _busy || !_canApprove || _requestClosed) return;
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() {
      _busy = true;
      _rejected = reject;
      _failure = null;
    });
    try {
      final code = widget.pair['code'] as String;
      if (reject) {
        await widget.space.rejectPairing(code);
      } else {
        await widget.space.approvePairing(
          code,
          publicKey: widget.pair['public_key'] as String?,
          watchGroupId: _group == 'new' ? _newGroup : _group,
          watchGroupName: _group == 'new' ? _name.text.trim() : null,
        );
      }
      if (mounted) Navigator.pop(context, !reject);
    } catch (error) {
      if (mounted) {
        setState(() {
          _failure = SpaceModel.failureCode(error);
          if (_failure == 'member_limit') _rejected = null;
        });
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return ListenableBuilder(
      listenable: widget.space,
      builder: (context, _) => PopScope(
        canPop: !_busy,
        child: AppPage(
          showAssistant: false,
          title: Text(l.spaceReviewDevice),
          pageContext: const PageContextData(pageType: 'space_device_review'),
          body: _body(context, l),
        ),
      ),
    );
  }

  Widget _body(BuildContext context, AppLocalizations l) {
    if (!_canApprove) {
      return SettingsListView(children: [Text(l.syncSpaceRequestFailed)]);
    }
    final theme = Theme.of(context);
    final groups = _preview
        ? const [
            {'watch_group_id': 'sample', 'name': 'Alex'},
          ]
        : widget.space.watchGroups;
    final editable = _rejected == null && !_requestClosed;
    return Column(
      children: [
        Expanded(
          child: SettingsListView(
            children: [
              SettingsSection(
                children: [
                  SettingsRow(
                    title: widget.pair['name'] as String,
                    description: [
                      widget.pair['platform'] as String,
                      l.syncDeviceRoleMember,
                    ].join(' · '),
                    icon: Icons.devices_outlined,
                  ),
                  SettingsRow(
                    title: l.syncSpaceCode,
                    control: Text(widget.pair['code'] as String),
                  ),
                  if (widget.pair['safety_code'] case final String safety)
                    SettingsRow(title: l.syncSpaceSafetyCode(safety)),
                ],
              ),
              Text(l.syncSpaceVerify),
              const SizedBox(height: 24),
              Text(
                l.spaceDeviceGroupQuestion,
                style: theme.textTheme.titleLarge,
              ),
              const SizedBox(height: 4),
              Text(l.syncWatchGroupHint, style: theme.textTheme.bodySmall),
              const SizedBox(height: 12),
              RadioGroup<String>(
                groupValue: _group,
                onChanged: (group) => setState(() => _group = group),
                child: SettingsSection(
                  children: [
                    RadioListTile(
                      key: const ValueKey('space-pair-group-default'),
                      value: 'default',
                      enabled: editable,
                      title: Text(l.syncWatchGroupDefault),
                    ),
                    for (final group in groups)
                      if (group['watch_group_id'] != 'default')
                        RadioListTile(
                          value: group['watch_group_id'] as String,
                          enabled: editable,
                          title: Text(group['name'] as String),
                        ),
                    RadioListTile(
                      key: const ValueKey('space-pair-group-new'),
                      value: 'new',
                      enabled: editable,
                      title: Text(l.spaceDeviceNewGroup),
                    ),
                    if (_group == 'new')
                      TextField(
                        contextMenuBuilder: buildTextContextMenu,
                        key: const ValueKey('watch-group-name'),
                        controller: _name,
                        enabled: editable,
                        maxLength: 100,
                        textCapitalization: TextCapitalization.words,
                        decoration: InputDecoration(
                          labelText: l.syncWatchGroupName,
                        ),
                        onChanged: (_) => setState(() {}),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: AppSpacing.page(context).copyWith(top: 8),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: AppMetrics.formWidth),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (_busy) const LinearProgressIndicator(),
                if (_failure case final failure?)
                  Semantics(
                    liveRegion: true,
                    child: Text(
                      spacePairingError(l, failure),
                      style: TextStyle(color: theme.colorScheme.error),
                    ),
                  ),
                if (_failure == 'member_limit' && widget.openPlans != null)
                  OutlinedButton(
                    onPressed: _busy ? null : widget.openPlans,
                    child: Text(l.usageViewPlans),
                  ),
                if (!_requestClosed)
                  OverflowBar(
                    alignment: MainAxisAlignment.end,
                    spacing: 8,
                    overflowSpacing: 8,
                    children: [
                      if (_rejected != false)
                        TextButton(
                          key: const ValueKey('watch-group-reject'),
                          onPressed: _busy ? null : () => _submit(reject: true),
                          child: Text(
                            _failure == null ? l.syncSpaceReject : l.retry,
                          ),
                        ),
                      if (_rejected != true)
                        FilledButton(
                          key: const ValueKey('watch-group-confirm'),
                          onPressed:
                              _busy ||
                                  _group == null ||
                                  (_group == 'new' && _name.text.trim().isEmpty)
                              ? null
                              : () => _submit(reject: false),
                          child: Text(
                            _failure == null ? l.spaceDeviceConfirm : l.retry,
                          ),
                        ),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
