import '../../app_test_host.dart';

import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/files/local_media_picker.dart';
import 'package:openplayx/data/configuration/configuration_database.dart';
import 'package:openplayx/features/player/view/player_page.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx_playback/playback.dart';
import 'package:sqlite3/sqlite3.dart';

import '../player/player_page_test.dart' show FakeBackend;

class ResumeBackend extends FakeBackend {
  final resumed = Completer<void>();
  @override
  Future<void> seek(Duration position) async {
    await super.seek(position);
    value = PlayerSnapshot(
      status: PlaybackStatus.playing,
      position: position,
      duration: const Duration(seconds: 60),
      canSeek: true,
    );
    if (!resumed.isCompleted) resumed.complete();
  }
}

void main() {
  testWidgets(
    'unregistered local playback resumes and saves a backward seek without joining a library',
    (tester) async {
      final service = LibraryService(sqlite3.openInMemory());
      expect(ConfigurationDatabase.dataAccount(service.configuration), isNull);
      expect(service.space.accountId, isNull);
      expect(service.space.spaceId, isNull);
      expect(service.space.enabled, isFalse);
      final backend = ResumeBackend();
      const ref = ResourceRef('@local', '/demo.mp4');
      service.register(
        const SourceEntry(ref, 'Demo', isFolder: false),
        localPath: '/demo.mp4',
      );
      final resource = service.resourceFor(ref)!['id'] as String;
      service.saveProgress(
        resource,
        service.beginSession(resource),
        const Duration(seconds: 30),
        const Duration(seconds: 60),
      );
      await tester.pumpWidget(
        TestApp(
          home: PlayerPage(
            backend: backend,
            libraryService: service,
            pickMedia: () async => LocalMedia(Uri.file('/demo.mp4'), 'Demo'),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.state<PlayerPageState>(find.byType(PlayerPage)).openFile();
      await tester.pump();
      for (var i = 0; i < 20 && !backend.resumed.isCompleted; i++) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 10)),
        );
        await tester.pump();
      }
      await tester.pumpAndSettle();
      expect(backend.seeks, [const Duration(seconds: 30)]);
      backend.value = const PlayerSnapshot(
        status: PlaybackStatus.paused,
        position: Duration(seconds: 10),
        duration: Duration(seconds: 60),
        canSeek: true,
      );
      await tester.pump();
      expect(service.checkpoint(resource)!['position'], 10000);
      expect(
        service.db
            .select('SELECT account_id FROM account_progress')
            .map((row) => row['account_id']),
        [ConfigurationDatabase.localOwner],
      );
      expect(
        service.configuration.select('SELECT * FROM account_sync'),
        isEmpty,
      );
      // Progress is kept, but media outside every file source is not shown
      // in continue watching.
      expect(service.continueWatching(), isEmpty);
      await tester.pumpWidget(const SizedBox());
      await tester.pumpAndSettle();
      service.close();
    },
  );
}
