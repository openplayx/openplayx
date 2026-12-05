import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/display/screen_awake.dart';
import 'package:openplayx/capabilities/playback/controllers/player_controller.dart';
import 'package:openplayx/data/files/local_media_picker.dart';
import 'package:openplayx_playback/playback.dart';

import '../features/player/player_page_test.dart' show FakeBackend;

import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';

/// Opt-in bridge to package-media's native playback harness. It uses the real
/// library SQL and resolver, then copies only the resulting queue for the host.
void main() {
  final report = Platform.environment['OPX_XSP_REPORT'];
  test(
    'resolves the original XSP through the real library into a native queue',
    () async {
      final library = LibraryService(sqlite3.openInMemory(), startSync: false);
      final sources = SourceManager();
      addTearDown(() async {
        library.close();
        await sources.dispose();
      });
      final audio = File(
        '../test-materials/playback/fixtures/audio/original.dsm',
      ).absolute;
      final input = File(
        '../test-materials/playback/fixtures/reference/original.xsp',
      ).absolute;
      expect(await audio.exists(), isTrue);
      final scope = library.addFileSource('@local', name: 'Original audio');
      final id = library.register(
        SourceEntry(
          ResourceRef('@local', audio.path),
          'original.dsm',
          isFolder: false,
        ),
        localPath: audio.path,
      );
      final resource =
          library.repository.db.select(
                'SELECT id FROM resources WHERE media_id=?',
                [id],
              ).single['id']
              as String;
      library.repository.observeMedia(scope, id);
      library.repository.observeMembership(id, 1);
      library.repository.observeResource(scope, resource, 'original-fixture');
      final backend = FakeBackend();
      final controller = PlayerController(
        backend: backend,
        sources: sources,
        library: library,
        screenAwake: ScreenAwakeSession(
          coordinator: ScreenAwakeCoordinator(setEnabled: (_) async {}),
        ),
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
      try {
        controller.beginMedia('Original smart playlist');
        controller.setBackground(true);
        await controller.openLocal(LocalMedia(input.uri, 'original.xsp'));
        expect(controller.state.error, isNull);
        expect(backend.opened, hasLength(1));
        expect(backend.speeds, isNotEmpty);
        expect(backend.value.status, PlaybackStatus.paused);
        final playlist = File.fromUri(backend.opened.single);
        final queue = await playlist.readAsString();
        expect(queue, contains(audio.uri.toString()));
        final directory = Directory(report!);
        await directory.create(recursive: true);
        await File('${directory.path}/songs.m3u').writeAsString(queue);
        await controller.releaseStream();
        expect(await playlist.exists(), isFalse);
      } finally {
        controller.dispose();
        await controller.releaseStream();
        backend.dispose();
      }
    },
    skip: report == null
        ? 'Set OPX_XSP_REPORT to export the native playback queue'
        : false,
  );
}
