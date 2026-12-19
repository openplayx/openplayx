import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/presentation/player/player_page.dart';
import 'package:openplayx_playback/playback.dart';

import '../../app_test_host.dart';
import 'player_page_test.dart' show FakeBackend;

class _DelayedOpenBackend extends FakeBackend {
  final replacementStarted = Completer<void>();
  final allowReplacement = Completer<void>();

  @override
  Future<void> open(Uri uri) async {
    if (uri.path == '/replacement') {
      replacementStarted.complete();
      await allowReplacement.future;
    }
    await super.open(uri);
  }
}

void main() {
  testWidgets('stopping during a title switch releases every stream once', (
    tester,
  ) async {
    final backend = _DelayedOpenBackend();
    final released = <String>[];
    SourceSelection stream(String path) => SourceSelection(
      path,
      PlayableStream(
        Uri.https('media.example.test', '/$path'),
        release: () async => released.add(path),
      ),
    );

    await tester.pumpWidget(TestApp(home: PlayerPage(backend: backend)));
    await tester.pumpAndSettle();
    final page = tester.state<PlayerPageState>(find.byType(PlayerPage));
    await page.playSelection(stream('original'));
    await tester.pumpAndSettle();
    expect(backend.opened.single.path, '/original');
    expect(released, isEmpty);

    final opening = page.playSelection(stream('replacement'));
    await tester.pump();
    expect(backend.replacementStarted.isCompleted, isTrue);
    expect(
      released,
      isEmpty,
      reason: 'The old stream stays leased during open',
    );

    final stopping = page.stopPlayback();
    await page.playSelection(stream('rejected'));
    expect(released, ['rejected']);
    expect(
      backend.stops,
      0,
      reason: 'Stop waits for the in-flight backend open',
    );

    backend.allowReplacement.complete();
    await opening;
    expect(await stopping, isTrue);
    await tester.pumpAndSettle();
    expect(backend.opened.map((uri) => uri.path), [
      '/original',
      '/replacement',
    ]);
    expect(released, ['rejected', 'original', 'replacement']);
    expect(backend.stops, 1);
    expect(backend.value.status, PlaybackStatus.idle);
    expect(find.text('replacement'), findsNothing);

    await tester.pumpWidget(const SizedBox());
    await tester.pump();
    expect(backend.released, isTrue);
    expect(released, ['rejected', 'original', 'replacement']);
  });
}
