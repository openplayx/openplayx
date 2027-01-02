import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_chat_core/flutter_chat_core.dart' as flyer;

import '../../../assistant/conversation/conversation_coordinator.dart';
import '../state/ai_chat_part.dart';
import '../state/ai_results.dart';
import 'stream_text_smoother.dart';

/// A per-view projection. ConversationCoordinator remains the sole authority.
class FlyerChatAdapter {
  FlyerChatAdapter(this.coordinator, {bool smooth = false}) {
    if (smooth) _smoother = StreamTextSmoother(_reveal);
    _sync();
    coordinator.addListener(_schedule);
  }
  final ConversationCoordinator coordinator;
  final chat = flyer.InMemoryChatController();
  final parts = <String, AiChatPart>{};

  /// Bumped after every projection, including buffered text batches.
  final version = ValueNotifier<int>(0);
  StreamTextSmoother? _smoother;
  final _textSources = <String, ({String text, bool live})>{};
  String _text(String id, String text, {required bool live}) {
    final shown = _smoother?.view(id, text, live: live) ?? text;
    if (_revealing(id)) {
      _textSources[id] = (text: text, live: live);
    } else {
      _textSources.remove(id);
    }
    return shown;
  }

  flyer.Message _message(AiChatPart part) => flyer.Message.custom(
    id: part.id,
    authorId: part.isUser ? 'user' : 'assistant',
    metadata: {'revision': part.revision},
  );

  // Batch releases only touch text still being revealed. In particular,
  // they do not project history or decode completed tool arguments/results.
  void _reveal() {
    if (_disposed) return;
    var changed = false;
    for (final entry in _textSources.entries.toList()) {
      final part = parts[entry.key];
      if (part == null) continue;
      final source = entry.value;
      final text = _smoother!.view(entry.key, source.text, live: source.live);
      final streaming = part.kind == AiPartKind.text
          ? source.live || _revealing(entry.key)
          : part.streaming;
      if (text != part.text || streaming != part.streaming) {
        final next = AiChatPart(
          id: part.id,
          turn: part.turn,
          kind: part.kind,
          text: text,
          streaming: streaming,
          duration: part.duration,
        );
        parts[entry.key] = next;
        final old = _messages[entry.key];
        final message = _message(next);
        if (old != null) unawaited(chat.updateMessage(old, message));
        _messages[entry.key] = message;
        changed = true;
      }
      if (!_revealing(entry.key)) _textSources.remove(entry.key);
    }
    if (changed) version.value++;
  }

  final _messages = <String, flyer.Message>{};
  bool _revealing(String id) => _smoother?.revealing(id) ?? false;
  bool _disposed = false;
  String? _conversation;
  // The coordinator coalesces text deltas at 40ms and flushes terminal events.
  // Project each notification directly, without adding a second latency window.
  void _schedule() => _sync();

  // When each reply's reasoning was first seen streaming and when the reply
  // moved on to text or a tool call. Only measured live; history has none.
  final _thinkStart = <String, DateTime>{}, _thinkEnd = <String, DateTime>{};
  Duration? _thought(String id, {required bool live, required bool done}) {
    final now = DateTime.now();
    final start = live
        ? _thinkStart.putIfAbsent(id, () => now)
        : _thinkStart[id];
    if (start == null) return null;
    if (done) _thinkEnd.putIfAbsent(id, () => now);
    final end = _thinkEnd[id];
    return end?.difference(start);
  }

  // Ended turns do not change, so their records are read once.
  final _results = <String, ({int messages, AiResults results})>{};

  /// The cards below [turn]: placeholders while it searches, then what it
  /// found. Null when it did not search.
  AiChatPart? _resultsPart(ConversationTurn turn, List<AiChatPart> parts) {
    final searches = [
      for (final part in parts)
        if (part.kind == AiPartKind.tool &&
            (AiResults.isSearch(part.tool) || AiResults.startsDownload(part)))
          part,
    ];
    if (searches.isEmpty) return null;
    final id = '${turn.id}:results';
    if (identical(coordinator.currentTurn, turn)) {
      return searches.every(
            (part) =>
                part.phase == AiToolPhase.failed ||
                AiResults.startsDownload(part),
          )
          ? null
          : AiChatPart(
              id: id,
              turn: turn,
              kind: AiPartKind.results,
              streaming: true,
            );
    }
    var cached = _results[turn.id];
    if (cached == null || cached.messages != turn.messages.length) {
      final answer = turn.messages.lastOrNull;
      cached = _results[turn.id] = (
        messages: turn.messages.length,
        results: AiResults.collect(
          searches,
          answer?.role == 'assistant' ? answer!.text : '',
        ),
      );
    }
    return cached.results.isEmpty
        ? null
        : AiChatPart(
            id: id,
            turn: turn,
            kind: AiPartKind.results,
            results: cached.results,
          );
  }

  List<AiChatPart> project() {
    final items = <AiChatPart>[];
    for (final turn in coordinator.turns) {
      final start = items.length;
      for (
        var messageIndex = 0;
        messageIndex < turn.messages.length;
        messageIndex++
      ) {
        final message = turn.messages[messageIndex];
        // A model may reuse a call ID in a later round. Scope results to the
        // assistant message that issued the call, using host message identities.
        final results = {
          for (final m
              in turn.messages
                  .skip(messageIndex + 1)
                  .takeWhile((m) => m.role == 'tool'))
            m.callId: m,
        };
        if (message.role != 'user' && message.role != 'assistant') continue;
        if (message.reasoning.isNotEmpty) {
          items.add(
            AiChatPart(
              id: '${message.id}:reasoning',
              turn: turn,
              kind: AiPartKind.reasoning,
              text: _text(
                '${message.id}:reasoning',
                message.reasoning,
                live: false,
              ),
              duration: _thought(
                '${message.id}:reasoning',
                live: false,
                done: true,
              ),
            ),
          );
        }
        if (message.text.isNotEmpty) {
          final user = message.role == 'user';
          // A finished reply keeps its streaming id and flushes buffered text.
          final text = user
              ? message.text
              : _text(message.id!, message.text, live: false);
          items.add(
            AiChatPart(
              id: message.id!,
              turn: turn,
              kind: AiPartKind.text,
              text: text,
              isUser: user,
              streaming: !user && _revealing(message.id!),
            ),
          );
        }
        for (final call in message.calls) {
          final result = results[call.id];
          Map<String, dynamic> value = const {};
          Map<String, dynamic> arguments = const {};
          try {
            arguments = Map<String, dynamic>.from(
              jsonDecode(call.arguments) as Map,
            );
          } catch (_) {}
          if (result != null) {
            try {
              value = jsonDecode(result.text) as Map<String, dynamic>;
            } catch (_) {}
          }
          final pending = coordinator.confirmation;
          final executionId = '${message.id}:execution:${call.id}';
          final waiting =
              pending?.id == executionId && pending?.turnId == turn.id;
          final active = identical(coordinator.currentTurn, turn);
          final phase = result != null
              ? switch (value['status']) {
                  'success' => AiToolPhase.success,
                  'cancelled' => AiToolPhase.cancelled,
                  _ => AiToolPhase.failed,
                }
              : waiting
              ? AiToolPhase.waiting
              : !active
              ? AiToolPhase.cancelled
              : turn.executingId == executionId
              ? AiToolPhase.running
              : AiToolPhase.preparing;
          items.add(
            AiChatPart(
              id: executionId,
              turn: turn,
              kind: AiPartKind.tool,
              tool: call.name,
              card: ConversationCoordinator.isCardCall(call.id),
              phase: phase,
              text: value['error_code'] as String? ?? '',
              data: value['data'] is Map
                  ? Map<String, dynamic>.from(value['data'] as Map)
                  : const {},
              arguments: arguments,
              rawArguments: call.arguments,
              rawResult: result?.text ?? '',
              progress: phase == AiToolPhase.running ? turn.toolProgress : null,
              confirmation: waiting ? pending : null,
            ),
          );
        }
      }
      if (turn.reasoning.isNotEmpty) {
        final id = '${turn.streamingMessageId}:reasoning';
        // Reasoning is over once the reply text or a tool call begins.
        final done = turn.streaming.isNotEmpty || turn.preparingTool != null;
        items.add(
          AiChatPart(
            id: id,
            turn: turn,
            kind: AiPartKind.reasoning,
            text: _text(id, turn.reasoning, live: !done),
            streaming: !done,
            duration: _thought(id, live: true, done: done),
          ),
        );
      }
      if (turn.streaming.isNotEmpty) {
        items.add(
          AiChatPart(
            id: turn.streamingMessageId!,
            turn: turn,
            kind: AiPartKind.text,
            text: _text(turn.streamingMessageId!, turn.streaming, live: true),
            streaming: true,
          ),
        );
      }
      // Always say the turn is still running, whatever step it is in.
      if (identical(coordinator.currentTurn, turn) && turn.activity != null) {
        items.add(
          AiChatPart(
            id: '${turn.id}:activity',
            turn: turn,
            kind: AiPartKind.activity,
            text: turn.activity!,
            tool: turn.activity == 'tool' || turn.activity == 'confirm'
                ? turn.executingTool
                : turn.preparingTool,
            data: {'step': turn.step},
          ),
        );
      }
      if (turn.error != null || turn.status == 'interrupted') {
        items.add(
          AiChatPart(
            id: '${turn.id}:error',
            turn: turn,
            kind: AiPartKind.error,
            text: turn.error ?? 'interrupted',
          ),
        );
      }
      if (_resultsPart(turn, items.sublist(start)) case final part?) {
        items.add(part);
      }
    }
    return items;
  }

  void _sync() {
    if (_disposed) return;
    if (_conversation != coordinator.conversationId) _smoother?.reset();
    _textSources.clear();
    final projected = project();
    parts
      ..clear()
      ..addEntries(projected.map((p) => MapEntry(p.id, p)));
    final visible = <AiChatPart>[];
    for (var i = 0; i < projected.length; i++) {
      final part = projected[i];
      // The card below says it already.
      if (part.kind == AiPartKind.tool && part.card) continue;
      if (part.kind == AiPartKind.activity &&
          visible.isNotEmpty &&
          identical(visible.last.turn, part.turn) &&
          (visible.last.phase == AiToolPhase.running ||
              visible.last.phase == AiToolPhase.preparing ||
              visible.last.children.any(
                (p) =>
                    p.phase == AiToolPhase.running ||
                    p.phase == AiToolPhase.preparing,
              ) ||
              (visible.last.kind == AiPartKind.reasoning &&
                  visible.last.streaming))) {
        // The last disclosure already conveys activity; avoid a second row.
        continue;
      }
      if (part.kind != AiPartKind.tool || part.confirmation != null) {
        visible.add(part);
        continue;
      }
      final calls = <AiChatPart>[part];
      while (i + 1 < projected.length &&
          projected[i + 1].kind == AiPartKind.tool &&
          identical(projected[i + 1].turn, part.turn) &&
          projected[i + 1].confirmation == null) {
        calls.add(projected[++i]);
      }
      // Keep the first call's message identity stable as more calls arrive.
      final group = AiChatPart(
        id: '${part.id}:group',
        turn: part.turn,
        kind: AiPartKind.toolGroup,
        children: List.unmodifiable(calls),
      );
      visible.add(group);
      parts[group.id] = group;
    }
    final messages = visible.map(_message).toList();
    if (_conversation != coordinator.conversationId) {
      _conversation = coordinator.conversationId;
      unawaited(chat.setMessages(messages, animated: false));
      _messages
        ..clear()
        ..addEntries(messages.map((m) => MapEntry(m.id, m)));
      version.value++;
      return;
    }
    final target = messages.map((m) => m.id).toSet();
    for (final old in chat.messages.toList()) {
      if (!target.contains(old.id)) {
        unawaited(chat.removeMessage(old, animated: false));
      }
    }
    for (var index = 0; index < messages.length; index++) {
      final next = messages[index];
      final old = _messages[next.id];
      if (old == null) {
        unawaited(chat.insertMessage(next, index: index, animated: false));
      } else if (old != next) {
        unawaited(chat.updateMessage(old, next));
      }
    }
    _messages
      ..clear()
      ..addEntries(messages.map((m) => MapEntry(m.id, m)));
    version.value++;
  }

  void dispose() {
    _disposed = true;
    coordinator.removeListener(_schedule);
    _smoother?.dispose();
    version.dispose();
    chat.dispose();
  }
}
