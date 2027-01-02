import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../capabilities/library/library_service.dart';
import '../../capabilities/sources/source_manager.dart';
import '../../capabilities/space/space_model.dart';
import '../../data/remote_access/social_sign_in.dart';
import '../../l10n/l10n.dart';
import '../shared/adaptations/tv/tv_focus_guard.dart';
import '../shared/adaptive/app_page.dart';
import '../shared/adaptive/snapshot_navigation.dart';
import '../shared/components/settings/settings_section.dart';
import '../shared/components/settings/settings_adaptive.dart';
import '../library/watch_record_actions.dart';
import '../shared/components/feedback/app_feedback.dart';
import 'platform_login_page.dart';
import 'device_enrollment_page.dart';
import 'sync_coverage_page.dart';
import 'sync_space_page.dart';
import 'space_password_page.dart';
import 'watch_group_dialog.dart';
import 'connector_binding_page.dart';
import 'connector_download.dart';
import 'connector_connection_details.dart';
import 'billing_page.dart';
import 'usage_page.dart';
import '../shared/components/forms/text_context_menu.dart';

/// Permanent management destinations; action flows remain separate routes.
enum SpaceSettingsSection { overview, devices, media, connections }

class AccountSyncPage extends StatefulWidget {
  const AccountSyncPage({
    super.key,
    required this.library,
    required this.sources,
    this.onResume,
    this.section = SpaceSettingsSection.overview,
    this.embedded = false,
    bool snapshotJoined = false,
  }) : _snapshotJoined = snapshotJoined;
  final bool _snapshotJoined;
  final bool embedded;
  final SpaceSettingsSection section;
  final LibraryService library;
  final SourceManager sources;
  final Future<void> Function(Map<String, dynamic>)? onResume;
  @override
  State<AccountSyncPage> createState() => _AccountSyncPageState();
}

class _AccountSyncPageState extends State<AccountSyncPage>
    with WidgetsBindingObserver {
  SpaceModel get sync => widget.library.space;
  bool get _snapshotJoined => !kReleaseMode && widget._snapshotJoined;
  bool get _canManage => _snapshotJoined || sync.spaceAdmin;
  bool get _usesSpaceSession => _snapshotJoined || sync.usesSpaceSession;
  List<Map<String, dynamic>> get _visibleDevices => _snapshotJoined
      ? const [
          {
            'device_id': 'snapshot-device',
            'name': 'Sample Device',
            'role': 'admin',
            'watch_group_id': 'default',
          },
        ]
      : sync.devices
            .where(
              (d) =>
                  d['revoked'] != true &&
                  (_canManage || d['device_id'] == sync.localDeviceId),
            )
            .toList();

  bool get _sectionAllowed =>
      widget.section != SpaceSettingsSection.connections || _canManage;

  bool _busy = false;
  bool _choosingGroup = false;

  /// Onboarding stays on screen until its action finishes, even though the
  /// space exists as soon as it is created.
  bool _settingUp = false;
  String? _error;
  Map<String, dynamic>? _passwordStatus;
  late final String? _initialOwner = sync.accountId;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    sync.addListener(_changed);
    if (!_snapshotJoined) unawaited(_load());
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) return;
    if (widget.section != SpaceSettingsSection.connections) return;
    if (_snapshotJoined || _busy || !_canManage || sync.accountId == null) {
      return;
    }
    unawaited(_run(sync.loadSpaceOverview));
  }

  Future<void> _load() async {
    await widget.sources.load();
    if (!mounted) return;
    final owner = sync.accountId;
    if (owner != null && sync.usesSpaceSession) {
      await _run(() => sync.prepareDevice(owner));
    }
    if (owner != null && mounted) await _run(sync.loadSpaceOverview);
    if (mounted &&
        widget.section == SpaceSettingsSection.overview &&
        owner != null &&
        owner == sync.accountId &&
        sync.spaceAdmin) {
      await _loadPasswordStatus(owner);
    }
    if (mounted) setState(() {});
  }

  Future<void> _loadPasswordStatus(String owner) async {
    try {
      final status = await sync.spacePasswordStatus();
      if (mounted && sync.accountId == owner)
        setState(() => _passwordStatus = status);
    } catch (_) {
      /* Status is optional; management remains available offline. */
    }
  }

  Future<void> _editPassword() async {
    final owner = sync.accountId;
    await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        settings: const RouteSettings(name: 'SpacePasswordPage'),
        builder: (_) => SpacePasswordPage(space: sync, change: true),
      ),
    );
    if (mounted && owner != null && owner == sync.accountId)
      await _loadPasswordStatus(owner);
  }

  String? _passwordDescription(AppLocalizations l) => _passwordStatus == null
      ? null
      : _passwordStatus!['backup'] == null
      ? l.flowSyncOff
      : _passwordStatus!['unlocked'] == true
      ? l.flowSyncOn
      : l.flowDeviceLocked;

  Future<void> _unlockPassword() async {
    await ensureSpacePassword(context, sync);
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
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
      await withDeviceEnrollment<void>(context, sync, action);
    } catch (e) {
      if (mounted) {
        _error = SpaceModel.failureCode(e);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<bool> _loginWithEmail({bool includeSocial = true}) async {
    final signedIn = await openPlatformLogin(
      context,
      sync,
      includeSocial: includeSocial,
    );
    if (!signedIn || !mounted) return false;
    return ensureSpacePassword(context, sync, allowSkip: true);
  }

  Future<bool> _socialLogin(SocialProvider provider) async {
    if (!await signInWithPlatformProvider(sync, provider) || !mounted) {
      return false;
    }
    return ensureSpacePassword(context, sync, allowSkip: true);
  }

  Future<bool> _registerWithEmail() async {
    final email = await openPlatformRegistration(context, sync);
    if (email == null || !mounted) return false;
    return ensureSpacePassword(context, sync, allowSkip: true);
  }

  Future<void> _enable() async {
    if (sync.accountId == null) {
      final connected = await Navigator.of(context).push<bool>(
        MaterialPageRoute(
          settings: const RouteSettings(name: 'SyncSpaceSetupPage'),
          builder: (_) => SyncSpaceSetupPage(
            space: sync,
            loginWithEmail: _loginWithEmail,
            registerWithEmail: _registerWithEmail,
          ),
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
    await sync.patchConfig(doc, patch);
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
                  contextMenuBuilder: buildTextContextMenu,
                  controller: name,
                  decoration: InputDecoration(labelText: l.syncTitleOverride),
                ),
                TextField(
                  contextMenuBuilder: buildTextContextMenu,
                  controller: roots,
                  maxLines: 4,
                  decoration: InputDecoration(labelText: l.syncScanRoots),
                ),
                TextField(
                  contextMenuBuilder: buildTextContextMenu,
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
                    contextMenuBuilder: buildTextContextMenu,
                    controller: title,
                    decoration: InputDecoration(labelText: l.syncTitleOverride),
                  ),
                  TextField(
                    contextMenuBuilder: buildTextContextMenu,
                    controller: overview,
                    maxLines: 4,
                    decoration: InputDecoration(
                      labelText: l.syncOverviewOverride,
                    ),
                  ),
                  TextField(
                    contextMenuBuilder: buildTextContextMenu,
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

  Widget _accountOverview(AppLocalizations l, int resourceCount) {
    final profile = sync.spaceProfile,
        devices = sync.devices.where((d) => d['revoked'] != true).toList(),
        admins = devices.where((d) => d['role'] == 'admin').length,
        email = sync.linkedEmail,
        keyId = profile['key_id'] ?? profile['keyId'],
        backup = profile['has_key_backup'] ?? profile['hasKeyBackup'],
        spaceId = sync.spaceId ?? profile['spaceId'] as String?;
    return SettingsSection(
      key: const ValueKey('sync-space-overview'),
      title: l.syncSpaceOverview,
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
          key: const ValueKey('sync-space-roles'),
          title: l.syncSpaceRoles,
          description: devices.isEmpty
              ? l.syncSpaceRolesPending
              : l.syncSpaceRoleCounts(admins, devices.length - admins),
          control: Text(_roleLabel(l, sync.deviceRole)),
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
    );
  }

  List<Map<String, dynamic>> get _resources =>
      sync.accountId == null ? [] : sync.resources;
  int _resourceLimit = 50;
  String _resourceQuery = '';

  String _groupName(AppLocalizations l, String id) => id == 'default'
      ? l.syncWatchGroupDefault
      : sync.watchGroups
                    .where((g) => g['watch_group_id'] == id)
                    .firstOrNull?['name']
                as String? ??
            l.syncWatchGroup;

  String _title(AppLocalizations l) => switch (widget.section) {
    SpaceSettingsSection.overview => l.spaceManagementTitle,
    SpaceSettingsSection.devices => l.spaceDevicesTitle,
    SpaceSettingsSection.media => l.spaceSharedMedia,
    SpaceSettingsSection.connections => l.spaceConnections,
  };

  Future<void> _open(SpaceSettingsSection section) async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        settings: RouteSettings(name: 'space_${section.name}'),
        builder: (_) => AccountSyncPage(
          library: widget.library,
          sources: widget.sources,
          onResume: widget.onResume,
          section: section,
          snapshotJoined: _snapshotJoined,
        ),
      ),
    );
  }

  Widget _entry(
    String key,
    String title,
    SpaceSettingsSection section, {
    String? description,
    String? summary,
    IconData? icon,
  }) => SettingsRow(
    key: ValueKey(key),
    snapshotPage: 'space-${section.name}',
    title: title,
    description: description,
    icon: icon,
    control: summary == null
        ? null
        : Text(summary, maxLines: 2, overflow: TextOverflow.ellipsis),
    chevron: true,
    onTap: () => _open(section),
  );

  void _openBilling({bool fromMemberLimit = false}) {
    Navigator.of(context).push<void>(
      MaterialPageRoute(
        settings: const RouteSettings(name: 'BillingPage'),
        builder: (_) => BillingPage(
          sources: widget.sources,
          space: sync,
          fromMemberLimit: fromMemberLimit,
        ),
      ),
    );
  }

  List<Widget> _home(AppLocalizations l) {
    if (!_snapshotJoined && (sync.accountId == null || _settingUp)) {
      return [
        SyncSpaceSetupOptions(
          key: const ValueKey('sync-space-onboarding'),
          space: sync,
          loginWithEmail: () => _loginWithEmail(includeSocial: false),
          socialLogin: _socialLogin,
          registerWithEmail: _registerWithEmail,
          onActiveChanged: (active) {
            if (mounted) setState(() => _settingUp = active);
          },
          onConnected: () async {
            if (!mounted) return;
            final owner = sync.accountId;
            if (owner == null) return;
            await _run(sync.enable);
            if (mounted && owner == sync.accountId && sync.spaceAdmin) {
              await _loadPasswordStatus(owner);
            }
          },
        ),
      ];
    }
    final showEmailAccount = sync.accountId != null && !sync.usesSpaceSession;
    final canDeleteAccount =
        showEmailAccount ||
        (sync.usesSpaceSession &&
            sync.hasLinkedAccount &&
            sync.hasAccountSession);
    return [
      SelectionArea(
        child: SettingsSection(
          children: [
            SettingsRow(
              title: l.spaceHomeIdentity,
              description: _snapshotJoined
                  ? 'snapshot-space'
                  : sync.spaceId ?? sync.spaceProfile['spaceId'] as String?,
            ),
            SettingsRow(
              key: const ValueKey('sync-current-device-role'),
              title: l.syncCurrentAccountRole,
              control: Text(
                _roleLabel(l, _snapshotJoined ? 'admin' : sync.deviceRole),
              ),
            ),
            if (showEmailAccount)
              SettingsRow(
                title:
                    sync.email ??
                    sync.linkedEmail ??
                    sync.accountDisplayName ??
                    l.remotePlatformEmail,
                control: TextButton(
                  key: const ValueKey('space-email-logout'),
                  onPressed: _busy ? null : () => _run(sync.logoutEmail),
                  child: Text(l.remotePlatformLogout),
                ),
              ),
          ],
        ),
      ),
      _syncSection(l),
      SettingsSection(
        title: l.spaceHomeDaily,
        children: [
          _entry(
            'space-nav-devices',
            l.spaceDevicesTitle,
            SpaceSettingsSection.devices,
            description: l.spaceHomeDevicesHint,
            icon: Icons.devices_outlined,
          ),
        ],
      ),
      if (_canManage)
        SettingsSection(
          key: const ValueKey('space-remote-access-section'),
          children: [
            _entry(
              'space-nav-connections',
              l.spaceConnections,
              SpaceSettingsSection.connections,
              description: l.spaceHomeRemoteHint,
              icon: Icons.lan_outlined,
            ),
          ],
        ),
      if (_canManage && _usesSpaceSession)
        SettingsSection(
          title: l.spaceHomeManage,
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
          ],
        ),
      SnapshotExpansionTile(
        key: const ValueKey('space-sync-details'),
        snapshotId: 'space-sync-details',
        title: Text(l.spaceSyncPreferences),
        children: [
          SettingsSection(
            children: [
              _entry(
                'space-nav-media',
                l.spaceSharedMedia,
                SpaceSettingsSection.media,
                description: l.spaceHomeMediaHint,
                icon: Icons.video_library_outlined,
              ),
            ],
          ),
          _uploadSection(l),
          const SyncCoverageEntry(),
        ],
      ),
      if (_canManage || _usesSpaceSession || canDeleteAccount)
        SnapshotExpansionTile(
          key: const ValueKey('space-home-advanced'),
          snapshotId: 'space-home-advanced',
          title: Text(l.advanced),
          children: [
            if (_canManage) _accountOverview(l, _resources.length),
            if (_usesSpaceSession || canDeleteAccount)
              SettingsSection(
                children: [
                  if (_usesSpaceSession)
                    SettingsRow(
                      key: const ValueKey('space-leave-action'),
                      title: l.syncSpaceLeave,
                      control: TextButton(
                        onPressed: _busy ? null : () => _confirmLeaveSpace(l),
                        child: Text(l.syncSpaceLeave),
                      ),
                    ),
                  if (canDeleteAccount)
                    SettingsRow(
                      title: l.accountDeleteTitle,
                      description: l.accountDeleteDescription,
                      control: TextButton(
                        key: const ValueKey('space-email-delete-account'),
                        onPressed: _busy
                            ? null
                            : () => _confirmDeleteAccount(l),
                        child: Text(
                          l.accountDeleteTitle,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.error,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
          ],
        ),
    ];
  }

  List<Widget> _devices(AppLocalizations l) {
    final devices = _visibleDevices.toList()
      ..sort(
        (a, b) =>
            (b['device_id'] == sync.localDeviceId ? 1 : 0) -
            (a['device_id'] == sync.localDeviceId ? 1 : 0),
      );
    final groups =
        {
          sync.watchGroupId,
          if (_canManage) 'default',
          ...sync.watchGroups
              .where(
                (g) => _canManage || g['watch_group_id'] == sync.watchGroupId,
              )
              .map((g) => g['watch_group_id'] as String),
          ...devices.map((d) => d['watch_group_id'] as String? ?? 'default'),
        }.toList()..sort(
          (a, b) => a == b
              ? 0
              : a == sync.watchGroupId
              ? -1
              : b == sync.watchGroupId
              ? 1
              : _groupName(l, a).compareTo(_groupName(l, b)),
        );
    return [
      if (_canManage)
        SettingsSection(
          children: [
            SettingsRow(
              key: const ValueKey('space-approve-device'),
              snapshotPage: 'space-approve-device',
              title: l.syncSpaceApprove,
              description: l.spaceAddDeviceHint,
              icon: Icons.qr_code_scanner,
              chevron: true,
              onTap: () async {
                final owner = sync.accountId;
                final added = await Navigator.of(context).push<bool>(
                  MaterialPageRoute(
                    settings: const RouteSettings(name: 'SyncSpaceApprovePage'),
                    builder: (_) => SyncSpaceApprovePage(
                      space: sync,
                      openPlans: () => _openBilling(fromMemberLimit: true),
                    ),
                  ),
                );
                if (added == true && mounted && sync.accountId == owner) {
                  await _run(sync.loadSpaceOverview);
                }
              },
            ),
          ],
        ),
      SettingsSection(
        children: [
          SettingsRow(
            key: const ValueKey('space-device-sync-status'),
            title: l.syncTitle,
            description: [
              if (sync.busy)
                l.welcomeLibrarySyncing
              else if (sync.error case final error?)
                syncFailureText(l, error)
              else if (sync.lastSyncAt == null)
                l.diagUnchecked,
              if (sync.lastSyncAt case final time?)
                l.diagLastSync(_localTime(context, time)),
            ].join(' · '),
            icon: Icons.sync_outlined,
            control: TextButton(
              onPressed: _busy || sync.busy
                  ? null
                  : () => _run(() async {
                      await sync.refresh();
                      await sync.loadSpaceOverview();
                    }),
              child: Text(l.refresh),
            ),
          ),
        ],
      ),
      Text(l.syncWatchGroupHint),
      const SizedBox(height: 16),
      for (final group in groups)
        SettingsSection(
          key: ValueKey('space-group-$group'),
          title: _groupName(l, group),
          footer: group == sync.watchGroupId ? l.spaceThisViewingGroup : null,
          children: [
            if (!devices.any(
              (d) => (d['watch_group_id'] ?? 'default') == group,
            ))
              SettingsRow(title: l.syncEmpty),
            for (final device in devices.where(
              (d) => (d['watch_group_id'] ?? 'default') == group,
            ))
              SettingsRow(
                key: ValueKey('sync-device-${device['device_id']}'),
                snapshotPage: 'space-device-details',
                title: device['name'] as String,
                accent: device['device_id'] == sync.localDeviceId,
                description: [
                  if (device['device_id'] == sync.localDeviceId)
                    l.syncThisDevice,
                  ..._deviceSyncDetails(device),
                ].join(' · '),
                chevron: true,
                onTap: () => _showDevice(device['device_id'] as String),
              ),
          ],
        ),
    ];
  }

  List<String> _deviceSyncDetails(Map<String, dynamic> device) {
    final l = AppLocalizations.of(context);
    if (device['revoked'] == true) return const [];
    final local = device['device_id'] == sync.localDeviceId;
    final rawTime = device['last_sync_at'];
    final observed = DateTime.tryParse('${device['sync_live_at']}');
    final now = DateTime.now();
    final recentlyObserved =
        observed != null &&
        !observed.isAfter(now.add(const Duration(minutes: 1))) &&
        now.difference(observed) < const Duration(minutes: 2);
    return [
      if (recentlyObserved)
        l.statusCurrentlyAvailable
      else if (!local)
        l.diagUnchecked,
      if (rawTime is String && DateTime.tryParse(rawTime) != null)
        l.diagLastSync(_localTime(context, rawTime)),
    ];
  }

  Future<void> _showDevice(String id) async {
    final owner = sync.accountId;
    await showShadDialog<void>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, update) => ListenableBuilder(
          listenable: sync,
          builder: (context, _) {
            final device = sync.accountId == owner
                ? _visibleDevices.where((d) => d['device_id'] == id).firstOrNull
                : null;
            final l = AppLocalizations.of(context);
            return ShadDialog(
              key: const ValueKey('space-device-details'),
              title: Text(device?['name'] as String? ?? l.spaceDevicesTitle),
              actions: [
                ShadButton.outline(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: Text(l.close),
                ),
              ],
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: 520,
                  maxHeight: 460,
                ),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (device == null)
                        Text(l.syncEmpty)
                      else
                        _deviceCard(
                          l,
                          device,
                          perform: (action) async {
                            final future = action();
                            update(() {});
                            await future;
                            if (dialogContext.mounted) update(() {});
                          },
                        ),
                      if (_error != null) Text(syncFailureText(l, _error!)),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Future<void> _confirmDeleteAccount(AppLocalizations l) async {
    final confirmed = await showAppConfirmDialog(
      context,
      title: l.accountDeleteTitle,
      description: l.accountDeleteConfirmBody,
      cancelLabel: l.cancel,
      confirmLabel: l.accountDeleteConfirmAction,
      confirmKey: const ValueKey('space-email-delete-account-confirm'),
      destructive: true,
    );
    if (!confirmed || !mounted) return;
    await _run(() async {
      final account = sync.accountUserId;
      try {
        await sync.deleteAccount();
      } catch (error) {
        if (SpaceModel.failureCode(error) != 'reauthentication_required') {
          rethrow;
        }
        // The server deletes an account only soon after a sign-in.
        if (!mounted || !await _signInAgainToDelete(l)) return;
        if (sync.accountUserId == account) await sync.deleteAccount();
      }
    });
  }

  Future<bool> _signInAgainToDelete(AppLocalizations l) async {
    final confirmed = await showAppConfirmDialog(
      context,
      title: l.accountDeleteTitle,
      description: l.accountDeleteSignInAgain,
      cancelLabel: l.cancel,
      confirmLabel: l.remotePlatformLogin,
      confirmKey: const ValueKey('space-email-delete-account-sign-in'),
    );
    if (!confirmed || !mounted) return false;
    return openPlatformLogin(context, sync, includeSocial: true);
  }

  Future<void> _confirmLeaveSpace(AppLocalizations l) async {
    final confirmed = await showSettingsConfirm(
      context,
      title: l.syncSpaceLeave,
      message: l.syncSpaceLeaveWarning,
      confirmLabel: l.syncSpaceLeave,
      cancelLabel: l.cancel,
    );
    if (!confirmed || !mounted) return;
    await _run(sync.leaveSpace);
  }

  SettingsSection _syncSection(AppLocalizations l) => SettingsSection(
    title: l.plSync,
    children: [
      SettingsRow(
        key: const ValueKey('space-sync-status'),
        title: !sync.enabled
            ? l.syncDisabled
            : sync.busy
            ? l.spaceSyncWorking
            : sync.pendingCount > 0
            ? l.spaceSyncWaiting
            : l.spaceAutomaticSync,
      ),
      if (sync.spaceAdmin)
        SettingsRow(
          key: const ValueKey('space-nav-password'),
          snapshotPage: 'space-password',
          title: l.spacePasswordTitle,
          description: _passwordDescription(l),
          icon: Icons.lock_outline,
          chevron: true,
          onTap: _busy ? null : _editPassword,
        ),
      if (sync.pendingCount > 0)
        SettingsRow(
          key: const ValueKey('space-data-pending'),
          title: l.syncProgressQueued,
          control: Text('${sync.pendingCount}'),
        ),
      if (!sync.enabled)
        Padding(
          padding: const EdgeInsets.all(12),
          child: ShadButton(
            onPressed: _busy ? null : _enable,
            child: Text(l.syncEnable),
          ),
        ),
      if (sync.enabled && sync.spaceKeyMissing)
        SettingsRow(
          key: const ValueKey('sync-space-key-missing'),
          title: l.syncSpaceKeyMissing,
          description: l.syncSpaceKeyMissingDescription,
          control: ShadButton.outline(
            onPressed: _busy ? null : () => _run(_unlockPassword),
            child: Text(l.spacePasswordUnlock),
          ),
        ),
    ],
  );
  Widget _sourcesSection(AppLocalizations l) => SettingsSection(
    title: l.syncSources,
    children: [
      if (sync.sourceBindings().isEmpty) Text(l.syncEmpty),
      ...sync.sourceBindings().map(
        (b) => SettingsRow(
          title:
              widget.sources.configs
                  .where((s) => s.id == b['local_id'])
                  .firstOrNull
                  ?.displayName ??
              b['local_id'] as String,
          description: b['source_uid'] as String,
          onTap: _busy ? null : () => _sourceRules(b),
          chevron: true,
        ),
      ),
    ],
  );
  Widget _uploadSection(AppLocalizations l) => SettingsSection(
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
  );
  Future<void> _editDeviceGroup(Map<String, dynamic> device) async {
    if (_busy || _choosingGroup) return;
    final owner = sync.accountId;
    setState(() => _choosingGroup = true);
    try {
      final l = AppLocalizations.of(context);
      final group = await showWatchGroupDialog(
        context,
        space: sync,
        deviceName: device['name'] as String,
        title: l.syncWatchGroup,
        confirmLabel: l.save,
        initialGroup: device['watch_group_id'] as String? ?? 'default',
      );
      if (group != null && mounted && sync.accountId == owner && _canManage) {
        await _run(
          () => sync.setDeviceWatchGroup(
            device['device_id'] as String,
            group.id,
            name: group.name,
          ),
        );
      }
    } catch (e) {
      if (mounted) setState(() => _error = SpaceModel.failureCode(e));
    } finally {
      if (mounted) setState(() => _choosingGroup = false);
    }
  }

  Widget _deviceCard(
    AppLocalizations l,
    Map<String, dynamic> device, {
    required Future<void> Function(Future<void> Function()) perform,
  }) => SettingsRow(
    key: ValueKey('space-device-card-${device['device_id']}'),
    stacked: true,
    title: device['name'] as String,
    accent: device['device_id'] == sync.localDeviceId,
    description: [
      if (device['device_id'] == sync.localDeviceId) l.syncThisDevice,
      if (device['role'] case 'admin' || 'member')
        _roleLabel(l, device['role']),
      if (device['revoked'] != true)
        (device['watch_group_id'] ?? 'default') == 'default'
            ? l.syncWatchGroupDefault
            : (sync.watchGroups
                          .where(
                            (g) =>
                                g['watch_group_id'] == device['watch_group_id'],
                          )
                          .firstOrNull?['name']
                      as String? ??
                  l.syncWatchGroupName),
      ..._deviceSyncDetails(device),
      ..._deviceDetails(device),
    ].join(' · '),
    control: device['revoked'] == true
        ? Text(l.syncSpaceDeviceRevoked)
        : Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              if (sync.spaceAdmin)
                OutlinedButton(
                  key: ValueKey('watch-group-device-${device['device_id']}'),
                  onPressed: _busy || _choosingGroup
                      ? null
                      : () => perform(() => _editDeviceGroup(device)),
                  child: Text(l.syncWatchGroup),
                ),
              if (sync.spaceAdmin || device['device_id'] == sync.localDeviceId)
                ShadButton.outline(
                  onPressed: _busy
                      ? null
                      : () => perform(
                          () => _run(() async {
                            final owner = sync.accountId;
                            final ok = await showSettingsConfirm(
                              context,
                              title: l.syncRevoke,
                              message: l.syncRevokeConfirm,
                              confirmLabel: l.syncRevoke,
                              cancelLabel: l.cancel,
                            );
                            if (ok &&
                                mounted &&
                                sync.accountId == owner &&
                                (_canManage ||
                                    device['device_id'] ==
                                        sync.localDeviceId)) {
                              await sync.revokeDevice(
                                device['device_id'] as String,
                              );
                            }
                          }),
                        ),
                  child: Text(l.syncRevoke),
                ),
            ],
          ),
  );

  List<Widget> _resourceList(AppLocalizations l) {
    final query = _resourceQuery.trim().toLowerCase();
    final resources = _resources
        .where(
          (r) =>
              query.isEmpty ||
              (r['name'] as String).toLowerCase().contains(query),
        )
        .toList();
    return [
      TextField(
        contextMenuBuilder: buildTextContextMenu,
        key: const ValueKey('space-resource-search'),
        decoration: InputDecoration(
          labelText: l.spaceSearchResources,
          prefixIcon: const Icon(Icons.search),
        ),
        onChanged: (v) => setState(() {
          _resourceQuery = v;
          _resourceLimit = 50;
        }),
      ),
      const SizedBox(height: 16),
      SettingsSection(
        title: l.syncResources,
        children: [
          if (resources.isEmpty) Text(l.syncEmpty),
          ...resources
              .take(_resourceLimit)
              .map(
                (r) => SettingsRow(
                  title: r['name'] as String,
                  snapshotPage: 'space-resource-history',
                  description: r['resource_uid'] as String,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      settings: const RouteSettings(name: 'SyncHistoryPage'),
                      builder: (_) => SyncHistoryPage(
                        space: sync,
                        resource: r,
                        editMetadata: _canManage ? () => _media(r) : null,
                        onDelete: r['media_id'] is! String
                            ? null
                            : (context) => deleteWatchRecord(
                                context,
                                service: widget.library,
                                media: r['media_id'] as String,
                                title: r['name'] as String,
                              ),
                        onResume: widget.onResume,
                      ),
                    ),
                  ),
                  chevron: true,
                ),
              ),
        ],
      ),
      if (resources.length > _resourceLimit)
        TextButton(
          key: const ValueKey('space-resources-more'),
          onPressed: () => setState(() => _resourceLimit += 50),
          child: Text(l.spaceShowMore),
        ),
    ];
  }

  List<Widget> _content(AppLocalizations l) => switch (widget.section) {
    SpaceSettingsSection.overview => _home(l),
    SpaceSettingsSection.devices => _devices(l),
    SpaceSettingsSection.media => [
      if (_canManage) _sourcesSection(l),
      ..._resourceList(l),
    ],
    SpaceSettingsSection.connections => _connections(l),
  };

  Future<void> _bindConnector() async {
    final owner = sync.accountId;
    final bound = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        settings: const RouteSettings(name: 'ConnectorBindingPage'),
        builder: (_) => ConnectorBindingPage(space: sync),
      ),
    );
    if (bound == true && mounted && sync.accountId == owner && _canManage) {
      await _run(sync.loadSpaceOverview);
    }
  }

  List<Widget> _connections(AppLocalizations l) {
    final connectors = sync.spaceConnectors;
    final services = sync.spaceServices;
    final hasPublishedService = services.any(
      (service) =>
          service['status'] == 'enabled' &&
          connectors.any(
            (connector) =>
                connector['status'] == 'enabled' &&
                connector['connectorId'] == service['connectorId'],
          ),
    );
    final otherServices = services.where(
      (service) => !connectors.any(
        (connector) => connector['connectorId'] == service['connectorId'],
      ),
    );
    final (status, hint, icon) = switch ((
      connectors.isEmpty,
      hasPublishedService,
    )) {
      (true, _) when _busy => (l.loading, null, Icons.sync),
      (true, _) when _error != null => (
        l.spaceRemoteStatusUnavailable,
        null,
        Icons.sync_problem_outlined,
      ),
      (true, _) => (
        l.spaceRemoteEmpty,
        l.spaceRemoteEmptyHint,
        Icons.hub_outlined,
      ),
      (_, false) => (
        l.spaceRemoteNoPublishedServices,
        l.spaceRemotePublishStepHint,
        Icons.dns_outlined,
      ),
      _ => (
        l.spaceRemoteServicesPublished,
        l.spaceRemotePublishedHint,
        Icons.hub_outlined,
      ),
    };
    final hasConnector = connectors.isNotEmpty;
    return [
      SettingsSection(
        key: const ValueKey('space-remote-plain-intro'),
        children: [
          SettingsRow(
            icon: Icons.home_outlined,
            title: l.spaceConnections,
            description: l.spaceRemotePlainIntro,
          ),
        ],
      ),
      SettingsSection(
        children: [
          SettingsRow(
            key: const ValueKey('space-remote-status'),
            title: status,
            description: hint,
            icon: icon,
            control: TvPageChrome(
              child: IconButton(
                key: const ValueKey('space-refresh-connections'),
                tooltip: l.refresh,
                icon: const Icon(Icons.refresh),
                onPressed: _busy ? null : () => _run(sync.loadSpaceOverview),
              ),
            ),
          ),
        ],
      ),
      if (hasConnector)
        SettingsSection(
          key: const ValueKey('sync-space-connectors'),
          title: l.syncSpaceConnectors,
          children: [
            for (final connector in connectors)
              _connectorTile(
                l,
                connector,
                services
                    .where(
                      (service) =>
                          service['connectorId'] == connector['connectorId'],
                    )
                    .toList(),
              ),
          ],
        ),
      if (otherServices.isNotEmpty)
        SettingsSection(
          key: const ValueKey('sync-space-services'),
          children: _publishedServices(l, otherServices),
        ),
      SettingsSection(
        key: const ValueKey('space-remote-setup-steps'),
        title: l.spaceRemoteSetupTitle,
        children: [
          SettingsRow(
            key: const ValueKey('space-download-connector'),
            title: l.spaceConnectorDownloadStep,
            description: l.spaceRemoteInstallStepHint,
            icon: hasConnector
                ? Icons.check_circle_outline
                : Icons.download_outlined,
            control: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  hasConnector
                      ? l.spaceRemoteStepDone
                      : l.spaceRemoteStepPending,
                ),
                const SizedBox(width: 6),
                const Icon(Icons.open_in_new, size: 18),
              ],
            ),
            onTap: () => openConnectorDownload(context),
          ),
          SettingsRow(
            key: const ValueKey('space-bind-connector'),
            snapshotPage: 'space-bind-connector',
            title: hasConnector
                ? l.spaceConnectorAdd
                : l.spaceConnectorBindStep,
            description: hasConnector
                ? l.spaceRemoteBindDoneHint
                : l.spaceRemoteBindStepHint,
            icon: hasConnector
                ? Icons.check_circle_outline
                : Icons.qr_code_scanner,
            control: Text(
              hasConnector ? l.spaceRemoteStepDone : l.spaceRemoteStepPending,
            ),
            chevron: true,
            onTap: _busy ? null : _bindConnector,
          ),
          SettingsRow(
            key: const ValueKey('space-remote-publish-step'),
            title: l.spaceRemotePublishStep,
            description: hasPublishedService
                ? l.spaceRemotePublishedHint
                : l.spaceRemotePublishStepHint,
            icon: hasPublishedService
                ? Icons.check_circle_outline
                : Icons.playlist_add,
            control: Text(
              hasPublishedService
                  ? l.spaceRemoteStepDone
                  : l.spaceRemoteStepPending,
            ),
            onTap: !hasConnector || _busy
                ? null
                : () => _run(sync.loadSpaceOverview),
          ),
        ],
      ),
      SettingsSection(
        children: [
          SettingsRow(
            key: const ValueKey('space-relay-usage'),
            snapshotPage: 'billing-usage',
            title: l.usageTitle,
            description: l.usageScope,
            icon: Icons.data_usage_outlined,
            chevron: true,
            onTap: () => Navigator.of(context).push<void>(
              MaterialPageRoute(
                settings: const RouteSettings(name: 'UsagePage'),
                builder: (_) => UsagePage(
                  sources: widget.sources,
                  space: sync,
                  openPlans: _openBilling,
                ),
              ),
            ),
          ),
          SnapshotExpansionTile(
            key: const ValueKey('space-connection-details'),
            snapshotId: 'space-connection-details',
            leading: const Icon(Icons.monitor_heart_outlined),
            title: Text(l.spaceConnectionDetails),
            children: [
              ConnectorConnectionDetails(
                key: ValueKey(sync.accountId),
                sources: widget.sources,
              ),
            ],
          ),
        ],
      ),
      SnapshotExpansionTile(
        snapshotId: 'space-remote-explanation',
        title: Text(l.spaceRemoteHowItWorks),
        children: [
          SettingsRow(
            title: l.spaceRemoteMediaAccess,
            description: l.spaceRemoteMediaAccessHint,
            icon: Icons.video_library_outlined,
          ),
          SettingsRow(
            title: l.spaceRemoteServiceAccess,
            description: l.spaceRemoteServiceAccessHint,
            icon: Icons.extension_outlined,
          ),
        ],
      ),
    ];
  }

  Widget _connectorTile(
    AppLocalizations l,
    Map<String, dynamic> connector,
    List<Map<String, dynamic>> services,
  ) {
    final observedAt = connector['activeNodeAt'];
    return SnapshotExpansionTile(
      key: ValueKey("sync-connector-${connector['connectorId']}"),
      snapshotId: 'space-connector-service-details',
      title: Text(
        connector['name'] as String? ?? "${connector['connectorId']}",
      ),
      subtitle: Text(l.syncSpaceServiceCount(services.length)),
      children: [
        SettingsRow(
          title: l.spaceRemoteConnectorStatus,
          description: observedAt == null
              ? l.spaceRemoteNoRelayReport
              : l.spaceRemoteLastRelayReport(_localTime(context, observedAt)),
          control: Text(_statusLabel(l, connector['status'])),
        ),
        if (services.isEmpty)
          SettingsRow(
            title: l.spaceRemoteNoPublishedServices,
            description: l.spaceRemotePublishStepHint,
          ),
        ..._publishedServices(l, services),
      ],
    );
  }

  List<Widget> _publishedServices(
    AppLocalizations l,
    Iterable<Map<String, dynamic>> services,
  ) {
    final bySection = <String, List<Map<String, dynamic>>>{};
    for (final service in services) {
      final section = switch (service['type']) {
        'mcp' => l.spaceRemoteServiceAccess,
        'smb' ||
        'jellyfin' ||
        'emby' ||
        'webdav' ||
        'plex' ||
        'sftp' => l.spaceRemoteMediaAccess,
        _ => l.spaceRemoteOtherServices,
      };
      (bySection[section] ??= []).add(service);
    }
    return [
      for (final section in [
        l.spaceRemoteMediaAccess,
        l.spaceRemoteServiceAccess,
        l.spaceRemoteOtherServices,
      ])
        if (bySection[section] case final items?)
          SettingsSection(
            title: section,
            children: [
              for (final service in items)
                SettingsRow(
                  key: ValueKey("sync-service-${service['serviceId']}"),
                  title:
                      service['name'] as String? ?? "${service['serviceId']}",
                  description: service['type'] as String?,
                  control: Text(_statusLabel(l, service['status'])),
                ),
            ],
          ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final ownerChanged =
        widget.section != SpaceSettingsSection.overview &&
        _initialOwner != sync.accountId &&
        sync.spaceProfile['accountId'] != _initialOwner;
    final list = SettingsListView(
      inset: !widget.embedded,
      children: [
        if (!ownerChanged) ...[
          if (sync.catalogProgress case final progress? when progress.total > 0)
            Column(
              key: const ValueKey('sync-catalog-progress'),
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                LinearProgressIndicator(
                  value: (progress.done / progress.total).clamp(0.0, 1.0),
                ),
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
                    : syncFailureText(l, _error ?? sync.error!),
              ),
            ),
          if ((_error ?? sync.error) == 'member_limit' && _canManage)
            ShadButton.outline(
              onPressed: () => _openBilling(fromMemberLimit: true),
              child: Text(l.usageViewPlans),
            ),
          if (_sectionAllowed) ..._content(l) else Text(l.syncEmpty),
          if ({
            'device_limit',
            'device_enrollment_cancelled',
          }.contains(_error ?? sync.error))
            ShadButton.outline(
              key: const ValueKey('device-enrollment-retry'),
              onPressed: _busy ? null : () => _run(sync.enable),
              child: Text(l.deviceEnrollmentContinue),
            ),
          if (sync.error == 'sync_device_revoked')
            ShadButton.outline(
              onPressed: _busy
                  ? null
                  : () => _run(() async {
                      if (sync.anonymous) {
                        await recoverSyncSpace(context, sync, reactivate: true);
                        return;
                      }
                      final signedIn = await _loginWithEmail();
                      if (signedIn && mounted) await sync.reactivateDevice();
                    }),
              child: Text(l.syncReactivate),
            ),
        ] else
          Text(l.syncEmpty),
      ],
    );
    final allowSnapshotPreview =
        !_snapshotJoined &&
        widget.section == SpaceSettingsSection.overview &&
        sync.accountId == null;
    final body = SnapshotPageLink(
      id: 'space-admin-preview',
      // Keep this wrapper mounted during real onboarding: creating the space
      // changes the account ID before the remaining setup steps have finished.
      open: allowSnapshotPreview
          ? () => Navigator.of(context).push<void>(
              MaterialPageRoute(
                settings: const RouteSettings(name: 'AccountSyncPage'),
                builder: (_) => AccountSyncPage(
                  library: widget.library,
                  sources: widget.sources,
                  snapshotJoined: true,
                ),
              ),
            )
          : null,
      child: _snapshotJoined ? IgnorePointer(child: list) : list,
    );
    if (widget.embedded) {
      return PageContextScope(
        data: const PageContextData(pageType: 'space_overview'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              _title(l),
              style: ShadTheme.of(context).textTheme.h3.copyWith(fontSize: 22),
            ),
            const SizedBox(height: 18),
            Expanded(child: body),
          ],
        ),
      );
    }
    return AppPage(
      title: Text(_title(l)),
      pageContext: PageContextData(pageType: 'space_${widget.section.name}'),
      body: body,
    );
  }
}

/// "12月8日 05:05" in the device's time zone; the year shows only when it is
/// not the current one.
String _localTime(BuildContext context, Object? value) {
  final time = DateTime.tryParse('$value')?.toLocal();
  if (time == null) return '${value ?? ''}';
  final locale = Localizations.localeOf(context).toLanguageTag();
  final date = time.year == DateTime.now().year
      ? DateFormat.MMMd(locale)
      : DateFormat.yMMMd(locale);
  return '${date.format(time)} ${DateFormat.Hm(locale).format(time)}';
}

String _time(int ms) {
  final seconds = ms ~/ 1000;
  return '${(seconds ~/ 3600).toString().padLeft(2, '0')}:${(seconds ~/ 60 % 60).toString().padLeft(2, '0')}:${(seconds % 60).toString().padLeft(2, '0')}';
}

class SyncHistoryPage extends StatelessWidget {
  const SyncHistoryPage({
    super.key,
    required this.space,
    required this.resource,
    this.editMetadata,
    this.onDelete,
    this.onResume,
  });
  final SpaceModel space;
  final Map<String, dynamic> resource;
  final Future<void> Function()? editMetadata;

  /// Deletes the record with its history; true when that was done.
  final Future<bool> Function(BuildContext context)? onDelete;
  final Future<void> Function(Map<String, dynamic>)? onResume;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return AppPage(
      title: Text(l.syncHistory),
      pageContext: const PageContextData(pageType: 'sync_history'),
      body: SettingsListView(
        children: [
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              if (editMetadata != null)
                ShadButton.outline(
                  onPressed: editMetadata,
                  child: Text(l.syncMediaOverrides),
                ),
              if (onDelete case final delete?)
                ShadButton.outline(
                  onPressed: () async {
                    if (await delete(context) && context.mounted) {
                      Navigator.of(context).pop();
                    }
                  },
                  child: Text(l.recordDelete),
                ),
            ],
          ),
          const SizedBox(height: 24),
          SyncHistoryList(space: space, resource: resource, onResume: onResume),
        ],
      ),
    );
  }
}

/// The points of one shared resource that playback can go back to, grouped
/// by the session that left them.
class SyncHistoryList extends StatefulWidget {
  const SyncHistoryList({
    super.key,
    required this.space,
    required this.resource,
    this.title,
    this.onResume,
  });
  final SpaceModel space;
  final Map<String, dynamic> resource;
  final String? title;
  final Future<void> Function(Map<String, dynamic>)? onResume;
  @override
  State<SyncHistoryList> createState() => _SyncHistoryListState();
}

class _SyncHistoryListState extends State<SyncHistoryList> {
  List<Map<String, dynamic>> _history = [];
  Map<String, dynamic>? _current;
  String? _error;
  bool _busy = false;
  late final String? _owner;
  String get uid => widget.resource['resource_uid'] as String;
  @override
  void initState() {
    super.initState();
    _owner = widget.space.accountId;
    unawaited(_load());
  }

  Future<void> _load({bool refresh = true}) async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _current = widget.space.cachedProgress(uid);
      _history = widget.space.cachedHistory(uid);
    });
    try {
      final current = refresh
              ? await widget.space.currentProgress(uid)
              : widget.space.cachedProgress(uid),
          history = refresh
              ? await widget.space.history(uid)
              : widget.space.cachedHistory(uid);
      if (mounted) {
        setState(() {
          _current = current;
          _history = history;
          _error = null;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _error = SpaceModel.failureCode(e));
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
      await widget.space.restore(uid, point['checkpoint_id'] as String, base);
      await _load(refresh: false);
      await widget.onResume?.call(widget.resource);
    } catch (e) {
      await _load(refresh: false);
      if (mounted) {
        showAppToast(
          context,
          SpaceModel.failureCode(e) == 'version_conflict'
              ? l.syncConflictDescription
              : syncFailureText(l, SpaceModel.failureCode(e)),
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
    if (widget.space.accountId != _owner) return Text(l.syncEmpty);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (widget.title case final title? when _history.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text(title, style: ShadTheme.of(context).textTheme.large),
          ),
        if (_busy) const LinearProgressIndicator(),
        if (_error != null) Text(syncFailureText(l, _error!)),
        if (!_busy &&
            _error == null &&
            _history.isEmpty &&
            widget.title == null)
          AppAlert(title: l.syncHistoryEmpty),
        ..._groups().entries.map(
          (group) => SettingsSection(
            title: widget.space.deviceName(
              group.value.first['device_id'] as String,
            ),
            children: group.value
                .map(
                  (h) => SettingsRow(
                    title: _time(h['position_ms'] as int),
                    description:
                        '${switch (h['event']) {
                          'start' => l.syncEventStart,
                          'background' => l.syncEventBackground,
                          'mark_watched' => l.syncEventMarkWatched,
                          'mark_unwatched' => l.syncEventMarkUnwatched,
                          'clear' => l.syncEventClear,
                          'restore_before' => l.syncEventRestoreBefore,
                          'restore' => l.syncEventRestore,
                          'pause' => l.syncEventPause,
                          'complete' => l.syncEventComplete,
                          'exit' => l.syncEventExit,
                          'seek_before' => l.syncEventSeekBefore,
                          null => l.syncEventProgress,
                          _ => l.syncEvent,
                        }} · ${_localTime(context, h['received_at'])}',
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
    );
  }
}

const _platformNames = {
  'ios': 'iOS',
  'ipados': 'iPadOS',
  'tvos': 'tvOS',
  'macos': 'macOS',
  'android': 'Android',
  'windows': 'Windows',
  'linux': 'Linux',
  'tizen': 'Tizen',
  'webos': 'webOS',
  'vega': 'Vega OS',
};

/// "iPhone 15 Pro · iOS 18.2 · v0.4.1"; the model is skipped when it is
/// already the device name, and older registrations show just the platform.
List<String> _deviceDetails(Map<Object?, Object?> device) {
  String? text(Object? v) =>
      v is String && v.trim().isNotEmpty ? v.trim() : null;
  final model = text(device['model']);
  final platform = text(device['platform']);
  final os = [
    if (platform != null) _platformNames[platform] ?? platform,
    ?text(device['os_version']),
  ].join(' ');
  final app = text(device['app_version']);
  return [
    if (model != null && model != device['name']) model,
    if (os.isNotEmpty) os,
    if (app != null) 'v$app',
  ];
}
