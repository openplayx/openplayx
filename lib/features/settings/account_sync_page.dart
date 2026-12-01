import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../capabilities/library/library_service.dart';
import '../../capabilities/sources/source_manager.dart';
import '../../data/remote_access/relay_subscription.dart';
import '../../data/sync/sync_service.dart';
import '../../l10n/l10n.dart';
import '../../ui/adaptive/app_page.dart';
import '../../ui/components/settings/settings_section.dart';
import '../../ui/components/settings/settings_adaptive.dart';
import '../../ui/components/feedback/app_feedback.dart';
import 'platform_login_page.dart';
import 'platform_register_page.dart';
import 'sync_space_page.dart';
import 'connector_binding_page.dart';

class AccountSyncPage extends StatefulWidget {
  const AccountSyncPage({
    super.key,
    required this.library,
    required this.sources,
    this.onResume,
  });
  final LibraryService library;
  final SourceManager sources;
  final Future<void> Function(Map<String, dynamic>)? onResume;
  @override
  State<AccountSyncPage> createState() => _AccountSyncPageState();
}

class _AccountSyncPageState extends State<AccountSyncPage> {
  AccountSyncService get sync => widget.library.sync;
  bool _busy = false;
  String? _error;
  @override
  void initState() {
    super.initState();
    sync.addListener(_changed);
    unawaited(_load());
  }

  Future<void> _load() async {
    await widget.sources.load();
    if (!mounted) return;
    final owner = sync.accountId;
    if (owner != null && sync.usesSpaceSession) {
      await _run(() => sync.registerDevice(owner));
    }
    if (owner != null && mounted) await _run(sync.loadSpaceOverview);
    if (mounted) setState(() {});
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    sync.removeListener(_changed);
    super.dispose();
  }

  Future<void> _run(Future<void> Function() action) async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await action();
    } catch (e) {
      if (mounted) {
        _error = e is RelayApiException
            ? e.code
            : e is StateError
            ? e.message.toString()
            : 'sync_unavailable';
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<bool> _loginWithEmail() async {
    return await Navigator.of(context).push<bool>(
          MaterialPageRoute(
            builder: (_) => PlatformLoginPage(
              email: sync.emailAccount.email,
              login: sync.emailAccount.login,
              register: () => Navigator.of(context).push<String>(
                MaterialPageRoute(
                  builder: (_) => PlatformRegisterPage(
                    email: sync.emailAccount.email,
                    request: sync.emailAccount.requestRegistration,
                    complete: sync.emailAccount.completeRegistration,
                  ),
                ),
              ),
            ),
          ),
        ) ??
        false;
  }

  Future<void> _enable() async {
    final l = AppLocalizations.of(context);
    final confirmed = await showSettingsConfirm(
      context,
      title: l.syncEnable,
      message: l.syncConsent,
      confirmLabel: l.syncEnable,
      cancelLabel: l.cancel,
    );
    if (!confirmed || !mounted) return;
    if (sync.accountId == null) {
      final connected = await Navigator.of(context).push<bool>(
        MaterialPageRoute(
          builder: (_) =>
              SyncSpaceSetupPage(sync: sync, loginWithEmail: _loginWithEmail),
        ),
      );
      if (connected != true || sync.accountId == null) return;
    }
    if (mounted) await _run(sync.enable);
  }

  Future<T?> _showEditor<T>({required WidgetBuilder builder}) async {
    final navigator = Navigator.of(context);
    final route = DialogRoute<T>(
      context: context,
      builder: builder,
      themes: InheritedTheme.capture(from: context, to: navigator.context),
    );
    final result = await navigator.push(route);
    // Text fields still use their controllers during the exit transition.
    await route.completed;
    return result;
  }

  Future<void> _editConfig(String doc, Map<String, dynamic> patch) async {
    try {
      await sync.patchConfig(doc, patch);
    } on SyncConflict catch (conflict) {
      if (!mounted) return;
      final l = AppLocalizations.of(context);
      final keep = await showSettingsConfirm(
        context,
        title: l.syncConflict,
        message: '${l.syncConflictDescription}\n${conflict.latest['values']}',
        confirmLabel: l.syncKeepMine,
        cancelLabel: l.syncKeepCloud,
      );
      if (keep) {
        await sync.patchConfig(doc, patch, resolve: true);
      } else {
        sync.discardProposal(doc, patch);
      }
    }
  }

  Future<void> _sourceRules(Map<String, dynamic> binding) async {
    final l = AppLocalizations.of(context),
        doc = 'source:${binding['source_uid']}';
    await _run(() async {
      final current = await sync.readConfig(doc),
          values = Map<String, dynamic>.from(current['values'] as Map);
      if (!mounted) return;
      final name = TextEditingController(text: values['name'] as String? ?? ''),
          roots = TextEditingController(
            text: (values['scan_roots'] as List? ?? []).join('\n'),
          ),
          exclusions = TextEditingController(
            text: (values['scan_exclusions'] as List? ?? []).join('\n'),
          );
      final saved = await _showEditor<bool>(
        builder: (c) => AlertDialog(
          title: Text(l.syncPublicTemplate),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: name,
                  decoration: InputDecoration(labelText: l.syncTitleOverride),
                ),
                TextField(
                  controller: roots,
                  maxLines: 4,
                  decoration: InputDecoration(labelText: l.syncScanRoots),
                ),
                TextField(
                  controller: exclusions,
                  maxLines: 4,
                  decoration: InputDecoration(labelText: l.syncScanExclusions),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(c, false),
              child: Text(l.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(c, true),
              child: Text(l.save),
            ),
          ],
        ),
      );
      if (saved == true) {
        List<String> lines(String value) => value
            .split('\n')
            .map((x) => x.trim())
            .where((x) => x.isNotEmpty)
            .toList();
        await _editConfig(doc, {
          'name': name.text.trim().isEmpty ? null : name.text.trim(),
          'scan_roots': lines(roots.text),
          'scan_exclusions': lines(exclusions.text),
          'scan_enabled': true,
        });
      }
      name.dispose();
      roots.dispose();
      exclusions.dispose();
    });
  }

  Future<void> _media(Map<String, dynamic> binding) async {
    final l = AppLocalizations.of(context),
        doc = 'media:${binding['media_uid']}';
    await _run(() async {
      final current = await sync.readConfig(doc),
          values = Map<String, dynamic>.from(current['values'] as Map);
      if (!mounted) return;
      var hidden = values['hidden'] == true;
      final title = TextEditingController(
            text: values['title'] as String? ?? '',
          ),
          overview = TextEditingController(
            text: values['overview'] as String? ?? '',
          ),
          art = TextEditingController(
            text: (values['poster'] as Map?)?['key'] as String? ?? '',
          );
      final saved = await _showEditor<bool>(
        builder: (c) => StatefulBuilder(
          builder: (c, update) => AlertDialog(
            title: Text(l.syncMediaOverrides),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: title,
                    decoration: InputDecoration(labelText: l.syncTitleOverride),
                  ),
                  TextField(
                    controller: overview,
                    maxLines: 4,
                    decoration: InputDecoration(
                      labelText: l.syncOverviewOverride,
                    ),
                  ),
                  TextField(
                    controller: art,
                    decoration: InputDecoration(labelText: l.syncArtworkKey),
                  ),
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    value: hidden,
                    onChanged: (v) => update(() => hidden = v == true),
                    title: Text(l.syncHidden),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(c, false),
                child: Text(l.cancel),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(c, true),
                child: Text(l.save),
              ),
            ],
          ),
        ),
      );
      if (saved == true) {
        await _editConfig(doc, {
          'title': title.text.trim().isEmpty ? null : title.text.trim(),
          'overview': overview.text.trim().isEmpty
              ? null
              : overview.text.trim(),
          'hidden': hidden,
          'poster': art.text.trim().isEmpty
              ? null
              : {'provider': 'tmdb', 'key': art.text.trim()},
        });
      }
      title.dispose();
      overview.dispose();
      art.dispose();
    });
  }

  String _roleLabel(AppLocalizations l, Object? role) => switch (role) {
    'admin' => l.syncDeviceRoleAdmin,
    'member' => l.syncDeviceRoleMember,
    _ => l.syncDeviceRoleUnknown,
  };

  String _statusLabel(AppLocalizations l, Object? status) => switch (status) {
    'enabled' => l.syncSpaceStatusEnabled,
    'disabled' => l.syncSpaceStatusDisabled,
    _ => '${status ?? ''}',
  };

  /// Everything associated with the space: account, key, roles, resource
  /// counts, bound Connectors and the media services they publish.
  List<Widget> _overview(AppLocalizations l, int resourceCount) {
    final profile = sync.spaceProfile,
        devices = sync.devices.where((d) => d['revoked'] != true).toList(),
        admins = devices.where((d) => d['role'] == 'admin').length,
        connectors = sync.spaceConnectors,
        services = sync.spaceServices,
        email = sync.linkedEmail,
        keyId = profile['key_id'] ?? profile['keyId'],
        backup = profile['has_key_backup'] ?? profile['hasKeyBackup'],
        spaceId = sync.spaceId ?? profile['spaceId'] as String?;
    String connectorName(Object? id) =>
        connectors.where((c) => c['connectorId'] == id).firstOrNull?['name']
            as String? ??
        '${id ?? ''}';
    return [
      SettingsSection(
        key: const ValueKey('sync-space-overview'),
        title: l.syncSpaceOverview,
        footer: l.syncSpaceOverviewHint,
        children: [
          if (spaceId != null)
            SettingsRow(
              title: l.syncSpaceId,
              description: spaceId,
              control: IconButton(
                tooltip: l.refresh,
                icon: const Icon(Icons.refresh),
                onPressed: _busy ? null : () => _run(sync.loadSpaceOverview),
              ),
            ),
          SettingsRow(
            key: const ValueKey('sync-space-linked-email'),
            title: l.syncSpaceLinkedEmail,
            description: email ?? l.syncSpaceNoEmail,
          ),
          SettingsRow(
            title: l.syncSpaceRoles,
            description: l.syncSpaceRoleCounts(admins, devices.length - admins),
            control: Text(
              _roleLabel(
                l,
                sync.store.get(sync.accountId!, 'meta', 'device')?['role'],
              ),
            ),
          ),
          if (profile.isNotEmpty) ...[
            SettingsRow(
              title: l.syncSpaceE2eeKey,
              description: keyId == null
                  ? l.syncSpaceKeyNone
                  : backup == true
                  ? l.syncSpaceKeyBackedUp
                  : l.syncSpaceKeyReady,
            ),
            if (profile['recoveryVersion'] case final int version
                when version > 0)
              SettingsRow(
                title: l.syncSpaceRecoveryVersion,
                control: Text('$version'),
              ),
          ],
          SettingsRow(
            title: l.syncSpaceResourceSummary,
            description: l.syncSpaceResourceCounts(
              sync.sourceBindings().length,
              resourceCount,
            ),
          ),
        ],
      ),
      SettingsSection(
        key: const ValueKey('sync-space-connectors'),
        title: l.syncSpaceConnectors,
        children: [
          if (connectors.isEmpty) SettingsRow(title: l.syncSpaceNoConnectors),
          ...connectors.map(
            (c) => SettingsRow(
              key: ValueKey('sync-connector-${c['connectorId']}'),
              title: c['name'] as String? ?? '${c['connectorId']}',
              description: l.syncSpaceServiceCount(
                services
                    .where((s) => s['connectorId'] == c['connectorId'])
                    .length,
              ),
              control: Text(_statusLabel(l, c['status'])),
            ),
          ),
        ],
      ),
      SettingsSection(
        key: const ValueKey('sync-space-services'),
        title: l.syncSpaceServices,
        children: [
          if (services.isEmpty) SettingsRow(title: l.syncSpaceNoServices),
          ...services.map(
            (s) => SettingsRow(
              key: ValueKey('sync-service-${s['serviceId']}'),
              title: s['name'] as String? ?? '${s['serviceId']}',
              description: [
                if (s['type'] != null) '${s['type']}',
                connectorName(s['connectorId']),
              ].join(' · '),
              control: Text(_statusLabel(l, s['status'])),
            ),
          ),
        ],
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context),
        owner = sync.accountId,
        resources = owner == null
            ? <Map<String, dynamic>>[]
            : sync.store.all(owner, 'resource_binding');
    return AppPage(
      title: Text(l.syncTitle),
      pageContext: const PageContextData(pageType: 'account_sync'),
      body: SettingsListView(
        children: [
          Text(l.syncDescription),
          const SizedBox(height: 20),
          if (sync.catalogProgress case final progress? when progress.total > 0)
            Column(
              key: const ValueKey('sync-catalog-progress'),
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                LinearProgressIndicator(
                  value: (progress.done / progress.total).clamp(0.0, 1.0),
                ),
                const SizedBox(height: 6),
                Text(l.syncCatalogProgress(progress.done, progress.total)),
              ],
            )
          else if (_busy)
            const LinearProgressIndicator(),
          if (_error != null || sync.error != null)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Text(
                {
                      'account_has_space',
                      'space_has_account',
                    }.contains(_error ?? sync.error)
                    ? l.syncSpaceAccountConflict
                    : l.syncFailure(_error ?? sync.error!),
              ),
            ),
          SettingsSection(
            title: l.syncTitle,
            footer: l.syncConsent,
            children: [
              SettingsRow(
                title: sync.enabled ? l.syncEnabled : l.syncDisabled,
                description: sync.spaceId ?? owner ?? l.syncSpaceDescription,
              ),
              if (owner != null)
                SettingsRow(
                  key: const ValueKey('sync-current-device-role'),
                  title: l.syncCurrentDeviceRole,
                  description: l.syncDeviceRolesHint,
                  control: Text(switch (sync.store.get(
                    owner,
                    'meta',
                    'device',
                  )?['role']) {
                    'admin' => l.syncDeviceRoleAdmin,
                    'member' => l.syncDeviceRoleMember,
                    _ => _busy ? l.loading : l.syncDeviceRoleUnknown,
                  }),
                ),
              Padding(
                padding: const EdgeInsets.all(12),
                child: Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    ShadButton(
                      onPressed: _busy
                          ? null
                          : sync.enabled
                          ? () => _run(sync.synchronize)
                          : _enable,
                      child: Text(sync.enabled ? l.syncNow : l.syncEnable),
                    ),
                    if (sync.enabled)
                      ShadButton.outline(
                        onPressed: _busy ? null : sync.disable,
                        child: Text(l.syncDisable),
                      ),
                  ],
                ),
              ),
              if (sync.enabled && sync.spaceKeyMissing)
                SettingsRow(
                  key: const ValueKey('sync-space-key-missing'),
                  title: l.syncSpaceKeyMissing,
                  description: l.syncSpaceKeyMissingDescription,
                  control: ShadButton.outline(
                    onPressed: _busy
                        ? null
                        : () => Navigator.of(context).push(
                            MaterialPageRoute<bool>(
                              builder: (_) =>
                                  SyncSpaceJoinPage(sync: sync, keyOnly: true),
                            ),
                          ),
                    child: Text(l.syncSpaceGetKey),
                  ),
                ),
            ],
          ),
          if (owner != null && !sync.usesSpaceSession)
            SettingsSection(
              children: [
                SettingsRow(
                  title: sync.emailAccount.email ?? l.remotePlatformEmail,
                  control: TextButton(
                    key: const ValueKey('space-email-logout'),
                    onPressed: _busy
                        ? null
                        : () => _run(() async {
                            sync.disable();
                            await sync.emailAccount.logout();
                            sync.accountChanged();
                          }),
                    child: Text(l.remotePlatformLogout),
                  ),
                ),
              ],
            ),
          if (sync.usesSpaceSession)
            SettingsSection(
              title: l.syncSpaceTitle,
              children: [
                SettingsRow(
                  title: sync.hasLinkedAccount
                      ? l.syncSpaceAccountLinked
                      : l.syncSpaceLinkAccount,
                  description: sync.hasLinkedAccount && sync.linkedEmail != null
                      ? sync.linkedEmail
                      : l.syncSpaceAccountDescription,
                  control: sync.hasLinkedAccount
                      ? null
                      : OutlinedButton(
                          onPressed: _busy
                              ? null
                              : () async {
                                  if (!mounted) return;
                                  final connected = await _loginWithEmail();
                                  if (connected == true && mounted)
                                    await _run(sync.linkEmailAccount);
                                },
                          child: Text(l.syncSpaceLinkAccount),
                        ),
                ),
                if (sync.spaceAdmin)
                  SettingsRow(
                    title: l.syncSpaceApprove,
                    control: OutlinedButton(
                      onPressed: _busy
                          ? null
                          : () => Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) =>
                                    SyncSpaceApprovePage(sync: sync),
                              ),
                            ),
                      child: Text(l.syncSpaceApprove),
                    ),
                  ),
                SettingsRow(
                  key: const ValueKey('space-bind-connector'),
                  title: l.connectorBindTitle,
                  description: l.connectorBindHint,
                  control: OutlinedButton(
                    onPressed: _busy
                        ? null
                        : () async {
                            final bound = await Navigator.of(context)
                                .push<bool>(
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        ConnectorBindingPage(sync: sync),
                                  ),
                                );
                            if (bound == true && context.mounted) {
                              showAppToast(
                                context,
                                AppLocalizations.of(context).connectorBindDone,
                                kind: FeedbackKind.success,
                              );
                            }
                          },
                    child: Text(l.connectorBindTitle),
                  ),
                ),
                if (sync.spaceAdmin)
                  SettingsRow(
                    title: l.syncSpaceRecoveryKey,
                    control: OutlinedButton(
                      onPressed: _busy
                          ? null
                          : () =>
                                _run(() => showSyncRecoveryKey(context, sync)),
                      child: Text(l.syncSpaceRecoveryKey),
                    ),
                  ),
                SettingsRow(
                  title: l.syncSpaceLeave,
                  control: TextButton(
                    onPressed: _busy
                        ? null
                        : () => _run(() async {
                            final confirmed = await showSettingsConfirm(
                              context,
                              title: l.syncSpaceLeave,
                              message: l.syncSpaceLeaveWarning,
                              confirmLabel: l.syncSpaceLeave,
                              cancelLabel: l.cancel,
                            );
                            if (!confirmed) return;
                            sync.disable();
                            await sync.spaces.transport.logout();
                            sync.accountChanged();
                          }),
                    child: Text(l.syncSpaceLeave),
                  ),
                ),
              ],
            ),
          if (owner != null) ..._overview(l, resources.length),
          if (sync.error == 'sync_device_revoked')
            ShadButton.outline(
              onPressed: _busy
                  ? null
                  : () => _run(() async {
                      if (sync.anonymous) {
                        await recoverSyncSpace(context, sync, reactivate: true);
                        return;
                      }
                      if (!context.mounted) return;
                      final signedIn = await _loginWithEmail();
                      if (signedIn == true) await sync.reactivateDevice();
                    }),
              child: Text(l.syncReactivate),
            ),
          if (sync.devices.isNotEmpty)
            SettingsSection(
              title: l.syncDevices,
              children:
                  ([...sync.devices]..sort(
                        (a, b) =>
                            (b['device_id'] == sync.localDeviceId ? 1 : 0) -
                            (a['device_id'] == sync.localDeviceId ? 1 : 0),
                      ))
                      .map(
                        (device) => SettingsRow(
                          key: ValueKey('sync-device-${device['device_id']}'),
                          title: device['name'] as String,
                          accent: device['device_id'] == sync.localDeviceId,
                          description: [
                            if (device['device_id'] == sync.localDeviceId)
                              l.syncThisDevice,
                            if (device['role'] case 'admin' || 'member')
                              _roleLabel(l, device['role']),
                            '${device['platform']}',
                          ].join(' · '),
                          control: device['revoked'] == true
                              ? Text(l.syncSpaceDeviceRevoked)
                              : ShadButton.outline(
                                  onPressed: _busy
                                      ? null
                                      : () => _run(() async {
                                          final ok = await showSettingsConfirm(
                                            context,
                                            title: l.syncRevoke,
                                            message: l.syncRevokeConfirm,
                                            confirmLabel: l.syncRevoke,
                                            cancelLabel: l.cancel,
                                          );
                                          if (ok) {
                                            await sync.revokeDevice(
                                              device['device_id'] as String,
                                            );
                                          }
                                        }),
                                  child: Text(l.syncRevoke),
                                ),
                        ),
                      )
                      .toList(),
            ),
          if (sync.enabled)
            SettingsSection(
              title: l.settingsSubtitles,
              children: [
                SettingsRow(
                  title: l.language,
                  control: DropdownButton<String>(
                    value:
                        (sync.config('subtitle:default')['values']['enabled'] ==
                            false
                        ? 'off'
                        : sync.config('subtitle:default')['values']['language']
                                  as String? ??
                              'system'),
                    items: [
                      if (sync.config('subtitle:default')['values']['language']
                          case final String language
                          when ![
                            'system',
                            'off',
                            'zh',
                            'en',
                          ].contains(language))
                        DropdownMenuItem(
                          value: language,
                          child: Text(language),
                        ),
                      DropdownMenuItem(value: 'system', child: Text(l.system)),
                      DropdownMenuItem(
                        value: 'off',
                        child: Text(l.subtitleOff),
                      ),
                      const DropdownMenuItem(value: 'zh', child: Text('中文')),
                      const DropdownMenuItem(
                        value: 'en',
                        child: Text('English'),
                      ),
                    ],
                    onChanged: _busy
                        ? null
                        : (v) {
                            if (v != null) {
                              unawaited(
                                _run(
                                  () => _editConfig('subtitle:default', {
                                    'enabled': v != 'off',
                                    'language': v == 'system' || v == 'off'
                                        ? null
                                        : v,
                                  }),
                                ),
                              );
                            }
                          },
                  ),
                ),
              ],
            ),
          if (sync.proposals.isNotEmpty)
            SettingsSection(
              title: l.syncConflict,
              children: sync.proposals
                  .map(
                    (proposal) => SettingsRow(
                      title: proposal['document'] == 'appearance'
                          ? l.appearance
                          : l.syncConflict,
                      description: l.syncConflictDescription,
                      onTap: () => _run(
                        () => _editConfig(
                          proposal['document'] as String,
                          Map<String, dynamic>.from(proposal['patch'] as Map),
                        ),
                      ),
                      chevron: true,
                    ),
                  )
                  .toList(),
            ),
          if (sync.enabled)
            SettingsSection(
              title: l.syncSources,
              children: [
                if (sync.sourceBindings().isEmpty) Text(l.syncEmpty),
                ...sync.sourceBindings().map(
                  (b) => SettingsRow(
                    title:
                        widget.sources.configs
                            .where((s) => s.id == b['local_id'])
                            .firstOrNull
                            ?.titleName ??
                        b['local_id'] as String,
                    description: b['source_uid'] as String,
                    onTap: _busy ? null : () => _sourceRules(b),
                    chevron: true,
                  ),
                ),
                ShadButton.outline(
                  onPressed: _busy
                      ? null
                      : () => _run(() async {
                          final ok = await showSettingsConfirm(
                            context,
                            title: l.syncImportLocal,
                            message: l.syncImportConfirm,
                            confirmLabel: l.syncImportLocal,
                            cancelLabel: l.cancel,
                          );
                          if (ok) await sync.importLocalProgress();
                        }),
                  child: Text(l.syncImportLocal),
                ),
              ],
            ),
          if (sync.candidates.isNotEmpty)
            SettingsSection(
              title: l.syncCandidates,
              children: sync.candidates
                  .map(
                    (c) => SettingsRow(
                      title: _time(c['position_ms'] as int),
                      description: c['resource_uid'] as String,
                      onTap: () => _run(() async {
                        final latest = await sync.currentProgress(
                          c['resource_uid'] as String,
                        );
                        if (!context.mounted) return;
                        final confirmed = await showSettingsConfirm(
                          context,
                          title: l.syncRestore,
                          message:
                              '${l.syncCurrent}: ${_time(latest['position_ms'] as int)}\n${l.syncRestoreConfirm}',
                          confirmLabel: l.syncRestore,
                          cancelLabel: l.cancel,
                        );
                        if (confirmed) {
                          await sync.acceptCandidate(
                            c,
                            latest['version'] as int,
                          );
                        }
                      }),
                      chevron: true,
                    ),
                  )
                  .toList(),
            ),
          if (owner != null)
            SettingsSection(
              key: const ValueKey('sync-progress-uploads'),
              title: l.syncProgressUploads,
              footer: l.syncProgressUploadsFooter,
              children: [
                SettingsRow(
                  key: const ValueKey('sync-progress-queued'),
                  title: l.syncProgressQueued,
                  description: l.syncProgressQueuedHint,
                  control: Text('${sync.pendingProgressUploads}'),
                ),
                SettingsRow(
                  key: const ValueKey('sync-progress-unmapped'),
                  title: l.syncProgressUnmapped,
                  description: l.syncProgressUnmappedHint,
                  control: Text('${sync.pendingProgressUnmapped}'),
                ),
              ],
            ),
          SettingsSection(
            title: l.syncResources,
            children: [
              if (resources.isEmpty) Text(l.syncEmpty),
              ...resources
                  .take(200)
                  .map(
                    (r) => SettingsRow(
                      title: r['name'] as String,
                      description: r['resource_uid'] as String,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (_) => SyncHistoryPage(
                            sync: sync,
                            resource: r,
                            editMetadata: () => _media(r),
                            onResume: widget.onResume,
                          ),
                        ),
                      ),
                      chevron: true,
                    ),
                  ),
            ],
          ),
        ],
      ),
    );
  }
}

String _time(int ms) {
  final seconds = ms ~/ 1000;
  return '${(seconds ~/ 3600).toString().padLeft(2, '0')}:${(seconds ~/ 60 % 60).toString().padLeft(2, '0')}:${(seconds % 60).toString().padLeft(2, '0')}';
}

class SyncHistoryPage extends StatefulWidget {
  const SyncHistoryPage({
    super.key,
    required this.sync,
    required this.resource,
    this.editMetadata,
    this.onResume,
  });
  final AccountSyncService sync;
  final Map<String, dynamic> resource;
  final Future<void> Function()? editMetadata;
  final Future<void> Function(Map<String, dynamic>)? onResume;
  @override
  State<SyncHistoryPage> createState() => _SyncHistoryPageState();
}

class _SyncHistoryPageState extends State<SyncHistoryPage> {
  List<Map<String, dynamic>> _history = [];
  Map<String, dynamic>? _current;
  String? _error;
  bool _busy = false;
  late final String? _owner;
  String get uid => widget.resource['resource_uid'] as String;
  @override
  void initState() {
    super.initState();
    _owner = widget.sync.accountId;
    unawaited(_load());
  }

  Future<void> _load() async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      final current = await widget.sync.currentProgress(uid),
          history = await widget.sync.history(uid);
      if (mounted) {
        setState(() {
          _current = current;
          _history = history;
          _error = null;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(
          () => _error = e is RelayApiException ? e.code : 'sync_unavailable',
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _restore(Map<String, dynamic> point) async {
    final l = AppLocalizations.of(context);
    final base = _current?['version'] as int?;
    if (base == null) return;
    final ok = await showSettingsConfirm(
      context,
      title: l.syncRestore,
      message: '${_time(point['position_ms'] as int)}\n${l.syncRestoreConfirm}',
      confirmLabel: l.syncRestore,
      cancelLabel: l.cancel,
    );
    if (!ok) return;
    try {
      await widget.sync.restore(uid, point['checkpoint_id'] as String, base);
      await _load();
      await widget.onResume?.call(widget.resource);
    } catch (e) {
      await _load();
      if (mounted) {
        showAppToast(
          context,
          e is RelayApiException && e.code == 'version_conflict'
              ? l.syncConflictDescription
              : l.syncFailure(
                  e is RelayApiException ? e.code : 'sync_unavailable',
                ),
          kind: FeedbackKind.error,
        );
      }
    }
  }

  Map<String, List<Map<String, dynamic>>> _groups() {
    final result = <String, List<Map<String, dynamic>>>{};
    for (final item in _history) {
      result.putIfAbsent(item['session_id'] as String, () => []).add(item);
    }
    return result;
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    if (widget.sync.accountId != _owner) {
      return AppPage(
        title: Text(l.syncHistory),
        pageContext: const PageContextData(pageType: 'sync_history'),
        body: Text(l.syncEmpty),
      );
    }
    return AppPage(
      title: Text(l.syncHistory),
      pageContext: const PageContextData(pageType: 'sync_history'),
      body: SettingsListView(
        children: [
          Text(widget.resource['name'] as String),
          const SizedBox(height: 12),
          if (_busy) const LinearProgressIndicator(),
          if (_error != null) Text(l.syncFailure(_error!)),
          SettingsSection(
            title: l.syncCurrent,
            children: [
              SettingsRow(
                title: _time(_current?['position_ms'] as int? ?? 0),
                description: '${_current?['device_id'] ?? ''}',
              ),
              ShadButton.outline(
                onPressed: _busy ? null : _load,
                child: Text(l.syncNow),
              ),
            ],
          ),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              if (widget.editMetadata != null)
                ShadButton.outline(
                  onPressed: widget.editMetadata,
                  child: Text(l.syncMediaOverrides),
                ),
              ...[
                ('watched', l.syncStateWatched),
                ('unwatched', l.syncStateUnwatched),
                ('clear', l.syncStateClear),
              ].map(
                (entry) => ShadButton.outline(
                  onPressed: _busy
                      ? null
                      : () async {
                          try {
                            await widget.sync.setStateFor(
                              widget.resource['local_id'] as String,
                              entry.$1,
                            );
                            await _load();
                          } catch (e) {
                            if (context.mounted) {
                              showAppToast(
                                context,
                                l.syncFailure(
                                  e is RelayApiException
                                      ? e.code
                                      : 'sync_unavailable',
                                ),
                                kind: FeedbackKind.error,
                              );
                            }
                          }
                        },
                  child: Text(entry.$2),
                ),
              ),
              ShadButton.outline(
                onPressed: () async {
                  final ok = await showSettingsConfirm(
                    context,
                    title: l.syncReplace,
                    message: l.syncReplaceConfirm,
                    confirmLabel: l.syncReplace,
                    cancelLabel: l.cancel,
                  );
                  if (ok) {
                    try {
                      await widget.sync.replaceResource(
                        widget.resource['local_id'] as String,
                      );
                      if (context.mounted) Navigator.pop(context);
                    } catch (e) {
                      if (context.mounted) {
                        showAppToast(
                          context,
                          l.syncFailure('sync_unavailable'),
                          kind: FeedbackKind.error,
                        );
                      }
                    }
                  }
                },
                child: Text(l.syncReplace),
              ),
            ],
          ),
          const SizedBox(height: 24),
          ..._groups().entries.map(
            (group) => SettingsSection(
              title: widget.sync.deviceName(
                group.value.first['device_id'] as String,
              ),
              children: group.value
                  .map(
                    (h) => SettingsRow(
                      title: _time(h['position_ms'] as int),
                      description: '${h['event']} · ${h['received_at']}',
                      control: ShadButton.outline(
                        onPressed: _busy ? null : () => _restore(h),
                        child: Text(l.syncRestore),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}
