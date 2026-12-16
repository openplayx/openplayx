import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/data/configuration/source_credential_broker.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/presentation/shared/components/feedback/app_feedback.dart';
import 'package:openplayx/presentation/shared/foundations/icons/app_icons.dart';
import 'package:openplayx/presentation/sources/add_video_page.dart';
import 'package:openplayx/presentation/sources/controllers/source_form_controller.dart';
import 'package:openplayx/presentation/sources/file_source_browser_page.dart';
import 'package:openplayx/presentation/sources/scan_scope_page.dart';
import 'package:openplayx/presentation/sources/source_instance_form.dart';
import 'package:openplayx/presentation/sources/source_page.dart';
import 'package:openplayx/presentation/sources/source_presentation.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../app_test_host.dart';

class _GroupBSources extends SourceManager {
  _GroupBSources({
    List<SourceConfig>? configs,
    Map<String, SourceApplicationStatus>? appStatuses,
    Map<String, SourceAuthorization>? authStatuses,
    this.browseHandler,
    this.testConnectionHandler,
  }) : _items = List<SourceConfig>.of(configs ?? const []),
       _appStatuses = Map<String, SourceApplicationStatus>.of(
         appStatuses ?? const {},
       ),
       _authStatuses = Map<String, SourceAuthorization>.of(
         authStatuses ?? const {},
       );

  final List<SourceConfig> _items;
  final Map<String, SourceApplicationStatus> _appStatuses;
  final Map<String, SourceAuthorization> _authStatuses;
  final Future<BrowseResult> Function(String id, BrowseRequest request)?
  browseHandler;
  final Future<void> Function(String id)? testConnectionHandler;

  final List<String> testedConnectionIds = [];
  final List<(SourceConfig, String)> savedDrafts = [];

  @override
  List<SourceConfig> get configs => List.unmodifiable(_items);

  @override
  Future<void> load() async {}

  @override
  Future<void> reload() async {}

  @override
  SourceApplicationStatus applicationStatus(String id) {
    final config = _items.where((c) => c.id == id).firstOrNull;
    if (config != null && !config.enabled) {
      return SourceApplicationStatus.disabled;
    }
    return _appStatuses[id] ?? SourceApplicationStatus.saved;
  }

  @override
  SourceCredentialStatus credentialStatus(String id) => SourceCredentialStatus(
    _authStatuses[id] ?? SourceAuthorization.configured,
  );

  @override
  Future<void> testConnection(String id) async {
    testedConnectionIds.add(id);
    if (testConnectionHandler != null) {
      await testConnectionHandler!(id);
      return;
    }
    _appStatuses[id] = SourceApplicationStatus.ready;
    _authStatuses[id] = SourceAuthorization.verified;
  }

  @override
  Future<void> testDraft(SourceConfig config, String secret) async {}

  @override
  Future<void> save(SourceConfig config, String secret) async {
    savedDrafts.add((config, secret));
    final idx = _items.indexWhere((c) => c.id == config.id);
    if (idx >= 0) {
      _items[idx] = config;
    } else {
      _items.add(config);
    }
  }

  @override
  Future<BrowseResult> browse(String id, BrowseRequest request) async {
    if (browseHandler != null) {
      return browseHandler!(id, request);
    }
    return const BrowseResult([]);
  }
}

void main() {
  group('02-01.1 Source status icon/color + inline verify/repair', () {
    test('SourcePresentation.statusKind maps states to distinct icons', () {
      expect(
        SourcePresentation.statusKind(
          SourceApplicationStatus.ready,
          SourceAuthorization.verified,
        ),
        SourceStatusKind.ready,
      );
      expect(
        SourcePresentation.statusKind(
          SourceApplicationStatus.saved,
          SourceAuthorization.configured,
        ),
        SourceStatusKind.awaitingVerification,
      );
      expect(
        SourcePresentation.statusKind(
          SourceApplicationStatus.failed,
          SourceAuthorization.configured,
        ),
        SourceStatusKind.offline,
      );
      expect(
        SourcePresentation.statusKind(
          SourceApplicationStatus.ready,
          SourceAuthorization.rejected,
        ),
        SourceStatusKind.offline,
      );
      expect(
        SourcePresentation.statusKind(
          SourceApplicationStatus.disabled,
          SourceAuthorization.configured,
        ),
        SourceStatusKind.disabled,
      );

      final icons = SourceStatusKind.values
          .map(SourcePresentation.statusIcon)
          .toSet();
      expect(icons, {
        AppIcons.success,
        AppIcons.clock,
        AppIcons.error,
        AppIcons.pause,
      });
    });

    testWidgets(
      'SourcePage renders distinct status icons and inline verify/repair on 360px compact layout',
      (tester) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = const Size(360, 800);
        addTearDown(tester.view.resetDevicePixelRatio);
        addTearDown(tester.view.resetPhysicalSize);

        final verifyCompleter = Completer<void>();
        late _GroupBSources sources;
        sources = _GroupBSources(
          configs: const [
            SourceConfig(
              id: 's-ready',
              kind: SourceKind.smb,
              name: 'Ready NAS',
              address: 'smb://192.168.1.10/movies',
            ),
            SourceConfig(
              id: 's-await',
              kind: SourceKind.webdav,
              name: 'Pending WebDAV',
              address: 'https://dav.example.com/media',
            ),
            SourceConfig(
              id: 's-fail',
              kind: SourceKind.smb,
              name: 'Broken NAS',
              address: 'smb://192.168.1.11/share',
            ),
            SourceConfig(
              id: 's-disabled',
              kind: SourceKind.ftp,
              name: 'Paused FTP',
              address: 'ftp://192.168.1.12/files',
              enabled: false,
            ),
          ],
          appStatuses: const {
            's-ready': SourceApplicationStatus.ready,
            's-await': SourceApplicationStatus.saved,
            's-fail': SourceApplicationStatus.failed,
            's-disabled': SourceApplicationStatus.disabled,
          },
          authStatuses: const {
            's-ready': SourceAuthorization.verified,
            's-await': SourceAuthorization.configured,
            's-fail': SourceAuthorization.configured,
            's-disabled': SourceAuthorization.configured,
          },
          testConnectionHandler: (id) async {
            await verifyCompleter.future;
            sources._appStatuses[id] = SourceApplicationStatus.ready;
            sources._authStatuses[id] = SourceAuthorization.verified;
          },
        );
        addTearDown(sources.dispose);

        await tester.pumpWidget(TestApp(home: SourcePage(manager: sources)));
        await tester.pumpAndSettle();

        expect(
          tester
              .widget<Icon>(find.byKey(const ValueKey('source-status-icon-s-ready')))
              .icon,
          AppIcons.success,
        );
        expect(
          tester
              .widget<Icon>(find.byKey(const ValueKey('source-status-icon-s-await')))
              .icon,
          AppIcons.clock,
        );
        expect(
          tester
              .widget<Icon>(find.byKey(const ValueKey('source-status-icon-s-fail')))
              .icon,
          AppIcons.error,
        );
        expect(
          tester
              .widget<Icon>(
                find.byKey(const ValueKey('source-status-icon-s-disabled')),
              )
              .icon,
          AppIcons.pause,
        );

        expect(find.byKey(const ValueKey('source-verify-s-await')), findsOneWidget);
        expect(find.byKey(const ValueKey('source-repair-s-fail')), findsOneWidget);
        expect(find.byKey(const ValueKey('source-verify-s-ready')), findsNothing);
        expect(find.byKey(const ValueKey('source-repair-s-ready')), findsNothing);
        expect(find.byKey(const ValueKey('source-verify-s-disabled')), findsNothing);
        expect(tester.takeException(), isNull);

        // Tap inline verify -> shows loading then updates status to ready.
        await tester.tap(find.byKey(const ValueKey('source-verify-s-await')));
        await tester.pump();
        expect(sources.testedConnectionIds, ['s-await']);
        expect(
          find.descendant(
            of: find.byKey(const ValueKey('source-verify-s-await')),
            matching: find.byType(CircularProgressIndicator),
          ),
          findsOneWidget,
        );
        verifyCompleter.complete();
        await tester.pumpAndSettle();
        expect(find.byKey(const ValueKey('source-verify-s-await')), findsNothing);
        expect(
          tester
              .widget<Icon>(find.byKey(const ValueKey('source-status-icon-s-await')))
              .icon,
          AppIcons.success,
        );

        // Tap inline repair -> opens SourceInstanceForm for the failed source.
        await tester.tap(find.byKey(const ValueKey('source-repair-s-fail')));
        await tester.pumpAndSettle();
        expect(find.byType(SourceInstanceForm), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  });

  group('02-01.2-子1 FileSourceRow inline browse action', () {
    testWidgets(
      'FileSourceRow shows inline browse action, opens browser, and returning keeps parent expanded',
      (tester) async {
        final library = LibraryService(sqlite3.openInMemory());
        addTearDown(library.close);
        final sources = _GroupBSources(
          configs: const [
            SourceConfig(
              id: 'nas',
              kind: SourceKind.smb,
              name: 'Home NAS',
              address: 'smb://192.168.1.10/media',
            ),
          ],
          appStatuses: const {'nas': SourceApplicationStatus.ready},
          browseHandler: (id, request) async => const BrowseResult([
            SourceEntry(
              ResourceRef('nas', '/movies/Inception.mkv'),
              'Inception.mkv',
              isFolder: false,
            ),
          ]),
        );
        addTearDown(sources.dispose);

        final enabledId = library.addFileSource(
          'nas',
          root: '/movies',
          name: 'Movies',
        );
        final disabledId = library.addFileSource(
          'nas',
          root: '/archive',
          name: 'Archive',
        );
        library.setFileSourceEnabled(disabledId, false);

        await tester.pumpWidget(
          TestApp(
            home: SourcePage(manager: sources, library: library),
          ),
        );
        await tester.pumpAndSettle();

        // Expand connection row.
        await tester.tap(find.text('Home NAS'));
        await tester.pumpAndSettle();

        expect(
          find.byKey(ValueKey('file-source-browse-action-$enabledId')),
          findsOneWidget,
        );
        expect(
          find.byKey(ValueKey('file-source-browse-action-$disabledId')),
          findsNothing,
        );

        // Tap inline browse action.
        await tester.tap(
          find.byKey(ValueKey('file-source-browse-action-$enabledId')),
        );
        await tester.pumpAndSettle();
        expect(find.byType(FileSourceBrowserPage), findsOneWidget);
        expect(find.text('Inception.mkv'), findsOneWidget);

        // Pop back -> parent connection stays expanded.
        await tester.tap(find.byIcon(AppIcons.back));
        await tester.pumpAndSettle();
        expect(find.byKey(ValueKey('file-source-$enabledId')), findsOneWidget);
        expect(
          find.byKey(ValueKey('file-source-browse-action-$enabledId')),
          findsOneWidget,
        );
        expect(tester.takeException(), isNull);
      },
    );
  });

  group('02-03.1-子1 Browser full-path dialog distinguishes identical subfolders', () {
    testWidgets(
      'FileSourceBrowserPage shows leaf title and distinct full paths for identically named subfolders without ingesting',
      (tester) async {
        final library = LibraryService(sqlite3.openInMemory());
        addTearDown(library.close);
        final sources = _GroupBSources(
          configs: const [
            SourceConfig(
              id: 'nas',
              kind: SourceKind.smb,
              name: 'Home NAS',
              address: 'smb://192.168.1.10',
            ),
          ],
          browseHandler: (id, request) async {
            return switch (request.node?.id) {
              '/movies' => const BrowseResult([
                SourceEntry(
                  ResourceRef('nas', '/movies/Extras'),
                  'Extras',
                  isFolder: true,
                ),
              ]),
              '/tv' => const BrowseResult([
                SourceEntry(
                  ResourceRef('nas', '/tv/Extras'),
                  'Extras',
                  isFolder: true,
                ),
              ]),
              _ => const BrowseResult([]),
            };
          },
        );
        addTearDown(sources.dispose);

        Future<String> openAndReadFullPath({
          required String title,
          required String rootId,
        }) async {
          await tester.pumpWidget(
            TestApp(
              key: ValueKey('browser-app-$rootId'),
              home: FileSourceBrowserPage(
                key: ValueKey('browser-page-$rootId'),
                manager: sources,
                sourceId: 'nas',
                title: title,
                root: ResourceRef('nas', rootId),
              ),
            ),
          );
          await tester.pumpAndSettle();
          await tester.tap(find.text('Extras'));
          await tester.pumpAndSettle();
          expect(
            find.descendant(
              of: find.byKey(const ValueKey('browser-title-path-trigger')),
              matching: find.text('Extras'),
            ),
            findsOneWidget,
          );
          await tester.tap(
            find.byKey(const ValueKey('browser-title-path-trigger')),
          );
          await tester.pumpAndSettle();
          final fullPath = tester
              .widget<SelectableText>(
                find.byKey(const ValueKey('browser-full-path-text')),
              )
              .data!;
          await tester.tap(find.text('关闭'));
          await tester.pumpAndSettle();
          expect(
            find.byKey(const ValueKey('browser-full-path-text')),
            findsNothing,
          );
          return fullPath;
        }

        final pathA = await openAndReadFullPath(
          title: 'Movies',
          rootId: '/movies',
        );
        final pathB = await openAndReadFullPath(title: 'TV', rootId: '/tv');

        expect(pathA, 'Home NAS / Movies / movies / Extras');
        expect(pathB, 'Home NAS / TV / tv / Extras');
        expect(pathA, isNot(equals(pathB)));
        expect(library.fileSources(), isEmpty);
      },
    );
  });

  group('02-04.2-子1 AddVideoPage saved connection guidance & cancel safety', () {
    testWidgets(
      'saved connection rows display chooseFolder action, index-only footer, and cancel does not ingest',
      (tester) async {
        final library = LibraryService(sqlite3.openInMemory());
        addTearDown(library.close);
        final sources = _GroupBSources(
          configs: const [
            SourceConfig(
              id: 'nas',
              kind: SourceKind.smb,
              name: 'Living Room NAS',
              address: 'smb://192.168.1.10/media',
            ),
          ],
          browseHandler: (id, request) async => const BrowseResult([
            SourceEntry(
              ResourceRef('nas', '/media/Movies'),
              'Movies',
              isFolder: true,
            ),
          ]),
        );
        addTearDown(sources.dispose);

        await tester.pumpWidget(
          TestApp(
            home: AddVideoPage(sources: sources, library: library),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Living Room NAS'), findsOneWidget);
        expect(find.text('选择文件夹'), findsOneWidget);
        expect(
          find.text('点击已保存连接以选择文件夹。扫描仅建立媒体索引，不会下载或改动原文件。'),
          findsOneWidget,
        );

        await tester.tap(find.text('Living Room NAS'));
        await tester.pumpAndSettle();
        expect(find.byType(ScanScopePage), findsOneWidget);

        // Cancel back out of ScanScopePage without confirming.
        await tester.tap(find.byIcon(AppIcons.back));
        await tester.pumpAndSettle();
        expect(find.byType(AddVideoPage), findsOneWidget);
        expect(library.fileSources(), isEmpty);
      },
    );
  });

  group('02-08.1-子1 ScanScopePage live confirmation target path', () {
    testWidgets(
      'bottom confirmation bar updates target path when navigating in/out and cancel returns null',
      (tester) async {
        final sources = _GroupBSources(
          configs: const [
            SourceConfig(
              id: 'nas',
              kind: SourceKind.smb,
              name: 'Media NAS',
              address: 'smb://192.168.1.10',
            ),
          ],
          browseHandler: (id, request) async {
            if (request.node == null) {
              return const BrowseResult([
                SourceEntry(
                  ResourceRef('nas', '/Movies'),
                  'Movies',
                  isFolder: true,
                ),
              ]);
            }
            if (request.node!.id == '/Movies') {
              return const BrowseResult([
                SourceEntry(
                  ResourceRef('nas', '/Movies/4K'),
                  '4K',
                  isFolder: true,
                ),
              ]);
            }
            return const BrowseResult([]);
          },
        );
        addTearDown(sources.dispose);

        ScanScopeSelection? result = const ScanScopeSelection.entry(null);
        await tester.pumpWidget(
          TestApp(
            home: Builder(
              builder: (context) => Center(
                child: ShadButton(
                  onPressed: () async {
                    result = await Navigator.of(context)
                        .push<ScanScopeSelection>(
                          MaterialPageRoute(
                            builder: (_) => ScanScopePage(
                              sources: sources,
                              source: 'nas',
                              forHome: true,
                            ),
                          ),
                        );
                  },
                  child: const Text('open'),
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text('open'));
        await tester.pumpAndSettle();

        String targetText() => tester
            .widget<Text>(find.byKey(const ValueKey('scan-scope-target-path')))
            .data!;

        expect(targetText(), '当前目标路径：Media NAS');

        await tester.tap(find.text('Movies'));
        await tester.pumpAndSettle();
        expect(targetText(), '当前目标路径：Media NAS / Movies');

        await tester.tap(find.text('4K'));
        await tester.pumpAndSettle();
        expect(targetText(), '当前目标路径：Media NAS / Movies / 4K');

        await tester.tap(find.text('上一级'));
        await tester.pumpAndSettle();
        expect(targetText(), '当前目标路径：Media NAS / Movies');

        await tester.tap(find.byIcon(AppIcons.back));
        await tester.pumpAndSettle();
        expect(result, isNull);
      },
    );
  });

  group('02-10.1-子1 SMB port 445 inline feedback & credential preservation', () {
    test('SourceFormController.hasUnsupportedSmbPort validates URI and port', () {
      final sources = _GroupBSources();
      addTearDown(sources.dispose);
      final controller = SourceFormController(
        manager: sources,
        initialKind: SourceKind.smb,
        onFailure: (_) {},
      );
      addTearDown(controller.dispose);

      expect(controller.hasUnsupportedSmbPort, isFalse);

      controller.address.text = 'smb://192.168.1.10:4450/Movies';
      expect(controller.hasUnsupportedSmbPort, isTrue);

      controller.address.text = '192.168.1.10:4450';
      expect(controller.hasUnsupportedSmbPort, isTrue);

      controller.address.text = 'smb://192.168.1.10:445/Movies';
      expect(controller.hasUnsupportedSmbPort, isFalse);

      controller.port.text = '1445';
      expect(controller.hasUnsupportedSmbPort, isTrue);

      controller.port.text = '445';
      expect(controller.hasUnsupportedSmbPort, isFalse);

      controller.changeKind(SourceKind.webdav);
      controller.address.text = 'http://192.168.1.10:5005/dav';
      expect(controller.hasUnsupportedSmbPort, isFalse);
    });

    testWidgets(
      'SMB form shows inline port error, clears stale failure on edit, and preserves credentials for retry',
      (tester) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = const Size(1000, 1400);
        addTearDown(tester.view.resetDevicePixelRatio);
        addTearDown(tester.view.resetPhysicalSize);

        final sources = _GroupBSources();
        addTearDown(sources.dispose);
        String? boundId;

        await tester.pumpWidget(
          TestApp(
            home: SourceInstanceForm(
              manager: sources,
              initialKind: SourceKind.smb,
              providerSelected: true,
              onAddToHome: (id) async {
                boundId = id;
                return true;
              },
            ),
          ),
        );
        await tester.pumpAndSettle();

        // Fill address with unsupported port + credentials + domain.
        await tester.enterText(
          find.byKey(const ValueKey('地址')),
          'smb://192.168.1.10:4450/Movies',
        );
        await tester.enterText(find.byKey(const ValueKey('用户名')), 'alice');
        await tester.enterText(
          find.descendant(
            of: find.byKey(const ValueKey('密码')),
            matching: find.byType(EditableText),
          ),
          'secret123',
        );
        await tester.tap(find.byKey(const ValueKey('advanced-smb')));
        await tester.pumpAndSettle();
        await tester.enterText(
          find.byKey(const ValueKey('工作组（可选）')),
          'WORKGROUP',
        );
        await tester.pumpAndSettle();

        expect(
          find.byKey(const ValueKey('smb-port-restriction-error')),
          findsOneWidget,
        );

        // Submit fails with SMB port error and keeps filled credentials.
        await tester.tap(find.byKey(const ValueKey('source-save')));
        await tester.pumpAndSettle();
        expect(sources.savedDrafts, isEmpty);
        expect(find.byType(AppAlert), findsOneWidget);

        // Fix address -> inline error & stale submit failure clear, credentials remain.
        await tester.enterText(
          find.byKey(const ValueKey('地址')),
          'smb://192.168.1.10/Movies',
        );
        await tester.pumpAndSettle();
        expect(
          find.byKey(const ValueKey('smb-port-restriction-error')),
          findsNothing,
        );
        expect(find.byType(AppAlert), findsNothing);

        // Retry submit without retyping username/password/domain.
        await tester.tap(find.byKey(const ValueKey('source-save')));
        await tester.pumpAndSettle();
        expect(sources.savedDrafts, hasLength(1));
        expect(sources.savedDrafts.single.$1.address, 'smb://192.168.1.10/Movies');
        expect(sources.savedDrafts.single.$1.username, 'alice');
        expect(sources.savedDrafts.single.$1.domain, 'WORKGROUP');
        expect(sources.savedDrafts.single.$2, 'secret123');
        expect(boundId, isNotNull);
      },
    );
  });
}
