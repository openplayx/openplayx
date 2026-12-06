import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/data/configuration/source_configuration_service.dart';
import 'package:openplayx/data/sources/video_cache_pool.dart';
import 'package:openplayx/presentation/settings/video_cache_section.dart';
import 'package:openplayx/presentation/shared/components/settings/settings_section.dart';

import '../../app_test_host.dart';

class Cache extends VideoCachePool {
  Cache()
    : super(
        directory: () async => throw StateError('No filesystem in widget test'),
      );
  int used = 4 * 1024 * 1024,
      limit = VideoCachePool.defaultLimitBytes,
      clears = 0;
  bool fail = false;
  final events = StreamController<void>.broadcast();
  @override
  Stream<void> get changes => events.stream;
  @override
  Future<VideoCacheStats> stats() async => VideoCacheStats(used, limit, 1);
  @override
  Future<void> setLimit(int bytes) async {
    limit = bytes;
    used = min(used, bytes);
    events.add(null);
  }

  @override
  Future<void> clear() async {
    if (fail) throw const FileSystemException('fixture');
    clears++;
    used = 0;
    events.add(null);
  }

  @override
  Future<void> close() => events.close();
}

void main() {
  for (final width in [390.0, 1000.0]) {
    testWidgets('video cache settings defaults, quota and clear at $width', (
      tester,
    ) async {
      tester.view.physicalSize = Size(width, 1400);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final cache = Cache(),
          configuration = SourceConfigurationService(sqlite3.openInMemory());
      final sources = SourceManager(
        configuration: configuration,
        videoCache: cache,
      );
      addTearDown(() async {
        await sources.dispose();
        configuration.close();
        await cache.close();
      });
      await sources.load();
      await tester.pumpWidget(
        TestApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: VideoCacheSection(sources: sources),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('512 MB'), findsOneWidget);
      expect(find.text('4.0 MB'), findsOneWidget);
      final row = tester.widget<SettingsChoiceRow<int>>(
        find.byKey(const ValueKey('video-cache-limit')),
      );
      row.onChanged(1024);
      await tester.pumpAndSettle();
      expect(configuration.videoCacheQuotaMb(), 1024);
      expect(find.text('1 GB'), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('video-cache-clear')));
      await tester.pumpAndSettle();
      expect(find.text('清理视频缓存？'), findsOneWidget);
      await tester.tap(find.text('取消'));
      await tester.pumpAndSettle();
      expect(cache.clears, 0);
      await tester.tap(find.byKey(const ValueKey('video-cache-clear')));
      await tester.pumpAndSettle();
      if (width >= 800) {
        await tester.tap(find.widgetWithText(ShadButton, '清理视频缓存').last);
      } else {
        await tester.tap(find.text('清理视频缓存').last);
      }
      await tester.pumpAndSettle();
      expect(cache.clears, 1);
      expect(find.text('0 B'), findsOneWidget);
      expect(find.text('视频缓存已清理。'), findsOneWidget);
      await tester.pumpWidget(const SizedBox());
    });
  }
}
