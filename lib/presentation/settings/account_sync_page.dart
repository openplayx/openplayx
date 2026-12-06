import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../capabilities/library/library_service.dart';
import '../../capabilities/sources/source_manager.dart';
import '../../capabilities/space/space_model.dart';
import '../../data/remote_access/social_sign_in.dart';
import '../../l10n/l10n.dart';
import '../shared/adaptive/app_page.dart';
import '../shared/components/settings/settings_section.dart';
import '../shared/components/settings/settings_adaptive.dart';
import '../shared/components/feedback/app_feedback.dart';
import 'platform_login_page.dart';
import 'platform_register_page.dart';
import 'sync_coverage_page.dart';
import 'sync_space_page.dart';
import 'watch_group_dialog.dart';
import 'connector_binding_page.dart';
import 'connector_connection_details.dart';

enum SpaceSettingsSection {
  overview,
  groups,
  devices,
  device,
  media,
  sources,
  resources,
  connections,
  services,
  diagnostics,
  sync,
  account,
}

class AccountSyncPage extends StatefulWidget {
  const AccountSyncPage({
    super.key,
    required this.library,
    required this.sources,
    this.onResume,
    this.section = SpaceSettingsSection.overview,
    this.watchGroupId,
    this.deviceId,
    this.embedded = false,
  });
  final bool embedded;
  final SpaceSettingsSection section;
  final String? watchGroupId, deviceId;
  final LibraryService library;
  final SourceManager sources;
  final Future<void> Function(Map<String, dynamic>)? onResume;
  @override
  State<AccountSyncPage> createState() => _AccountSyncPageState();
}

class _AccountSyncPageState extends State<AccountSyncPage> {
  SpaceModel get sync => widget.library.space;
  bool get _canManage => sync.spaceAdmin;
  List<Map<String, dynamic>> get _visibleDevices => sync.devices
      .where((d) => _canManage || d['device_id'] == sync.localDeviceId)
      .toList();

  bool get _sectionAllowed => switch (widget.section) {
    SpaceSettingsSection.connections ||
    SpaceSettingsSection.services ||
    SpaceSettingsSection.diagnostics ||
    SpaceSettingsSection.sources => _canManage,
    SpaceSettingsSection.device =>
      _canManage || widget.deviceId == sync.localDeviceId,
    _ => true,
  };

  bool _busy = false;
  bool _choosingGroup = false;

  /// Onboarding stays on screen until its action finishes, even though the
  /// space exists as soon as it is created.
  bool _settingUp = false;
  String? _error;
  late final String? _initialOwner = sync.accountId;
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
      await _run(() => sync.prepareDevice(owner));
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
        _error = SpaceModel.failureCode(e);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<bool> _loginWithEmail() async {
    return await Navigator.of(context).push<bool>(
          MaterialPageRoute(
            builder: (_) => PlatformLoginPage(
              email: sync.email,
              login: sync.login,
              socialProviders: SocialProvider.values
                  .where(SocialSignIn.available)
                  .toList(),
              socialLogin: _socialLogin,
              register: () => Navigator.of(context).push<String>(
                MaterialPageRoute(
                  builder: (_) => PlatformRegisterPage(
                    email: sync.email,
                    request: sync.requestRegistration,
                    complete: sync.completeRegistration,
                  ),
                ),
              ),
            ),
          ),
        ) ??
        false;
  }

  Future<bool> _socialLogin(SocialProvider provider) async {
    final credential = await SocialSignIn.signIn(provider);
    if (credential == null) return false;
    await sync.loginWithProvider(credential);
    return true;
  }

  Future<bool> _registerWithEmail() async {
    final email = await Navigator.of(context).push<String>(
      MaterialPageRoute(
        builder: (_) => PlatformRegisterPage(
          email: sync.email,
          request: sync.requestRegistration,
          complete: sync.completeRegistration,
        ),
      ),
    );
    if (email == null || !mounted) return false;
    return await Navigator.of(context).push<bool>(
          MaterialPageRoute(
            builder: (_) => PlatformLoginPage(email: email, login: sync.login),
          ),
        ) ??
        false;
  }

  Future<bool> _confirmConsent() async =>
      await Navigator.of(context).push<bool>(
        MaterialPageRoute(
          settings: const RouteSettings(name: 'sync_coverage'),
          builder: (_) => const SyncCoveragePage(askConsent: true),
        ),
      ) ??
      false;

  Widget _coverageEntry(AppLocalizations l) => SettingsSection(
    children: [
      SettingsRow(
        key: const ValueKey('sync-coverage-entry'),
        title: l.syncCoverageEntry,
        description: l.syncCoverageEntryHint,
        icon: Icons.table_chart_outlined,
        chevron: true,
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute<void>(
            settings: const RouteSettings(name: 'sync_coverage'),
            builder: (_) => const SyncCoveragePage(),
          ),
        ),
      ),
    ],
  );

  Future<void> _enable() async {
    final confirmed = await _confirmConsent();
    if (!confirmed || !mounted) return;
    if (sync.accountId == null) {
      final connected = await Navigator.of(context).push<bool>(
        MaterialPageRoute(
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

  List<Map<String, dynamic>> get _resources =>
      sync.accountId == null ? [] : sync.resources;
  List<Map<String, dynamic>> get _activeDevices =>
      _visibleDevices.where((d) => d['revoked'] != true).toList();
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
    SpaceSettingsSection.groups => l.spaceViewingGroups,
    SpaceSettingsSection.devices =>
      widget.watchGroupId == null
          ? l.spaceDevicesTitle
          : _groupName(l, widget.watchGroupId!),
    SpaceSettingsSection.device =>
      _sectionAllowed ? sync.deviceName(widget.deviceId!) : l.spaceDevicesTitle,
    SpaceSettingsSection.media => l.spaceSharedMedia,
    SpaceSettingsSection.sources => l.syncSources,
    SpaceSettingsSection.resources => l.syncResources,
    SpaceSettingsSection.connections => l.spaceConnections,
    SpaceSettingsSection.services => l.syncSpaceServices,
    SpaceSettingsSection.diagnostics => l.spaceConnectionDetails,
    SpaceSettingsSection.sync => l.spaceSyncPreferences,
    SpaceSettingsSection.account => l.spaceAccountRecovery,
  };

  Future<void> _open(
    SpaceSettingsSection section, {
    String? group,
    String? device,
  }) async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        settings: RouteSettings(name: 'space_${section.name}'),
        builder: (_) => AccountSyncPage(
          library: widget.library,
          sources: widget.sources,
          onResume: widget.onResume,
          section: section,
          watchGroupId: group,
          deviceId: device,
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
    title: title,
    description: description,
    icon: icon,
    control: summary == null
        ? null
        : Text(summary, maxLines: 2, overflow: TextOverflow.ellipsis),
    chevron: true,
    onTap: () => _open(section),
  );

  List<Widget> _home(AppLocalizations l) {
    if (sync.accountId == null || _settingUp) {
      return [
        Text(l.syncSpaceDescription),
        const SizedBox(height: 20),
        SyncSpaceSetupOptions(
          key: const ValueKey('sync-space-onboarding'),
          space: sync,
          loginWithEmail: _loginWithEmail,
          registerWithEmail: _registerWithEmail,
          confirm: _confirmConsent,
          onActiveChanged: (active) {
            if (mounted) setState(() => _settingUp = active);
          },
          onConnected: () async {
            if (mounted && sync.accountId != null) await _run(sync.enable);
          },
        ),
        _coverageEntry(l),
      ];
    }
    return [
      SettingsSection(
        children: [
          SettingsRow(
            key: const ValueKey('sync-current-device-role'),
            title: l.syncCurrentDeviceRole,
            control: Text(_roleLabel(l, sync.deviceRole)),
          ),
        ],
      ),
      SettingsSection(
        title: l.spaceFamilyWatching,
        children: [
          _entry(
            'space-nav-groups',
            l.spaceViewingGroups,
            SpaceSettingsSection.groups,
            summary: _groupName(l, sync.watchGroupId),
            icon: Icons.people_outline,
          ),
          _entry(
            'space-nav-devices',
            l.spaceDevicesTitle,
            SpaceSettingsSection.devices,
            summary: '${_activeDevices.length}',
            icon: Icons.devices_outlined,
          ),
        ],
      ),
      SettingsSection(
        title: l.spaceMediaConnections,
        children: [
          _entry(
            'space-nav-media',
            l.spaceSharedMedia,
            SpaceSettingsSection.media,
            description: l.syncSpaceResourceCounts(
              sync.sourceBindings().length,
              _resources.length,
            ),
            icon: Icons.video_library_outlined,
          ),
          if (_canManage)
            _entry(
              'space-nav-connections',
              l.spaceConnections,
              SpaceSettingsSection.connections,
              summary: '${sync.spaceConnectors.length}',
              icon: Icons.lan_outlined,
            ),
        ],
      ),
      SettingsSection(
        title: l.spaceSettingsTitle,
        children: [
          _entry(
            'space-nav-sync',
            l.spaceSyncPreferences,
            SpaceSettingsSection.sync,
            summary: sync.enabled ? l.syncEnabled : l.syncDisabled,
            icon: Icons.sync,
          ),
          _entry(
            'space-nav-account',
            l.spaceAccountRecovery,
            SpaceSettingsSection.account,
            icon: Icons.manage_accounts_outlined,
          ),
        ],
      ),
    ];
  }

  List<Widget> _groups(AppLocalizations l) {
    final ids = {
      if (_canManage) 'default',
      sync.watchGroupId,
      ...sync.watchGroups
          .where((g) => _canManage || g['watch_group_id'] == sync.watchGroupId)
          .map((g) => g['watch_group_id'] as String),
      ..._activeDevices.map((d) => d['watch_group_id'] as String? ?? 'default'),
    };
    final groups = ids.toList()
      ..sort(
        (a, b) => a == b
            ? 0
            : a == sync.watchGroupId
            ? -1
            : b == sync.watchGroupId
            ? 1
            : _groupName(l, a).compareTo(_groupName(l, b)),
      );
    return [
      Text(l.syncWatchGroupHint),
      const SizedBox(height: 16),
      SettingsSection(
        children: [
          for (final id in groups)
            SettingsRow(
              key: ValueKey('space-group-$id'),
              title: _groupName(l, id),
              accent: id == sync.watchGroupId,
              description: id == sync.watchGroupId
                  ? l.spaceThisViewingGroup
                  : null,
              control: Text(
                '${_activeDevices.where((d) => (d['watch_group_id'] ?? 'default') == id).length}',
              ),
              chevron: true,
              onTap: () => _open(SpaceSettingsSection.devices, group: id),
            ),
        ],
      ),
    ];
  }

  List<Widget> _devices(AppLocalizations l) {
    final devices =
        _visibleDevices
            .where(
              (d) =>
                  widget.watchGroupId == null ||
                  (d['watch_group_id'] ?? 'default') == widget.watchGroupId,
            )
            .toList()
          ..sort(
            (a, b) =>
                (b['device_id'] == sync.localDeviceId ? 1 : 0) -
                (a['device_id'] == sync.localDeviceId ? 1 : 0),
          );
    return [
      if (sync.spaceAdmin && sync.usesSpaceSession)
        SettingsSection(
          children: [
            SettingsRow(
              key: const ValueKey('space-approve-device'),
              title: l.syncSpaceApprove,
              icon: Icons.qr_code_scanner,
              chevron: true,
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => SyncSpaceApprovePage(space: sync),
                ),
              ),
            ),
          ],
        ),
      SettingsSection(
        children: [
          if (devices.isEmpty) SettingsRow(title: l.syncEmpty),
          for (final device in devices)
            SettingsRow(
              key: ValueKey('sync-device-${device['device_id']}'),
              title: device['name'] as String,
              accent: device['device_id'] == sync.localDeviceId,
              description: [
                if (device['device_id'] == sync.localDeviceId) l.syncThisDevice,
                _groupName(l, device['watch_group_id'] as String? ?? 'default'),
                if (device['revoked'] == true) l.syncSpaceDeviceRevoked,
              ].join(' · '),
              chevron: true,
              onTap: () => _open(
                SpaceSettingsSection.device,
                device: device['device_id'] as String,
              ),
            ),
        ],
      ),
    ];
  }

  List<Widget> _account(AppLocalizations l) {
    final owner = sync.accountId;
    return [
      if (_canManage) ..._overview(l, _resources.length).take(1),
      if (owner != null && !sync.usesSpaceSession)
        SettingsSection(
          children: [
            SettingsRow(
              title: sync.email ?? l.remotePlatformEmail,
              control: TextButton(
                key: const ValueKey('space-email-logout'),
                onPressed: _busy
                    ? null
                    : () => _run(() async {
                        await sync.logoutEmail();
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
            if (_canManage)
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
                title: l.syncSpaceRecoveryKey,
                control: OutlinedButton(
                  onPressed: _busy
                      ? null
                      : () => _run(() => showSyncRecoveryKey(context, sync)),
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
                        await sync.leaveSpace();
                        if (mounted && Navigator.of(context).canPop())
                          Navigator.pop(context);
                      }),
                child: Text(l.syncSpaceLeave),
              ),
            ),
          ],
        ),
    ];
  }

  Widget _syncControls(AppLocalizations l) => SettingsSection(
    title: l.syncTitle,
    children: [
      SettingsRow(
        title: sync.enabled ? l.syncEnabled : l.syncDisabled,
        description: sync.spaceId ?? sync.accountId ?? l.syncSpaceDescription,
      ),
      if (sync.pendingCount > 0)
        SettingsRow(
          key: const ValueKey('space-data-pending'),
          title: l.syncProgressQueued,
          control: Text('${sync.pendingCount}'),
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
                  ? () => _run(sync.refresh)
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
                          SyncSpaceJoinPage(space: sync, keyOnly: true),
                    ),
                  ),
            child: Text(l.syncSpaceGetKey),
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
                  ?.titleName ??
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
      if (group != null && mounted && sync.accountId == owner) {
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
    Map<String, dynamic> device,
  ) => SettingsRow(
    key: ValueKey('sync-device-${device['device_id']}'),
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
                      : () => _editDeviceGroup(device),
                  child: Text(l.syncWatchGroup),
                ),
              if (sync.spaceAdmin || device['device_id'] == sync.localDeviceId)
                ShadButton.outline(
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
                  description: r['resource_uid'] as String,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (_) => SyncHistoryPage(
                        space: sync,
                        resource: r,
                        editMetadata: _canManage ? () => _media(r) : null,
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
    SpaceSettingsSection.groups => _groups(l),
    SpaceSettingsSection.devices => _devices(l),
    SpaceSettingsSection.device => [
      for (final device in sync.devices.where(
        (d) => d['device_id'] == widget.deviceId,
      ))
        SettingsSection(children: [_deviceCard(l, device)]),
    ],
    SpaceSettingsSection.account => _account(l),
    SpaceSettingsSection.sync => [
      _syncControls(l),
      _coverageEntry(l),
      if (sync.accountId != null) _uploadSection(l),
    ],
    SpaceSettingsSection.media => [
      SettingsSection(
        children: [
          if (_canManage)
            _entry(
              'space-nav-sources',
              l.syncSources,
              SpaceSettingsSection.sources,
              summary: '${sync.sourceBindings().length}',
            ),
          _entry(
            'space-nav-resources',
            l.syncResources,
            SpaceSettingsSection.resources,
            summary: '${_resources.length}',
          ),
        ],
      ),
    ],
    SpaceSettingsSection.sources => [_sourcesSection(l)],
    SpaceSettingsSection.resources => _resourceList(l),
    SpaceSettingsSection.connections => [
      if (sync.usesSpaceSession && sync.spaceAdmin)
        SettingsSection(
          children: [
            SettingsRow(
              key: const ValueKey('space-bind-connector'),
              title: l.connectorBindTitle,
              chevron: true,
              onTap: () async {
                final bound = await Navigator.of(context).push<bool>(
                  MaterialPageRoute(
                    builder: (_) => ConnectorBindingPage(space: sync),
                  ),
                );
                if (bound == true && mounted)
                  await _run(sync.loadSpaceOverview);
              },
            ),
          ],
        ),
      _overview(l, _resources.length)[1],
      SettingsSection(
        children: [
          _entry(
            'space-nav-services',
            l.syncSpaceServices,
            SpaceSettingsSection.services,
            summary: '${sync.spaceServices.length}',
          ),
          _entry(
            'space-nav-diagnostics',
            l.spaceConnectionDetails,
            SpaceSettingsSection.diagnostics,
          ),
        ],
      ),
    ],
    SpaceSettingsSection.services => [_overview(l, _resources.length)[2]],
    SpaceSettingsSection.diagnostics => [
      SettingsSection(
        children: [
          ConnectorConnectionDetails(
            key: ValueKey(sync.accountId),
            sources: widget.sources,
          ),
        ],
      ),
    ],
  };

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final ownerChanged =
        widget.section != SpaceSettingsSection.overview &&
        _initialOwner != sync.accountId &&
        sync.spaceProfile['accountId'] != _initialOwner;
    final body = SettingsListView(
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
                    : l.syncFailure(_error ?? sync.error!),
              ),
            ),
          if (_sectionAllowed) ..._content(l) else Text(l.syncEmpty),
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

String _time(int ms) {
  final seconds = ms ~/ 1000;
  return '${(seconds ~/ 3600).toString().padLeft(2, '0')}:${(seconds ~/ 60 % 60).toString().padLeft(2, '0')}:${(seconds % 60).toString().padLeft(2, '0')}';
}

class SyncHistoryPage extends StatefulWidget {
  const SyncHistoryPage({
    super.key,
    required this.space,
    required this.resource,
    this.editMetadata,
    this.onResume,
  });
  final SpaceModel space;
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
              : l.syncFailure(SpaceModel.failureCode(e)),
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
    if (widget.space.accountId != _owner) {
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
                            await widget.space.setStateFor(
                              widget.resource['local_id'] as String,
                              entry.$1,
                            );
                            await _load(refresh: false);
                          } catch (e) {
                            if (context.mounted) {
                              showAppToast(
                                context,
                                l.syncFailure(SpaceModel.failureCode(e)),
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
                      await widget.space.replaceResource(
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
          if (!_busy && _error == null && _history.isEmpty)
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
                          }} · ${h['received_at']}',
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

const _platformNames = {
  'ios': 'iOS',
  'ipados': 'iPadOS',
  'tvos': 'tvOS',
  'macos': 'macOS',
  'android': 'Android',
  'windows': 'Windows',
  'linux': 'Linux',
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
