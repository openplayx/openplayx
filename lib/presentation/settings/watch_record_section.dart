import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../capabilities/library/library_service.dart';
import '../../l10n/generated/app_localizations.dart';
import '../library/watch_record_actions.dart';
import '../shared/components/feedback/app_feedback.dart';
import '../shared/components/settings/settings_section.dart';

/// Settings › Library › Watch history: how much there is, whom clearing
/// reaches, and clearing all of it.
class WatchRecordSection extends StatefulWidget {
  const WatchRecordSection({super.key, required this.library});
  final LibraryService library;
  @override
  State<WatchRecordSection> createState() => _WatchRecordSectionState();
}

class _WatchRecordSectionState extends State<WatchRecordSection> {
  StreamSubscription<void>? _changes;
  WatchRecordCounts? _counts;
  bool _busy = false, _failed = false;
  String? _message;

  @override
  void initState() {
    super.initState();
    _refresh();
    _changes = widget.library.changes.listen((_) => _refresh());
  }

  @override
  void dispose() {
    unawaited(_changes?.cancel());
    super.dispose();
  }

  void _refresh() {
    if (!mounted || widget.library.isClosing) return;
    setState(() => _counts = widget.library.records.counts());
  }

  Future<void> _clear(WatchRecordCounts counts, WatchRecordReach reach) async {
    final l = AppLocalizations.of(context);
    final confirmed = await confirmClearWatchRecords(
      context,
      titles: counts.started + counts.finished,
      reach: reach,
    );
    if (!confirmed || !mounted) return;
    setState(() {
      _busy = true;
      _message = null;
    });
    var failed = false;
    try {
      await widget.library.records.clear();
    } catch (_) {
      failed = true;
    }
    if (!mounted) return;
    setState(() {
      _busy = false;
      _failed = failed;
      _message = failed ? l.recordClearFailed : l.recordCleared;
    });
    _refresh();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final records = widget.library.records;
    final counts = _counts ?? (started: 0, finished: 0);
    final any = counts.started + counts.finished > 0;
    final reach = records.reach();
    final waiting = records.waitingServers;
    final servers = {...reach.servers, ...waiting}.toList()..sort();
    final separator = l.localeName.startsWith('zh') ? '、' : ', ';
    final shared = (reach.devices ?? 0) > 1;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SettingsSection(
          title: l.syncHistory,
          children: [
            SettingsRow(
              key: const ValueKey('watch-records-started'),
              title: l.recordStarted,
              control: Text(l.recordTitles(counts.started)),
            ),
            SettingsRow(
              key: const ValueKey('watch-records-finished'),
              title: l.watched,
              control: Text(l.recordTitles(counts.finished)),
            ),
          ],
        ),
        if ((any && shared) || servers.isNotEmpty)
          SettingsSection(
            title: l.recordClearAlso,
            children: [
              if (any && shared)
                SettingsRow(
                  title: reach.group == null
                      ? l.syncWatchGroupDefault
                      : l.recordClearGroup(reach.group!),
                  description: l.recordClearDevices(reach.devices!),
                ),
              if (servers.isNotEmpty)
                SettingsRow(
                  key: const ValueKey('watch-records-servers'),
                  title: servers.join(separator),
                  description: waiting.isEmpty
                      ? l.recordClearServers
                      : l.recordClearWaiting(waiting.join(separator)),
                ),
            ],
          ),
        SettingsSection(
          footer: l.recordClearNote,
          children: [
            SettingsRow(
              key: const ValueKey('watch-records-clear'),
              title: _busy
                  ? l.recordClearing
                  : any
                  ? l.recordClearAll
                  : l.syncHistoryEmpty,
              destructive: any && !_busy,
              onTap: any && !_busy ? () => _clear(counts, reach) : null,
            ),
            if (_busy) const ShadProgress(),
            if (_message != null)
              AppAlert.result(title: _message!, failed: _failed),
          ],
        ),
      ],
    );
  }
}
