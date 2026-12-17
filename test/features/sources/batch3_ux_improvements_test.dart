import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openplayx/capabilities/library/file_source.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/library/scan_status.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/presentation/sources/add_video_page.dart';
import 'package:openplayx/presentation/sources/controllers/source_form_controller.dart';
import 'package:openplayx/presentation/sources/file_source_browser_page.dart';
import 'package:openplayx/presentation/sources/scan_scope_page.dart';
import 'package:openplayx/presentation/sources/source_instance_form.dart';
import 'package:openplayx/presentation/sources/source_page.dart';
import 'package:openplayx/presentation/sources/widgets/scan_progress_sheet.dart';
import 'package:openplayx/presentation/sources/widgets/source_kind_icon.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../app_test_host.dart';
import 'source_flow_test.dart' show MemorySources;

class _DeepScrollSources extends MemorySources {
  bool failSubfolder = false;

  @override
  Future<BrowseResult> browse(String id, BrowseRequest request) async {
    if (request.node?.id == '/sub') {
      if (failSubfolder) {
        throw const PluginException('notFound', 'Folder missing');
      }
      return BrowseResult([
        for (var i = 0; i < 30; i++)
          SourceEntry(
            ResourceRef(id, '/sub/ep_$i.mp4'),
            'Episode $i.mp4',
            isFolder: false,
          ),
      ]);
    }
    return BrowseResult([
      SourceEntry(ResourceRef(id, '/sub'), 'Season 1', isFolder: true),
      for (var i = 0; i < 30; i++)
        SourceEntry(
          ResourceRef(id, '/root_$i.mp4'),
          'Root $i.mp4',
          isFolder: false,
        ),
    ]);
  }
}

void main() {
  group('[02-02.1] Remove source confirmation', () {
    testWidgets(
      'SourcePage shows Remove source title, destructive confirm, and local-cleared vs remote-kept blocks',
      (tester) async {
        final library = LibraryService(sqlite3.openInMemory());
        addTearDown(library.close);
        final sources = MemorySources()
          ..saved.add(
            const SourceConfig(
              id: 'nas',
              kind: SourceKind.smb,
              name: 'Home NAS',
              address: 'smb://192.168.1.10/media',
            ),
          );
        addTearDown(sources.dispose);
        library.followSources(sources);
        library.addFileSource('nas', name: 'Movies');

        await tester.pumpWidget(
          TestApp(home: SourcePage(manager: sources, library: library)),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.byKey(const ValueKey('source-menu-nas')));
        await tester.pumpAndSettle();
        expect(find.text('移除来源'), findsOneWidget);

        await tester.tap(find.byKey(const ValueKey('source-delete-nas')));
        await tester.pumpAndSettle();

        expect(find.text('移除来源「Home NAS」？'), findsOneWidget);
        expect(
          find.byKey(const ValueKey('remove-source-cleared-block')),
          findsOneWidget,
        );
        expect(
          find.byKey(const ValueKey('remove-source-kept-block')),
          findsOneWidget,
        );
        expect(find.text('将清除的本地数据'), findsOneWidget);
        expect(find.text('保留且不会删除'), findsOneWidget);
        expect(find.text('远端服务器或本地磁盘上的原始文件不会被删除。'), findsOneWidget);
        expect(find.text('取消'), findsOneWidget);
        expect(
          find.byKey(const ValueKey('confirm-remove-source')),
          findsOneWidget,
        );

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
      },
    );
  });

  group('[02-03.2] Source file browser remembers folder stack & scroll offset', () {
    testWidgets(
      'FileSourceBrowserPage restores folder stack and scroll offset on re-entry and falls back to root on missing folder',
      (tester) async {
        final sources = _DeepScrollSources();
        addTearDown(sources.dispose);

        await tester.pumpWidget(
          TestApp(
            home: FileSourceBrowserPage(
              manager: sources,
              sourceId: 's1',
              title: 'NAS',
            ),
          ),
        );
        await tester.pumpAndSettle();

        // Enter subfolder and scroll down.
        await tester.tap(find.text('Season 1'));
        await tester.pumpAndSettle();
        expect(find.text('Episode 0.mp4'), findsOneWidget);

        final scrollable = find.byType(Scrollable);
        await tester.drag(scrollable, const Offset(0, -400));
        await tester.pumpAndSettle();
        final scrolledOffset = tester
            .state<ScrollableState>(scrollable)
            .position
            .pixels;
        expect(scrolledOffset, greaterThan(100));

        // Leave page (unmount) and re-enter.
        await tester.pumpWidget(TestApp(home: const SizedBox()));
        await tester.pumpAndSettle();

        await tester.pumpWidget(
          TestApp(
            home: FileSourceBrowserPage(
              manager: sources,
              sourceId: 's1',
              title: 'NAS',
            ),
          ),
        );
        await tester.pumpAndSettle();

        // Subfolder title and scroll position are restored.
        expect(find.text('Season 1'), findsOneWidget);
        final restoredOffset = tester
            .state<ScrollableState>(find.byType(Scrollable))
            .position
            .pixels;
        expect(restoredOffset, closeTo(scrolledOffset, 2.0));

        // Leave again, make subfolder fail, and verify graceful fallback to root.
        await tester.pumpWidget(TestApp(home: const SizedBox()));
        await tester.pumpAndSettle();
        sources.failSubfolder = true;

        await tester.pumpWidget(
          TestApp(
            home: FileSourceBrowserPage(
              manager: sources,
              sourceId: 's1',
              title: 'NAS',
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text('Root 0.mp4'), findsOneWidget);
      },
    );
  });

  group('[02-04.1 / 02-05.1 / 02-06.1] AddVideoPage flattened layout', () {
    testWidgets(
      'first screen shows common sources, saved connections, and expanded media server / network / cloud groups with logos',
      (tester) async {
        final library = LibraryService(sqlite3.openInMemory());
        addTearDown(library.close);
        final sources = MemorySources()
          ..saved.add(
            const SourceConfig(
              id: 'saved-1',
              kind: SourceKind.jellyfin,
              name: 'My Jellyfin',
              address: 'http://192.168.1.20:8096',
            ),
          );
        addTearDown(sources.dispose);

        await tester.pumpWidget(
          TestApp(home: AddVideoPage(sources: sources, library: library)),
        );
        await tester.pumpAndSettle();

        // Common sources & saved connections visible on first screen.
        expect(
          find.byKey(const ValueKey('source-common-section')),
          findsOneWidget,
        );
        expect(find.byKey(const ValueKey('add-video-local')), findsOneWidget);
        expect(
          find.byKey(const ValueKey('add-video-quick-jellyfin')),
          findsOneWidget,
        );
        expect(
          find.byKey(const ValueKey('add-video-quick-smb')),
          findsOneWidget,
        );
        expect(find.text('My Jellyfin'), findsOneWidget);

        // Expanded protocol groups with direct protocol rows and brand logos.
        expect(
          find.byKey(const ValueKey('source-category-mediaServer')),
          findsOneWidget,
        );
        expect(
          find.byKey(const ValueKey('source-category-network')),
          findsOneWidget,
        );
        expect(
          find.byKey(const ValueKey('source-category-cloud')),
          findsOneWidget,
        );
        for (final kind in [
          SourceKind.jellyfin,
          SourceKind.plex,
          SourceKind.emby,
          SourceKind.dlna,
          SourceKind.smb,
          SourceKind.ftp,
          SourceKind.sftp,
          SourceKind.webdav,
          SourceKind.googledrive,
          SourceKind.onedrive,
          SourceKind.dropbox,
          SourceKind.s3,
        ]) {
          expect(find.byKey(ValueKey('add-video-${kind.name}')), findsOneWidget);
        }
        expect(find.byType(SourceKindIcon), findsWidgets);

        // Tapping a protocol goes directly to SourceInstanceForm.
        await tester.ensureVisible(
          find.byKey(const ValueKey('add-video-jellyfin')),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('add-video-jellyfin')));
        await tester.pumpAndSettle();
        expect(find.byType(SourceInstanceForm), findsOneWidget);
      },
    );
  });

  group('[补-02-05] Scope overlap detection', () {
    test(
      'detectScopeOverlaps identifies exact, coveredByExisting, coversExisting, and ignores disjoint/sync rows',
      () {
        final library = LibraryService(sqlite3.openInMemory());
        addTearDown(library.close);

        library.addFileSource('nas', root: '/Movies/Action', name: 'Action');
        library.addFileSource('other', root: '/Movies', name: 'Other NAS');

        // Exact duplicate (normalized slashes)
        final exact = library.detectScopeOverlaps('nas', 'Movies/Action/');
        expect(exact, hasLength(1));
        expect(exact.single.kind, ScopeOverlapKind.exact);

        // Child covered by existing parent
        final child = library.detectScopeOverlaps(
          'nas',
          '/Movies/Action/2025',
        );
        expect(child, hasLength(1));
        expect(child.single.kind, ScopeOverlapKind.coveredByExisting);

        // Parent covers existing child
        final parent = library.detectScopeOverlaps('nas', '/Movies');
        expect(parent, hasLength(1));
        expect(parent.single.kind, ScopeOverlapKind.coversExisting);

        // Empty root covers existing subfolder
        final rootOverlap = library.detectScopeOverlaps('nas', '');
        expect(rootOverlap, hasLength(1));
        expect(rootOverlap.single.kind, ScopeOverlapKind.coversExisting);

        // Disjoint sibling
        final sibling = library.detectScopeOverlaps('nas', '/Movies/Drama');
        expect(sibling, isEmpty);

        // Prefix lookalike (/Movies/Action2 is NOT inside /Movies/Action)
        final lookalike = library.detectScopeOverlaps(
          'nas',
          '/Movies/Action2',
        );
        expect(lookalike, isEmpty);
      },
    );

    testWidgets(
      'ScanScopePage warns on overlap and lets user adjust, reuse existing, or import anyway',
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
        addTearDown(sources.dispose);

        // Existing subfolder under 'nas'
        final existingId = library.addFileSource(
          'nas',
          root: 'folder',
          name: 'Videos',
        );

        ScanScopeSelection? result;
        await tester.pumpWidget(
          TestApp(
            home: Builder(
              builder: (context) => TextButton(
                onPressed: () async {
                  result = await Navigator.of(context).push<ScanScopeSelection>(
                    MaterialPageRoute(
                      builder: (_) => ScanScopePage(
                        sources: sources,
                        source: 'nas',
                        library: library,
                        forHome: true,
                      ),
                    ),
                  );
                },
                child: const Text('Open'),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text('Open'));
        await tester.pumpAndSettle();

        // Root overlaps existing subfolder 'folder'.
        expect(
          find.byKey(const ValueKey('scope-overlap-banner')),
          findsOneWidget,
        );
        expect(find.textContaining('所选上级目录包含已入库的子目录'), findsOneWidget);

        await tester.tap(find.text('将文件夹加入媒体库'));
        await tester.pumpAndSettle();
        expect(
          find.byKey(const ValueKey('scope-overlap-adjust')),
          findsOneWidget,
        );
        expect(
          find.byKey(const ValueKey('scope-overlap-continue')),
          findsOneWidget,
        );
        expect(
          find.byKey(const ValueKey('scope-overlap-reuse')),
          findsOneWidget,
        );

        // Adjust stays on ScanScopePage.
        await tester.tap(find.byKey(const ValueKey('scope-overlap-adjust')));
        await tester.pumpAndSettle();
        expect(find.byType(ScanScopePage), findsOneWidget);

        // Reuse returns the existing FileSource.
        await tester.tap(find.text('将文件夹加入媒体库'));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('scope-overlap-reuse')));
        await tester.pumpAndSettle();
        expect(result?.reused?.id, existingId);
      },
    );
  });

  group('[02-08.2] In-flow scan progress dialog', () {
    testWidgets(
      'displays live progress, completion state, failure retry, and start browsing entry',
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
        addTearDown(sources.dispose);

        final bindingId = library.addFileSource('nas', name: 'Movies');
        library.repository.markScanFailed('Network down', bindingId);

        await tester.pumpWidget(
          TestApp(
            home: Builder(
              builder: (context) => TextButton(
                onPressed: () async {
                  await showScanProgressDialog(
                    context,
                    library: library,
                    sources: sources,
                    bindingId: bindingId,
                    title: 'Movies',
                  );
                },
                child: const Text('Show Progress'),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text('Show Progress'));
        await tester.pumpAndSettle();

        expect(
          find.byKey(const ValueKey('scan-progress-dialog')),
          findsOneWidget,
        );
        expect(find.text('入库扫描失败'), findsOneWidget);
        expect(find.text('Network down'), findsOneWidget);
        expect(
          find.byKey(const ValueKey('scan-progress-retry')),
          findsOneWidget,
        );

        // Retry triggers a scan that completes and finds Demo.mp4.
        await tester.tap(find.byKey(const ValueKey('scan-progress-retry')));
        await tester.pumpAndSettle();
        expect(
          library.fileSourceList().single.status,
          ScanStatus.done,
        );
        expect(find.text('入库扫描完成'), findsOneWidget);
        expect(find.text('已发现 1 个媒体文件'), findsOneWidget);
        expect(find.text('开始浏览'), findsOneWidget);

        await tester.tap(find.byKey(const ValueKey('scan-progress-browse')));
        await tester.pumpAndSettle();
        expect(
          find.byKey(const ValueKey('scan-progress-dialog')),
          findsNothing,
        );
      },
    );
  });

  group('[02-09.1] Local folder picker status and prominent folder name', () {
    testWidgets(
      'distinguishes cancelled, permissionDenied, emptyOrNoVideos, and ready states',
      (tester) async {
        final sources = MemorySources();
        addTearDown(sources.dispose);

        // 1. Cancelled
        await tester.pumpWidget(
          TestApp(
            home: SourceInstanceForm(
              key: UniqueKey(),
              manager: sources,
              initialKind: SourceKind.local,
              providerSelected: true,
              chooseDirectory: () async => null,
            ),
          ),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('local-choose-folder')));
        await tester.pumpAndSettle();
        expect(
          find.byKey(const ValueKey('local-folder-status-cancelled')),
          findsOneWidget,
        );

        // 2. Permission denied
        await tester.pumpWidget(
          TestApp(
            home: SourceInstanceForm(
              key: UniqueKey(),
              manager: sources,
              initialKind: SourceKind.local,
              providerSelected: true,
              chooseDirectory: () async =>
                  throw PlatformException(code: 'PERMISSION_DENIED'),
            ),
          ),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('local-choose-folder')));
        await tester.pumpAndSettle();
        expect(
          find.byKey(const ValueKey('local-folder-status-permission')),
          findsOneWidget,
        );

        // 3. Empty / no videos
        await tester.pumpWidget(
          TestApp(
            home: SourceInstanceForm(
              key: UniqueKey(),
              manager: sources,
              initialKind: SourceKind.local,
              providerSelected: true,
              chooseDirectory: () async => '/Users/alex/Downloads/EmptyDir',
              checkLocalFolderHasVideos: (_) async => false,
            ),
          ),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('local-choose-folder')));
        await tester.pumpAndSettle();
        expect(
          find.byKey(const ValueKey('local-folder-status-empty')),
          findsOneWidget,
        );
        expect(find.byKey(const ValueKey('local-folder-name')), findsOneWidget);
        expect(find.text('EmptyDir'), findsOneWidget);
        expect(find.text('/Users/alex/Downloads/EmptyDir'), findsOneWidget);
      },
    );

    test(
      'SourceFormController probes real local folder for supported video files',
      () async {
        final sources = MemorySources();
        addTearDown(sources.dispose);
        final tempDir = await Directory.systemTemp.createTemp('opx_local_');
        addTearDown(() => tempDir.delete(recursive: true));
        await File('${tempDir.path}/clip.mp4').writeAsBytes(const [0]);
        final expectedName = tempDir.path.split(Platform.pathSeparator).last;

        final controller = SourceFormController(
          manager: sources,
          initialKind: SourceKind.local,
          chooseDirectory: () async => tempDir.path,
          onFailure: (_) {},
        );
        addTearDown(controller.dispose);
        await controller.pickDirectory();
        expect(controller.localPickStatus, LocalFolderPickStatus.ready);
        expect(controller.localFolderName, expectedName);
      },
    );
  });
}
