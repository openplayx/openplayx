import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/presentation/shared/foundations/theme/app_theme.dart';
import 'package:openplayx/core/models/text_model.dart';
import 'package:openplayx/presentation/assistant/controllers/ai_chat_controller.dart';
import 'package:openplayx/presentation/assistant/ai_chat_view.dart';
import 'package:openplayx/presentation/assistant/widgets/ai_composer.dart';
import 'package:openplayx/presentation/assistant/widgets/ai_activity.dart';
import 'package:openplayx/presentation/assistant/widgets/ai_disclosure.dart';
import 'package:openplayx/presentation/assistant/widgets/ai_tool_execution_group.dart';
import 'package:openplayx/presentation/assistant/adapters/flyer_chat_adapter.dart';
import 'package:openplayx/presentation/assistant/state/ai_chat_part.dart';
import 'package:openplayx/presentation/assistant/widgets/ai_text_message.dart';
import 'package:openplayx/presentation/assistant/widgets/ai_tool_execution_card.dart';
import 'package:openplayx/l10n/generated/app_localizations.dart';
import 'package:openplayx/assistant/plugins/tools/tool_registry.dart';
import 'package:openplayx/presentation/shared/foundations/icons/app_icons.dart';
import 'package:openplayx/assistant/conversation/assistant_store.dart';
import 'package:openplayx/assistant/conversation/conversation_coordinator.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:sqlite3/sqlite3.dart';

import 'conversation_test.dart' show FakeModel;

Widget host(Widget child, {ThemeMode mode = ThemeMode.light}) => ShadApp.custom(
  theme: AppTheme.light,
  darkTheme: AppTheme.dark,
  themeMode: mode,
  appBuilder: (context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: Theme.of(context),
    locale: const Locale('en'),
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: const [
      GlobalShadLocalizations.delegate,
      ...AppLocalizations.localizationsDelegates,
    ],
    builder: (context, child) => ShadAppBuilder(child: child!),
    home: Scaffold(body: child),
  ),
);

class CountingChatAdapter extends FlyerChatAdapter {
  CountingChatAdapter(super.coordinator) : super(smooth: true);
  int projections = 0;

  @override
  List<AiChatPart> project() {
    projections++;
    return super.project();
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Database db;
  late AssistantStore store;
  late ToolRegistry registry;
  setUp(() async {
    db = sqlite3.openInMemory();
    store = AssistantStore(db, configuration: sqlite3.openInMemory());
    registry = ToolRegistry();
    await store.saveConfig(const AssistantConfig(cloudAllowed: true), '');
  });
  tearDown(() => db.close());
  ConversationCoordinator coordinator(FakeModel model) =>
      ConversationCoordinator(
        store: store,
        gateway: ToolGateway(registry, journal: store),
        model: () async => model,
        context: () => {'page': 'library'},
      );
  Widget view(
    ConversationCoordinator c, {
    AiChatController? controller,
    Future<void> Function(Map<String, dynamic>)? onOpen,
  }) => AiChatView(
    coordinator: c,
    controller: controller,
    toolsEnabled: () => true,
    onSettings: () {},
    onOpenMedia: onOpen,
  );

  testWidgets(
    'text batches leave history and composer presentation untouched',
    (tester) async {
      store.saveTurn('history', 'completed', [
        const ModelMessage(
          'assistant',
          'An earlier reply',
          id: 'history-message',
        ),
      ]);
      final events = StreamController<ModelDelta>();
      final c = coordinator(FakeModel((_) => events.stream));
      final ui = AiChatController(c);
      final adapter = CountingChatAdapter(c);
      var presentationChanges = 0;
      ui.addListener(() => presentationChanges++);
      unawaited(c.send('Question', toolsEnabled: false));
      await tester.pump();
      final changesAfterSend = presentationChanges;
      events.add(
        const ModelTextDelta('A reply that arrives as one large burst.'),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 40));
      final projections = adapter.projections;
      final history = adapter.chat.messages.first;
      final responseId = c.currentTurn!.streamingMessageId!;
      final initial = adapter.parts[responseId]!.text;
      for (var i = 0; i < 16; i++) {
        await tester.pump(const Duration(milliseconds: 16));
      }
      expect(
        adapter.parts[responseId]!.text.length,
        greaterThan(initial.length),
      );
      expect(adapter.projections, projections);
      expect(identical(adapter.chat.messages.first, history), isTrue);
      expect(presentationChanges, changesAfterSend);
      events.add(const ModelCompleted('stop'));
      unawaited(events.close());
      await tester.pumpAndSettle();
      expect(
        adapter.parts[responseId]!.text,
        'A reply that arrives as one large burst.',
      );
      expect(adapter.parts[responseId]!.streaming, isFalse);
      expect(presentationChanges, greaterThan(changesAfterSend));
      adapter.dispose();
      ui.dispose();
      c.dispose();
      unawaited(events.close());
      await tester.pump();
    },
  );

  testWidgets('reply completion keeps the message height stable', (
    tester,
  ) async {
    Widget message(bool streaming) => host(
      SingleChildScrollView(
        child: AiTextMessage(
          text: 'A short reply',
          isUser: false,
          streaming: streaming,
        ),
      ),
    );
    await tester.pumpWidget(message(true));
    final streamingHeight = tester.getSize(find.byType(AiTextMessage)).height;
    await tester.pumpWidget(message(false));
    expect(tester.getSize(find.byType(AiTextMessage)).height, streamingHeight);
  });

  testWidgets(
    'composer resize preserves editing and follows the latest message',
    (tester) async {
      for (var i = 0; i < 12; i++) {
        store.saveTurn('resize-history-$i', 'completed', [
          ModelMessage(
            'assistant',
            'History $i\n\nMore details.',
            id: 'resize-$i',
          ),
        ]);
      }
      final c = coordinator(FakeModel((_) => const Stream.empty()));
      final ui = AiChatController(c);
      await tester.pumpWidget(host(view(c, controller: ui)));
      await tester.pumpAndSettle();
      final input = find.descendant(
        of: find.byKey(const ValueKey('ai-composer-input')),
        matching: find.byType(EditableText),
      );
      await tester.tap(input);
      await tester.enterText(input, 'First line');
      await tester.pumpAndSettle();
      final initial = tester.getSize(find.byType(AiComposer)).height;
      await tester.enterText(input, 'First line\nSecond\nThird\nFourth');
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 60));
      final intermediate = tester.getSize(find.byType(AiComposer)).height;
      expect(intermediate, greaterThan(initial));
      await tester.pumpAndSettle();
      expect(
        tester.getSize(find.byType(AiComposer)).height,
        greaterThan(intermediate),
      );
      final position = tester
          .state<ScrollableState>(
            find
                .descendant(
                  of: find.byType(CustomScrollView),
                  matching: find.byType(Scrollable),
                )
                .first,
          )
          .position;
      expect(position.extentAfter, lessThan(1));
      await tester.enterText(input, 'Another draft');
      await tester.pump(const Duration(milliseconds: 60));
      await tester.enterText(input, 'Another draft\ncontinued');
      await tester.pumpAndSettle();
      expect(tester.widget<EditableText>(input).focusNode.hasFocus, isTrue);
      expect(ui.draft.text, 'Another draft\ncontinued');
      expect(position.extentAfter, lessThan(1));
      await tester.pumpWidget(const SizedBox());
      ui.dispose();
      c.dispose();
    },
  );

  test('legacy history gains persistent message IDs, pages and restores without requests', () async {
    for (var i = 0; i < 45; i++) {
      store.saveTurn('old-$i', 'completed', [
        ModelMessage('user', 'question $i'),
        ModelMessage('assistant', 'answer $i'),
      ]);
    }
    final model = FakeModel((_) async* {
      yield const ModelCompleted('stop');
    });
    final c = coordinator(model);
    expect(c.turns.length, 40);
    expect(c.hasEarlier, true);
    final adapter = FlyerChatAdapter(c);
    final ids = adapter.chat.messages.map((m) => m.id).toList();
    c.loadEarlier();
    expect(c.turns.length, 45);
    expect(c.hasEarlier, false);
    expect(adapter.chat.messages.map((m) => m.id).toList().sublist(10), ids);
    final persisted = c.turns.last.messages.last.id;
    adapter.dispose();
    c.dispose();
    final restarted = coordinator(model);
    expect(restarted.turns.last.messages.last.id, persisted);
    expect(model.requests, isEmpty);
    restarted.dispose();
  });
  test('conversation and draft history are isolated and text retry cannot replay a tool', () async {
    final model = FakeModel((_) async* {
      yield const ModelTextDelta('Done');
      yield const ModelCompleted('stop');
    });
    final c = coordinator(model);
    store.saveDraft('first draft');
    final first = c.conversationId;
    await c.send('first', toolsEnabled: false);
    c.newConversation();
    expect(c.turns, isEmpty);
    expect(store.draft, '');
    store.saveDraft('second draft');
    c.selectConversation(first);
    expect(c.turns.length, 1);
    expect(store.draft, 'first draft');
    final unsafe = ConversationTurn('unsafe', [
      const ModelMessage('user', 'change'),
      const ModelMessage(
        'assistant',
        '',
        calls: [ModelToolCall('a', 'write', '{}')],
      ),
    ], error: 'requestFailed');
    expect(c.canRetry(unsafe), false);
    await c.retry(unsafe);
    expect(model.requests.length, 1);
    c.dispose();
  });
  testWidgets(
    'stream updates one message; drafts remain editable and closing a view does not stop generation',
    (tester) async {
      final events = StreamController<ModelDelta>();
      final model = FakeModel((_) => events.stream);
      final c = coordinator(model);
      final ui = AiChatController(c);
      await tester.pumpWidget(host(view(c, controller: ui)));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.descendant(
          of: find.byKey(const ValueKey('ai-composer-input')),
          matching: find.byType(EditableText),
        ),
        'Find a film',
      );
      await tester.pump();
      await tester.tap(find.byTooltip('Send'));
      await tester.pump(const Duration(milliseconds: 120));
      events.add(const ModelTextDelta('Hello'));
      await tester.pump();
      // Buffered text is released within the short batching deadline.
      for (var i = 0; i < 40; i++) {
        await tester.pump(const Duration(milliseconds: 16));
      }
      final id = find
          .byType(AiTextMessage)
          .evaluate()
          .map((e) => (e.widget as AiTextMessage).text)
          .toList();
      expect(id, contains('Hello'));
      final projection = FlyerChatAdapter(c);
      String streamingId() => projection.chat.messages
          .map((m) => m.id)
          .firstWhere((id) => id.contains(':response:'));
      final messageId = streamingId();
      events.add(const ModelTextDelta(' world'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));
      await tester.pump(const Duration(milliseconds: 50));
      await tester.pump();
      expect(streamingId(), messageId);
      // User message, the streaming reply and the "still running" row.
      expect(projection.chat.messages.length, 3);
      expect(projection.chat.messages.last.id, endsWith(':activity'));
      await tester.enterText(
        find.descendant(
          of: find.byKey(const ValueKey('ai-composer-input')),
          matching: find.byType(EditableText),
        ),
        'next draft',
      );
      expect(ui.draft.text, 'next draft');
      await tester.pumpWidget(const SizedBox());
      expect(c.busy, true);
      await tester.pumpWidget(host(view(c, controller: ui)));
      await tester.pump(const Duration(milliseconds: 120));
      expect(find.text('next draft'), findsOneWidget);
      c.stop();
      await tester.pumpAndSettle();
      events.add(const ModelTextDelta('late'));
      await tester.pump(const Duration(milliseconds: 120));
      expect(c.turns.single.messages.last.text, 'Hello world');
      expect(model.requests.length, 1);
      await tester.pumpWidget(const SizedBox());
      projection.dispose();
      ui.dispose();
      c.dispose();
      unawaited(events.close());
      await tester.pump();
    },
  );
  testWidgets(
    'streaming growth paints the bottom row at a stable position each frame',
    (tester) async {
      final events = StreamController<ModelDelta>();
      final c = coordinator(FakeModel((_) => events.stream));
      await tester.pumpWidget(host(view(c)));
      await tester.pumpAndSettle();
      unawaited(c.send('question', toolsEnabled: false));
      await tester.pump(const Duration(milliseconds: 120));
      events.add(
        ModelTextDelta(List.filled(35, 'A line of the reply.\n').join()),
      );
      for (var i = 0; i < 30; i++) {
        await tester.pump(const Duration(milliseconds: 16));
      }
      final activity = find.byType(AiActivityRow);
      expect(activity, findsOneWidget);
      final bottom = tester.getTopLeft(activity).dy;
      events.add(ModelTextDelta(List.filled(12, 'Another line.\n').join()));
      for (var i = 0; i < 70; i++) {
        await tester.pump(const Duration(milliseconds: 16));
        expect(
          tester.getTopLeft(activity).dy,
          closeTo(bottom, 0.5),
          reason:
              'The painted content must follow the scroll offset in frame $i',
        );
      }
      c.stop();
      await tester.pumpAndSettle();
      await tester.pumpWidget(const SizedBox());
      c.dispose();
      unawaited(events.close());
      await tester.pump();
    },
  );
  testWidgets(
    'reading history stays in place during streaming and panel expansion restores its anchor',
    (tester) async {
      // The running shimmer never settles; advance layout and scroll frames.
      Future<void> finishMotion() async {
        for (var i = 0; i < 40; i++) {
          await tester.pump(const Duration(milliseconds: 16));
        }
      }

      for (var i = 0; i < 20; i++) {
        store.saveTurn('history-$i', 'completed', [
          ModelMessage(
            'assistant',
            'History message $i\n\nDetails about this result.',
            id: 'message-$i',
          ),
        ]);
      }
      final events = StreamController<ModelDelta>();
      final model = FakeModel((_) => events.stream);
      final c = coordinator(model);
      final ui = AiChatController(c);
      await tester.pumpWidget(
        host(
          AiChatView(
            coordinator: c,
            controller: ui,
            toolsEnabled: () => true,
            onSettings: () {},
            onExpand: () {},
          ),
        ),
      );
      await tester.pumpAndSettle();
      unawaited(c.send('new question', toolsEnabled: false));
      await finishMotion();
      final list = find.byType(CustomScrollView);
      await tester.drag(list, const Offset(0, 650));
      await finishMotion();
      final before = ui.anchorFor('panel');
      expect(before, isNotNull);
      expect(before!.atBottom, false);
      final position = tester
          .state<ScrollableState>(
            find.descendant(of: list, matching: find.byType(Scrollable)).first,
          )
          .position;
      final pixels = position.pixels;
      events.add(const ModelTextDelta('A streaming answer'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));
      await tester.pump(const Duration(milliseconds: 50));
      await finishMotion();
      expect(position.pixels, closeTo(pixels, 1));
      await tester.tap(find.byTooltip('More'));
      await finishMotion();
      await tester.tap(find.text('Expand on Home'));
      await finishMotion();
      await tester.pumpWidget(const SizedBox());
      await tester.pumpWidget(host(view(c, controller: ui)));
      await finishMotion();
      expect(ui.anchorFor('home')!.messageId, before.messageId);
      expect(
        find
            .byType(AiTextMessage)
            .evaluate()
            .map((e) => (e.widget as AiTextMessage).text),
        contains(startsWith('History message')),
      );
      expect(model.requests.length, 1);
      c.stop();
      await tester.pumpAndSettle();
      await tester.pumpWidget(const SizedBox());
      ui.dispose();
      c.dispose();
      unawaited(events.close());
      await tester.pump();
    },
  );
  testWidgets('reopening the chat from another page shows the latest message', (
    tester,
  ) async {
    for (var i = 0; i < 20; i++) {
      store.saveTurn('history-$i', 'completed', [
        ModelMessage(
          'assistant',
          'History message $i\n\nDetails about this result.',
          id: 'message-$i',
        ),
      ]);
    }
    final c = coordinator(FakeModel((_) => const Stream.empty()));
    final ui = AiChatController(c);
    await tester.pumpWidget(host(view(c, controller: ui)));
    await tester.pumpAndSettle();
    final list = find.byType(CustomScrollView);
    await tester.drag(list, const Offset(0, 650));
    await tester.pumpAndSettle();
    expect(ui.anchorFor('home')!.atBottom, false);
    // Leave and come back: a fresh view opens at the end.
    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(host(view(c, controller: ui)));
    await tester.pumpAndSettle();
    final position = tester
        .state<ScrollableState>(
          find.descendant(of: list, matching: find.byType(Scrollable)).first,
        )
        .position;
    expect(position.extentAfter, lessThan(1));
    await tester.pumpWidget(const SizedBox());
    ui.dispose();
    c.dispose();
  });
  testWidgets(
    'consecutive tools fold into a nested list and keep text boundaries',
    (tester) async {
      final c = coordinator(FakeModel((_) => const Stream.empty()));
      c.turns.add(
        ConversationTurn('grouped', [
          const ModelMessage(
            'assistant',
            '',
            id: 'calls',
            calls: [
              ModelToolCall('one', 'first_tool', '{}'),
              ModelToolCall('two', 'second_tool', '{}'),
            ],
          ),
          const ModelMessage('tool', '{"status":"success"}', callId: 'one'),
          const ModelMessage('tool', '{"status":"success"}', callId: 'two'),
          const ModelMessage('assistant', 'Results are ready.', id: 'reply'),
          const ModelMessage(
            'assistant',
            '',
            id: 'next',
            calls: [ModelToolCall('three', 'third_tool', '{}')],
          ),
          const ModelMessage('tool', '{"status":"success"}', callId: 'three'),
        ], status: 'completed'),
      );
      await tester.pumpWidget(host(view(c)));
      await tester.pumpAndSettle();
      expect(find.text('Tool calls · 2'), findsOneWidget);
      expect(find.text('First tool'), findsNothing);
      expect(find.text('Second tool'), findsNothing);
      expect(find.text('Tool calls · 1'), findsOneWidget);
      expect(find.text('Third tool'), findsNothing);
      await tester.tap(find.text('Tool calls · 1'));
      await tester.pumpAndSettle();
      expect(find.text('Third tool'), findsOneWidget);
      expect(find.text('Results are ready.'), findsOneWidget);
      await tester.tap(find.text('Tool calls · 2'));
      await tester.pumpAndSettle();
      expect(find.text('First tool'), findsOneWidget);
      expect(find.text('Second tool'), findsOneWidget);
      expect(find.text('Tool input'), findsNothing);
      await tester.tap(find.text('First tool'));
      await tester.pumpAndSettle();
      expect(find.textContaining('"status"'), findsOneWidget);
      await tester.tap(find.text('Tool calls · 2'));
      await tester.pumpAndSettle();
      expect(find.text('First tool'), findsNothing);
      await tester.pumpWidget(const SizedBox());
      c.dispose();
    },
  );
  testWidgets('expanded tool group survives new calls and stops shimmering', (
    tester,
  ) async {
    final c = coordinator(FakeModel((_) => const Stream.empty()));
    final turn = ConversationTurn('live-group', []);
    Widget group(int count, AiToolPhase phase) => host(
      AiToolExecutionGroup(
        coordinator: c,
        parts: List.generate(
          count,
          (i) => AiChatPart(
            id: 'call-$i',
            turn: turn,
            kind: AiPartKind.tool,
            tool: 'lookup_$i',
            phase: phase,
          ),
        ),
      ),
    );
    await tester.pumpWidget(group(1, AiToolPhase.running));
    expect(find.text('Lookup 0'), findsNothing);
    expect(tester.widget<AiShimmer>(find.byType(AiShimmer)).enabled, isTrue);
    await tester.tap(find.text('Tool calls · 1'));
    await tester.pump(const Duration(milliseconds: 250));
    expect(find.text('Lookup 0'), findsOneWidget);
    await tester.pumpWidget(group(3, AiToolPhase.success));
    await tester.pumpAndSettle();
    expect(find.text('Tool calls · 3'), findsOneWidget);
    expect(find.text('Lookup 0'), findsOneWidget);
    expect(find.text('Lookup 2'), findsOneWidget);
    expect(
      tester
          .widgetList<AiShimmer>(find.byType(AiShimmer))
          .every((w) => !w.enabled),
      isTrue,
    );
    await tester.pumpWidget(const SizedBox());
    c.dispose();
  });
  test('reused model call IDs keep distinct host cards and confirmation identities', () async {
    var round = 0;
    registry.register(
      RegisteredTool('lookup', 'Find', {}, (_) async => {'media': <Object?>[]}),
    );
    final model = FakeModel((_) async* {
      if (round++ < 2) {
        yield const ModelToolDelta(ModelToolCall('same-id', 'lookup', '{}'));
        yield const ModelCompleted('toolCalls');
      } else {
        yield const ModelCompleted('stop');
      }
    });
    final c = coordinator(model);
    await c.send('search', toolsEnabled: true);
    final adapter = FlyerChatAdapter(c);
    expect(
      adapter.chat.messages.map((m) => m.id).toSet().length,
      adapter.chat.messages.length,
    );
    expect(adapter.parts.values.where((p) => p.tool == 'lookup').length, 2);
    adapter.dispose();
    c.dispose();
  });
  testWidgets(
    'IME Enter never submits; desktop Enter sends and Shift+Enter does not',
    (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      await store.saveConfig(
        const AssistantConfig(cloudAllowed: true, hasKey: true),
        'test-key',
      );
      final model = FakeModel((_) async* {
        yield const ModelTextDelta('OK');
        yield const ModelCompleted('stop');
      });
      final c = coordinator(model);
      await tester.pumpWidget(host(view(c)));
      await tester.pumpAndSettle();
      await tester.tap(
        find.descendant(
          of: find.byKey(const ValueKey('ai-composer-input')),
          matching: find.byType(EditableText),
        ),
      );
      tester.testTextInput.updateEditingValue(
        const TextEditingValue(
          text: 'ni',
          composing: TextRange(start: 0, end: 2),
        ),
      );
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pump();
      expect(model.requests, isEmpty);
      tester.testTextInput.updateEditingValue(
        const TextEditingValue(text: 'Hello'),
      );
      await tester.pump();
      await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
      await tester.pump();
      expect(model.requests, isEmpty);
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      expect(model.requests.length, 1);
      await tester.pumpWidget(const SizedBox());
      c.dispose();
      debugDefaultTargetPlatformOverride = null;
    },
  );
  testWidgets(
    'host media results are cards; model JSON is just text and actions use host callbacks',
    (tester) async {
      registry.register(
        RegisteredTool(
          'find_media',
          'Find media',
          {},
          (_) async => {
            'media': [
              {'media_id': 'm1', 'title': 'A real film'},
            ],
            'sources': [
              {'source_id': 'offline', 'error_code': 'unavailable'},
            ],
          },
        ),
      );
      var round = 0;
      final model = FakeModel((_) async* {
        if (round++ == 0) {
          yield const ModelToolDelta(
            ModelToolCall('lookup', 'find_media', '{}'),
          );
          yield const ModelCompleted('toolCalls');
        } else {
          yield const ModelTextDelta('**Ready**');
          yield const ModelCompleted('stop');
        }
      });
      final c = coordinator(model);
      await c.send('find', toolsEnabled: true);
      Map<String, dynamic>? opened;
      await tester.pumpWidget(
        host(
          view(
            c,
            onOpen: (row) async {
              opened = row;
            },
          ),
        ),
      );
      await tester.pumpAndSettle();
      // Even one call is folded under the group, then its own step header.
      expect(find.text('A real film'), findsNothing);
      expect(find.textContaining('"media_id"'), findsNothing);
      expect(find.text('Ready'), findsOneWidget);
      await tester.tap(find.text('Tool calls · 1'));
      await tester.pumpAndSettle();
      expect(find.text('A real film'), findsNothing);
      await tester.tap(
        find.descendant(
          of: find.byType(AiToolExecutionCard),
          matching: find.byIcon(AppIcons.expand),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('A real film'), findsOneWidget);
      expect(
        find.textContaining('Some sources are unavailable'),
        findsOneWidget,
      );
      await tester.ensureVisible(find.text('Play'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Play'));
      await tester.pump();
      expect(opened?['media_id'], 'm1');
      expect(model.requests.length, 2);
      await tester.pumpWidget(const SizedBox());
      c.dispose();
    },
  );
  testWidgets(
    'confirmation stays bound to its invocation and never exposes raw arguments',
    (tester) async {
      var writes = 0, round = 0;
      registry.register(
        RegisteredTool(
          'change',
          'Change selected item',
          {'secret': const ToolField('string', required: true)},
          (_) async => {'changed': ++writes},
          readOnly: false,
          confirmation: true,
        ),
      );
      final model = FakeModel((_) async* {
        if (round++ == 0) {
          yield const ModelToolDelta(
            ModelToolCall('change-1', 'change', '{"secret":"do-not-display"}'),
          );
          yield const ModelCompleted('toolCalls');
        } else {
          yield const ModelCompleted('stop');
        }
      });
      final c = coordinator(model);
      final pending = c.send('change', toolsEnabled: true);
      await tester.pumpWidget(host(view(c)));
      await tester.pumpAndSettle();
      expect(c.confirmation, isNotNull);
      expect(writes, 0);
      expect(find.textContaining('do-not-display'), findsNothing);
      await tester.ensureVisible(find.text('Approve'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Approve'));
      await tester.pumpAndSettle();
      await pending;
      expect(writes, 1);
      c.decide(true, confirmationId: 'old');
      expect(writes, 1);
      await tester.pumpWidget(const SizedBox());
      c.dispose();
    },
  );
  for (final mode in [ThemeMode.light, ThemeMode.dark]) {
    for (final accepted in [true, false]) {
      testWidgets(
        'confirmation uses themed primary approval and disables after ${accepted ? 'approval' : 'cancellation'} in $mode',
        (tester) async {
          var writes = 0, round = 0;
          registry.register(
            RegisteredTool(
              'change',
              'Change selected item',
              {},
              (_) async => {'changed': ++writes},
              readOnly: false,
              confirmation: true,
            ),
          );
          final c = coordinator(
            FakeModel((_) async* {
              if (round++ == 0) {
                yield const ModelToolDelta(
                  ModelToolCall('change-1', 'change', '{}'),
                );
                yield const ModelCompleted('toolCalls');
              } else {
                yield const ModelCompleted('stop');
              }
            }),
          );
          final sending = c.send('change', toolsEnabled: true);
          await tester.pumpWidget(host(view(c), mode: mode));
          await tester.pumpAndSettle();
          final confirmation = c.confirmation!;
          final part = tester
              .widget<AiToolExecutionCard>(find.byType(AiToolExecutionCard))
              .part;
          // Keep the original confirmation card mounted to cover a stale card
          // while the coordinator continues the invocation.
          await tester.pumpWidget(
            host(
              AiToolExecutionCard(part: part, coordinator: c),
              mode: mode,
            ),
          );
          await tester.pumpAndSettle();
          final approve = find.widgetWithText(ShadButton, 'Approve');
          final cancel = find.widgetWithText(ShadButton, 'Cancel');
          expect(
            tester.widget<ShadButton>(approve).variant,
            ShadButtonVariant.primary,
          );
          expect(
            tester.widget<ShadButton>(cancel).variant,
            ShadButtonVariant.ghost,
          );
          expect(tester.widget<ShadButton>(approve).enabled, isTrue);
          expect(tester.widget<ShadButton>(cancel).enabled, isTrue);
          final colors = ShadTheme.of(tester.element(approve)).colorScheme;
          expect(
            find.descendant(
              of: approve,
              matching: find.byWidgetPredicate(
                (widget) =>
                    widget is DecoratedBox &&
                    widget.decoration is BoxDecoration &&
                    (widget.decoration as BoxDecoration).color ==
                        colors.primary,
              ),
            ),
            findsWidgets,
          );
          expect(
            DefaultTextStyle.of(tester.element(find.text('Approve')))
                .style
                .color,
            colors.primaryForeground,
          );
          expect(writes, 0);
          await tester.tap(accepted ? approve : cancel);
          await tester.pumpAndSettle();
          expect(await confirmation.decision.future, accepted);
          await sending;
          expect(writes, accepted ? 1 : 0);
          expect(tester.widget<ShadButton>(approve).enabled, isFalse);
          expect(tester.widget<ShadButton>(cancel).enabled, isFalse);
          await tester.tap(approve, warnIfMissed: false);
          await tester.tap(cancel, warnIfMissed: false);
          await tester.pumpAndSettle();
          expect(writes, accepted ? 1 : 0);
          await tester.pumpWidget(const SizedBox());
          c.dispose();
        },
      );
    }
  }
  testWidgets(
    'Markdown does not load remote images and large text fits narrow themes',
    (tester) async {
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(320, 800);
      final model = FakeModel((_) async* {
        yield const ModelCompleted('stop');
      });
      final c = coordinator(model);
      c.turns.add(
        ConversationTurn('markdown', [
          const ModelMessage(
            'assistant',
            '![poster](https://invalid.example/image.png)\n\n```dart\nlong_code_without_wrapping_long_code_without_wrapping();\n```',
            id: 'md',
          ),
        ], status: 'completed'),
      );
      for (final mode in [ThemeMode.light, ThemeMode.dark]) {
        for (final direction in TextDirection.values) {
          await tester.pumpWidget(
            host(
              MediaQuery(
                data: const MediaQueryData(
                  size: Size(320, 800),
                  textScaler: TextScaler.linear(1.7),
                ),
                child: Directionality(textDirection: direction, child: view(c)),
              ),
              mode: mode,
            ),
          );
          await tester.pumpAndSettle();
          expect(
            find.textContaining('Remote image not loaded'),
            findsOneWidget,
          );
          expect(tester.takeException(), isNull);
        }
      }
      await tester.pumpWidget(const SizedBox());
      c.dispose();
    },
  );
}
