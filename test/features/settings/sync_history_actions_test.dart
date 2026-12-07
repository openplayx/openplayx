import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:openplayx/capabilities/space/space_model.dart';
import 'package:openplayx/presentation/settings/account_sync_page.dart';
import 'package:openplayx/l10n/generated/app_localizations.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../app_test_host.dart';
import '../../data/sync/account_sync_test.dart' show setup, progress, resource;

class _History extends SpaceModel {
  _History(super.service);
  bool fail = false;
  final states = <String>[];
  @override
  Map<String, dynamic> cachedProgress(String resource) =>
      progress(version: 1, position: 10000);
  @override
  List<Map<String, dynamic>> cachedHistory(String resource) => [
    for (final event in ['complete', 'exit', 'seek_before', null, 'custom'])
      {
        'resource_uid': resource,
        'checkpoint_id': '$event',
        'session_id': 'session',
        'device_id': 'phone',
        'position_ms': 5000,
        'seq': 1,
        'event': event,
        'received_at': event == 'exit'
            ? '2020-06-15T01:05:32.891Z'
            : DateTime.utc(DateTime.now().year, 6, 15, 1, 5).toIso8601String(),
      },
  ];
  @override
  Future<Map<String, dynamic>> currentProgress(String resource) async {
    if (fail) throw StateError('offline');
    return cachedProgress(resource);
  }

  @override
  Future<List<Map<String, dynamic>>> history(String resource) async =>
      cachedHistory(resource);
  @override
  Future<void> setStateFor(String local, String state) async {
    if (fail) throw StateError('offline');
    states.add(state);
  }

  @override
  Future<void> restore(String resource, String checkpoint, int base) async =>
      throw StateError('version_conflict');
}

void main() {
  testWidgets(
    'history offers only clear and restore and survives their errors',
    (tester) async {
      tester.view.physicalSize = const Size(1100, 1600);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final h = setup((_) async => http.Response('{}', 200));
      final model = _History(h.sync);
      addTearDown(model.dispose);
      var edits = 0;
      await tester.pumpWidget(
        TestApp(
          home: Builder(
            builder: (context) => Scaffold(
              body: TextButton(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => SyncHistoryPage(
                      space: model,
                      resource: const {
                        'resource_uid': resource,
                        'local_id': 'local',
                        'name': 'Movie',
                      },
                      editMetadata: () async => edits++,
                    ),
                  ),
                ),
                child: const Text('History'),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('History'));
      await tester.pumpAndSettle();
      final l = AppLocalizations.of(
        tester.element(find.byType(SyncHistoryPage)),
      );
      Future<void> press(String text) async {
        final target = find.widgetWithText(ShadButton, text).last;
        await tester.ensureVisible(target);
        await tester.tap(target);
        await tester.pumpAndSettle();
      }

      String two(int n) => '$n'.padLeft(2, '0');
      String label(DateTime t) =>
          '${t.month}月${t.day}日 ${two(t.hour)}:${two(t.minute)}';
      final recent = DateTime.utc(DateTime.now().year, 6, 15, 1, 5).toLocal();
      final old = DateTime.utc(2020, 6, 15, 1, 5).toLocal();
      expect(find.text('${l.syncEventComplete} · ${label(recent)}'), findsOne);
      expect(find.text('${l.syncEventExit} · 2020年${label(old)}'), findsOne);
      await press(l.syncMediaOverrides);
      expect(edits, 1);
      for (final label in [
        l.syncCurrent,
        l.syncNow,
        l.syncStateWatched,
        l.syncStateUnwatched,
        l.syncReplace,
      ]) {
        expect(find.text(label), findsNothing);
      }
      await press(l.syncStateClear);
      expect(model.states, ['clear']);
      await press(l.syncRestore);
      await press(l.syncRestore);
      expect(
        find.byType(SyncHistoryPage),
        findsOneWidget,
        reason: 'A restore conflict preserves the current history route',
      );
      model.fail = true;
      await press(l.syncStateClear);
      expect(model.states, hasLength(1));
      expect(find.byType(SyncHistoryPage), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 5));
    },
  );
}
