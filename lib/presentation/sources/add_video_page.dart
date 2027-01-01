import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../assistant/voice/source_voice_service.dart';
import '../../capabilities/library/file_source.dart';
import '../../capabilities/library/library_service.dart';
import '../../capabilities/sources/source_manager.dart';
import '../../core/capabilities/source_capability.dart';
import '../../data/analytics/onboarding_analytics.dart';
import '../../core/app_platform.dart';
import '../../data/sources/cloud_oauth.dart';
import '../../data/sources/source_config.dart';
import '../../l10n/generated/app_localizations.dart';
import '../shared/adaptive/app_experience.dart';
import '../shared/adaptive/app_page.dart';
import '../shared/components/feedback/app_feedback.dart';
import '../shared/components/settings/settings_section.dart';
import '../shared/foundations/icons/app_icons.dart';
import '../shared/foundations/tokens/app_spacing.dart';
import 'connector_source_setup.dart';
import 'controllers/source_voice_controller.dart';
import 'scan_scope_page.dart';
import 'source_instance_form.dart';
import 'widgets/scan_progress_sheet.dart';
import 'widgets/source_kind_icon.dart';
import 'widgets/source_voice_dialog.dart';

/// The one add entry, shared by Home and Sources: Connector sources, saved
/// connections, and expanded protocol groups (local storage, media servers,
/// network storage, cloud storage).
///
/// Without a [library] (no media library yet) it only adds connections.
class AddVideoPage extends StatefulWidget {
  const AddVideoPage({
    super.key,
    required this.sources,
    this.library,
    this.canSignIn = CloudOAuth.available,
    this.voice = const SourceVoice(),
  });
  final SourceVoice voice;
  final SourceManager sources;
  final LibraryService? library;

  /// Whether this device can sign in to a cloud drive of this kind.
  final bool Function(SourceKind kind) canSignIn;

  @override
  State<AddVideoPage> createState() => _AddVideoPageState();
}

class _AddVideoPageState extends State<AddVideoPage> {
  StreamSubscription<SourceChange>? _sourceChanges;
  final _analytics = SourcePickerAnalytics();
  bool _loading = true;
  bool _busy = false;
  String? _error;
  late final bool _voiceSupported = _recorderSupported();

  /// Heard before the type was known; goes into the form chosen next.
  SourceVoiceDraft? _voiceDraft;

  @override
  void initState() {
    super.initState();
    _sourceChanges = widget.sources.changes.listen((_) {
      if (mounted) setState(() {});
    });
    unawaited(_load());
    if (AppExperience.isTelevision(context)) {
      unawaited(
        widget.library?.space.cloudSignIn.refresh().then((_) {
          if (mounted) setState(() {});
        }),
      );
    }
  }

  /// A phone signs in to this drive for the television.
  bool _byPhone(SourceKind kind) =>
      AppExperience.isTelevision(context) &&
      (widget.library?.space.cloudSignIn.supports(kind) ?? false);

  bool _canSignIn(SourceKind kind) => _byPhone(kind) || widget.canSignIn(kind);

  @override
  void dispose() {
    _analytics.closed();
    unawaited(_sourceChanges?.cancel());
    super.dispose();
  }

  Future<void> _load() async {
    try {
      await widget.sources.load();
    } catch (_) {
      if (mounted) _error = AppLocalizations.of(context).loadSourcesFailed;
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  // SMB hosts and S3 endpoints must choose a share/bucket. Media servers
  // choose a library; no implicit traversal of every library on the server.
  bool _needsFolder(SourceConfig config) =>
      !config.isFileSource ||
      (config.kind == SourceKind.smb || config.kind == SourceKind.s3) &&
          Uri.parse(config.address).path.replaceAll('/', '').isEmpty;

  Future<bool> _bind(String id, {bool existing = false}) async {
    final l = AppLocalizations.of(context);
    final library = widget.library;
    if (library == null) return true;
    try {
      final config = widget.sources.configs.firstWhere((c) => c.id == id);
      SourceEntry? scope;
      var trail = const <ScopeStep>[];
      String? reusedId;
      String bindingTitle = config.displayName;
      if (existing || (config.kind != SourceKind.local && !config.kind.oauth)) {
        final selection = await Navigator.of(context).push<ScanScopeSelection>(
          MaterialPageRoute(
            settings: const RouteSettings(name: 'ScanScopePage'),
            builder: (_) => ScanScopePage(
              sources: widget.sources,
              source: id,
              library: library,
              forHome: true,
              requireFolder: _needsFolder(config),
            ),
          ),
        );
        if (selection == null || !mounted) return false;
        if (selection.reused case final reused?) {
          if (!reused.enabled) library.setFileSourceEnabled(reused.id, true);
          reusedId = reused.id;
          bindingTitle = reused.name ?? config.displayName;
        } else {
          scope = selection.entry;
          trail = selection.trail;
          if (scope != null && scope.ref.id.isNotEmpty) {
            bindingTitle = scope.name;
          }
        }
      }
      final binding =
          reusedId ??
          await library.addToHomeAsync(
            id,
            root: scope?.ref.id,
            name: scope == null || scope.ref.id.isEmpty
                ? config.displayName
                : scope.name,
            entry: scope,
            rootTrail: trail,
          );
      library.startScan(binding, widget.sources);
      if (mounted) {
        await showScanProgressDialog(
          context,
          library: library,
          sources: widget.sources,
          bindingId: binding,
          title: bindingTitle,
        );
      }
      return true;
    } catch (_) {
      if (mounted) {
        showAppToast(context, l.homeBindingFailed, kind: FeedbackKind.error);
      }
      return false;
    }
  }

  Future<bool> _add(SourceKind kind) async {
    if (_busy) return false;
    _analytics.selected(kind.name);
    final voiceDraft = AppExperience.isTelevision(context) ? _voiceDraft : null;
    _voiceDraft = null;
    setState(() => _busy = true);
    final added = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        settings: const RouteSettings(name: 'SourceInstanceForm'),
        builder: (_) => SourceInstanceForm(
          manager: widget.sources,
          initialKind: kind,
          providerSelected: true,
          voice: widget.voice,
          voiceDraft: voiceDraft,
          space: widget.library?.space,
          onAddToHome: widget.library == null ? null : (id) => _bind(id),
        ),
      ),
    );
    if (mounted) setState(() => _busy = false);
    return added == true;
  }

  Future<void> _selectKind(SourceKind kind) async {
    if (await _add(kind) && mounted) {
      Navigator.pop(context, true);
    }
  }

  bool _recorderSupported() {
    final recorder = widget.voice.recorder();
    final supported = recorder.supported;
    unawaited(recorder.dispose());
    return supported;
  }

  Future<void> _fillByVoice() async {
    if (_busy) return;
    final draft = await showSourceVoiceDialog(context, widget.voice);
    if (draft == null || !mounted || !AppExperience.isTelevision(context)) {
      return;
    }
    setState(() => _voiceDraft = draft.hasFields ? draft : null);
    final kind = draft.kind;
    if (kind == null || !_offered(kind)) return;
    if (_canSignIn(kind)) return _selectKind(kind);
    showAppToast(context, CloudOAuth.unavailableMessage(kind));
  }

  Future<void> _existing(String id) async {
    if (_busy) return;
    setState(() => _busy = true);
    final added = await _bind(id, existing: true);
    if (!mounted) return;
    if (added) {
      Navigator.pop(context, true);
    } else {
      setState(() => _busy = false);
    }
  }

  /// A local folder needs a system picker to choose it with.
  static bool _offered(SourceKind kind) =>
      kind != SourceKind.local || AppPlatform.hasFilePicker;

  String _kindLabel(AppLocalizations l, SourceKind kind) =>
      kind == SourceKind.local ? l.localFolder : kind.label;

  /// Notes the type the remote or keyboard rests on, without taking focus.
  Widget _trackFocus(SourceKind kind, Widget child) => _FocusTrackedRow(
    onFocused: () => _analytics.focused(kind.name),
    child: child,
  );

  bool _trackScroll(ScrollMetrics metrics) {
    if (metrics.axis == Axis.vertical && metrics.hasContentDimensions) {
      _analytics.scrolled(
        metrics.pixels + metrics.viewportDimension,
        metrics.maxScrollExtent + metrics.viewportDimension,
      );
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final isTelevision = AppExperience.isTelevision(context);
    return AppPage(
      title: Text(l.addSource),
      pageContext: const PageContextData(pageType: 'add_video'),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : NotificationListener<ScrollMetricsNotification>(
              onNotification: (n) => _trackScroll(n.metrics),
              child: NotificationListener<ScrollNotification>(
                onNotification: (n) => _trackScroll(n.metrics),
                child: SettingsListView(
                  children: [
                    if (_error != null)
                      AppAlert.error(
                        title: _error!,
                        action: ShadButton.ghost(
                          onPressed: () {
                            setState(() {
                              _error = null;
                              _loading = true;
                            });
                            unawaited(_load());
                          },
                          child: Text(l.retry),
                        ),
                      ),
                    if (isTelevision && _voiceSupported)
                      SettingsSection(
                        children: [
                          SettingsRow(
                            key: const ValueKey('add-video-voice'),
                            title: l.sourceVoiceFill,
                            description: l.sourceVoiceFillHint,
                            icon: AppIcons.mic,
                            onTap: _busy ? null : _fillByVoice,
                          ),
                        ],
                      ),
                    if (isTelevision && _voiceDraft != null)
                      Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.md),
                        child: AppAlert(
                          key: const ValueKey('source-voice-choose-type'),
                          title: l.sourceVoiceChooseType,
                        ),
                      ),
                    if (widget.sources.pendingDiscoveredSources.isNotEmpty)
                      SettingsSection(
                        title: l.connectorSources,
                        children: [
                          for (final source
                              in widget.sources.pendingDiscoveredSources)
                            SettingsRow(
                              title: source.name,
                              description: source.connectorName,
                              leading: SourceKindIcon(source.kind!),
                              chevron: true,
                              onTap: _busy || !source.enabled
                                  ? null
                                  : () async {
                                      setState(() => _busy = true);
                                      final added = await setupConnectorSource(
                                        context,
                                        widget.sources,
                                        source,
                                        library: widget.library,
                                      );
                                      if (!context.mounted) return;
                                      if (added) {
                                        Navigator.pop(context, true);
                                      } else {
                                        setState(() => _busy = false);
                                      }
                                    },
                            ),
                        ],
                      ),
                    if (widget.library != null &&
                        widget.sources.visibleConfigs.any((c) => c.enabled))
                      SettingsSection(
                        title: l.homeSavedConnections,
                        children: [
                          for (final config
                              in widget.sources.visibleConfigs.where(
                                (c) => c.enabled,
                              ))
                            SettingsRow(
                              snapshotPage: 'scan-scope',
                              title: config.displayName,
                              leading: SourceKindIcon(config.kind),
                              control: Text(l.chooseFolder),
                              chevron: true,
                              onTap: _busy ? null : () => _existing(config.id),
                            ),
                        ],
                      ),
                    for (final group in _SourceProtocolGroup.values)
                      if (group.kinds.any(_offered))
                        SettingsSection(
                          key: ValueKey('source-category-${group.name}'),
                          title: group.title(l),
                          children: [
                            for (final kind in group.kinds.where(_offered))
                              _trackFocus(
                                kind,
                                SettingsRow(
                                  key: ValueKey('add-video-${kind.name}'),
                                  snapshotPage: 'add-source-${kind.name}',
                                  title: _kindLabel(l, kind),
                                  description: _byPhone(kind)
                                      ? l.cloudPhoneSignInHint
                                      : widget.canSignIn(kind)
                                      ? null
                                      : CloudOAuth.unavailableMessage(kind),
                                  leading: SourceKindIcon(kind),
                                  chevron: _canSignIn(kind),
                                  onTap: _busy || !_canSignIn(kind)
                                      ? null
                                      : () => _selectKind(kind),
                                ),
                              ),
                          ],
                        ),
                  ],
                ),
              ),
            ),
    );
  }
}

class _FocusTrackedRow extends StatelessWidget with SettingsRowContent {
  const _FocusTrackedRow({required this.onFocused, required this.child});
  final VoidCallback onFocused;
  final Widget child;

  @override
  Widget build(BuildContext context) => Focus(
    canRequestFocus: false,
    skipTraversal: true,
    onFocusChange: (focused) {
      if (focused) onFocused();
    },
    child: child,
  );
}

enum _SourceProtocolGroup {
  local([SourceKind.local]),
  mediaServer([
    SourceKind.jellyfin,
    SourceKind.plex,
    SourceKind.emby,
    SourceKind.dlna,
  ]),
  network([SourceKind.smb, SourceKind.ftp, SourceKind.sftp, SourceKind.webdav]),
  cloud([
    SourceKind.googledrive,
    SourceKind.onedrive,
    SourceKind.dropbox,
    SourceKind.s3,
  ]);

  const _SourceProtocolGroup(this.kinds);

  final List<SourceKind> kinds;

  String title(AppLocalizations l) => switch (this) {
    local => l.sourceCategoryLocal,
    mediaServer => l.sourceCategoryMediaServer,
    network => l.catLocationNetwork,
    cloud => l.sourceCategoryCloud,
  };
}
