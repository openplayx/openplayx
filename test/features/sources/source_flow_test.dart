import '../../app_test_host.dart';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/remote_access/remote_access_service.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/presentation/shell/app_shell.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:sqlite3/sqlite3.dart';

import '../player/player_page_test.dart' show FakeBackend;
import '../../support/library_test_helpers.dart';

class MemorySources extends SourceManager {
  final saved = <SourceConfig>[];
  RemoteNetwork network = const RemoteNetwork();
  @override
  RemoteNetwork get remoteNetwork => network;
  final secrets = <String>[];
  bool failBrowse = false;
  int releases = 0;
  @override
  List<SourceConfig> get configs => List.unmodifiable(saved);
  @override
  Future<void> load() async {}
  @override
  Future<void> reload() async {}
  @override
  Future<void> testDraft(SourceConfig config, String secret) async {}
  @override
  Future<void> save(SourceConfig config, String secret) async {
    config.validate();
    saved.removeWhere((c) => c.id == config.id);
    saved.add(config);
    secrets.add(secret);
  }

  @override
  Future<void> remove(String id) async {
    saved.removeWhere((c) => c.id == id);
    announce(SourceRemoved(id));
  }

  @override
  Future<BrowseResult> browse(String id, BrowseRequest request) async {
    if (failBrowse) {
      throw const PluginException('networkUnavailable', '测试服务不可用');
    }
    if (request.node == null) {
      return BrowseResult([
        SourceEntry(ResourceRef(id, 'folder'), 'Videos', isFolder: true),
      ]);
    }
    return BrowseResult([
      SourceEntry(ResourceRef(id, 'video'), 'Demo.mp4', isFolder: false),
    ]);
  }

  @override
  Future<PlayableStream> resolve(ResourceRef resource) async => PlayableStream(
    Uri.parse('http://127.0.0.1:18000/session'),
    release: () async {
      releases++;
    },
  );
}

void main() {
  testWidgets(
    'configure SMB, edit it, recover browse failure and play selected file',
    (tester) async {
      final library = LibraryService(sqlite3.openInMemory());
      addTearDown(library.close);
      final sources = MemorySources();
      final backend = FakeBackend();
      await tester.pumpWidget(
        TestApp(
          home: AppShell(backend: backend, sources: sources, library: library),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('nav-sources')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('add-source')));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.byKey(const ValueKey('add-video-smb')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('add-video-smb')));
      await tester.pumpAndSettle();
      final fields = find.byType(EditableText);
      await tester.enterText(fields.at(0), 'smb://localhost/media');
      await tester.enterText(fields.at(1), 'viewer');
      await tester.enterText(fields.at(2), 'password');
      expect(tester.widget<EditableText>(fields.at(2)).obscureText, isTrue);
      expect(find.text('名称（可选）'), findsNothing);
      await tester.ensureVisible(find.byKey(const ValueKey('advanced-smb')));
      await tester.tap(find.byKey(const ValueKey('advanced-smb')));
      await tester.pumpAndSettle();
      await tester.enterText(fields.at(3), 'NAS');
      await tester.tap(find.byKey(const ValueKey('advanced-smb')));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.byKey(const ValueKey('source-save')));
      await tester.tap(find.byKey(const ValueKey('source-save')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('将文件夹加入媒体库'));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('scan-progress-dialog')), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('scan-progress-browse')));
      await tester.pumpAndSettle();
      expect(sources.saved.single.kind, SourceKind.smb);
      expect(sources.secrets.single, 'password');
      // Each connection has a discoverable menu.
      final id = sources.saved.single.id;
      await tester.tap(find.byKey(ValueKey('source-menu-$id')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(ValueKey('source-edit-$id')));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.byKey(const ValueKey('advanced-smb')));
      await tester.tap(find.byKey(const ValueKey('advanced-smb')));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byType(EditableText).at(3),
        'Living Room NAS',
      );
      await tester.ensureVisible(find.text('保存'));
      await tester.tap(find.text('保存'));
      await tester.pumpAndSettle();
      sources.failBrowse = true;
      await tester.tap(find.byKey(ValueKey('source-menu-$id')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(ValueKey('source-browse-$id')));
      await tester.pumpAndSettle();
      expect(find.text('测试服务不可用'), findsOneWidget);
      sources.failBrowse = false;
      await tester.tap(find.text('重试'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Videos'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Demo.mp4'));
      await tester.pumpAndSettle();
      expect(
        backend.opened.single,
        Uri.parse('http://127.0.0.1:18000/session'),
      );
      expect(find.text('Demo.mp4'), findsOneWidget);
      await tester.pumpWidget(const SizedBox());
      await tester.pumpAndSettle();
      await tester.pump();
      expect(sources.releases, 1);
    },
  );

  testWidgets(
    'delete configuration requires confirmation and cancellation preserves it',
    (tester) async {
      final library = LibraryService(sqlite3.openInMemory());
      addTearDown(library.close);
      final sources = MemorySources()
        ..saved.add(
          const SourceConfig(
            id: 'nas',
            kind: SourceKind.smb,
            name: 'NAS',
            address: 'smb://localhost/media',
          ),
        );
      // As in the app: the library follows connection changes.
      library.followSources(sources);
      final media = library.register(
        const SourceEntry(
          ResourceRef('nas', '/media/film.mp4'),
          'Film.mp4',
          isFolder: false,
        ),
      );
      addToLibrary(
        library,
        media,
        fileSource: library.addFileSource('nas', name: 'Movies'),
      );
      await tester.pumpWidget(
        TestApp(
          home: AppShell(
            backend: FakeBackend(),
            sources: sources,
            library: library,
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('nav-sources')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('source-menu-nas')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('source-delete-nas')));
      await tester.pumpAndSettle();
      expect(find.text('将清除的本地数据'), findsOneWidget);
      expect(find.text('保留且不会删除'), findsOneWidget);
      expect(find.textContaining('及其 1 个文件源的媒体库索引'), findsOneWidget);
      await tester.tap(find.text('取消'));
      await tester.pumpAndSettle();
      expect(sources.saved, hasLength(1));
      await tester.tap(find.byKey(const ValueKey('source-menu-nas')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('source-delete-nas')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('confirm-remove-source')));
      await tester.pumpAndSettle();
      expect(sources.saved, isEmpty);
      // The connection's file sources and their media go with it.
      expect(library.fileSources(), isEmpty);
      expect(library.db.select('SELECT * FROM media'), isEmpty);
      await tester.pumpWidget(const SizedBox());
      await tester.pumpAndSettle();
    },
  );
}
