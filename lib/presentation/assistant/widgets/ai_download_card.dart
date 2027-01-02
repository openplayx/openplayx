import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../../assistant/plugins/external/remote_downloads.dart';
import '../../../assistant/plugins/tools/tool_registry.dart';
import '../../../core/format/byte_size.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../library/media_tiles.dart';
import '../../shared/adaptive/app_experience.dart';
import '../../shared/components/external_link.dart';
import '../../shared/components/feedback/app_feedback.dart';
import '../../shared/components/settings/settings_adaptive.dart';
import '../../shared/foundations/icons/app_icons.dart';
import '../../shared/foundations/tokens/app_metrics.dart';
import '../../shared/foundations/tokens/app_semantic_colors.dart';
import '../state/ai_results.dart';
import 'ai_download_sheet.dart';
import 'ai_result_cards.dart' show AiResultActions;
import 'ai_result_parts.dart';

/// One download of a service: how far it is, and what can be done next. The
/// parent rebuilds it when [RemoteDownloads] changes.
class AiDownloadCard extends StatefulWidget {
  const AiDownloadCard({
    super.key,
    required this.item,
    required this.actions,
    this.focus = false,
  });

  final RemoteDownload item;
  final AiResultActions actions;

  /// Takes the focus of a remote when it appears.
  final bool focus;

  @override
  State<AiDownloadCard> createState() => _AiDownloadCardState();
}

class _AiDownloadCardState extends State<AiDownloadCard> {
  /// Stays on the first button, so a remote is on "play" when it is ready.
  final _first = FocusNode(debugLabel: 'download');
  bool _acting = false;
  RemoteDownload get _item => widget.item;
  RemoteDownloads get _downloads => widget.actions.downloads!;
  AiWebResult get _page => AiWebResult.ofDownload(_item);

  @override
  void initState() {
    super.initState();
    if (widget.focus) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _first.requestFocus();
      });
    }
  }

  @override
  void dispose() {
    _first.dispose();
    super.dispose();
  }

  Future<void> _act(Future<void> Function() action) async {
    if (_acting) return;
    setState(() => _acting = true);
    try {
      await action();
    } catch (error) {
      if (!mounted) return;
      final l = AppLocalizations.of(context);
      showAppToast(
        context,
        error is ToolFailure
            ? aiDownloadProblem(l, error.code, _page.platform)
            : l.actionFailedRetry,
        kind: FeedbackKind.error,
      );
    } finally {
      if (mounted) setState(() => _acting = false);
    }
  }

  Future<void> _open() => openExternalLink(
    context,
    _page.uri,
    title: AppLocalizations.of(context).aiViewOnPhone(_page.platform),
  );

  Future<void> _cancel() {
    if (!AppExperience.isTelevision(context)) {
      return _act(() => _downloads.cancel(_item));
    }
    // The remote is often still on this button, so one press is not enough.
    return showSettingsActionSheet(
      context,
      title: _page.title,
      actions: [
        SettingsSheetAction(
          AppLocalizations.of(context).aiDownloadCancel,
          () => unawaited(_act(() => _downloads.cancel(_item))),
        ),
      ],
    );
  }

  Widget _button(
    String name,
    String label,
    IconData? icon,
    Future<void> Function() onPressed, {
    bool first = false,
    bool primary = false,
  }) {
    final key = ValueKey('ai-task-$name');
    final focusNode = first ? _first : null;
    final leading = icon == null ? null : Icon(icon, size: 16);
    final text = Flexible(child: Text(label));
    void press() => unawaited(onPressed());
    return primary
        ? ShadButton(
            key: key,
            focusNode: focusNode,
            enabled: !_acting,
            leading: leading,
            onPressed: press,
            child: text,
          )
        : ShadButton.outline(
            key: key,
            focusNode: focusNode,
            enabled: !_acting,
            leading: leading,
            onPressed: press,
            child: text,
          );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context), theme = ShadTheme.of(context);
    final colors = theme.colorScheme, semantic = AppSemanticColors.of(context);
    final television = AppExperience.isTelevision(context);
    final item = _item, page = _page;
    final connected = _downloads.connected(item);
    final reports = _downloads.reports(item);
    final active = item.state.active;
    final file = item.file;
    final source = file == null
        ? null
        : widget.actions.sourceName(file.ref.instanceId);
    String size(int bytes) => formatBytes(bytes, locale: l.localeName);

    Future<void> again() => _act(() => _downloads.again(item));
    Widget open() => _button(
      'open',
      television ? l.aiViewOnPhone(page.platform) : l.aiViewOn(page.platform),
      television ? AppIcons.phone : LucideIcons.externalLink,
      _open,
      first: !connected,
    );

    late final IconData icon;
    late final String status;
    var tint = colors.mutedForeground;
    String? help;
    var buttons = <Widget>[];
    switch (item.state) {
      case RemoteDownloadState.queued when reports:
        (icon, status) = (AppIcons.waiting, l.aiDownloadQueued);
      case RemoteDownloadState.queued || RemoteDownloadState.running:
        icon = AppIcons.server;
        status = switch (item.fraction) {
          final value? => l.aiDownloadRunningPercent(
            NumberFormat.percentPattern(l.localeName).format(value),
          ),
          null => l.aiDownloadRunning,
        };
      case RemoteDownloadState.finishing:
        (icon, status) = (AppIcons.server, l.aiDownloadFinishing);
      case RemoteDownloadState.completed when file != null:
        (icon, status, tint) = (
          AppIcons.success,
          l.aiDownloadReady,
          semantic.success,
        );
        if (widget.actions.playEntry case final play?) {
          buttons = [
            _button(
              'play',
              l.play,
              AppIcons.play,
              () => _act(() => play(file)),
              first: true,
              primary: true,
            ),
          ];
        }
      case RemoteDownloadState.completed
          when item.search == RemoteFileSearch.missing:
        (icon, status, tint) = (
          AppIcons.unlink,
          l.aiDownloadMissing,
          semantic.warning,
        );
        help = television ? l.aiDownloadMissingTvHelp : l.aiDownloadMissingHelp;
        final add = television ? null : widget.actions.addSource;
        buttons = [
          if (add != null)
            _button(
              'add-source',
              l.aiDownloadAddSource,
              AppIcons.add,
              () => _act(add),
              first: true,
              primary: true,
            ),
          _button(
            'locate',
            l.aiDownloadSearchAgain,
            AppIcons.refresh,
            () => _act(() => _downloads.locate(item)),
            first: add == null,
          ),
          open(),
        ];
      case RemoteDownloadState.completed:
        (icon, status) = (AppIcons.search, l.aiDownloadSearching);
      case RemoteDownloadState.failed:
        final room = item.error == 'insufficient_space';
        (icon, status, tint) = (
          AppIcons.error,
          room ? l.aiDownloadNoSpace : l.aiDownloadFailed,
          colors.destructive,
        );
        help = room
            ? l.aiDownloadNoSpaceHelp
            : aiDownloadProblem(l, item.error, page.platform);
        final smaller = room ? item.smaller : null;
        buttons = [
          if (connected && smaller != null)
            _button(
              'smaller',
              l.aiDownloadUseQuality(smaller.id, size(smaller.bytes)),
              null,
              () => _act(() => _downloads.again(item, quality: smaller.id)),
              first: true,
              primary: true,
            ),
          if (connected && room)
            _button(
              'quality',
              l.aiDownloadOtherQuality,
              null,
              () => showAiDownloadSheet(
                context,
                page: page,
                downloads: _downloads,
                artwork: widget.actions.artwork,
                replace: item,
                onOpen: () => unawaited(_open()),
              ),
              first: smaller == null,
            )
          else if (connected)
            _button(
              'retry',
              l.retry,
              AppIcons.refresh,
              again,
              first: true,
              primary: true,
            ),
          open(),
        ];
      case RemoteDownloadState.cancelled || RemoteDownloadState.interrupted:
        final cancelled = item.state == RemoteDownloadState.cancelled;
        icon = cancelled ? AppIcons.remove : AppIcons.error;
        status = cancelled ? l.aiDownloadCancelled : l.aiDownloadInterrupted;
        help = cancelled
            ? l.aiDownloadCancelledHelp
            : l.aiDownloadInterruptedHelp;
        buttons = [
          if (connected)
            _button(
              'again',
              l.aiDownloadAgain,
              AppIcons.refresh,
              again,
              first: true,
              primary: !cancelled,
            ),
          open(),
        ];
    }
    if (active) {
      if (!connected) {
        help = l.aiDownloadServiceGone;
        buttons = [open()];
      } else if (item.unreachable) {
        help = l.aiDownloadUnreachable;
      }
      if (connected) {
        if (_downloads.canCancel(item)) {
          buttons = [
            _button('cancel', l.aiDownloadCancel, null, _cancel, first: true),
          ];
        } else {
          help ??= l.aiDownloadCannotCancel;
        }
      }
    }

    final done = item.done, total = item.total;
    final running = item.state == RemoteDownloadState.running && connected;
    final amount = !running || done == null
        ? null
        : total == null
        ? size(done)
        : '${size(done)} / ${size(total)}';
    final pace = !running || item.unreachable
        ? const <String>[]
        : [
            if ((item.speed ?? 0) > 0) '${size(item.speed!)}/s',
            if (item.secondsLeft case final seconds?)
              l.remainingTime(MediaTileInfo.clock(seconds * 1000)),
          ];
    final local = MaterialLocalizations.of(context);
    final facts = [
      if (item.quality case final quality? when !active || reports) quality,
      if (item.state == RemoteDownloadState.completed)
        if (item.bytes case final bytes?) size(bytes),
      if (source != null) l.aiDownloadInSource(source),
      if (active && !reports)
        l.aiDownloadSince(
          local.formatTimeOfDay(
            TimeOfDay.fromDateTime(item.created),
            alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context),
          ),
        ),
    ];

    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: AppMetrics.controlRadius,
                child: SizedBox(
                  width: 112,
                  height: 63,
                  child: AiStill(page: page, artwork: widget.actions.artwork),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      page.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.small,
                    ),
                    if (facts.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Text(facts.join(' · '), style: theme.textTheme.muted),
                    ],
                    const SizedBox(height: 4),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Icon(icon, size: 14, color: tint),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            status,
                            style: theme.textTheme.muted.copyWith(color: tint),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (running && item.fraction != null) ...[
            const SizedBox(height: 12),
            ShadProgress(value: item.fraction, minHeight: 4),
          ],
          if (amount != null || pace.isNotEmpty) ...[
            const SizedBox(height: 8),
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              spacing: 12,
              children: [
                Text(amount ?? '', style: theme.textTheme.muted),
                Text(pace.join(' · '), style: theme.textTheme.muted),
              ],
            ),
          ],
          if (help != null) ...[
            const SizedBox(height: 10),
            Text(help, style: theme.textTheme.muted),
          ],
          if (buttons.isNotEmpty) ...[
            const SizedBox(height: 12),
            Wrap(spacing: 8, runSpacing: 8, children: buttons),
          ],
        ],
      ),
    );
  }
}
