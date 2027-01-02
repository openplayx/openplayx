import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_chat_core/flutter_chat_core.dart' as flyer;
import 'package:flutter_chat_ui/flutter_chat_ui.dart' as flyer_ui;
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../l10n/generated/app_localizations.dart';
import '../../assistant/conversation/conversation_coordinator.dart';
import '../../assistant/plugins/external/external_service_registry.dart';
import '../../assistant/plugins/external/external_tools.dart';
import '../../assistant/plugins/external/external_video_capabilities.dart';
import '../../assistant/plugins/external/remote_downloads.dart';
import '../shared/adaptations/tv/tv_focus_guard.dart';
import '../shared/adaptive/app_experience.dart';
import '../shared/components/settings/settings_adaptive.dart';
import '../shared/components/feedback/app_feedback.dart';
import '../shared/foundations/icons/app_icons.dart';
import 'adapters/flyer_chat_adapter.dart';
import 'adapters/flyer_chat_theme.dart';
import 'controllers/ai_chat_controller.dart';
import 'controllers/ai_chat_scroll_controller.dart';
import 'remote_downloads_page.dart';
import 'state/ai_chat_part.dart';
import 'widgets/ai_composer.dart';
import 'widgets/ai_motion.dart';
import 'widgets/ai_failure_message.dart';
import 'widgets/ai_result_cards.dart';
import 'widgets/ai_text_message.dart';
import 'widgets/ai_tool_execution_card.dart';
import 'widgets/ai_activity.dart';
import 'widgets/ai_tool_execution_group.dart';
import 'widgets/external_download_tasks_view.dart';

class AiChatView extends StatefulWidget {
  const AiChatView({
    super.key,
    required this.coordinator,
    required this.toolsEnabled,
    required this.onSettings,
    this.onOpenTools,
    this.controller,
    this.onShowContent,
    this.onExpand,
    this.onOpenMedia,
    this.resultActions,
    this.onBack,
    this.showGreetingIcon = true,
  });
  final bool showGreetingIcon;
  final ConversationCoordinator coordinator;
  final AiChatController? controller;
  final bool Function() toolsEnabled;
  final VoidCallback onSettings;
  final ValueChanged<BuildContext>? onOpenTools;
  final VoidCallback? onShowContent, onExpand;
  final OpenChatMedia? onOpenMedia;

  /// Library cards below replies need them; web results do not.
  final AiResultActions? resultActions;

  /// Shown as a back button in the header when the view is a full page.
  final VoidCallback? onBack;
  @override
  State<AiChatView> createState() => _AiChatViewState();
}

class _AiChatViewState extends State<AiChatView> {
  late final _controller =
      widget.controller ?? AiChatController(widget.coordinator);
  late final _adapter = FlyerChatAdapter(widget.coordinator, smooth: true);
  late final _scroll = AiChatScrollController(
    shouldFollow: () => _atBottom && !_restoring,
  );
  bool _atBottom = true;
  final _viewportKey = GlobalKey();
  final _messageKeys = <String, GlobalKey>{};
  final _entrances = <String>{};
  String get _surface => widget.onExpand == null ? 'home' : 'panel';
  String? _restoredConversation;
  bool _restoring = false;
  bool _anchorSaveScheduled = false;
  void _saveAnchor() {
    if (!_scroll.hasClients || _restoring) return;
    final viewport = _viewportKey.currentContext?.findRenderObject();
    if (viewport is! RenderBox || !viewport.hasSize) return;
    final top = viewport.localToGlobal(Offset.zero).dy;
    for (final message in _adapter.chat.messages) {
      final box = _messageKeys[message.id]?.currentContext?.findRenderObject();
      if (box is! RenderBox || !box.hasSize) continue;
      final y = box.localToGlobal(Offset.zero).dy - top;
      if (y + box.size.height > 0 && y < viewport.size.height) {
        _controller.saveAnchor(
          _surface,
          AiChatAnchor(messageId: message.id, offset: -y, atBottom: _atBottom),
        );
        break;
      }
    }
  }

  void _restoreAnchor() {
    if (_restoredConversation == widget.coordinator.conversationId) return;
    _restoredConversation = widget.coordinator.conversationId;
    _messageKeys.clear();
    // Existing history, including a reply reopened mid-stream, never replays.
    _entrances
      ..clear()
      ..addAll(_adapter.parts.keys);
    final anchor = _controller.takeHandoff(_surface);
    _atBottom = anchor?.atBottom ?? true;
    _restoring = anchor != null && !anchor.atBottom && anchor.messageId != null;
    if (!_restoring) return _pinToEnd(frames: 3);
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted || !_scroll.hasClients) return;
      await _adapter.chat.scrollToMessage(
        anchor!.messageId!,
        duration: Duration.zero,
        offset: anchor.offset,
      );
      if (!mounted) return;
      _restoring = false;
    });
  }

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_scrolled);
    _followedTurn = widget.coordinator.currentTurn;
    // The adapter listens first, so its parts are current in _onCoordinator.
    _adapter;
    widget.coordinator.addListener(_onCoordinator);
  }

  // Sending a message always shows it, even if the user had scrolled up to
  // read earlier replies; following then continues as the answer streams.
  Object? _followedTurn;
  void _onCoordinator() {
    final turn = widget.coordinator.currentTurn;
    if (identical(turn, _followedTurn)) return;
    final ended = _followedTurn;
    _followedTurn = turn;
    if (turn == null) {
      // The cards take the place of their placeholder and may be taller than
      // the view: following them would push the answer and the first card off
      // the screen.
      if (ended is ConversationTurn &&
          _adapter.parts.values.any(
            (part) => identical(part.turn, ended) && part.results != null,
          )) {
        _atBottom = false;
      }
      return;
    }
    _restoring = false;
    _atBottom = true;
    _pinToEnd(frames: 3);
  }

  void _pinToEnd({int frames = 1}) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_scroll.hasClients || !_atBottom) return;
      final position = _scroll.position;
      if (position.maxScrollExtent - position.pixels > 0.5) {
        position.jumpTo(position.maxScrollExtent);
      }
      // Lazily built messages refine the extent over the next frames.
      if (frames > 1) _pinToEnd(frames: frames - 1);
    });
  }

  void _scrolled() {
    if (!_scroll.hasClients || _restoring) return;
    final near = _scroll.position.extentAfter < 80;
    if (near != _atBottom) _atBottom = near;
    if (!_anchorSaveScheduled) {
      _anchorSaveScheduled = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _anchorSaveScheduled = false;
        if (mounted) _saveAnchor();
      });
    }
  }

  @override
  void dispose() {
    widget.coordinator.removeListener(_onCoordinator);
    _adapter.dispose();
    _scroll.dispose();
    if (widget.controller == null) _controller.dispose();
    super.dispose();
  }

  Future<void> _history() async {
    final c = widget.coordinator, l = AppLocalizations.of(context);
    await showShadDialog<void>(
      context: context,
      builder: (context) => ShadDialog(
        title: Text(l.aiChatHistory),
        child: SizedBox(
          width: 480,
          height: 320,
          child: ListView(
            children: [
              for (final conversation in c.conversations)
                ShadButton.ghost(
                  enabled: !c.busy,
                  leading: conversation.id == c.conversationId
                      ? const Icon(AppIcons.check)
                      : null,
                  onPressed: () {
                    c.selectConversation(conversation.id);
                    Navigator.pop(context);
                  },
                  child: Flexible(
                    child: Text(
                      conversation.title.isEmpty
                          ? l.aiUntitledChat
                          : conversation.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _icon(
    String label,
    IconData icon,
    VoidCallback? onPressed, {
    double size = 18,
  }) => Tooltip(
    message: label,
    child: Semantics(
      label: label,
      button: true,
      child: ShadIconButton.ghost(
        enabled: onPressed != null,
        icon: Icon(icon, size: size),
        onPressed: onPressed,
      ),
    ),
  );
  // Slim, ChatGPT-like bar: centered title; new chat, "more" and close on the
  // right, the edge the page slides in from.
  Widget _header(BuildContext context) {
    final c = widget.coordinator,
        l = AppLocalizations.of(context),
        theme = ShadTheme.of(context);
    // Equal side slots keep the title centred.
    final side = widget.onBack == null ? 88.0 : 128.0;
    return SizedBox(
      height: 52,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6),
        child: Row(
          children: [
            SizedBox(width: side),
            Expanded(
              child: Text(
                l.aiAssistant,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.large,
              ),
            ),
            SizedBox(
              width: side,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  _icon(
                    l.aiNewChat,
                    AppIcons.newChat,
                    c.busy
                        ? null
                        : () {
                            c.newConversation();
                            _controller.showChat();
                          },
                    size: 20,
                  ),
                  _icon(l.aiMore, AppIcons.more, _more, size: 20),
                  if (widget.onBack != null)
                    _icon(
                      MaterialLocalizations.of(context).closeButtonTooltip,
                      AppIcons.close,
                      widget.onBack,
                      size: 22,
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _more() {
    final c = widget.coordinator, l = AppLocalizations.of(context);
    return showSettingsActionSheet(
      context,
      actions: [
        if (!c.busy) SettingsSheetAction(l.aiChatHistory, _history),
        if (widget.resultActions case final actions?)
          if (actions.downloads case final downloads?
              when downloads.service != null || downloads.items.isNotEmpty)
            SettingsSheetAction(l.aiDownloadTasks, () {
              if (!mounted) return;
              unawaited(
                Navigator.of(context).push<void>(
                  MaterialPageRoute(
                    settings: const RouteSettings(
                      name: remoteDownloadsRouteName,
                    ),
                    builder: (_) => RemoteDownloadsPage(actions: actions),
                  ),
                ),
              );
            }),
        if (!c.busy) SettingsSheetAction(l.aiModelSettings, widget.onSettings),
        if (widget.onOpenTools case final open?)
          SettingsSheetAction(l.aiTools, () {
            if (mounted) open(context);
          }),
        if (widget.onShowContent != null)
          SettingsSheetAction(l.aiShowMedia, widget.onShowContent!),
        if (widget.onExpand != null)
          SettingsSheetAction(l.aiExpandChat, () {
            _saveAnchor();
            _controller.handoffAnchor('panel', 'home');
            widget.onExpand!();
          }),
      ],
    );
  }

  void _ask(String prompt) {
    _controller.suggest(prompt);
    if (!widget.coordinator.configured || widget.coordinator.busy) return;
    unawaited(_controller.send(toolsEnabled: widget.toolsEnabled()));
  }

  String? _focusDownload;

  /// Puts a download that a card started into the conversation.
  void _handedOver(AiHandedOver started) {
    final l = AppLocalizations.of(context);
    final service = ExternalServiceRegistry.current?.get(started.service);
    if (AppExperience.isTelevision(context)) {
      _focusDownload = RemoteDownloads.idOf(started.arguments, started.result);
    }
    final kept = widget.coordinator.recordAction(
      request: started.quality == null
          ? l.aiDownloadRequest(started.title)
          : l.aiDownloadRequestQuality(started.title, started.quality!),
      tool: service == null
          ? 'mcp_${started.tool}'
          : ExternalTools.alias(service, started.tool),
      arguments: started.arguments,
      result: started.result,
      reply: l.aiDownloadHandedOver,
    );
    if (!kept) {
      // A reply began meanwhile; the download is in the list of downloads.
      showAppToast(context, l.aiDownloadHandedOver);
      return;
    }
    _restoring = false;
    _atBottom = true;
    _pinToEnd(frames: 3);
  }

  // Greeting plus a few one-tap starters, centered like mainstream chat apps.
  Widget _empty(BuildContext context) {
    final l = AppLocalizations.of(context), theme = ShadTheme.of(context);
    final colors = theme.colorScheme;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.showGreetingIcon) ...[
                Icon(AppIcons.assistant, size: 32, color: colors.foreground),
                const SizedBox(height: 16),
              ],
              Text(
                l.aiGreeting,
                textAlign: TextAlign.center,
                style: theme.textTheme.h3,
              ),
              const SizedBox(height: 28),
              for (final prompt in [
                l.aiSuggestTonight,
                l.aiSuggestContinue,
                l.aiSuggestSciFi,
                l.aiSuggestWeb,
              ])
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(16),
                      onTap: () => _ask(prompt),
                      child: Ink(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: colors.border),
                        ),
                        child: Text(prompt, style: theme.textTheme.small),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  ExternalVideoCapabilities? get _videoCapabilities {
    final transfers = widget.coordinator.transfers;
    if (transfers == null && ExternalServiceRegistry.current == null) {
      return null;
    }
    return ExternalVideoCapabilities(
      services: transfers?.services ?? ExternalServiceRegistry.current,
      sources: transfers?.sources,
      access: transfers?.access,
    );
  }

  Future<void> _createDownload(Map<String, dynamic> item) async {
    final transfers = widget.coordinator.transfers;
    final capabilities =
        _videoCapabilities ??
        ExternalVideoCapabilities(
          services: transfers?.services ?? ExternalServiceRegistry.current,
          sources: transfers?.sources,
          access: transfers?.access,
        );
    await showExternalDownloadConfirmDialog(
      context,
      item: item,
      capabilities: capabilities,
      transfers: transfers,
      sources: transfers?.sources,
      onPlayMedia: widget.onOpenMedia,
      onSubmit: (targetSourceId, folder) async {
        if (transfers == null) {
          throw StateError('ExternalFileTransfers unavailable');
        }
        final serviceId =
            (item['service_id'] as String?) ??
            capabilities.videoDownloadServices.firstOrNull?.id ??
            '';
        final jobId =
            (item['job_id'] as String?) ??
            (item['download_id'] as String?) ??
            (item['info_hash'] as String?) ??
            (item['hash'] as String?) ??
            '';
        final fileIndex = item['file_index'] is int
            ? item['file_index'] as int
            : 0;
        await transfers.submit({
          'service_id': serviceId,
          'job_id': jobId,
          'file_index': fileIndex,
          'target_instance_id': targetSourceId,
          'folder': folder,
          if (item['title'] is String) 'resource_name': item['title'],
          if (item['name'] is String && item['title'] == null)
            'resource_name': item['name'],
        });
      },
    );
  }

  Widget _part(String id) {
    final part = _adapter.parts[id];
    if (part == null) return const SizedBox.shrink();
    final c = widget.coordinator, l = AppLocalizations.of(context);
    final videoCapabilities = _videoCapabilities;
    final createDownload = c.transfers != null ? _createDownload : null;
    return switch (part.kind) {
      AiPartKind.text => AiTextMessage(
        text: part.text,
        isUser: part.isUser,
        streaming: part.streaming,
      ),
      AiPartKind.reasoning => AiReasoningBlock(
        text: part.text,
        streaming: part.streaming,
        duration: part.duration,
      ),
      AiPartKind.activity => AiActivityRow(
        turn: part.turn,
        updates: _adapter.version,
        activity: part.text,
        tool: part.tool,
        step: part.data['step'] as int? ?? 0,
      ),
      AiPartKind.toolGroup => AiToolExecutionGroup(
        parts: part.children,
        coordinator: c,
        onOpenMedia: widget.onOpenMedia,
        onCreateDownload: createDownload,
        videoCapabilities: videoCapabilities,
      ),
      AiPartKind.tool => AiToolExecutionCard(
        part: part,
        coordinator: c,
        onOpenMedia: widget.onOpenMedia,
        onCreateDownload: createDownload,
        videoCapabilities: videoCapabilities,
      ),
      AiPartKind.results => switch (part.results) {
        null => const AiResultPlaceholder(),
        final results => ListenableBuilder(
          listenable: _controller,
          builder: (context, _) => AiResultCards(
            results: results,
            actions: widget.resultActions,
            opened: _controller.openedPages,
            onOpened: _controller.markOpened,
            onSuggest: !c.busy && identical(c.turns.lastOrNull, part.turn)
                ? _ask
                : null,
            latest: !c.busy && identical(c.turns.lastOrNull, part.turn),
            onHandedOver: c.busy ? null : _handedOver,
            onOpenServices: widget.onOpenTools == null
                ? null
                : () => widget.onOpenTools!(this.context),
            focusDownload: _focusDownload,
          ),
        ),
      },
      AiPartKind.error => AppAlert.error(
        title: aiFailureMessage(part.text, l),
        action: part.text == 'dailyQuotaExceeded'
            ? ShadButton.outline(
                onPressed: widget.onSettings,
                child: Text(l.aiModelSettings),
              )
            : c.canRetry(part.turn)
            ? ShadButton.outline(
                enabled: !c.busy,
                onPressed: () => c.retry(part.turn),
                child: Text(l.retry),
              )
            : null,
      ),
    };
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: _controller,
    builder: (context, _) {
      final c = widget.coordinator,
          l = AppLocalizations.of(context),
          theme = ShadTheme.of(context);
      _restoreAnchor();
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TvPageChrome(child: _header(context)),
          Expanded(
            child: SizedBox(
              key: _viewportKey,
              child: flyer_ui.Chat(
                key: ValueKey(c.conversationId),
                currentUserId: 'user',
                resolveUser: (id) async => flyer.User(id: id),
                chatController: _adapter.chat,
                theme: flyerChatTheme(theme),
                builders: flyer.Builders(
                  composerBuilder: (_) => const SizedBox.shrink(),
                  linkPreviewBuilder: (_, _, _) => null,
                  emptyChatListBuilder: (_) => _empty(context),
                  customMessageBuilder: (
                    context,
                    message,
                    index, {
                    required isSentByMe,
                    groupStatus,
                  }) => _part(message.id),
                  chatMessageBuilder:
                      (
                        context,
                        message,
                        index,
                        animation,
                        child, {
                        isRemoved,
                        required isSentByMe,
                        groupStatus,
                      }) => Padding(
                        key: _messageKeys.putIfAbsent(
                          message.id,
                          () => GlobalKey(),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 6,
                        ),
                        child: RepaintBoundary(
                          child: Center(
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 760),
                              child: AiMessageEntrance(
                                animate:
                                    _entrances.add(message.id) &&
                                    identical(
                                      _adapter.parts[message.id]?.turn,
                                      c.currentTurn,
                                    ),
                                child: child,
                              ),
                            ),
                          ),
                        ),
                      ),
                  chatAnimatedListBuilder: (context, itemBuilder) =>
                      flyer_ui.ChatAnimatedList(
                        itemBuilder: itemBuilder,
                        scrollController: _scroll,
                        insertAnimationDuration: Duration.zero,
                        removeAnimationDuration: Duration.zero,
                        shouldScrollToEndWhenSendingMessage: false,
                        shouldScrollToEndWhenAtBottom: false,
                        scrollToBottomAppearanceThreshold: 80,
                        // [_restoreAnchor] opens at the end. The list's own
                        // jump waits until there is something to scroll,
                        // which may be when the result cards appear.
                        initialScrollToEndMode:
                            flyer_ui.InitialScrollToEndMode.none,
                        onEndReached: c.hasEarlier
                            ? () async {
                                c.loadEarlier();
                              }
                            : null,
                      ),
                  scrollToBottomBuilder: (context, animation, onPressed) =>
                      Positioned(
                        left: 12,
                        right: 12,
                        bottom: 12,
                        child: Align(
                          alignment: Alignment.bottomCenter,
                          child: AnimatedBuilder(
                            animation: animation,
                            // Scaled away it must not take the focus.
                            builder: (_, child) => ExcludeFocus(
                              excluding: animation.value == 0,
                              child: Transform.scale(
                                scale: animation.value,
                                child: child,
                              ),
                            ),
                            child: Tooltip(
                              message: l.aiLatest,
                              child: Semantics(
                                label: l.aiLatest,
                                button: true,
                                child: ShadIconButton.outline(
                                  width: 36,
                                  height: 36,
                                  decoration: const ShadDecoration(
                                    shape: BoxShape.circle,
                                  ),
                                  backgroundColor: theme.colorScheme.background,
                                  icon: const Icon(
                                    AppIcons.scrollDown,
                                    size: 18,
                                  ),
                                  onPressed: onPressed,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                ),
              ),
            ),
          ),
          AiComposer(
            controller: _controller,
            toolsEnabled: widget.toolsEnabled,
            onSettings: widget.onSettings,
          ),
        ],
      );
    },
  );
}
