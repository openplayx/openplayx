import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../assistant/plugins/external/remote_downloads.dart';
import '../../l10n/generated/app_localizations.dart';
import '../shared/adaptive/app_page.dart';
import 'widgets/ai_download_card.dart';
import 'widgets/ai_result_cards.dart';
import 'widgets/ai_result_parts.dart';

const remoteDownloadsRouteName = 'ExternalDownloadTasksPage';

/// Every download the connected services know, and those started here.
class RemoteDownloadsPage extends StatefulWidget {
  const RemoteDownloadsPage({super.key, required this.actions});

  final AiResultActions actions;

  @override
  State<RemoteDownloadsPage> createState() => _RemoteDownloadsPageState();
}

class _RemoteDownloadsPageState extends State<RemoteDownloadsPage> {
  late final RemoteDownloads _downloads = widget.actions.downloads!;

  @override
  void initState() {
    super.initState();
    unawaited(_downloads.refresh());
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return AppPage(
      pageContext: const PageContextData(pageType: 'video_download_tasks'),
      showAssistant: false,
      title: Text(l.aiDownloadTasks),
      body: ListenableBuilder(
        listenable: _downloads,
        builder: (context, _) {
          final muted = ShadTheme.of(context).textTheme.muted;
          final items = _downloads.items;
          if (items.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  l.aiDownloadTasksEmpty,
                  textAlign: TextAlign.center,
                  style: muted,
                ),
              ),
            );
          }
          final active = items.where((i) => i.state.active);
          List<Widget> section(String title, Iterable<RemoteDownload> items) =>
              items.isEmpty
              ? const []
              : [
                  Text(title, style: muted),
                  const SizedBox(height: 8),
                  AiPanel(
                    children: [
                      for (final item in items)
                        AiDownloadCard(
                          key: ValueKey('ai-task-${item.id}'),
                          item: item,
                          actions: widget.actions,
                        ),
                    ],
                  ),
                  const SizedBox(height: 20),
                ];
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 760),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ...section(l.aiDownloadTasksActive, active),
                    ...section(
                      l.aiDownloadTasksEnded,
                      items.where((i) => !i.state.active),
                    ),
                    if (active.isNotEmpty)
                      Text(l.aiDownloadKeepsGoing, style: muted),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
