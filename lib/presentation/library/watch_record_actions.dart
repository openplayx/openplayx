import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../capabilities/library/library_service.dart';
import '../../l10n/generated/app_localizations.dart';
import '../shared/adaptations/tv/tv_action.dart';
import '../shared/adaptive/app_experience.dart';
import '../shared/components/feedback/app_feedback.dart';
import '../shared/components/settings/settings_adaptive.dart';
import '../shared/foundations/icons/app_icons.dart';

/// Who else loses the record, and that the files stay.
String watchRecordReachText(AppLocalizations l, WatchRecordReach reach) {
  final others = (reach.devices ?? 0) > 1;
  final servers = reach.servers.join(
    l.localeName.startsWith('zh') ? '、' : ', ',
  );
  return switch ((others, servers.isNotEmpty)) {
    (true, true) => l.recordReachAll(servers),
    (true, false) => l.recordReachDevices,
    (false, true) => l.recordReachServers(servers),
    (false, false) => l.recordReachLocal,
  };
}

/// Deletes the record of [media]. One title goes at once and can be brought
/// back from the toast; a [series], and everything on a television, where a
/// toast is out of reach, is confirmed first. True when it was deleted.
///
/// The toast outlives the page that asked, so [context] may be gone by then.
Future<bool> deleteWatchRecord(
  BuildContext context, {
  required LibraryService service,
  required String media,
  required String title,
  bool series = false,
  int episodes = 0,
}) async {
  final l = AppLocalizations.of(context);
  final toaster = ShadToaster.maybeOf(context);
  final television = AppExperience.isTelevision(context);
  final confirm = series || television;
  if (confirm) {
    final confirmed = await _confirm(
      context,
      television: television,
      title: l.recordDeleteTitle(title),
      message: [
        series ? l.recordDeleteSeriesBody(episodes) : l.recordDeleteBody,
        watchRecordReachText(l, service.records.reach(media)),
      ].join('\n'),
      confirmLabel: l.delete,
      cancelLabel: l.cancel,
    );
    if (!confirmed || !context.mounted) return false;
  }
  String? deletion;
  try {
    deletion = await service.records.delete(media, undoable: !confirm);
  } catch (_) {
    if (context.mounted) {
      showAppToast(
        context,
        l.recordDeleteFailed,
        kind: FeedbackKind.error,
        action: television
            ? null
            : ShadButton.outline(
                size: ShadButtonSize.sm,
                onPressed: () {
                  unawaited(toaster?.hide());
                  if (!context.mounted) return;
                  unawaited(
                    deleteWatchRecord(
                      context,
                      service: service,
                      media: media,
                      title: title,
                      series: series,
                      episodes: episodes,
                    ),
                  );
                },
                child: Text(l.retry),
              ),
      );
    }
    return false;
  }
  if (!context.mounted) return true;
  final id = deletion;
  showAppToast(
    context,
    l.recordDeleted(title),
    kind: FeedbackKind.success,
    duration: confirm ? null : WatchRecords.undoTime,
    action: confirm || id == null
        ? null
        : ShadButton.ghost(
            key: const ValueKey('watch-record-undo'),
            size: ShadButtonSize.sm,
            onPressed: () async {
              unawaited(toaster?.hide());
              final restored = await service.records
                  .undo(id)
                  .catchError((Object _) => false);
              if (!restored && toaster != null && toaster.mounted) {
                showAppToast(
                  toaster.context,
                  l.recordUndoTooLate,
                  toaster: toaster,
                );
              }
            },
            child: Text(l.recordUndo),
          ),
  );
  return true;
}

/// Clears everything after asking; see [deleteWatchRecord].
Future<bool> confirmClearWatchRecords(
  BuildContext context, {
  required int titles,
  required WatchRecordReach reach,
}) {
  final l = AppLocalizations.of(context);
  return _confirm(
    context,
    television: AppExperience.isTelevision(context),
    title: l.recordClearAllTitle,
    message: [
      l.recordClearBody(titles),
      watchRecordReachText(l, reach),
    ].join('\n'),
    confirmLabel: l.recordClearAllAction,
    cancelLabel: l.cancel,
  );
}

Future<bool> _confirm(
  BuildContext context, {
  required bool television,
  required String title,
  required String message,
  required String confirmLabel,
  required String cancelLabel,
}) async {
  if (!television) {
    return showSettingsConfirm(
      context,
      title: title,
      message: message,
      confirmLabel: confirmLabel,
      cancelLabel: cancelLabel,
      destructive: true,
    );
  }
  Widget action(BuildContext c, String label, bool value, {Color? color}) =>
      Material(
        type: MaterialType.transparency,
        child: TvAction(
          key: ValueKey('tv-record-confirm-$value'),
          // The harmless answer: one press too many deletes nothing.
          autofocus: !value,
          // Red stays readable: no fill, and a ring for the focus.
          primary: !value,
          quiet: true,
          onPressed: () => Navigator.pop(c, value),
          child: Text(label, style: TextStyle(fontSize: 20, color: color)),
        ),
      );
  return await showShadDialog<bool>(
        context: context,
        builder: (c) => ShadDialog(
          key: const ValueKey('tv-record-confirm'),
          closeIcon: const SizedBox.shrink(),
          title: Text(title),
          description: Text(message),
          actions: [
            action(c, cancelLabel, false),
            action(
              c,
              confirmLabel,
              true,
              color: ShadTheme.of(c).colorScheme.destructive,
            ),
          ],
        ),
      ) ??
      false;
}

/// "More" of a continue-watching card: play on, details, delete the record.
/// [anchor] is where a desktop menu opens.
Future<void> showResumeMenu(
  BuildContext context, {
  required LibraryService service,
  required String media,
  required String title,
  required String detail,
  required VoidCallback onResume,
  VoidCallback? onDetails,
  Widget? artwork,
  Offset? anchor,
}) async {
  final l = AppLocalizations.of(context);
  final reach = watchRecordReachText(l, service.records.reach(media));
  void delete() => unawaited(
    deleteWatchRecord(context, service: service, media: media, title: title),
  );
  final actions = <(IconData, String, String?, VoidCallback)>[
    (AppIcons.playMedia, l.detailResume, null, onResume),
    if (onDetails != null)
      (AppIcons.info, l.extTransferViewDetails, null, onDetails),
    (AppIcons.delete, l.recordDelete, reach, delete),
  ];
  if (AppExperience.isTelevision(context)) {
    final chosen = await showShadDialog<VoidCallback>(
      context: context,
      builder: (c) => _TvResumeMenu(
        title: title,
        detail: detail,
        artwork: artwork,
        actions: actions,
      ),
    );
    if (context.mounted) chosen?.call();
    return;
  }
  if (isCompactSettings(context) || anchor == null) {
    await showSettingsActionSheet(
      context,
      title: [title, if (detail.isNotEmpty) detail].join(' · '),
      message: reach,
      actions: [
        for (final (_, label, note, run) in actions)
          SettingsSheetAction(label, run, destructive: note != null),
      ],
    );
    return;
  }
  final overlay =
      Navigator.of(context).overlay!.context.findRenderObject()! as RenderBox;
  final theme = ShadTheme.of(context);
  final chosen = await showMenu<VoidCallback>(
    context: context,
    position: RelativeRect.fromSize(
      overlay.globalToLocal(anchor) & Size.zero,
      overlay.size,
    ),
    constraints: const BoxConstraints(minWidth: 220, maxWidth: 320),
    items: [
      for (final (icon, label, note, run) in actions) ...[
        if (note != null) const PopupMenuDivider(),
        PopupMenuItem(
          value: run,
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: note == null ? 0 : 8),
            child: Row(
              children: [
                Icon(
                  icon,
                  size: 18,
                  color: note == null ? null : theme.colorScheme.destructive,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        label,
                        style: note == null
                            ? null
                            : TextStyle(color: theme.colorScheme.destructive),
                      ),
                      if (note != null)
                        Text(
                          note,
                          style: theme.textTheme.muted.copyWith(fontSize: 12),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    ],
  );
  if (context.mounted) chosen?.call();
}

class _TvResumeMenu extends StatelessWidget {
  const _TvResumeMenu({
    required this.title,
    required this.detail,
    required this.actions,
    this.artwork,
  });
  final String title, detail;
  final Widget? artwork;
  final List<(IconData, String, String?, VoidCallback)> actions;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    return ShadDialog(
      key: const ValueKey('tv-resume-menu'),
      closeIcon: const SizedBox.shrink(),
      constraints: const BoxConstraints(maxWidth: 560),
      child: Material(
        type: MaterialType.transparency,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                if (artwork case final artwork?) ...[
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: SizedBox(width: 144, height: 81, child: artwork),
                  ),
                  const SizedBox(width: 20),
                ],
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.h4.copyWith(fontSize: 24),
                      ),
                      if (detail.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          detail,
                          style: theme.textTheme.muted.copyWith(fontSize: 18),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            for (final (index, (icon, label, note, run)) in actions.indexed)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: TvAction(
                  key: ValueKey('tv-resume-menu-$index'),
                  autofocus: index == 0,
                  quiet: true,
                  focusScale: 1.02,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 14,
                  ),
                  onPressed: () => Navigator.pop(context, run),
                  child: Row(
                    children: [
                      Icon(
                        icon,
                        size: 24,
                        color: note == null
                            ? null
                            : theme.colorScheme.destructive,
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              label,
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                                color: note == null
                                    ? null
                                    : theme.colorScheme.destructive,
                              ),
                            ),
                            if (note != null)
                              Text(
                                note,
                                style: theme.textTheme.muted.copyWith(
                                  fontSize: 16,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
