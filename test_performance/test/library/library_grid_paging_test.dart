import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/library/library_service.dart';
import 'package:openplayx/features/library/view/media_tiles.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../../test/app_test_host.dart';

void main() {
  testWidgets(
    '100 pages fetch once each; rebuilds and progress notifications reuse the snapshot',
    (tester) async {
      final library = LibraryService(sqlite3.openInMemory());
      addTearDown(library.close);
      library.transaction(() {
        library.repository.insertMedia('0', 'Film');
        library.repository.observeMembership('0', 1);
      });
      final offsets = <int>[];
      List<dynamic> fetch(int offset, int limit) {
        offsets.add(offset);
        return List.generate(limit, (i) => {'id': '${offset + i}'});
      }

      Widget page(String title) => TestApp(
        home: LibraryGridPage(
          title: title,
          service: library,
          fetch: fetch,
          tileBuilder: (_, row) => Text(row['id'] as String),
        ),
      );
      await tester.pumpWidget(page('Library'));
      await tester.pumpAndSettle();
      for (var i = 1; i < 100; i++) {
        final listener = tester
            .widget<NotificationListener<ScrollNotification>>(
              find
                  .byWidgetPredicate(
                    (w) =>
                        w is NotificationListener<ScrollNotification> &&
                        w.child is CustomScrollView,
                  )
                  .first,
            );
        listener.onNotification!(
          ScrollUpdateNotification(
            metrics: FixedScrollMetrics(
              minScrollExtent: 0,
              maxScrollExtent: 100,
              pixels: 100,
              viewportDimension: 600,
              axisDirection: AxisDirection.down,
              devicePixelRatio: 1,
            ),
            context: tester.element(find.byType(CustomScrollView).first),
          ),
        );
        tester.binding.scheduleFrame();
        await tester.pump();
        await tester.pump();
      }
      expect(offsets, List.generate(100, (i) => i * 60));
      await tester.pumpWidget(page('Rebuilt'));
      library.notifyChanged();
      await tester.pumpAndSettle();
      expect(offsets, hasLength(100));
      library.db.execute(
        "INSERT INTO artwork_selections VALUES ('0','poster','{}',0)",
      );
      library.notifyChanged();
      await tester.pumpAndSettle();
      expect(
        offsets,
        hasLength(100),
        reason:
            'A poster change patches one card without re-fetching loaded pages',
      );
      await tester.pumpWidget(const SizedBox());
    },
  );
  testWidgets(
    'one membership removal/addition repairs a loaded window without fetching its prefix',
    (tester) async {
      final library = LibraryService(sqlite3.openInMemory());
      addTearDown(library.close);
      library.transaction(() {
        for (var i = 1; i <= 180; i++) {
          library.repository.insertMedia('m$i', 'Movie $i');
          library.repository.observeMembership('m$i', i);
        }
      });
      final offsets = <int>[];
      await tester.pumpWidget(
        TestApp(
          home: LibraryGridPage(
            title: 'Repair',
            service: library,
            posterQuery: true,
            fetch: (offset, limit) {
              offsets.add(offset);
              return library.query(offset: offset, limit: limit);
            },
            tileBuilder: (_, row) => Text(row['id'] as String),
          ),
        ),
      );
      await tester.pumpAndSettle();
      for (var page = 0; page < 2; page++) {
        final listener = tester
            .widget<NotificationListener<ScrollNotification>>(
              find
                  .byWidgetPredicate(
                    (w) =>
                        w is NotificationListener<ScrollNotification> &&
                        w.child is CustomScrollView,
                  )
                  .first,
            );
        listener.onNotification!(
          ScrollUpdateNotification(
            metrics: FixedScrollMetrics(
              minScrollExtent: 0,
              maxScrollExtent: 100,
              pixels: 100,
              viewportDimension: 600,
              axisDirection: AxisDirection.down,
              devicePixelRatio: 1,
            ),
            context: tester.element(find.byType(CustomScrollView).first),
          ),
        );
        tester.binding.scheduleFrame();
        await tester.pump();
        await tester.pumpAndSettle();
      }
      expect(offsets, [0, 60, 120]);
      library.db.execute("DELETE FROM memberships WHERE media_id='m180'");
      library.notifyChanged();
      await tester.pumpAndSettle();
      expect(
        tester
            .widget<AdaptiveTileGrid>(find.byType(AdaptiveTileGrid))
            .itemCount,
        179,
      );
      library.transaction(() {
        library.repository.insertMedia('new', 'New');
        library.repository.observeMembership('new', 1000);
      });
      await tester.pumpAndSettle();
      expect(
        tester
            .widget<AdaptiveTileGrid>(find.byType(AdaptiveTileGrid))
            .itemCount,
        180,
      );
      expect(offsets, [0, 60, 120]);
      await tester.pumpWidget(const SizedBox());
    },
  );
}
