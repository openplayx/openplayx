import 'dart:async';
import 'dart:convert';

import 'package:file_selector/file_selector.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../capabilities/diagnostics/system_health.dart';
import '../../capabilities/sources/source_manager.dart';
import '../../core/app_platform.dart';
import '../../core/capabilities/source_capability.dart';
import '../../data/configuration/source_credential_broker.dart';
import '../../l10n/generated/app_localizations.dart';
import '../shared/adaptive/app_page.dart';
import '../shared/adaptive/snapshot_navigation.dart';
import '../shared/components/feedback/app_feedback.dart';
import '../shared/components/settings/settings_section.dart';
import '../sources/source_presentation.dart';
import 'user_feedback.dart';
import '../shared/components/forms/text_context_menu.dart';

class DiagnosticsPage extends StatefulWidget {
  const DiagnosticsPage({
    super.key,
    required this.health,
    this.destination,
    this.externalServiceDestination,
    this.playbackFailure,
    this.resource,
    this.compatibilityTried = false,
    this.protectedMedia = false,
    this.canRetryPlayback = true,
  });

  final SystemHealth health;
  final WidgetBuilder? Function(HealthArea)? destination;
  final WidgetBuilder? Function(ExternalServiceHealthItem)?
  externalServiceDestination;
  final HealthEvidence? playbackFailure;
  final ResourceRef? resource;
  final bool compatibilityTried, protectedMedia, canRetryPlayback;

  @override
  State<DiagnosticsPage> createState() => _DiagnosticsPageState();
}

class _DiagnosticsPageState extends State<DiagnosticsPage> {
  late final _health = widget.health;
  Map<HealthArea, HealthReading> _readings = const {};
  HealthReading? _sourceProbe, _mediaReading;
  bool _checkingMedia = false;
  String? _sourceId;
  DateTime? _lastChecked;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    unawaited(_refresh());
    if (widget.resource != null) unawaited(_checkMedia());
  }

  Future<void> _checkMedia() async {
    final resource = widget.resource;
    if (resource == null || _checkingMedia) return;
    setState(() => _checkingMedia = true);
    final result = await _health.checkMedia(
      resource,
      compatibilityTried: widget.compatibilityTried,
      protectedMedia: widget.protectedMedia,
    );
    if (!mounted) return;
    setState(() {
      _mediaReading = result;
      _checkingMedia = false;
    });
  }

  Future<void> _refresh({bool manual = false}) async {
    if (_busy) return;
    setState(() => _busy = true);
    final results = await _health.check(refreshRemote: manual);
    if (!mounted) return;
    setState(() {
      _readings = results;
      _lastChecked = DateTime.now();
      _busy = false;
    });
  }

  Future<void> _openArea(HealthArea area) async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => _HealthDetailPage(
          health: _health,
          area: area,
          initial: _readings[area]!,
          sourceId: widget.resource?.instanceId,
          destination: widget.destination?.call(area),
          externalServiceDestination: widget.externalServiceDestination,
          onReading: (reading) {
            if (mounted) {
              setState(() => _readings = {..._readings, area: reading});
            }
          },
          onSourceProbe: (id, reading) {
            if (mounted) {
              setState(() {
                _sourceId = id;
                _sourceProbe = reading;
              });
            }
          },
        ),
      ),
    );
  }

  void _openReport() {
    final visible = _health.sources?.visibleConfigs.any(
      (source) => source.id == _sourceId,
    );
    Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => _DiagnosticReportPage(
          readings: _readings,
          playbackFailure: widget.playbackFailure,
          mediaReading: _mediaReading,
          sourceProbe: visible == true ? _sourceProbe : null,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = ShadTheme.of(context);
    final healthyCount = _readings.values
        .where((reading) => reading.status == HealthStatus.healthy)
        .length;
    final issues = _readings.values
        .where((reading) => reading.status.hasIssue)
        .length;
    final unknownCount = _readings.values
        .where((reading) => reading.status == HealthStatus.unknown)
        .length;
    final unconfiguredCount = _readings.values
        .where((reading) => reading.status == HealthStatus.unconfigured)
        .length;
    final hasOtherStates = unknownCount > 0 || unconfiguredCount > 0;
    final summaryText = _busy
        ? l.diagChecking
        : issues > 0
        ? l.diagIssues(issues)
        : hasOtherStates
        ? (healthyCount > 0 ? l.diagHealthyWithOthers : l.diagNoCheckedItems)
        : healthyCount > 0
        ? l.diagNoIssues
        : l.diagNoVerifiedIssues;
    final failure = widget.playbackFailure;
    return AppPage(
      title: Text(l.diagTitle),
      pageContext: const PageContextData(pageType: 'settings_diagnostics'),
      body: SettingsListView(
        children: [
          SettingsSection(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l.diagHealth, style: theme.textTheme.h4),
                  const SizedBox(height: 8),
                  Semantics(
                    liveRegion: true,
                    child: Text(
                      summaryText,
                      key: const ValueKey('diagnostics-overview-summary'),
                      style: theme.textTheme.p,
                    ),
                  ),
                  if (_readings.isNotEmpty && !_busy) ...[
                    const SizedBox(height: 8),
                    Wrap(
                      key: const ValueKey('diagnostics-status-counts'),
                      spacing: 12,
                      runSpacing: 6,
                      children: [
                        _SummaryCountBadge(
                          status: HealthStatus.healthy,
                          label: l.diagCountHealthy(healthyCount),
                        ),
                        _SummaryCountBadge(
                          status: HealthStatus.unavailable,
                          label: l.diagCountIssues(issues),
                        ),
                        _SummaryCountBadge(
                          status: HealthStatus.unknown,
                          label: l.diagCountUnknown(unknownCount),
                        ),
                        _SummaryCountBadge(
                          status: HealthStatus.unconfigured,
                          label: l.diagCountUnconfigured(unconfiguredCount),
                        ),
                      ],
                    ),
                  ],
                  if (_lastChecked case final time?) ...[
                    const SizedBox(height: 4),
                    Text(
                      l.diagLastChecked(_time(context, time)),
                      style: theme.textTheme.muted,
                    ),
                  ],
                  const SizedBox(height: 12),
                  ShadButton.outline(
                    key: const ValueKey('diagnostics-refresh'),
                    leading: const Icon(Icons.refresh, size: 18),
                    onPressed: _busy ? null : () => _refresh(manual: true),
                    child: Text(l.refresh),
                  ),
                  if (_busy) const LinearProgressIndicator(),
                ],
              ),
            ],
          ),
          if (failure != null)
            SettingsSection(
              title: l.diagPlaybackIssue,
              children: [
                SettingsRow(title: _evidence(l, failure)),
                if (_mediaReading case final reading?) ...[
                  for (final check in reading.checks.entries)
                    SettingsRow(
                      title: _mediaLabel(l, check.key),
                      description: _evidence(l, check.value),
                      control: _StatusLabel(check.value.status),
                      stacked: true,
                    ),
                  if (reading.codecs.isNotEmpty)
                    SettingsRow(
                      title: l.diagCodecs,
                      description: reading.codecs.join(', '),
                    ),
                  if (reading.checks.isEmpty)
                    SettingsRow(title: _evidence(l, reading.evidence)),
                ],
                if (widget.resource != null)
                  SettingsRow(
                    key: const ValueKey('diagnostics-recheck-media'),
                    title: _checkingMedia ? l.diagChecking : l.diagRecheckMedia,
                    icon: Icons.refresh,
                    onTap: _checkingMedia ? null : _checkMedia,
                  ),
                if (_readings.isNotEmpty)
                  SettingsRow(
                    title: l.diagSources,
                    icon: Icons.folder_outlined,
                    onTap: () => _openArea(HealthArea.sources),
                    chevron: true,
                  ),
                if (widget.canRetryPlayback)
                  SettingsRow(
                    title: l.diagRetryPlayback,
                    icon: Icons.replay,
                    onTap: () => Navigator.of(context).pop(true),
                  ),
              ],
            ),
          if (_readings.isNotEmpty) ...[
            SettingsSection(
              children: [
                for (final area in HealthArea.values)
                  SettingsRow(
                    key: ValueKey('diagnostics-${area.name}'),
                    snapshotPage: 'diagnostics-${area.name}',
                    title: _areaLabel(l, area),
                    icon: _areaIcon(area),
                    control: _StatusLabel(_readings[area]!.status),
                    chevron: true,
                    onTap: () => _openArea(area),
                  ),
              ],
            ),
            SettingsSection(
              children: [
                SettingsRow(
                  key: const ValueKey('diagnostics-report'),
                  snapshotPage: 'diagnostics-report',
                  icon: Icons.description_outlined,
                  title: l.diagReport,
                  description: l.diagReportHint,
                  chevron: true,
                  onTap: _openReport,
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _HealthDetailPage extends StatefulWidget {
  const _HealthDetailPage({
    required this.health,
    required this.area,
    required this.initial,
    required this.onReading,
    required this.onSourceProbe,
    this.sourceId,
    this.destination,
    this.externalServiceDestination,
  });
  final SystemHealth health;
  final HealthArea area;
  final HealthReading initial;
  final String? sourceId;
  final WidgetBuilder? destination;
  final WidgetBuilder? Function(ExternalServiceHealthItem)?
  externalServiceDestination;
  final ValueChanged<HealthReading> onReading;
  final void Function(String, HealthReading) onSourceProbe;

  @override
  State<_HealthDetailPage> createState() => _HealthDetailPageState();
}

class _HealthDetailPageState extends State<_HealthDetailPage> {
  final _technicalAnchor = GlobalKey();
  late HealthReading _reading = widget.initial;
  final _probes = <String, HealthReading>{};
  bool _busy = false;
  bool _technical = false;
  String? _checkingSourceId;
  int _batchCompleted = 0;
  int _batchTotal = 0;
  ({int healthy, int issues, DateTime checkedAt})? _batchSummary;
  bool _snapshotVerifiedActive = false;
  Map<String, HealthReading>? _snapshotPrevProbes;
  ({int healthy, int issues, DateTime checkedAt})? _snapshotPrevBatchSummary;

  @override
  void initState() {
    super.initState();
    final sources = widget.health.sources;
    if (widget.area == HealthArea.sources && sources != null) {
      for (final source in sources.visibleConfigs) {
        final previous = widget.health.lastSourceProbe(source);
        if (previous != null) _probes[source.id] = previous;
      }
    }
  }

  Future<void> _check({
    String? source,
    bool retrySync = false,
    bool probeRemote = true,
  }) async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _checkingSourceId = source;
    });
    final health = widget.health;
    final area = widget.area;
    final probe = source == null ? null : await health.checkSource(source);
    final reading = retrySync
        ? await health.retrySync()
        : await health.read(area, refreshRemote: source == null && probeRemote);
    if (!mounted) return;
    setState(() {
      _reading = reading;
      if (source != null && probe != null) _probes[source] = probe;
      _checkingSourceId = null;
      _busy = false;
    });
    widget.onReading(reading);
    if (source != null && probe != null) widget.onSourceProbe(source, probe);
  }

  /// Verifies all checkable configured sources sequentially because
  /// [SystemHealth.checkSource] does not permit concurrent source probes.
  Future<void> _checkAllSources(List<String> sourceIds) async {
    if (_busy || sourceIds.isEmpty) return;
    setState(() {
      _busy = true;
      _batchCompleted = 0;
      _batchTotal = sourceIds.length;
    });
    final health = widget.health;
    var healthy = 0;
    var issues = 0;
    for (final id in sourceIds) {
      if (!mounted) return;
      setState(() => _checkingSourceId = id);
      final probe = await health.checkSource(id);
      if (!mounted) return;
      if (probe.status == HealthStatus.healthy) {
        healthy++;
      } else if (probe.status.hasIssue) {
        issues++;
      }
      setState(() {
        _probes[id] = probe;
        _batchCompleted++;
      });
      widget.onSourceProbe(id, probe);
    }
    final reading = await health.read(HealthArea.sources, refreshRemote: false);
    if (!mounted) return;
    setState(() {
      _reading = reading;
      _batchSummary = (
        healthy: healthy,
        issues: issues,
        checkedAt: DateTime.now(),
      );
      _checkingSourceId = null;
      _batchTotal = 0;
      _batchCompleted = 0;
      _busy = false;
    });
    widget.onReading(reading);
  }

  void _openSourcesVerifiedPreview(List<String> checkableIds) {
    _snapshotPrevProbes = Map<String, HealthReading>.of(_probes);
    _snapshotPrevBatchSummary = _batchSummary;
    var healthy = 0;
    var issues = 0;
    setState(() {
      _probes.clear();
      for (var idx = 0; idx < checkableIds.length; idx++) {
        final id = checkableIds[idx];
        final isIssue =
            checkableIds.length > 1 && idx == checkableIds.length - 1;
        final probe = isIssue
            ? HealthReading(
                HealthStatus.unavailable,
                HealthEvidence.accessDenied,
              )
            : HealthReading(
                HealthStatus.healthy,
                HealthEvidence.folderReachable,
              );
        _probes[id] = probe;
        if (isIssue) {
          issues++;
        } else {
          healthy++;
        }
      }
      _batchSummary = (
        healthy: healthy,
        issues: issues,
        checkedAt: DateTime.now(),
      );
      _snapshotVerifiedActive = true;
    });
  }

  void _closeSourcesVerifiedPreview() {
    if (!_snapshotVerifiedActive) return;
    setState(() {
      _probes
        ..clear()
        ..addAll(_snapshotPrevProbes ?? const {});
      _batchSummary = _snapshotPrevBatchSummary;
      _snapshotPrevProbes = null;
      _snapshotPrevBatchSummary = null;
      _snapshotVerifiedActive = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final area = widget.area;
    final sources = widget.health.sources;
    final active =
        sources?.visibleConfigs.where((source) => source.enabled).toList() ??
        [];
    final ordered = [
      ...active.where((source) => source.id == widget.sourceId),
      ...active.where((source) => source.id != widget.sourceId),
    ];
    final destination = widget.destination;
    final space = widget.health.space;
    final canRetrySync =
        area == HealthArea.sync &&
        space?.enabled == true &&
        space?.spaceKeyMissing == false;
    final technicalPage = 'diagnostics-${area.name}-technical';
    return AppPage(
      title: Text(_areaLabel(l, area)),
      pageContext: const PageContextData(pageType: 'diagnostic_check'),
      body: SettingsListView(
        children: [
          SettingsSection(
            children: [
              SettingsRow(
                title: _evidence(l, _reading.evidence),
                description: l.diagLastChecked(
                  _time(context, _reading.checkedAt),
                ),
                control: _StatusLabel(_reading.status),
                stacked: true,
              ),
              if (_reading.configured case final count?)
                SettingsRow(title: l.diagConfiguredCount(count)),
              if (_reading.affected case final count? when count > 0)
                SettingsRow(title: l.diagIssues(count)),
              if (_reading.pending case final count?)
                SettingsRow(title: l.diagPending(count)),
              if (_reading.observedAt case final time?)
                SettingsRow(
                  title: area == HealthArea.sync
                      ? l.diagLastSync(_time(context, time))
                      : l.diagLastObserved(_time(context, time)),
                ),
              if (_reading.availableBytes case final bytes?)
                SettingsRow(title: l.diagDisk(_gb(context, bytes))),
              if (_reading.remainingBytes case final bytes?)
                SettingsRow(title: l.diagQuota(_gb(context, bytes))),
            ],
          ),
          if (area == HealthArea.sources && ordered.isNotEmpty) ...[
            Builder(
              builder: (context) {
                final checkableIds = [
                  for (final source in ordered)
                    if (widget.health.canCheckSource(source)) source.id,
                ];
                final summary = _batchSummary;
                final section = SettingsSection(
                  title: l.diagSources,
                  footer: l.diagSourceHint,
                  children: [
                    if (checkableIds.length > 1)
                      SettingsRow(
                        key: const ValueKey('diagnostics-verify-all-sources'),
                        icon: Icons.fact_check_outlined,
                        title: _batchTotal > 0
                            ? l.diagVerifyingSourcesProgress(
                                _batchCompleted,
                                _batchTotal,
                              )
                            : l.diagVerifyAllSources,
                        description: _batchTotal == 0 && summary != null
                            ? l.diagBatchVerifySummary(
                                summary.healthy,
                                summary.issues,
                              )
                            : null,
                        onTap: _busy
                            ? null
                            : () => _checkAllSources(checkableIds),
                      ),
                    for (final source in ordered)
                      Builder(
                        builder: (context) {
                          final probe = _probes[source.id];
                          final checkingThis = _checkingSourceId == source.id;
                          final canCheck = widget.health.canCheckSource(source);
                          final HealthStatus rowStatus;
                          final String description;
                          if (probe != null) {
                            rowStatus = probe.status;
                            description =
                                '${_evidence(l, probe.evidence)} · ${_time(context, probe.checkedAt)}';
                          } else {
                            SourceAuthorization? credential;
                            try {
                              credential = sources!
                                  .credentialStatus(source.id)
                                  .authorization;
                            } catch (_) {
                              credential = null;
                            }
                            final appStatus = sources!.applicationStatus(
                              source.id,
                            );
                            if (credential != null &&
                                const {
                                  SourceAuthorization.missing,
                                  SourceAuthorization.expired,
                                  SourceAuthorization.rejected,
                                }.contains(credential)) {
                              rowStatus = HealthStatus.unavailable;
                              description = SourcePresentation.credential(
                                l,
                                credential,
                              );
                            } else if (appStatus ==
                                SourceApplicationStatus.ready) {
                              rowStatus = HealthStatus.healthy;
                              description = l.diagSourceLastOk;
                            } else if (appStatus ==
                                SourceApplicationStatus.failed) {
                              rowStatus = HealthStatus.attention;
                              description = l.diagSourceLastFailed;
                            } else {
                              rowStatus = HealthStatus.unknown;
                              description = canCheck
                                  ? l.diagSourceNotVerified
                                  : l.diagSourceNotVerifiedRemote;
                            }
                          }
                          return SettingsRow(
                            key: ValueKey('diagnostics-source-${source.id}'),
                            title: source.displayName,
                            description: description,
                            control: Wrap(
                              spacing: 8,
                              runSpacing: 6,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                _StatusLabel(rowStatus),
                                if (canCheck)
                                  ShadButton.outline(
                                    key: ValueKey(
                                      'diagnostics-verify-source-${source.id}',
                                    ),
                                    onPressed: _busy
                                        ? null
                                        : () => _check(source: source.id),
                                    child: Text(
                                      checkingThis
                                          ? l.diagChecking
                                          : l.diagCheckFolder,
                                    ),
                                  ),
                              ],
                            ),
                            stacked: true,
                          );
                        },
                      ),
                  ],
                );
                if (!snapshotTourRequested || checkableIds.isEmpty) {
                  return section;
                }
                return SnapshotPageLink(
                  id: 'diagnostics-sources-verified',
                  state: SnapshotState.expanded,
                  open: _snapshotVerifiedActive || _busy
                      ? null
                      : () => _openSourcesVerifiedPreview(checkableIds),
                  child: SnapshotPageContent(
                    id: 'diagnostics-sources-verified',
                    active: _snapshotVerifiedActive,
                    close: _closeSourcesVerifiedPreview,
                    child: section,
                  ),
                );
              },
            ),
          ],
          if (area == HealthArea.external && _reading.services.isNotEmpty)
            SettingsSection(
              title: l.diagExternalServices,
              children: [
                for (final service in _reading.services)
                  Builder(
                    builder: (context) {
                      final dest = widget.externalServiceDestination?.call(
                        service,
                      );
                      return SettingsRow(
                        key: ValueKey('diagnostics-external-${service.id}'),
                        title: service.name,
                        description: _evidence(l, service.evidence),
                        control: _StatusLabel(service.status),
                        chevron: dest != null,
                        stacked: true,
                        onTap: dest == null
                            ? null
                            : () async {
                                await Navigator.of(
                                  context,
                                ).push<void>(MaterialPageRoute(builder: dest));
                                if (mounted) {
                                  unawaited(_check(probeRemote: false));
                                }
                              },
                      );
                    },
                  ),
              ],
            ),
          SettingsSection(
            children: [
              SettingsRow(
                icon: Icons.refresh,
                title: _busy ? l.diagChecking : l.refresh,
                onTap: _busy ? null : () => _check(),
              ),
              if (canRetrySync)
                SettingsRow(
                  icon: Icons.sync,
                  title: l.diagRetrySync,
                  onTap: _busy || space!.busy
                      ? null
                      : () => _check(retrySync: true),
                ),
              if (destination != null)
                SettingsRow(
                  icon: Icons.settings_outlined,
                  title: l.diagOpenSettings,
                  chevron: true,
                  onTap: () async {
                    await Navigator.of(context)
                        .push<void>(MaterialPageRoute(builder: destination));
                    if (mounted) unawaited(_check(probeRemote: false));
                  },
                ),
              SettingsRow(
                icon: Icons.data_object,
                title: l.diagTechnical,
                snapshotPage: technicalPage,
                snapshotState: SnapshotState.expanded,
                control: Icon(
                  _technical ? Icons.expand_less : Icons.expand_more,
                ),
                onTap: () {
                  setState(() => _technical = !_technical);
                  if (_technical) _revealSnapshotPreview(_technicalAnchor);
                },
              ),
              if (_technical)
                SnapshotPageContent(
                  key: _technicalAnchor,
                  id: technicalPage,
                  close: () => setState(() => _technical = false),
                  child: SelectableText(
                    contextMenuBuilder: buildTextContextMenu,
                    const JsonEncoder.withIndent('  ')
                        .convert(_reading.toJson()),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DiagnosticReportPage extends StatefulWidget {
  const _DiagnosticReportPage({
    required this.readings,
    this.playbackFailure,
    this.sourceProbe,
    this.mediaReading,
  });
  final Map<HealthArea, HealthReading> readings;
  final HealthEvidence? playbackFailure;
  final HealthReading? sourceProbe, mediaReading;

  @override
  State<_DiagnosticReportPage> createState() => _DiagnosticReportPageState();
}

class _DiagnosticReportPageState extends State<_DiagnosticReportPage> {
  static const _previewPage = 'diagnostics-report-preview';
  final _previewAnchor = GlobalKey();
  DiagnosticEnvironment? _environment;
  bool _includeEnvironment = true;
  bool _preview = false;
  bool _busy = false;

  String get _report => encodeHealthReport(
    widget.readings,
    environment: _includeEnvironment ? _environment : null,
    playbackFailure: widget.playbackFailure,
    sourceProbe: widget.sourceProbe,
    mediaReading: widget.mediaReading,
  );

  @override
  void initState() {
    super.initState();
    unawaited(
      DiagnosticEnvironment.read().then((environment) {
        if (mounted) setState(() => _environment = environment);
      }),
    );
  }

  String? _contextSummary(AppLocalizations l) {
    final parts = <String>[];
    if (widget.playbackFailure case final failure?) {
      parts.add('${l.diagPlaybackIssue}: ${_evidence(l, failure)}');
    }
    final issues = [
      for (final entry in widget.readings.entries)
        if (entry.value.status.hasIssue)
          '${_areaLabel(l, entry.key)}: ${_evidence(l, entry.value.evidence)}',
    ];
    if (issues.isNotEmpty) {
      parts.add(issues.join(' · '));
    }
    if (widget.sourceProbe case final probe? when probe.status.hasIssue) {
      parts.add('${l.diagSources}: ${_evidence(l, probe.evidence)}');
    }
    if (parts.isEmpty) return null;
    return parts.join('\n');
  }

  Future<void> _copy() async {
    final l = AppLocalizations.of(context);
    try {
      await Clipboard.setData(ClipboardData(text: _report));
      if (mounted) showAppToast(context, l.plgDiagnosticsCopied);
    } catch (_) {
      if (mounted) {
        showAppToast(context, l.diagExportFailed, kind: FeedbackKind.error);
      }
    }
  }

  Future<void> _save() async {
    final l = AppLocalizations.of(context);
    final report = _report;
    setState(() => _busy = true);
    try {
      final location = await getSaveLocation(
        suggestedName: 'openplayx-diagnostics.json',
      );
      if (location == null) return;
      await XFile.fromData(
        utf8.encode(report),
        mimeType: 'application/json',
      ).saveTo(location.path);
    } catch (_) {
      if (mounted) {
        showAppToast(context, l.diagExportFailed, kind: FeedbackKind.error);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final desktopExport = const {
      'macos',
      'linux',
      'windows',
    }.contains(AppPlatform.operatingSystem);
    return AppPage(
      title: Text(l.diagReport),
      pageContext: const PageContextData(pageType: 'diagnostic_report'),
      body: SettingsListView(
        children: [
          SettingsSection(
            footer: l.diagPrivacy,
            children: [
              SettingsRow(
                title: l.diagEnvironment,
                control: Semantics(
                  label: l.diagEnvironment,
                  child: ShadSwitch(
                    value: _includeEnvironment,
                    onChanged: (value) =>
                        setState(() => _includeEnvironment = value),
                  ),
                ),
              ),
              SettingsRow(
                key: const ValueKey('diagnostics-preview-report'),
                title: l.diagReportPreview,
                snapshotPage: _previewPage,
                snapshotState: SnapshotState.expanded,
                control: Icon(_preview ? Icons.expand_less : Icons.expand_more),
                onTap: () {
                  setState(() => _preview = !_preview);
                  if (_preview) _revealSnapshotPreview(_previewAnchor);
                },
              ),
              if (_preview)
                SnapshotPageContent(
                  key: _previewAnchor,
                  id: _previewPage,
                  close: () => setState(() => _preview = false),
                  child: SelectableText(
                    contextMenuBuilder: buildTextContextMenu,
                    _report,
                    style: Theme.of(context).textTheme.bodySmall
                        ?.copyWith(fontFamily: 'monospace'),
                  ),
                ),
              SettingsRow(
                icon: Icons.copy_outlined,
                title: l.plgCopyDiagnostics,
                onTap: _busy ? null : _copy,
              ),
              if (desktopExport)
                SettingsRow(
                  icon: Icons.download_outlined,
                  title: l.diagSaveReport,
                  onTap: _busy ? null : _save,
                ),
            ],
          ),
          if (Sentry.isEnabled)
            SettingsSection(
              title: l.userFeedback,
              footer: l.diagFeedbackPrivacy,
              children: [
                UserFeedbackForm(
                  diagnosticContext: _contextSummary(l),
                  diagnosticReportBuilder: () => _report,
                  onAttachChanged: (value) {
                    if (value && !_preview) {
                      setState(() => _preview = true);
                    }
                  },
                ),
              ],
            ),
        ],
      ),
    );
  }
}

void _revealSnapshotPreview(GlobalKey anchor) {
  if (!snapshotTourRequested) return;
  WidgetsBinding.instance.addPostFrameCallback((_) {
    if (anchor.currentContext case final context?) {
      unawaited(Scrollable.ensureVisible(context));
    }
  });
}

String _time(BuildContext context, DateTime time) =>
    DateFormat.yMMMd(Localizations.localeOf(context).toLanguageTag())
        .add_jm()
        .format(time.toLocal());

String _gb(BuildContext context, int bytes) => NumberFormat(
  '0.##',
  Localizations.localeOf(context).toLanguageTag(),
).format(bytes / 1e9);

String _areaLabel(AppLocalizations l, HealthArea area) => switch (area) {
  HealthArea.sources => l.diagSources,
  HealthArea.sync => l.diagSync,
  HealthArea.connector => 'Connector',
  HealthArea.relay => 'Relay',
  HealthArea.subscription => l.billingTitle,
  HealthArea.playback => l.diagPlayerStorage,
  HealthArea.external => l.diagExternal,
};

IconData _areaIcon(HealthArea area) => switch (area) {
  HealthArea.sources => Icons.folder_outlined,
  HealthArea.sync => Icons.sync,
  HealthArea.connector => Icons.dns_outlined,
  HealthArea.relay => Icons.route_outlined,
  HealthArea.subscription => Icons.receipt_long_outlined,
  HealthArea.playback => Icons.play_circle_outline,
  HealthArea.external => Icons.extension_outlined,
};

String _mediaLabel(AppLocalizations l, MediaCheck check) => switch (check) {
  MediaCheck.file => l.diagMediaAccess,
  MediaCheck.directPath => l.diagDirectPath,
  MediaCheck.relayPath => l.diagRelayPath,
  MediaCheck.decoder => l.diagDecoder,
};

String _evidence(AppLocalizations l, HealthEvidence value) => switch (value) {
  HealthEvidence.none => l.diagUnconfigured,
  HealthEvidence.recorded => l.diagRecorded,
  HealthEvidence.unchecked => l.diagUnchecked,
  HealthEvidence.timedOut => l.diagTimeout,
  HealthEvidence.checkFailed => l.diagCheckFailed,
  HealthEvidence.accessDenied => l.diagAccessDenied,
  HealthEvidence.fileMissing => l.diagFileMissing,
  HealthEvidence.noRoute => l.diagNoRoute,
  HealthEvidence.quotaExhausted => l.usageExhausted,
  HealthEvidence.pendingSync => l.diagSyncPending,
  HealthEvidence.syncFailed => l.diagSyncFailed,
  HealthEvidence.spaceKeyMissing => l.diagSpaceKey,
  HealthEvidence.profileUnavailable => l.diagProfile,
  HealthEvidence.routeConfigured => l.diagRelayConfigured,
  HealthEvidence.connectorReported => l.diagConnectorReported,
  HealthEvidence.paymentIssue => l.diagPaymentIssue,
  HealthEvidence.storageLow => l.diagLowDisk,
  HealthEvidence.storageUnknown => l.diagUnknownDisk,
  HealthEvidence.engineUnsupported => l.diagUnsupportedPlayer,
  HealthEvidence.folderReachable => l.diagFolderReachable,
  HealthEvidence.fileReachable => l.diagFileReachable,
  HealthEvidence.directReachable => l.diagDirectReachable,
  HealthEvidence.directUnavailable => l.diagDirectUnavailable,
  HealthEvidence.relayEntryReachable => l.diagRelayEntryReachable,
  HealthEvidence.relayEntryUnavailable => l.diagRelayEntryUnavailable,
  HealthEvidence.connectorRecent => l.diagConnectorRecent,
  HealthEvidence.connectorStale => l.diagConnectorStale,
  HealthEvidence.syncConflict => l.diagSyncConflict,
  HealthEvidence.codecUnverified => l.diagCodecUnverified,
  HealthEvidence.codecIdentified => l.diagCodecIdentified,
  HealthEvidence.compatibilityTried => l.diagCompatibilityTried,
  HealthEvidence.protectedMedia => l.diagProtectedMedia,
  HealthEvidence.externalVerified => l.diagExternalVerified,
  HealthEvidence.externalIncompatible => l.diagExternalIncompatible,
  HealthEvidence.networkUnavailable => l.diagNetworkUnavailable,
};

class _SummaryCountBadge extends StatelessWidget {
  const _SummaryCountBadge({required this.status, required this.label});
  final HealthStatus status;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final colors = theme.colorScheme;
    final (icon, color) = switch (status) {
      HealthStatus.healthy => (Icons.check_circle_outline, colors.primary),
      HealthStatus.attention => (Icons.info_outline, colors.foreground),
      HealthStatus.unavailable => (Icons.error_outline, colors.destructive),
      HealthStatus.unconfigured => (
        Icons.remove_circle_outline,
        colors.mutedForeground,
      ),
      HealthStatus.unknown => (Icons.help_outline, colors.mutedForeground),
    };
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: color),
        const SizedBox(width: 4),
        Text(label, style: theme.textTheme.small.copyWith(color: color)),
      ],
    );
  }
}

class _StatusLabel extends StatelessWidget {
  const _StatusLabel(this.status);
  final HealthStatus status;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = ShadTheme.of(context);
    final colors = theme.colorScheme;
    final (label, icon, color) = switch (status) {
      HealthStatus.healthy => (
        l.diagHealthy,
        Icons.check_circle_outline,
        colors.primary,
      ),
      HealthStatus.attention => (
        l.diagAttention,
        Icons.info_outline,
        colors.foreground,
      ),
      HealthStatus.unavailable => (
        l.diagUnavailable,
        Icons.error_outline,
        colors.destructive,
      ),
      HealthStatus.unconfigured => (
        l.diagUnconfigured,
        Icons.remove_circle_outline,
        colors.mutedForeground,
      ),
      HealthStatus.unknown => (
        l.diagUnknown,
        Icons.help_outline,
        colors.mutedForeground,
      ),
    };
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: 4),
        Flexible(
          child: Text(
            label,
            style: theme.textTheme.small.copyWith(color: color),
          ),
        ),
      ],
    );
  }
}
