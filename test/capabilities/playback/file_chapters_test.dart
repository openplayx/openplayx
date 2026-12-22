import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/playback/controllers/player_controller.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx_media/openplayx_media.dart';

import '../../support/player_harness.dart';

/// libmpv as the app sees it: it prepares before it replaces the old file,
/// which plays on until then.
class _Mpv extends ControlledBackend implements MacOSMpvBackend {
  _Mpv(super.log);
  Completer<void>? preparing;
  final asked = <String>[];

  @override
  Future<void> open(Uri uri) async {
    await preparing?.future;
    await super.open(uri);
  }

  @override
  Future<String> getProperty(String name) async {
    asked.add(opened.last.path);
    final file = opened.last.pathSegments.last;
    return '[{"time": 0, "title": "$file"}, {"time": 60, "title": "$file"}]';
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  testWidgets('chapters of the file that plays on are not those of the next', (
    tester,
  ) async {
    final backend = _Mpv(InteractionLog(tester.binding.clock.now));
    final sources = SourceManager();
    final controller = PlayerController(
      backend: backend,
      sources: sources,
      attempt: (action) async {
        await action();
        return true;
      },
      canControl: () => true,
      onSaveFailed: () {},
      onTitle: (_) {},
      onSleepFinished: () {},
      onCommandFailed: () {},
      onStatusChanged: () {},
      onBoostEnded: () {},
    );
    Future<void> open(String name) {
      controller.beginMedia(name);
      return controller.openSelection(
        SourceSelection(
          name,
          PlayableStream(Uri.https('media.example.test', '/$name')),
        ),
      );
    }

    String? title() => controller.chapters.items.firstOrNull?.name;

    await open('first');
    await tester.pump();
    expect(title(), 'first');

    backend.preparing = Completer<void>();
    final opening = open('second');
    backend.report(position: const Duration(seconds: 5));
    await tester.pump();
    expect(controller.chapters.items, isEmpty);
    backend.preparing!.complete();
    await opening;
    await tester.pump();
    expect(title(), 'second');
    expect(backend.asked, ['/first', '/second']);

    await tester.pumpWidget(const SizedBox());
    controller.dispose();
    await controller.releaseStream();
    backend.dispose();
    await sources.dispose();
  });
}
