import 'dart:async';

import 'package:flutter/material.dart';

import '../shared/adaptive/snapshot_navigation.dart';
import '../../l10n/generated/app_localizations.dart';

import 'package:shadcn_ui/shadcn_ui.dart';

import '../../data/configuration/source_credential_broker.dart';
import '../shared/foundations/tokens/app_spacing.dart';

import '../shared/adaptive/app_experience.dart';
import '../shared/adaptive/app_page.dart';
import '../shared/components/media/content_row.dart';
import '../shared/foundations/icons/app_icons.dart';

import '../../core/capabilities/source_capability.dart';
import '../../data/sources/source_config.dart';
import '../../data/sources/android_saf_access.dart';
import '../../capabilities/library/file_source.dart';
import 'controllers/file_source_controller.dart';
import 'controllers/sources_controller.dart';
import 'state/sources_state.dart';
import '../../capabilities/sources/source_manager.dart';
import '../../capabilities/library/library_service.dart';
import 'widgets/source_kind_icon.dart';
import 'file_source_row.dart';
import 'add_video_page.dart';
import 'source_instance_form.dart';
import 'source_presentation.dart';
import 'connector_source_setup.dart';
import 'hidden_connector_sources.dart';
import '../../data/remote_access/discovered_source.dart';
import '../../data/remote_access/remote_config.dart';
import '../settings/account_sync_page.dart';
import '../settings/app_theme_controller.dart';
import 'widgets/remove_source_confirm.dart';
import 'widgets/source_list_widgets.dart';
import '../shared/components/feedback/app_feedback.dart';
import '../shared/components/settings/settings_adaptive.dart';
import '../shared/components/forms/text_context_menu.dart';

class SourcePage extends StatefulWidget {
  const SourcePage({
    super.key,
    required this.manager,
    this.library,
    this.onPlay,
    this.initialSource,
  });
  final SourceManager manager;
  final SourceConfig? initialSource;

  /// File sources are grouped beneath their connection when available.
  final LibraryService? library;
  final ValueChanged<SourceSelection>? onPlay;
  @override
  State<SourcePage> createState() => _SourcePageState();
}

class _SourcePageState extends State<SourcePage> {
  AppLocalizations get l => AppLocalizations.of(context);
  late final SourcesController _controller = SourcesController(
    sources: widget.manager,
    library: widget.library,
  );
  FileSourceController? _files;
  final ScrollController _browseScrollController = ScrollController();
  final Map<String, double> _browseScrollOffsets = {};
  String? _lastBrowseTargetKey;
  bool _wasBrowseBusy = false;
  SourcesState get _state => _controller.state;
  bool get _busy => _state.busy;
  SourceConfig? get _source => _state.browsing;

  String get _currentBrowseNodeKey => _state.path.lastOrNull?.ref.id ?? '';

  void _onBrowseScroll() {
    if (_source != null && _browseScrollController.hasClients) {
      _browseScrollOffsets[_currentBrowseNodeKey] =
          _browseScrollController.offset;
    }
  }

  void _captureBrowseScrollOffset() {
    if (_source != null && _browseScrollController.hasClients) {
      _browseScrollOffsets[_currentBrowseNodeKey] =
          _browseScrollController.offset;
      _controller.saveBrowseState(scrollOffsets: _browseScrollOffsets);
    }
  }

  void _scheduleRestoreBrowseScroll(String sourceId, String nodeKey) {
    final target = _browseScrollOffsets[nodeKey] ?? 0;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted ||
          !_browseScrollController.hasClients ||
          _source?.id != sourceId ||
          _currentBrowseNodeKey != nodeKey) {
        return;
      }
      final clamped = target
          .clamp(0.0, _browseScrollController.position.maxScrollExtent)
          .toDouble();
      if ((_browseScrollController.offset - clamped).abs() > 0.5) {
        _browseScrollController.jumpTo(clamped);
      }
    });
  }

  void _refresh() {
    if (!mounted) return;
    final source = _source;
    if (source != null) {
      final targetKey = '${source.id}|$_currentBrowseNodeKey';
      if (!_busy &&
          (_wasBrowseBusy || _lastBrowseTargetKey != targetKey) &&
          _error == null) {
        _lastBrowseTargetKey = targetKey;
        _scheduleRestoreBrowseScroll(source.id, _currentBrowseNodeKey);
      }
      _wasBrowseBusy = _busy;
    } else {
      _wasBrowseBusy = false;
      _lastBrowseTargetKey = null;
    }
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    _browseScrollController.addListener(_onBrowseScroll);
    _controller.addListener(_refresh);
    final library = widget.library;
    if (library != null) {
      // File sources are the children of their connection in the tree.
      _files = FileSourceController(library, widget.manager)
        ..addListener(_refresh);
      if (AppExperience.isTelevision(context)) {
        unawaited(
          library.space.cloudSignIn.refresh().then((_) {
            if (mounted) setState(() {});
          }),
        );
      }
    }
    // Opening the page picks up connector changes without a manual refresh.
    unawaited(
      _load().then((_) {
        if (mounted && widget.initialSource != null) {
          _browseConnection(widget.initialSource!);
        }
        if (mounted && widget.manager.syncsDiscoveredSources) {
          unawaited(_syncDirectory());
        }
      }),
    );
  }

  @override
  void dispose() {
    _captureBrowseScrollOffset();
    _browseScrollController.removeListener(_onBrowseScroll);
    _browseScrollController.dispose();
    _controller.dispose();
    _files?.dispose();
    super.dispose();
  }

  Future<void> _load({bool more = false}) => _controller.load(more: more);

  String? get _error => switch (_state.failure) {
    null => null,
    SourcesFailure(:final message?) => message,
    SourcesFailure(:final kind) => switch (kind) {
      SourcesFailureKind.load => l.loadSourcesFailed,
      SourcesFailureKind.play => l.filePlayFailed,
      SourcesFailureKind.toggle => l.toggleSourceFailed,
      SourcesFailureKind.delete => l.deleteSourceFailed,
    },
  };

  Future<void> _select(SourceEntry entry) async {
    _captureBrowseScrollOffset();
    final selection = await _controller.open(entry, wanted: () => mounted);
    if (selection == null) return;
    if (!mounted) {
      await selection.stream.release();
      return;
    }
    if (widget.onPlay != null) {
      widget.onPlay!(selection);
    } else {
      Navigator.of(context).pop(selection);
    }
  }

  void _back() {
    _captureBrowseScrollOffset();
    _controller.back();
  }

  Future<void> _toggle(SourceConfig source, bool enabled) async {
    final impact = _controller.impact(source.id);
    if (!enabled && impact.interruptsWork) {
      final accepted = await showAppConfirmDialog(
        context,
        title: l.disableSourceConfirm,
        description: l.disableSourceDescription(impact.playing, impact.running),
        confirmLabel: l.disable,
        cancelLabel: l.cancel,
      );
      if (!accepted || !mounted) return;
    }
    await _controller.setEnabled(source.id, enabled);
  }

  Future<void> _edit(SourceConfig source) async {
    await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        settings: const RouteSettings(name: 'SourceInstanceForm'),
        builder: (_) => SourceInstanceForm(
          manager: widget.manager,
          initial: source,
          space: widget.library?.space,
          fileSources: _controller.impact(source.id).fileSources,
        ),
      ),
    );
    if (mounted) await _load();
  }

  Future<void> _delete(SourceConfig source) async {
    final impact = _controller.impact(source.id);
    final discovered = widget.manager.discoveredFor(source);
    final confirmed = await showAppConfirmDialog(
      context,
      title: discovered == null
          ? l.removeSourceTitle(source.displayName)
          : l.connectorSourceClearLocal,
      content: RemoveSourceConfirmBody(
        clearedDetails: [
          l.removeSourceClearConnectionItems(impact.fileSources),
          if (impact.interruptsWork)
            l.removeSourceActiveWorkNote(impact.playing, impact.running),
          if (discovered != null) l.connectorSourceClearLocalHelp,
        ],
        keptDetails: [l.removeSourceKeepFilesDetail],
      ),
      confirmLabel: l.removeSource,
      cancelLabel: l.cancel,
      destructive: true,
      confirmKey: const ValueKey('confirm-remove-source'),
    );
    if (!confirmed || !mounted) return;
    await _controller.remove(source.id);
    if (discovered != null &&
        !widget.manager.configs.any((c) => c.id == source.id)) {
      await widget.manager.hideDiscoveredSource(discovered, true);
    }
  }

  /// Header and empty-state buttons: the same source picker as Home.
  Future<void> _openAddSource() async {
    await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        settings: const RouteSettings(name: 'AddVideoPage'),
        builder: (_) =>
            AddVideoPage(sources: widget.manager, library: widget.library),
      ),
    );
    if (mounted) await _load();
  }

  /// Plain ghost icon, same look as the assistant button beside it.
  Widget _addSourceButton() => Tooltip(
    message: l.addSource,
    child: Semantics(
      label: l.addSource,
      button: true,
      excludeSemantics: true,
      child: ShadIconButton.ghost(
        key: const ValueKey('add-source'),
        width: 40,
        height: 40,
        icon: const Icon(AppIcons.add),
        onPressed: _busy ? null : _openAddSource,
        enabled: !_busy,
      ),
    ),
  );

  /// Shown in the middle of the page while no source exists.
  Widget _emptySources() => Center(
    child: Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            l.sourcesDescription,
            style: ShadTheme.of(context).textTheme.muted,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.lg),
          ShadButton(
            key: const ValueKey('add-source-empty'),
            onPressed: _busy ? null : _openAddSource,
            enabled: !_busy,
            leading: const Icon(AppIcons.add),
            child: Text(l.addSource),
          ),
        ],
      ),
    ),
  );

  bool _syncing = false;
  bool _connectorCollapsed = false;
  final Set<String> _verifying = <String>{};
  List<SourceConfig> get _visible => widget.manager.visibleConfigs;

  /// Remote access is optional: connector UI appears only while platform
  /// sync is on, and then only when there is something to set up or report.
  bool get _showConnectorSection =>
      widget.manager.pendingDiscoveredSources.isNotEmpty ||
      (widget.manager.syncsDiscoveredSources &&
          widget.manager.sourceSyncError != null);

  /// Reloads the list, and syncs connector sources when remote access is on.
  /// A failed sync keeps the last list; the connector section shows the error.
  Future<void> _syncDirectory() async {
    if (_syncing) return;
    setState(() => _syncing = true);
    try {
      await widget.manager.syncDiscoveredSources();
    } catch (_) {
      // Reported inline through sourceSyncError.
    } finally {
      if (mounted) {
        await _load();
        if (mounted) setState(() => _syncing = false);
      }
    }
  }

  Future<void> _accountSettings() async {
    final library = widget.library;
    if (library == null) return;
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        settings: const RouteSettings(name: 'AccountSyncPage'),
        builder: (_) =>
            AccountSyncPage(sources: widget.manager, library: library),
      ),
    );
    if (mounted) await _load();
  }

  Future<void> _setupDiscovered(DiscoveredSource entry) async {
    await setupConnectorSource(
      context,
      widget.manager,
      entry,
      library: widget.library,
    );
    if (mounted) await _load();
  }

  Future<void> _hide(DiscoveredSource entry) async {
    final accepted = await showAppConfirmDialog(
      context,
      title: l.connectorSourceHide,
      description: l.connectorSourceHideHelp,
      confirmLabel: l.connectorSourceHide,
      cancelLabel: l.cancel,
    );
    if (accepted) {
      await widget.manager.hideDiscoveredSource(entry, true);
    }
  }

  Future<void> _showHidden() async {
    await showHiddenConnectorSources(context, widget.manager);
    if (mounted) setState(() {});
  }

  /// Bottom-of-list section for connector sources that are not set up yet,
  /// with the sync status and the connector actions in its header.
  List<Widget> _connectorSection() {
    if (!_showConnectorSection) return const [];
    final theme = ShadTheme.of(context);
    final pending = widget.manager.pendingDiscoveredSources;
    final failed = widget.manager.sourceSyncError != null;
    final collapsed = _connectorCollapsed && pending.isNotEmpty;
    return [
      const Divider(height: AppSpacing.lg),
      Row(
        key: const ValueKey('connector-section'),
        children: [
          Expanded(
            child: InkWell(
              onTap: pending.isEmpty
                  ? null
                  : () => setState(
                      () => _connectorCollapsed = !_connectorCollapsed,
                    ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                child: Row(
                  children: [
                    if (pending.isNotEmpty) ...[
                      Icon(
                        collapsed ? AppIcons.next : AppIcons.expand,
                        size: 14,
                        color: theme.colorScheme.mutedForeground,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                    ],
                    Flexible(
                      child: Text(
                        pending.isEmpty
                            ? l.connectorSources
                            : '${l.connectorSources} (${pending.length})',
                        style: theme.textTheme.muted,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Tooltip(
            message: l.connectorSourceSync,
            child: ShadIconButton.ghost(
              key: const ValueKey('sync-connector-sources'),
              width: 32,
              height: 32,
              icon: _syncing
                  ? const SizedBox.square(
                      dimension: 14,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(AppIcons.refresh, size: 16),
              onPressed: _syncing ? null : _syncDirectory,
            ),
          ),
          SourceActionsMenu(
            key: const ValueKey('connector-section-menu'),
            label: l.connectorSources,
            actions: [
              SourceRowAction(
                label: l.connectorSourcesHidden,
                icon: AppIcons.showPassword,
                onPressed: _showHidden,
              ),
              SourceRowAction(
                label: l.syncSpaceTitle,
                icon: AppIcons.connection,
                onPressed: widget.library == null ? null : _accountSettings,
              ),
            ],
          ),
        ],
      ),
      if (failed)
        Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.sm),
          child: Text(
            l.connectorSourceSyncFailed,
            key: const ValueKey('connector-sync-failed'),
            style: theme.textTheme.muted,
          ),
        ),
      if (!collapsed)
        for (final entry in pending) _discoveredRow(entry),
    ];
  }

  Future<void> _connectionSettings(SourceConfig source) async {
    final link = source.remote!;
    var mode = link.mode;
    final local =
        !source.kind.remoteOnly &&
        (link.managedLocal
            ? widget.manager.discoveredFor(source)?.supportsLocal == true
            : link.localAddress?.isNotEmpty == true);
    final accepted = await showShadDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, update) => ShadDialog(
          title: Text(l.connectorSourceConnectionSettings),
          actions: [
            ShadButton.ghost(
              onPressed: () => Navigator.pop(context, false),
              child: Text(l.cancel),
            ),
            ShadButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text(l.save),
            ),
          ],
          child: SizedBox(
            width: 360,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final option in RemoteConnectionMode.values)
                  if (local || option == RemoteConnectionMode.remoteOnly)
                    ContentRow(
                      title: Text(switch (option) {
                        RemoteConnectionMode.automatic => l.remoteAutomatic,
                        RemoteConnectionMode.localOnly => l.remoteLocalOnly,
                        RemoteConnectionMode.remoteOnly => l.remoteRemoteOnly,
                      }),
                      trailing: Icon(
                        mode == option ? AppIcons.check : AppIcons.next,
                      ),
                      onTap: () => update(() => mode = option),
                    ),
                if (source.kind.remoteOnly)
                  Text(l.connectorSourceRemoteOnlyHelp),
              ],
            ),
          ),
        ),
      ),
    );
    if (accepted != true) return;
    await widget.manager.save(
      source.copyWith(
        remote: SourceRemote(
          proxy: link.proxy,
          accountId: link.accountId,
          connectorId: link.connectorId,
          serviceName: link.serviceName,
          managedLocal: link.managedLocal,
          mode: mode,
          localAddress: link.localAddress,
          localTlsSha256: link.localTlsSha256,
        ),
      ),
      '',
    );
    if (mounted) await _load();
  }

  Widget _discoveredRow(DiscoveredSource entry) => SourceListRow(
    key: ValueKey('discovered-${entry.serviceId}'),
    title: entry.name,
    leading: SourceKindIcon(entry.kind!),
    subtitle: Text('${entry.kind!.label} · ${entry.connectorName}'),
    status: Text(
      entry.enabled ? l.connectorSourceDiscovered : l.connectorSourceDisabled,
    ),
    onTap: entry.enabled && !_busy ? () => _setupDiscovered(entry) : null,
    actions: SourceActionsMenu(
      label: entry.name,
      enabled: !_busy,
      actions: [
        if (entry.enabled)
          SourceRowAction(
            label: l.connectorSourceLogin,
            icon: AppIcons.signIn,
            onPressed: () => _setupDiscovered(entry),
          ),
        SourceRowAction(
          label: l.connectorSourceHide,
          icon: AppIcons.hidePassword,
          onPressed: () => _hide(entry),
        ),
      ],
    ),
  );

  void _browseConnection(SourceConfig source) {
    _browseScrollOffsets
      ..clear()
      ..addAll(_controller.savedBrowseScrollOffsets(source.id));
    _lastBrowseTargetKey = null;
    _controller.browse(source);
  }

  Future<void> _verify(SourceConfig source) async {
    if (_verifying.contains(source.id)) return;
    setState(() => _verifying.add(source.id));
    try {
      await widget.manager.testConnection(source.id);
    } catch (error) {
      if (mounted) {
        showAppToast(
          context,
          error is PluginException ? error.message : l.sourceConnectionFailed,
          kind: FeedbackKind.error,
        );
      }
    } finally {
      if (mounted) {
        await _load();
        if (mounted) {
          setState(() => _verifying.remove(source.id));
        }
      }
    }
  }

  String _browseFullPath(SourceConfig source) {
    final rawRoot = source.kind == SourceKind.local
        ? (isAndroidContentUri(source.address)
              ? androidSafDisplayPath(source.address)
              : source.address.trim())
        : source.rootPath.trim().replaceAll(RegExp(r'^/+|/+$'), '');
    final parts = <String>[
      source.displayName,
      if (source.kind == SourceKind.local &&
          rawRoot.isNotEmpty &&
          rawRoot != source.displayName)
        rawRoot
      else if (source.kind != SourceKind.local && rawRoot.isNotEmpty)
        ...rawRoot.split('/').where((s) => s.isNotEmpty),
      for (final entry in _state.path) entry.name,
    ];
    return parts.join(' / ');
  }

  Future<void> _showBrowseFullPathDialog(SourceConfig source) =>
      showShadDialog<void>(
        context: context,
        builder: (dialogContext) => ShadDialog(
          title: Text(l.browseFullPathTitle),
          actions: [
            ShadButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(l.close),
            ),
          ],
          child: SelectableText(
            contextMenuBuilder: buildTextContextMenu,
            _browseFullPath(source),
            key: const ValueKey('browser-full-path-text'),
          ),
        ),
      );

  /// A lightweight expandable group, with independent parent/child actions.
  Widget _connectionGroup(SourceConfig source) {
    final theme = ShadTheme.of(context);
    final files = _files;
    final bindings = files == null
        ? const <FileSource>[]
        : _controller.fileSourcesOf(source.id);
    final expanded = _controller.isExpanded(source);
    // Rescan of the connection: every enabled folder under it.
    final scannable = [
      for (final b in bindings)
        if (b.enabled) b.id,
    ];
    final canScan =
        files != null &&
        !_busy &&
        source.enabled &&
        !files.scanning &&
        scannable.isNotEmpty;
    final discovered = widget.manager.discoveredFor(source);
    final localPath = widget.manager.connectionUsesLocal(source.id);
    final appStatus = widget.manager.applicationStatus(source.id);
    final authorization = widget.manager
        .credentialStatus(source.id)
        .authorization;
    // A drive a phone signs in to for this television says what to do next.
    final byPhone =
        source.enabled &&
        discovered == null &&
        AppExperience.isTelevision(context) &&
        (widget.library?.space.cloudSignIn.supports(source.kind) ?? false);
    final needsSignIn = byPhone && authorization == SourceAuthorization.missing;
    final needsReauthorization =
        byPhone &&
        const {
          SourceAuthorization.expired,
          SourceAuthorization.rejected,
        }.contains(authorization);
    final statusKind = needsSignIn
        ? SourceStatusKind.awaitingVerification
        : SourcePresentation.statusKind(
            appStatus,
            authorization,
            discoveredStatus: discovered?.status,
            localPath: localPath,
          );
    final statusColor = SourcePresentation.statusColor(context, statusKind);
    final status = needsSignIn
        ? l.cloudSourceSignInNeeded
        : needsReauthorization
        ? l.cloudSourceReauthorize
        : discovered?.status == 'removed'
        ? l.connectorSourceRemoved
        : discovered?.status == 'disabled'
        ? l.connectorSourceDisabled
        : localPath != null
        ? (localPath ? l.connectorSourceLan : l.connectorSourceRemote)
        : SourcePresentation.summary(l, appStatus, authorization);
    final verifying = _verifying.contains(source.id);
    final Widget? inlineAction = needsSignIn || needsReauthorization
        ? ShadButton.outline(
            key: ValueKey('source-sign-in-${source.id}'),
            size: ShadButtonSize.sm,
            height: 30,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
            enabled: !_busy,
            onPressed: _busy ? null : () => _edit(source),
            child: Text(
              needsSignIn
                  ? l.syncSpaceEmailLoginAction
                  : l.cloudReauthorizeAction,
            ),
          )
        : statusKind == SourceStatusKind.awaitingVerification && source.enabled
        ? ShadButton.outline(
            key: ValueKey('source-verify-${source.id}'),
            size: ShadButtonSize.sm,
            height: 30,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
            enabled: !_busy && !verifying,
            onPressed: _busy || verifying ? null : () => _verify(source),
            child: verifying
                ? const SizedBox.square(
                    dimension: 14,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(l.sourceVerifyAction),
          )
        : statusKind == SourceStatusKind.offline &&
              (discovered == null || discovered.enabled)
        ? ShadButton.outline(
            key: ValueKey('source-repair-${source.id}'),
            size: ShadButtonSize.sm,
            height: 30,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
            enabled: !_busy,
            onPressed: _busy ? null : () => _edit(source),
            child: Text(l.sourceRepairAction),
          )
        : null;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SourceListRow(
            key: ValueKey('source-${source.id}'),
            title: source.displayName,
            expanded: expanded,
            leading: SourceKindIcon(source.kind),
            subtitle: Text(
              needsSignIn
                  ? l.cloudSourceSignInNeededHint
                  : needsReauthorization
                  ? l.cloudSourceReauthorizeHint
                  : [
                      source.kind == SourceKind.local
                          ? l.localSource
                          : source.typeLabel,
                      if (_sourceEndpointLabel(source) case final endpoint?)
                        endpoint,
                      if (discovered != null) discovered.connectorName,
                      if (files != null) l.sourceFileCount(bindings.length),
                    ].join(' · '),
            ),
            status: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  SourcePresentation.statusIcon(statusKind),
                  key: ValueKey('source-status-icon-${source.id}'),
                  size: 14,
                  color: statusColor,
                ),
                const SizedBox(width: AppSpacing.xs),
                Flexible(
                  child: Text(
                    status,
                    key: ValueKey('source-status-${source.id}'),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.muted.copyWith(color: statusColor),
                  ),
                ),
              ],
            ),
            trailingAction: inlineAction,
            onTap: () => _controller.setExpanded(source.id, !expanded),
            actions: SourceActionsMenu(
              key: ValueKey('source-menu-${source.id}'),
              label: source.displayName,
              enabled: !_busy,
              actions: [
                if (files != null)
                  SourceRowAction(
                    key: ValueKey('source-scan-${source.id}'),
                    label: l.rescan,
                    icon: AppIcons.refresh,
                    onPressed: canScan ? () => files.scan(scannable) : null,
                  ),
                if (files != null)
                  () {
                    final globalOn = files.library.autoMatchGlobalEnabled;
                    final serverOn = files.library.autoMatchSourceEnabled(
                      source.id,
                    );
                    return SourceRowAction(
                      key: ValueKey('source-auto-match-${source.id}'),
                      label: l.autoMatchMedia,
                      subtitle: globalOn ? null : l.autoMatchOffInSettings,
                      icon: AppIcons.scan,
                      switchValue: globalOn ? serverOn : false,
                      closeOnActivate: false,
                      onPressed: globalOn
                          ? () => unawaited(
                              files.library.setAutoMatchSource(
                                source.id,
                                !serverOn,
                              ),
                            )
                          : null,
                    );
                  }(),
                if (files != null)
                  SourceRowAction(
                    key: ValueKey('source-add-file-${source.id}'),
                    label: l.addFileSourceShort,
                    icon: AppIcons.addFolder,
                    onPressed: source.enabled && !files.scanning
                        ? () => addFileSource(context, files, source.id)
                        : null,
                  ),
                SourceRowAction(
                  key: ValueKey('source-browse-${source.id}'),
                  label: l.browseSourceFiles,
                  icon: AppIcons.openFolder,
                  onPressed: source.enabled
                      ? () => _browseConnection(source)
                      : null,
                ),
                if (discovered != null)
                  SourceRowAction(
                    label: l.connectorSourceConnectionSettings,
                    icon: AppIcons.settings,
                    onPressed: () => _connectionSettings(source),
                  ),
                SourceRowAction(
                  key: ValueKey('source-edit-${source.id}'),
                  label: discovered == null ? l.edit : l.connectorSourceLogin,
                  icon: AppIcons.edit,
                  onPressed: discovered == null || discovered.enabled
                      ? () => _edit(source)
                      : null,
                ),
                SourceRowAction(
                  key: ValueKey('source-toggle-${source.id}'),
                  label: source.enabled ? l.disable : l.fileSourceEnable,
                  icon: source.enabled ? AppIcons.pause : AppIcons.play,
                  onPressed: () => _toggle(source, !source.enabled),
                ),
                if (discovered != null)
                  SourceRowAction(
                    label: l.connectorSourceHide,
                    icon: AppIcons.hidePassword,
                    onPressed: () => _hide(discovered),
                  ),
                SourceRowAction(
                  key: ValueKey('source-delete-${source.id}'),
                  label: discovered == null
                      ? l.removeSource
                      : l.connectorSourceClearLocal,
                  icon: AppIcons.delete,
                  destructive: true,
                  onPressed: () => _delete(source),
                ),
              ],
            ),
          ),
          if (expanded && files != null)
            Padding(
              padding: EdgeInsetsDirectional.only(
                start: MediaQuery.sizeOf(context).width < 400 ? 40 : 48,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final binding in bindings)
                    FileSourceRow(
                      fileSource: binding,
                      controller: files,
                      connection: source,
                      onPlay: widget.onPlay,
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  String? _sourceEndpointLabel(SourceConfig source) {
    if (source.kind == SourceKind.local ||
        source.kind.oauth ||
        source.remote?.accountId != null) {
      return null;
    }
    final uri = Uri.tryParse(source.address);
    if (uri == null || uri.host.isEmpty) return null;
    if (source.displayName.toLowerCase().contains(uri.host.toLowerCase())) {
      return null;
    }
    final standardPort =
        source.kind.standardPort ?? (uri.scheme == 'https' ? 443 : 80);
    if (uri.hasPort && uri.port != standardPort) {
      return '${uri.host}:${uri.port}';
    }
    return uri.host;
  }

  /// File sources whose connection no longer exists stay removable.
  List<Widget> _orphanFileSources() {
    final files = _files;
    if (files == null) return const [];
    final orphans = _controller.orphanFileSources;
    if (orphans.isEmpty) return const [];
    return [
      Padding(
        padding: const EdgeInsets.only(bottom: AppSpacing.md),
        child: ShadCard(
          padding: EdgeInsets.zero,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ContentRow(
                leading: Icon(AppIcons.warning),
                title: Text(l.sourceNeedsSetup),
              ),
              for (final binding in orphans)
                FileSourceRow(
                  fileSource: binding,
                  controller: files,
                  onPlay: widget.onPlay,
                ),
            ],
          ),
        ),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final browsing = _source != null;
    final sample = _visible.where((source) => source.enabled).firstOrNull;
    final page = SnapshotPageLink(
      id: 'source-browser',
      open: browsing || sample == null || _busy
          ? null
          : () => _browseConnection(sample),
      restore: _controller.back,
      child: SnapshotPageLink(
        id: 'add-video',
        open: browsing || _busy ? null : _openAddSource,
        child: SnapshotPageContent(
          id: 'source-browser',
          active: browsing,
          child: _buildPage(context),
        ),
      ),
    );
    return SnapshotPageLink(
      id: 'source-delete-confirm',
      state: SnapshotState.dialog,
      open: snapshotTourRequested && !browsing && !_busy && sample != null
          ? () => _delete(sample)
          : null,
      child: page,
    );
  }

  Widget _buildPage(BuildContext context) {
    final browsingSource = _source;
    final extensions = browsingSource == null
        ? defaultScanExtensions
        : widget.manager.scanExtensionsFor(browsingSource.id);
    final leafTitle = _state.path.isNotEmpty
        ? _state.path.last.name
        : browsingSource?.displayName ?? l.sources;
    return PopScope(
      canPop: _source == null && !(_files?.scanning ?? false),
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && _source != null && !_busy) _back();
      },
      child: AppPage(
        pageContext: PageContextData(
          pageType: 'sources',
          title: browsingSource != null ? leafTitle : null,
        ),
        trailing: [if (_source == null) _addSourceButton()],
        body: Column(
          children: [
            ...[
              if (_source != null &&
                  switch (Theme.of(context).platform) {
                    TargetPlatform.windows ||
                    TargetPlatform.macOS ||
                    TargetPlatform.linux => true,
                    _ => false,
                  })
                Padding(
                  padding: AppSpacing.page(context).copyWith(bottom: 8),
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      reverse: true,
                      child: Row(
                        children: [
                          ShadButton.ghost(
                            key: const ValueKey('source-breadcrumb-root'),
                            size: ShadButtonSize.sm,
                            onPressed: _busy ? null : _back,
                            child: Text(l.sources),
                          ),
                          const Icon(AppIcons.next, size: 16),
                          if (_state.path.isEmpty)
                            Text(
                              browsingSource?.displayName ?? l.sources,
                              style: ShadTheme.of(context).textTheme.small,
                            )
                          else ...[
                            ShadButton.ghost(
                              size: ShadButtonSize.sm,
                              onPressed: _busy ? null : _back,
                              child: Text(
                                browsingSource?.displayName ?? l.sources,
                              ),
                            ),
                            for (var i = 0; i < _state.path.length; i++) ...[
                              const Icon(AppIcons.next, size: 16),
                              Text(
                                _state.path[i].name,
                                style: ShadTheme.of(context).textTheme.small,
                              ),
                            ],
                          ],
                        ],
                      ),
                    ),
                  ),
                )
              else if (_source != null)
                ContentRow(
                  leading: Icon(AppIcons.parent),
                  title: Text(l.backToParent),
                  onTap: _busy ? null : _back,
                ),
              if (_busy) ShadProgress(),
              if (_files?.failure case final failure?)
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: AppAlert.error(
                    title: switch (failure) {
                      FileSourceFailure.scan => l.scanFailedRetained,
                      FileSourceFailure.bind => l.bindFailed,
                    },
                  ),
                ),
              for (final issue in widget.manager.configurationIssues)
                ContentRow(
                  leading: Icon(AppIcons.warning),
                  title: Text(issue.message),
                  subtitle:
                      (AppAppearance.maybeOf(context)?.developerMode ?? false)
                      ? Text(issue.instanceId)
                      : null,
                ),
              if (_error != null)
                Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    children: [
                      AppAlert.error(title: _error!),
                      ShadButton.ghost(
                        onPressed: _busy ? null : _load,
                        enabled: !(_busy),
                        child: Text(l.retry),
                      ),
                    ],
                  ),
                ),
              Expanded(
                child: _source == null
                    ? (!_busy &&
                              _visible.isEmpty &&
                              !_showConnectorSection &&
                              _orphanFileSources().isEmpty)
                          ? _emptySources()
                          // Your own sources first; connector sources waiting
                          // to be set up are an optional section at the end.
                          : RefreshIndicator(
                              onRefresh: _syncDirectory,
                              child: ListView(
                                physics: const AlwaysScrollableScrollPhysics(),
                                padding: AppSpacing.page(context),
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                      color: ShadTheme.of(context)
                                          .colorScheme
                                          .card,
                                      borderRadius: BorderRadius.circular(18),
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                    ),
                                    child: Column(
                                      children: [
                                        for (
                                          var i = 0;
                                          i < _visible.length;
                                          i++
                                        ) ...[
                                          if (i > 0) const Divider(height: 1),
                                          _connectionGroup(_visible[i]),
                                        ],
                                      ],
                                    ),
                                  ),
                                  ..._orphanFileSources(),
                                  ..._connectorSection(),
                                ],
                              ),
                            )
                    : ListView(
                        controller: _browseScrollController,
                        padding: AppSpacing.page(context),
                        children: [
                          if (!_busy &&
                              _error == null &&
                              _state.entries.isEmpty &&
                              _state.nextOffset == null)
                            ContentRow(title: Text(l.folderEmpty)),
                          for (final entry in _state.entries)
                            if (entry.isFolder ||
                                isPlayableEntry(
                                  browsingSource,
                                  entry,
                                  extensions,
                                ))
                              ContentRow(
                                leading: Icon(
                                  entry.isFolder
                                      ? AppIcons.folder
                                      : AppIcons.playMedia,
                                ),
                                title: Text(entry.name),
                                onTap: _busy ? null : () => _select(entry),
                              )
                            else
                              // Not a media file: listed, but not playable.
                              Opacity(
                                opacity: .5,
                                child: ContentRow(
                                  leading: Icon(AppIcons.otherFile),
                                  title: Text(entry.name),
                                ),
                              ),
                          if (_state.nextOffset != null)
                            ShadButton.ghost(
                              onPressed: _busy ? null : () => _load(more: true),
                              enabled: !(_busy),
                              child: Text(l.loadMore),
                            ),
                        ],
                      ),
              ),
            ],
          ],
        ),
        title: browsingSource == null
            ? Text(l.sources)
            : Tooltip(
                message: l.browseViewFullPath,
                child: InkWell(
                  key: const ValueKey('browser-title-path-trigger'),
                  borderRadius: BorderRadius.circular(6),
                  onTap: () => _showBrowseFullPathDialog(browsingSource),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Flexible(
                        child: Text(
                          leafTitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Icon(
                        AppIcons.info,
                        size: 16,
                        color: ShadTheme.of(context)
                            .colorScheme
                            .mutedForeground,
                      ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}
