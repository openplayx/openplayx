import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';

import '../../l10n/generated/app_localizations.dart';
import '../../platform/network/local_network_access.dart';
import 'widgets/source_kind_icon.dart';

import 'package:shadcn_ui/shadcn_ui.dart';

import '../shared/adaptive/app_page.dart';
import '../shared/components/forms/form_actions.dart';
import '../shared/components/forms/secret_input.dart';
import '../shared/components/forms/settings_text_input.dart';
import '../shared/components/settings/settings_section.dart';
import '../shared/foundations/tokens/app_metrics.dart';
import '../shared/foundations/tokens/app_semantic_colors.dart';
import '../shared/foundations/tokens/app_spacing.dart';
import '../shared/foundations/icons/app_icons.dart';

import '../../data/sources/cloud_file_source.dart';
import '../../data/sources/cloud_oauth.dart';
import '../../data/sources/source_config.dart';
import '../../data/remote_access/remote_config.dart';
import '../../data/sources/dlna_source.dart';
import '../../capabilities/sources/source_manager.dart';
import '../../data/sources/source_sign_in.dart';
import '../shared/components/feedback/app_feedback.dart';
import 'controllers/source_form_controller.dart';

class SourceInstanceForm extends StatefulWidget {
  const SourceInstanceForm({
    super.key,
    required this.manager,
    this.initial,
    this.initialSecret,
    this.initialKind,
    this.signIn,
    this.openBrowser,
    this.chooseDirectory,
    this.checkLocalFolderHasVideos,
    this.discoverDlna,
    this.signInCloud,
    this.cloudProviderFactory,
    this.onAddToHome,
    this.providerSelected = false,
  });

  /// Saves the confirmed scope and schedules indexing before dismissing.
  final Future<bool> Function(String id)? onAddToHome;
  final SourceConfig? initial;

  /// A password supplied with [initial] (a Connector's published account);
  /// shown as typed, so saving stores it.
  final String? initialSecret;

  /// Preselected type for a new instance (Settings → plugin → add instance).
  final SourceKind? initialKind;

  /// The previous page already chose the provider and owns type selection.
  final bool providerSelected;
  final SourceManager manager;
  final SourceSignIn? signIn;
  final Future<bool> Function(Uri)? openBrowser;
  final Future<String?> Function()? chooseDirectory;
  final Future<bool?> Function(String path)? checkLocalFolderHasVideos;
  final Future<List<DlnaDevice>> Function()? discoverDlna;
  final Future<CloudTokens?> Function(SourceKind kind)? signInCloud;
  final CloudFileSource Function(
    SourceConfig config,
    CloudTokenSession session, {
    required bool ownsSession,
  })?
  cloudProviderFactory;
  @override
  State<SourceInstanceForm> createState() => _SourceInstanceFormState();
}

class _SourceInstanceFormState extends State<SourceInstanceForm> {
  AppLocalizations get l => AppLocalizations.of(context);
  late final SourceFormController _c = SourceFormController(
    manager: widget.manager,
    initial: widget.initial,
    initialSecret: widget.initialSecret,
    initialKind: widget.initialKind,
    signIn: widget.signIn,
    openBrowser: widget.openBrowser,
    chooseDirectory: widget.chooseDirectory,
    checkLocalFolderHasVideos: widget.checkLocalFolderHasVideos,
    discoverDlna: widget.discoverDlna,
    signInCloud: widget.signInCloud,
    cloudProviderFactory: widget.cloudProviderFactory,
    onFailure: (message) {
      if (!mounted) return;
      if (widget.onAddToHome != null) {
        setState(() => _failure = message);
      } else {
        showAppToast(context, message, kind: FeedbackKind.error);
      }
    },
  );
  bool get _choosesFolderAfterConnect =>
      widget.onAddToHome != null &&
      _c.kind != SourceKind.local &&
      !_c.kind.oauth;

  bool get _managed => widget.initial?.remote?.accountId != null;
  final _addressFocus = FocusNode();
  bool _localNetworkRequested = false;
  bool _submitting = false;
  String? _failure;

  @override
  void initState() {
    super.initState();
    _c.addListener(_changed);
    _c.address.addListener(_onAddressChanged);
    _requestLocalNetworkAfterFrame();
    if (widget.onAddToHome != null && widget.initialKind == SourceKind.local) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) unawaited(_c.pickDirectory());
      });
    }
    _addressFocus.addListener(() {
      if (!_addressFocus.hasFocus && mounted) _c.normalizeAddress();
    });
  }

  void _changed() {
    if (mounted) {
      setState(() {});
      _requestLocalNetworkAfterFrame();
    }
  }

  void _onAddressChanged() {
    if (_failure != null && mounted) {
      setState(() => _failure = null);
    }
  }

  void _requestLocalNetworkAfterFrame() {
    if (_localNetworkRequested || !_usesLocalNetwork) return;
    _localNetworkRequested = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_usesLocalNetwork) {
        _localNetworkRequested = false;
        return;
      }
      unawaited(LocalNetworkAccess.request());
    });
  }

  bool get _usesLocalNetwork =>
      _c.kind != SourceKind.local &&
      !_c.kind.oauth &&
      _c.kind != SourceKind.s3 &&
      _c.preset == null &&
      (!_c.remoteEnabled ||
          _c.connectionMode != RemoteConnectionMode.remoteOnly);

  @override
  void dispose() {
    _c.address.removeListener(_onAddressChanged);
    _addressFocus.dispose();
    _c.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_submitting) return;
    setState(() {
      _submitting = true;
      _failure = null;
    });
    try {
      if (!await _c.save() || !mounted) return;
      if (widget.onAddToHome != null && !await widget.onAddToHome!(_c.id)) {
        return;
      }
      if (mounted) Navigator.pop(context, true);
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  String _kindName(SourceKind kind) =>
      kind == SourceKind.local ? l.localFolder : kind.label;

  /// A labelled text field as one grouped-list row: label beside a
  /// borderless field, or above a boxed one for multi-line input.
  Widget _field(
    TextEditingController c,
    String label, {
    String? hint,
    String? help,
    bool password = false,
    bool number = false,
    int maxLines = 1,
    Key? key,
  }) {
    // Label above a bordered input, like the 模型 settings form.
    final Widget input = password
        ? SecretInput(
            key: key ?? ValueKey(label),
            controller: c,
            enabled: !_c.busy,
            placeholder: hint,
          )
        : SettingsTextInput(
            key: key ?? ValueKey(label),
            controller: c,
            focusNode: identical(c, _c.address) ? _addressFocus : null,
            enabled: !_c.busy,
            maxLines: maxLines,
            keyboardType: number ? TextInputType.number : TextInputType.text,
            example: hint,
          );
    return SettingsRow(
      title: label,
      description: help,
      stacked: true,
      control: input,
    );
  }

  Widget _switchRow(
    String title,
    bool value,
    ValueChanged<bool> onChanged, {
    required Key key,
  }) => SettingsRow(
    title: title,
    onTap: _c.busy ? null : () => onChanged(!value),
    control: ShadSwitch(
      key: key,
      value: value,
      enabled: !_c.busy,
      onChanged: _c.busy ? null : onChanged,
    ),
  );

  /// A row that reveals its section's less common fields in place.
  Widget _advancedToggle() {
    final open = _c.advanced;
    return SettingsRow(
      key: ValueKey('advanced-${_c.kind.name}'),
      title: l.advanced,
      control: Icon(open ? AppIcons.collapse : AppIcons.expand, size: 18),
      onTap: () {
        if (!open) FocusScope.of(context).unfocus();
        _c.toggleAdvanced();
      },
    );
  }

  /// A choosable item (device, server) with a check on the current one.
  Widget _pickRow(String title, bool selected, VoidCallback onTap) =>
      SettingsRow(
        title: title,
        onTap: _c.busy ? null : onTap,
        control: selected
            ? Icon(
                AppIcons.check,
                size: 20,
                color: ShadTheme.of(context).colorScheme.primary,
              )
            : null,
      );

  /// What a blank name shows: the discovered server's own name, or
  /// "type · address" as the source list displays it.
  String get _nameHint {
    final found = _c.server?.name ?? _c.device?.name;
    final address = _c.address.text.trim();
    return SourceConfig(
      id: '',
      kind: _c.kind,
      name: found ?? '',
      address: address.isEmpty ? _addressHint : address,
      presetId: _c.preset?.name,
    ).displayName;
  }

  String get _addressHint => switch (_c.kind) {
    SourceKind.smb || SourceKind.ftp || SourceKind.sftp => '192.168.1.10',
    SourceKind.s3 => 's3.amazonaws.com',
    SourceKind.webdav => _c.preset?.exampleAddress ?? l.addressHint,
    _ => l.addressHint,
  };

  String? get _usernameHelp => switch (_c.kind) {
    SourceKind.smb => l.guestHelp,
    SourceKind.webdav =>
      _c.preset != null ? l.webdavPresetRequiredAccountHelp : l.anonymousHelp,
    SourceKind.ftp => l.anonymousHelp,
    SourceKind.s3 => l.s3AccessKeyHelp,
    _ => null,
  };

  String? get _passwordHelp {
    if (_c.kind == SourceKind.s3) {
      return _c.initial?.hasSecret == true
          ? '${l.s3SecretKeyHelp} ${l.keepCredentials}'
          : l.s3SecretKeyHelp;
    }
    if (_c.initial != null) return l.keepCredentials;
    if (_c.kind == SourceKind.webdav && _c.preset != null) {
      return l.webdavPresetRequiredPasswordHelp;
    }
    return null;
  }

  String get _pathHint => switch (_c.kind) {
    SourceKind.smb => l.smbPathHint,
    SourceKind.s3 => l.s3PathHint,
    SourceKind.webdav || SourceKind.ftp || SourceKind.sftp => l.remotePathHint,
    _ => l.serverPathHint,
  };

  Widget _pathField() => _field(_c.path, l.optionalPath, hint: _pathHint);

  List<Widget> _localSections() {
    final theme = ShadTheme.of(context);
    final folderName = _c.localFolderName;
    final fullPath = _c.address.text.trim();
    final hasFolder = folderName != null && fullPath.isNotEmpty;
    final status = _c.localPickStatus;
    return [
      SettingsSection(
        footer: Platform.isAndroid || Platform.isIOS ? l.folderAccessHelp : null,
        children: [
          SettingsRow(
            key: const ValueKey('local-choose-folder'),
            title: hasFolder ? l.localChangeFolder : l.chooseFolder,
            icon: AppIcons.openFolder,
            accent: true,
            onTap: _c.busy ? null : _c.pickDirectory,
          ),
          if (hasFolder)
            Padding(
              key: const ValueKey('local-selected-folder'),
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.md,
                AppSpacing.lg,
                AppSpacing.md,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    AppIcons.folder,
                    size: 22,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          l.localSelectedFolderLabel,
                          style: theme.textTheme.muted,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          folderName,
                          key: const ValueKey('local-folder-name'),
                          style: theme.textTheme.large.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        if (fullPath != folderName) ...[
                          const SizedBox(height: 2),
                          Text(
                            fullPath,
                            key: const ValueKey('local-folder-path'),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.muted,
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
      if (status == LocalFolderPickStatus.cancelled)
        Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.md),
          child: AppAlert(
            key: const ValueKey('local-folder-status-cancelled'),
            kind: FeedbackKind.info,
            title: l.localFolderPickCancelled,
          ),
        )
      else if (status == LocalFolderPickStatus.permissionDenied)
        Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.md),
          child: AppAlert.error(
            key: const ValueKey('local-folder-status-permission'),
            title: l.localFolderPermissionDenied,
          ),
        )
      else if (status == LocalFolderPickStatus.emptyOrNoVideos)
        Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.md),
          child: AppAlert(
            key: const ValueKey('local-folder-status-empty'),
            kind: FeedbackKind.warning,
            title: l.localFolderNoVideos,
          ),
        ),
    ];
  }

  Widget _s3AccessModeSelector() {
    final theme = ShadTheme.of(context);
    final colors = theme.colorScheme;
    Widget segment(S3AccessMode mode, String label, Key key) {
      final selected = _c.s3AccessMode == mode;
      return Expanded(
        child: InkWell(
          key: key,
          borderRadius: BorderRadius.circular(8),
          onTap: _c.busy ? null : () => _c.setS3AccessMode(mode),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm,
            ),
            decoration: BoxDecoration(
              color: selected ? colors.primary : Colors.transparent,
              borderRadius: BorderRadius.circular(8),
            ),
            alignment: Alignment.center,
            child: Text(
              label,
              style: theme.textTheme.small.copyWith(
                fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                color: selected ? colors.primaryForeground : colors.foreground,
              ),
            ),
          ),
        ),
      );
    }

    return SettingsRow(
      title: l.s3AccessModeLabel,
      stacked: true,
      control: Container(
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          color: colors.muted,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            segment(
              S3AccessMode.credentials,
              l.s3ModeCredentials,
              const ValueKey('s3-mode-credentials'),
            ),
            segment(
              S3AccessMode.publicAccess,
              l.s3ModePublic,
              const ValueKey('s3-mode-public'),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _networkSections() => [
    if (_c.kind == SourceKind.webdav)
      SettingsSection(
        footer: _c.preset?.help,
        children: [
          SettingsChoiceRow<String>(
            title: l.cloudPreset,
            value: _c.preset?.name ?? '',
            enabled: !_c.busy && _c.initial == null,
            options: {
              '': l.cloudCustom,
              for (final p in SourcePreset.values) p.name: p.label,
            },
            onChanged: (value) => _c.changePreset(SourcePreset.byId(value)),
          ),
        ],
      ),
    if (_c.kind == SourceKind.s3)
      SettingsSection(
        footer: _c.s3AccessMode == S3AccessMode.publicAccess
            ? l.s3ModePublicHelp
            : l.s3ModeCredentialsHelp,
        children: [_s3AccessModeSelector()],
      ),
    SettingsSection(
      children: [
        _field(
          _c.address,
          l.address,
          hint: _addressHint,
          help: _c.kind == SourceKind.webdav && _c.preset != null
              ? l.webdavPresetUrlExample(_c.preset!.exampleAddress)
              : null,
        ),
        if (_c.kind == SourceKind.smb && _c.hasUnsupportedSmbPort)
          Text(
            l.smbUnsupportedPortInline,
            key: const ValueKey('smb-port-restriction-error'),
            style: ShadTheme.of(context).textTheme.small.copyWith(
              color: ShadTheme.of(context).colorScheme.destructive,
            ),
          ),
        if (_c.kind != SourceKind.s3 ||
            _c.s3AccessMode == S3AccessMode.credentials) ...[
          _field(
            _c.username,
            _c.kind == SourceKind.s3 ? l.s3AccessKey : l.username,
            help: _usernameHelp,
          ),
          _field(
            _c.password,
            _c.kind == SourceKind.s3 ? l.s3SecretKey : l.password,
            password: true,
            help: _passwordHelp,
          ),
        ],
      ],
    ),
  ];

  String get _cloudSignInHelp => switch (_c.kind) {
    SourceKind.onedrive => l.cloudSignInHelpOneDrive,
    SourceKind.googledrive => l.cloudSignInHelpGoogleDrive,
    SourceKind.dropbox => l.cloudSignInHelpDropbox,
    _ => l.cloudSignInHelp,
  };

  String get _cloudDisconnectHelp => switch (_c.kind) {
    SourceKind.onedrive => l.cloudDisconnectHelpOneDrive,
    SourceKind.googledrive => l.cloudDisconnectHelpGoogleDrive,
    SourceKind.dropbox => l.cloudDisconnectHelpDropbox,
    _ => l.cloudDisconnectHelp,
  };

  Widget _cloudStatusBadge(CloudAuthStatus status) {
    final theme = ShadTheme.of(context);
    final colors = theme.colorScheme;
    final semantic = AppSemanticColors.of(context);
    final (label, bg, fg) = switch (status) {
      CloudAuthStatus.unauthorized => (
        l.cloudAuthStatusUnauthorized,
        colors.muted,
        colors.mutedForeground,
      ),
      CloudAuthStatus.authorizing => (
        l.cloudAuthStatusAuthorizing,
        semantic.infoSurface,
        semantic.info,
      ),
      CloudAuthStatus.authorized => (
        l.cloudAuthStatusAuthorized,
        semantic.successSurface,
        semantic.success,
      ),
      CloudAuthStatus.expiredOrRevoked => (
        l.cloudAuthStatusExpired,
        colors.destructive.withValues(alpha: 0.12),
        colors.destructive,
      ),
    };
    return Container(
      key: const ValueKey('cloud-auth-status-badge'),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: theme.textTheme.muted.copyWith(
          color: fg,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  List<Widget> _cloudSections() {
    final theme = ShadTheme.of(context);
    final status = _c.cloudAuthStatus;
    final accountName = _c.cloudAccountName;
    final actionLabel = switch (status) {
      CloudAuthStatus.unauthorized => l.cloudSignIn,
      CloudAuthStatus.authorizing => l.cloudAuthStatusAuthorizing,
      CloudAuthStatus.authorized ||
      CloudAuthStatus.expiredOrRevoked => l.cloudReauthorizeAction,
    };
    return [
      SettingsSection(
        footer: _cloudSignInHelp,
        children: [
          Padding(
            key: const ValueKey('cloud-provider-header'),
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.md,
            ),
            child: Row(
              children: [
                SourceKindIcon(_c.kind, size: 32),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _c.kind.label,
                        style: theme.textTheme.large.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (accountName != null && accountName.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(
                          l.cloudAuthorizedAccount(accountName),
                          key: const ValueKey('cloud-account-name'),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.muted,
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                _cloudStatusBadge(status),
              ],
            ),
          ),
          SettingsRow(
            key: const ValueKey('cloud-auth-action'),
            title: actionLabel,
            icon: status == CloudAuthStatus.unauthorized
                ? AppIcons.signIn
                : AppIcons.refresh,
            accent: _c.canSignInCloud,
            description: _c.canSignInCloud ? null : l.cloudNotConfigured,
            onTap: _c.busy || !_c.canSignInCloud ? null : _c.loginCloud,
          ),
          if (_c.canCancelCloudLogin)
            SettingsRow(
              key: const ValueKey('cloud-auth-cancel'),
              title: l.cancel,
              icon: AppIcons.close,
              onTap: _c.cancelCloudLogin,
            ),
        ],
      ),
      if (status == CloudAuthStatus.expiredOrRevoked)
        Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.md),
          child: AppAlert.error(
            key: const ValueKey('cloud-expired-alert'),
            title: l.cloudReauthorize,
          ),
        ),
      if (_c.cloudConnected && _c.cloudJustAuthorized)
        Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.md),
          child: AppAlert(
            key: const ValueKey('cloud-folder-prompt'),
            kind: FeedbackKind.info,
            title: l.cloudFolderSelectPrompt,
          ),
        ),
      if (_c.cloudConnected)
        SettingsSection(
          footer: l.cloudRootHelp,
          children: [
            SettingsRow(
              title: l.cloudRoot,
              description: _c.cloudFolderName,
              onTap: _c.busy ? null : () => _c.browseCloudFolder(),
            ),
            if (_c.cloudRootId.isNotEmpty)
              SettingsRow(
                key: const ValueKey('cloud-use-all-files'),
                title: l.cloudUseAllFiles,
                icon: AppIcons.folder,
                onTap: _c.busy ? null : _c.selectAllCloudFiles,
              ),
            if (_c.cloudCanBack)
              SettingsRow(
                title: l.backToParent,
                icon: AppIcons.parent,
                onTap: _c.busy ? null : () => _c.browseCloudFolder(null, true),
              ),
            for (final folder in _c.cloudFolders)
              SettingsRow(
                title: folder.name,
                icon: AppIcons.folder,
                onTap: _c.busy ? null : () => _c.browseCloudFolder(folder),
              ),
          ],
        ),
      if (_c.initial != null)
        SettingsSection(
          footer: _cloudDisconnectHelp,
          children: [
            SettingsRow(
              title: l.cloudDisconnect,
              icon: AppIcons.delete,
              onTap: _c.busy
                  ? null
                  : () async {
                      if (await _c.disconnectCloud() && mounted) {
                        Navigator.pop(context, true);
                      }
                    },
            ),
          ],
        ),
    ];
  }

  List<Widget> _dlnaSections() => [
    SettingsSection(
      footer: _c.devices != null && _c.devices!.isEmpty
          ? l.dlnaNoDevices
          : null,
      children: [
        SettingsRow(
          title: _c.searching ? l.dlnaSearching : l.dlnaSearch,
          icon: AppIcons.search,
          accent: true,
          onTap: _c.busy || _c.searching ? null : _c.searchDlna,
        ),
        for (final device in _c.devices ?? const <DlnaDevice>[])
          _pickRow(
            device.name,
            device.location == _c.device?.location,
            () => _c.selectDevice(device),
          ),
      ],
    ),
    SettingsSection(
      footer: l.dlnaAddressHelp,
      children: [
        _field(
          _c.address,
          l.dlnaAddress,
          hint: 'http://192.168.1.10:8200/rootDesc.xml',
        ),
      ],
    ),
  ];

  List<Widget> _plexSections() => [
    SettingsSection(
      footer: l.plexBrowserHelp,
      children: [
        if (_c.initial != null && _c.servers.isEmpty)
          SettingsRow(
            icon: AppIcons.server,
            title: _c.initial!.displayName,
            description: Uri.parse(_c.initial!.address).host,
          ),
        if (_c.plexAccount != null && _c.plexAccount!.isNotEmpty)
          SettingsRow(
            key: const ValueKey('plex-account-row'),
            icon: AppIcons.check,
            title: l.plexSignedInAccount,
            description: _c.plexAccount!,
          ),
        SettingsRow(
          title: _c.authorizing
              ? l.waitingPlex
              : _c.initial == null
              ? l.signInPlex
              : l.signInPlexAgain,
          icon: AppIcons.signIn,
          accent: true,
          onTap: _c.busy ? null : _c.loginPlex,
        ),
        if (_c.authorizing && _c.loginUri != null)
          SettingsRow(
            title: l.reopenSignIn,
            accent: true,
            onTap: _c.reopenSignIn,
          ),
      ],
    ),
    if (_c.servers.isNotEmpty)
      SettingsSection(
        title: l.server,
        children: [
          for (final server in _c.servers)
            _pickRow(
              server.name,
              server.id == _c.server?.id,
              () => _c.selectServer(server),
            ),
        ],
      ),
  ];

  String? get _plexConnectDisabledReason {
    if (_c.kind != SourceKind.plex ||
        _c.initial != null ||
        _c.manualPlex ||
        _c.canSave ||
        _c.busy ||
        _c.authorizing) {
      return null;
    }
    return _c.servers.isEmpty
        ? l.plexConnectDisabledSignIn
        : l.plexConnectDisabledSelectServer;
  }

  Widget _advancedSection() => SettingsSection(
    children: [
      _advancedToggle(),
      if (_c.advanced) ...[
        _field(
          _c.name,
          l.optionalName,
          hint: _managed ? widget.initial!.displayName : _nameHint,
        ),
        if (_managed) ...[
          if (_c.kind == SourceKind.smb) _field(_c.domain, l.optionalDomain),
        ] else if (_c.kind == SourceKind.plex) ...[
          _switchRow(
            l.manualServer,
            _c.manualPlex,
            _c.setManualPlex,
            key: const ValueKey('plex-manual'),
          ),
          if (_c.manualPlex) ...[
            _field(
              _c.address,
              l.serverAddress,
              hint: 'http://192.168.1.10:32400',
              help: l.portInAddress,
            ),
            _field(
              _c.manualToken,
              l.accessToken,
              password: true,
              help: _c.initial == null ? null : l.keepCredentials,
            ),
          ],
          ..._remoteRows(),
        ] else if (_c.kind != SourceKind.local &&
            _c.kind != SourceKind.dlna &&
            !_c.kind.oauth) ...[
          if (_c.kind == SourceKind.smb)
            SettingsRow(title: l.port, control: const Text('445'))
          else if (!_c.kind.isHttp)
            _field(
              _c.port,
              l.port,
              number: true,
              hint: '${_c.kind.standardPort}',
            )
          else ...[
            _switchRow(
              'HTTPS',
              _c.https,
              _c.setHttps,
              key: const ValueKey('https-switch'),
            ),
            _field(
              _c.port,
              l.port,
              number: true,
              hint: _c.https ? '443' : '${_c.kind.defaultPort ?? 80}',
            ),
          ],
          if (_c.kind == SourceKind.s3)
            _field(_c.domain, l.s3Region, hint: 'us-east-1'),
          _pathField(),
          if (_c.kind == SourceKind.smb) _field(_c.domain, l.optionalDomain),
          if (_c.kind.mediaBrowser || _c.kind.remoteOnly) ..._remoteRows(),
        ],
      ],
    ],
  );

  List<Widget> _remoteRows() => [
    _switchRow(
      l.remoteHomeAccess,
      _c.remoteEnabled,
      _c.setRemoteEnabled,
      key: const ValueKey('remote-switch'),
    ),
    if (_c.remoteEnabled) ...[
      if (_remoteProxyOptions.isEmpty)
        SettingsRow(
          key: const ValueKey('remote-no-proxies'),
          title: l.remoteNoProxies,
        )
      else
        SettingsChoiceRow<String>(
          key: const ValueKey('remote-proxy'),
          title: l.remoteProxy,
          value: _c.remoteProxy ?? '',
          enabled: !_c.busy,
          options: {
            if (_c.remoteProxy == null) '': '—',
            ..._remoteProxyOptions,
          },
          onChanged: (v) => _c.setRemoteProxy(v.isEmpty ? null : v),
        ),
      SettingsChoiceRow<RemoteConnectionMode>(
        title: l.remoteConnectionMode,
        value: _c.connectionMode,
        enabled: !_c.busy && !_c.kind.remoteOnly,
        options: {
          for (final mode
              in _c.kind.remoteOnly
                  ? [RemoteConnectionMode.remoteOnly]
                  : RemoteConnectionMode.values)
            mode: _modeLabel(mode),
        },
        onChanged: _c.setConnectionMode,
      ),
      if (_c.connectionMode != RemoteConnectionMode.remoteOnly) ...[
        _field(
          _c.localEndpoint,
          l.remoteLanAddress,
          hint: 'https://nas.example.com:8920',
        ),
        _field(
          _c.localFingerprint,
          l.remoteLanFingerprint,
          help: l.remoteLanIdentityHelp,
        ),
      ],
    ],
  ];

  /// Proxies of the App-wide Relay connection; a saved proxy that is no
  /// longer offered stays visible so the user notices.
  Map<String, String> get _remoteProxyOptions => {
    for (final MapEntry(key: name, value: proxy) in _c.remoteProxies.entries)
      name: proxy == null
          ? l.remoteProxyMissing(name)
          : '${proxy.displayName} · ${proxy.remotePort}',
  };

  String _modeLabel(RemoteConnectionMode mode) => switch (mode) {
    RemoteConnectionMode.automatic => l.remoteAutomatic,
    RemoteConnectionMode.localOnly => l.remoteLocalOnly,
    RemoteConnectionMode.remoteOnly => l.remoteRemoteOnly,
  };

  @override
  Widget build(BuildContext context) => PopScope(
    // Leaving mid-save would orphan the request; Plex sign-in can be abandoned.
    canPop: !_submitting && !(_c.busy && !_c.authorizing),
    child: AppPage(
      showAssistant: false,
      pageContext: const PageContextData(pageType: 'source_configuration'),
      title: Text(
        _c.initial != null
            ? l.editSource
            : !widget.providerSelected
            ? l.addSource
            : _kindName(_c.kind),
      ),
      body: SingleChildScrollView(
        padding: AppSpacing.page(context),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: AppMetrics.formWidth),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (_managed)
                  SettingsSection(
                    footer: l.connectorSourceManaged,
                    children: [
                      SettingsRow(
                        title: widget.initial!.displayName,
                        description: widget.initial!.kind.label,
                      ),
                    ],
                  )
                else if (!widget.providerSelected)
                  SettingsSection(
                    children: [
                      SettingsChoiceRow<SourceKind>(
                        key: const ValueKey('source-kind'),
                        title: l.type,
                        value: _c.kind,
                        enabled: !_c.busy && _c.initial == null,
                        options: {
                          for (final kind in {
                            ...SourceKind.values,
                            if (_c.initial != null) _c.kind,
                          })
                            kind: _kindName(kind),
                        },
                        leading: (kind) => SourceKindIcon(kind, size: 28),
                        onChanged: _c.changeKind,
                      ),
                    ],
                  ),
                // A Connector-published Plex server signs in with a token;
                // the relay already fixes its address.
                if (_managed && _c.kind == SourceKind.plex)
                  SettingsSection(
                    children: [
                      _field(
                        _c.manualToken,
                        l.accessToken,
                        password: true,
                        help: _c.initial?.hasSecret == true
                            ? l.keepCredentials
                            : null,
                      ),
                    ],
                  )
                else if (_managed)
                  SettingsSection(
                    footer: l.connectorSourceLoginHelp,
                    children: [
                      _field(_c.username, l.username, help: _usernameHelp),
                      _field(_c.password, l.password, password: true),
                    ],
                  )
                else
                  ...switch (_c.kind) {
                    SourceKind.onedrive ||
                    SourceKind.dropbox ||
                    SourceKind.googledrive => _cloudSections(),
                    SourceKind.local => _localSections(),
                    SourceKind.plex => _plexSections(),
                    SourceKind.dlna => _dlnaSections(),
                    _ => _networkSections(),
                  },
                _advancedSection(),
                const SizedBox(height: AppSpacing.lg),
                if (_failure != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.md),
                    child: AppAlert.error(title: _failure!),
                  ),
                if (_plexConnectDisabledReason != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.md),
                    child: AppAlert(
                      key: const ValueKey('plex-connect-disabled-reason'),
                      kind: FeedbackKind.info,
                      title: _plexConnectDisabledReason!,
                    ),
                  ),
                FormActions(
                  status: _c.busy && !_c.authorizing
                      ? FormStatus.busy(l.saving)
                      : null,
                  [
                    FormAction.primary(
                      _managed
                          ? l.connectorSourceLogin
                          : _choosesFolderAfterConnect
                          ? l.sourceConnect
                          : widget.onAddToHome != null
                          ? l.sourceAddFolderToLibrary
                          : _c.initial == null
                          ? l.add
                          : l.save,
                      _c.canSave && !_submitting ? _save : null,
                      key: const ValueKey('source-save'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
