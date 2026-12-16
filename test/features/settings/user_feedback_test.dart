import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/presentation/settings/settings_page.dart';
import 'package:openplayx/presentation/settings/user_feedback.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import '../../app_test_host.dart';

class _FeedbackTransport implements Transport {
  final envelopes = <SentryEnvelope>[];
  bool fail = false;

  Future<void> waitForSends(int count) async {
    await Future.doWhile(() async {
      if (envelopes.length >= count) return false;
      await Future<void>.delayed(const Duration(milliseconds: 10));
      return true;
    }).timeout(const Duration(seconds: 5));
  }

  @override
  Future<SentryId?> send(SentryEnvelope envelope) async {
    envelopes.add(envelope);
    return fail ? null : envelope.header.eventId;
  }
}

void main() {
  tearDown(() async {
    UserFeedbackForm.clearDraft();
    await Sentry.close();
  });

  Future<void> open(WidgetTester tester) async {
    await tester.pumpWidget(TestApp(home: const SettingsPage()));
    await tester.pumpAndSettle();
    final entry = find.byKey(const ValueKey('settings-user-feedback'));
    await tester.ensureVisible(entry);
    await tester.tap(entry);
    await tester.pumpAndSettle();
  }

  Future<_FeedbackTransport> initialize() async {
    final transport = _FeedbackTransport();
    await Sentry.init(
      (options) {
        options
          ..dsn = 'https://public@example.invalid/1'
          ..transport = transport;
        options.integrations.clear();
      },
      // Use Flutter form options without installing native integrations in tests.
      // ignore: invalid_use_of_internal_member
      options: SentryFlutterOptions(),
    );
    return transport;
  }

  testWidgets('disabled Sentry shows a localized message', (tester) async {
    await open(tester);
    expect(find.byType(UserFeedbackForm), findsNothing);
    expect(find.text('反馈功能暂不可用，请稍后重试。'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'settings feedback validates, sends without diagnostic attachment, and clears draft',
    (tester) async {
      final transport = await initialize();
      await open(tester);
      expect(find.byType(UserFeedbackForm), findsOneWidget);
      expect(
        find.byKey(const ValueKey('user-feedback-attach-diagnostics')),
        findsNothing,
      );
      expect(find.text('用户反馈'), findsWidgets);

      final submit = find.byKey(const ValueKey('user-feedback-submit'));
      await tester.ensureVisible(submit);
      await tester.tap(submit);
      await tester.pumpAndSettle();
      expect(find.text('请填写问题描述。'), findsOneWidget);
      expect(transport.envelopes, isEmpty);

      await tester.enterText(
        find.byKey(const ValueKey('user-feedback-message')),
        '播放时字幕没有显示',
      );
      await tester.pumpAndSettle();

      // Going back and re-entering preserves the draft.
      Navigator.of(tester.element(find.byType(UserFeedbackForm))).pop();
      await tester.pumpAndSettle();
      final entry = find.byKey(const ValueKey('settings-user-feedback'));
      await tester.ensureVisible(entry);
      await tester.tap(entry);
      await tester.pumpAndSettle();
      expect(find.text('播放时字幕没有显示'), findsOneWidget);

      await tester.ensureVisible(submit);
      await tester.runAsync(() async {
        await tester.tap(submit);
        await transport.waitForSends(1);
      });
      await tester.pumpAndSettle();
      expect(transport.envelopes, hasLength(1));
      final event =
          transport.envelopes.single.items.single.originalObject as SentryEvent;
      expect(event.type, 'feedback');
      expect(event.contexts.feedback?.message, '播放时字幕没有显示');
      expect(event.contexts.feedback?.associatedEventId, isNull);
      expect(find.byType(UserFeedbackForm), findsNothing);

      // Re-entering after submission starts with an empty draft.
      await tester.ensureVisible(entry);
      await tester.tap(entry);
      await tester.pumpAndSettle();
      expect(find.text('播放时字幕没有显示'), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('failed feedback keeps the message and allows retry', (
    tester,
  ) async {
    final transport = await initialize();
    transport.fail = true;
    await open(tester);
    final message = find.byKey(const ValueKey('user-feedback-message'));
    await tester.enterText(message, '字幕不同步');
    final submit = find.byKey(const ValueKey('user-feedback-submit'));
    await tester.ensureVisible(submit);
    await tester.runAsync(() async {
      await tester.tap(submit);
      await transport.waitForSends(1);
    });
    await tester.pumpAndSettle();
    expect(find.text('反馈发送失败，请重试。'), findsWidgets);
    expect(find.text('字幕不同步'), findsOneWidget);
    transport.fail = false;
    await tester.ensureVisible(submit);
    await tester.runAsync(() async {
      await tester.tap(submit);
      await transport.waitForSends(2);
    });
    await tester.pumpAndSettle();
    expect(transport.envelopes, hasLength(2));
    expect(find.byType(UserFeedbackForm), findsNothing);
  });
}
