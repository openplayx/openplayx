import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/metadata/metadata_queue_runner.dart';
import 'package:openplayx/capabilities/metadata/metadata_runtime.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/data/storage/app_directories.dart';
import 'package:openplayx/presentation/shell/state/snapshot_media.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';

import '../support/temp_paths.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('snapshot media is scanned into a file-backed library through its writer', () async {
    final temp = await Directory.systemTemp.createTemp('opx-snapshot-media-');
    final previous = PathProviderPlatform.instance;
    PathProviderPlatform.instance = TempPaths(
      await temp.resolveSymbolicLinks(),
    );
    addTearDown(() async {
      PathProviderPlatform.instance = previous;
      await temp.delete(recursive: true);
    });
    final support = await appSupportDirectory();
    const bookmarks = MethodChannel('openplayx/source_access');
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(
      bookmarks,
      (call) async => switch (call.method) {
        'create' => 'snapshot-bookmark',
        'restore' => '${support.path}/snapshot-media',
        'releaseAll' => null,
        _ => throw MissingPluginException(call.method),
      },
    );
    addTearDown(() => messenger.setMockMethodCallHandler(bookmarks, null));
    final library = await LibraryService.openPaths(
      '${support.path}/library.sqlite3',
      '${support.path}/configuration.sqlite3',
      startSync: false,
      watchExternalChanges: false,
    );
    final sources = SourceManager();
    final runtime = MetadataRuntime(
      library,
      sources,
      runnerFactory: () =>
          MetadataQueueRunner(library, sources, credentials: () async => null),
    );
    addTearDown(() async {
      await runtime.dispose();
      await sources.dispose();
      library.close();
    });
    library.followSources(sources);
    await runtime.start();

    final clip = base64Encode(
      await File('test/fixtures/test_video_short.mp4').readAsBytes(),
    );
    const poster =
        'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAACklEQVR4nGNgAAAAAgABSK+kcQAAAABJRU5ErkJggg==';
    await prepareSnapshotMedia(library, sources, {
      'sample.mp4': clip,
      'movie.jpg': poster,
      'series.jpg': poster,
    });
    expect(sources.configs.single.id, 'snapshot-media');
    expect(library.query(contentType: 'movie').single['title'], 'Sample Film');
    expect(
      library.query(contentType: 'series').single['title'],
      'Sample Series',
    );
  });
}
