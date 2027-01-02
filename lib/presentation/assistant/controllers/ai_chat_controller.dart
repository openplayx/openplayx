import 'dart:async';

import 'package:flutter/widgets.dart';

import '../../../assistant/voice/voice_settings.dart';
import '../../../assistant/voice/voice_service.dart';
import 'voice_input_controller.dart';

import '../../../assistant/conversation/conversation_coordinator.dart';

class AiChatAnchor {
  const AiChatAnchor({this.messageId, this.offset = 0, this.atBottom = true});
  final String? messageId;
  final double offset;
  final bool atBottom;
}

/// Local presentation state shared by the home view and its transient panels.
class AiChatController extends ChangeNotifier {
  AiChatController(
    this.coordinator, {
    VoiceRecorder? voiceRecorder,
    VoiceTranscriber? voiceTranscriber,
    VoiceSettings? voiceSettings,
  }) {
    voice = VoiceInputController(
      settings: voiceSettings ?? VoiceSettings(coordinator.store.configuration),
      recorder: voiceRecorder,
      transcriber: voiceTranscriber,
      draft: draft,
      conversationId: () => coordinator.conversationId,
    );
    voice.addListener(_voiceChanged);
    _conversationId = coordinator.conversationId;
    _presentation = _presentationState;
    draft.text = coordinator.draft;
    draft.addListener(_saveDraft);
    coordinator.addListener(_changed);
  }
  final ConversationCoordinator coordinator;
  final draft = TextEditingController();
  late final VoiceInputController voice;
  void _voiceChanged() => notifyListeners();
  late String _conversationId;
  bool showConversation = false;
  String? sendError;
  final _anchors = <String, AiChatAnchor>{};
  AiChatAnchor? anchorFor(String surface) =>
      _anchors['$_conversationId:$surface'] ??
      _anchors['$_conversationId:latest'];
  void saveAnchor(String surface, AiChatAnchor anchor) {
    _anchors['$_conversationId:$surface'] = anchor;
    _anchors['$_conversationId:latest'] = anchor;
  }

  // Only an explicit handoff (expanding the panel into the full view) carries
  // a reading position into a new view; any other entry opens at the latest
  // message.
  final _handoffs = <String, AiChatAnchor>{};
  void handoffAnchor(String from, String to) {
    final anchor = anchorFor(from);
    if (anchor == null) return;
    _anchors['$_conversationId:$to'] = anchor;
    _handoffs['$_conversationId:$to'] = anchor;
  }

  /// The position handed to [surface], consumed by the view that restores it.
  AiChatAnchor? takeHandoff(String surface) =>
      _handoffs.remove('$_conversationId:$surface');

  // Token deltas belong to the message adapter. Only changes that affect the
  // surrounding UI should rebuild the page and composer.
  (String, bool, bool, int) get _presentationState => (
    coordinator.conversationId,
    coordinator.busy,
    coordinator.configured,
    coordinator.turns.length,
  );
  late (String, bool, bool, int) _presentation;

  bool _disposed = false;
  void _saveDraft() => coordinator.saveDraft(draft.text);
  void _changed() {
    final next = _presentationState;
    if (next == _presentation) return;
    _presentation = next;
    if (_conversationId != coordinator.conversationId) {
      unawaited(voice.cancel());
      _conversationId = coordinator.conversationId;
      draft.text = coordinator.draft;
      sendError = null;
    }
    notifyListeners();
  }

  /// Pages opened from result cards since the App started.
  final openedPages = <Uri>{};
  void markOpened(Uri page) {
    if (openedPages.add(page)) notifyListeners();
  }

  void showChat() {
    showConversation = true;
    notifyListeners();
  }

  void showContent() {
    showConversation = false;
    notifyListeners();
  }

  void suggest(String text) {
    draft.text = text;
    draft.selection = TextSelection.collapsed(offset: text.length);
    notifyListeners();
  }

  Future<void> send({required bool toolsEnabled}) async {
    final text = draft.text;
    if (text.trim().isEmpty || coordinator.busy || voice.busy) return;
    try {
      final pending = coordinator.send(text, toolsEnabled: toolsEnabled);
      // A failed local save leaves no accepted user turn: keep its draft.
      if (!coordinator.busy) {
        await pending;
        return;
      }
      draft.clear();
      sendError = null;
      showChat();
      await pending;
    } catch (_) {
      if (_disposed) return;
      if (draft.text.isEmpty) draft.text = text;
      sendError = 'sendFailed';
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    coordinator.removeListener(_changed);
    draft.removeListener(_saveDraft);
    voice.removeListener(_voiceChanged);
    voice.dispose();
    draft.dispose();
    super.dispose();
  }
}
