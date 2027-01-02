import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/assistant/plugins/external/external_file_transfer.dart';
import 'package:openplayx/assistant/plugins/external/external_service_registry.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/presentation/assistant/state/ai_tool_labels.dart';
import 'package:openplayx/presentation/assistant/widgets/external_download_tasks_view.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../app_test_host.dart';

class _Transfers extends ExternalFileTransfers {
  _Transfers(Database db)
    : super(
        db: db,
        services: ExternalServiceRegistry(db: db),
        sources: SourceManager(),
      );

  final _updates = StreamController<String>.broadcast();
  final cancelled = <String>[];
  final retried = <String>[];
  Map<String, dynamic>? _task;

  void update(Map<String, dynamic> task) {
    _task = task;
    _updates.add(task['task_id'] as String);
  }

  @override
  Stream<String> get changes => _updates.stream;

  @override
  Map<String, dynamic>? task(String id) =>
      _task?['task_id'] == id ? _task : null;

  @override
  List<Map<String, dynamic>> tasks() => [?_task];

  @override
  Map<String, dynamic> cancel(String id) {
    cancelled.add(id);
    final result = {...task(id)!, 'status': 'cancelling'};
    update(result);
    return result;
  }

  @override
  Future<Map<String, dynamic>> retry(String id) async {
    retried.add(id);
    final result = {...task(id)!, 'status': 'queued', 'error': null};
    update(result);
    return result;
  }

  @override
  Future<void> dispose() async {
    await _updates.close();
    await sources.dispose();
    await super.dispose();
  }
}

void main() {
  late _Transfers transfers;

  setUp(() {
    final db = sqlite3.openInMemory();
    transfers = _Transfers(db);
    addTearDown(db.close);
    addTearDown(transfers.dispose);
  });

  testWidgets('download list updates progress, cancellation and retry', (
    tester,
  ) async {
    await tester.pumpWidget(
      TestApp(home: ExternalDownloadTasksPage(transfers: transfers)),
    );
    const media = {
      'task_id': 'episode',
      'resource_name': ' Episode 1 ',
      'transferred_bytes': 4096,
      'total_bytes': 8192,
      'progress': 0.5,
    };
    const cancelKey = ValueKey('download-task-cancel-episode');
    const retryKey = ValueKey('download-task-retry-episode');
    transfers.update({...media, 'status': 'running'});
    await tester.pumpAndSettle();

    expect(find.text('Episode 1'), findsOneWidget);
    expect(find.textContaining('4.0 KB / 8.0 KB'), findsOneWidget);
    expect(tester.widget<ShadProgress>(find.byType(ShadProgress)).value, 0.5);
    await tester.tap(find.byKey(cancelKey));
    await tester.pumpAndSettle();
    expect(transfers.cancelled, ['episode']);
    expect(tester.widget<ShadButton>(find.byKey(cancelKey)).onPressed, isNull);

    transfers.update({...media, 'status': 'failed'});
    await tester.pumpAndSettle();
    expect(find.byType(ShadProgress), findsNothing);
    await tester.tap(find.byKey(retryKey));
    await tester.pumpAndSettle();
    expect(transfers.retried, ['episode']);
    expect(find.byKey(retryKey), findsNothing);
    expect(find.byKey(cancelKey), findsOneWidget);
  });

  testWidgets('open transfer detail waits for a playable reference', (
    tester,
  ) async {
    const media = {
      'task_id': 'video',
      'name': 'A video',
      'status': 'succeeded',
      'transferred_bytes': 4096,
    };
    transfers.update(media);
    final played = <Object?>[];
    final added = <Object?>[];
    await tester.pumpWidget(
      TestApp(
        home: ExternalDownloadTasksPage(
          transfers: transfers,
          onPlayMedia: (task) async => played.add(task['ref']),
          onAddToLibrary: (task) async => added.add(task['ref']),
        ),
      ),
    );
    await tester.tap(find.byKey(const ValueKey('download-task-video')));
    await tester.pumpAndSettle();

    final awaitingPath = find.byKey(const ValueKey('transfer-awaiting-path'));
    final play = find.byKey(const ValueKey('transfer-play-now'));
    final add = find.byKey(const ValueKey('transfer-add-to-library'));
    expect(awaitingPath, findsOneWidget);
    expect(play, findsNothing);
    expect(add, findsNothing);

    transfers.update({...media, 'ref': 'ready-ref'});
    await tester.pumpAndSettle();
    expect(awaitingPath, findsNothing);
    await tester.tap(play);
    await tester.tap(add);
    expect(played, ['ready-ref']);
    expect(added, ['ready-ref']);
  });

  // OPENP-16: the detail showed the error code itself.
  testWidgets('says why a transfer stopped and what it left behind', (
    tester,
  ) async {
    late BuildContext context;
    await tester.pumpWidget(
      TestApp(
        home: Builder(
          builder: (value) {
            context = value;
            return const SizedBox();
          },
        ),
      ),
    );
    for (final code in [
      'external_service_unreachable',
      'external_network_unavailable',
      'external_token_missing',
      'external_read_permission_required',
      'external_service_removed',
      'external_service_changed',
      'external_file_http_404',
      'external_file_http_500',
      'external_file_changed_or_range_unsupported',
      'insufficient_cache_space:use_stream',
      'cache_space_unavailable:use_stream',
      'permissionDenied:source.write',
      'sourceNotWritable',
      'target_source_unavailable',
      'target_source_permissionDenied',
      'target_source_conflict',
      'target_source_unreachable_or_write_failed',
      'target_source_anything_new',
      'transfer_failed',
    ]) {
      final text = AiToolLabels.transferError(context, {'error': code});
      expect(text, isNotEmpty, reason: code);
      expect(text, isNot(contains('_')), reason: code);
    }

    const media = {'task_id': 'video', 'name': 'A video'};
    transfers.update({
      ...media,
      'status': 'failed',
      'error': 'target_source_writeFailed',
      'leftover_file': '/movie/.openplayx-1.part',
    });
    await tester.pumpWidget(
      TestApp(home: ExternalDownloadTasksPage(transfers: transfers)),
    );
    await tester.tap(find.byKey(const ValueKey('download-task-video')));
    await tester.pumpAndSettle();
    expect(find.textContaining('target_source'), findsNothing);
    expect(find.textContaining('/movie/.openplayx-1.part'), findsOneWidget);

    transfers.update({...media, 'status': 'cancelled', 'error': 'target_source_cancelled'});
    await tester.pumpAndSettle();
    expect(find.textContaining('cancelled'), findsNothing);
  });
}
