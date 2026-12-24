import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx_playback/playback.dart';
import 'package:openplayx/capabilities/media_processing/season_skip_service.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/presentation/player/widgets/player_skip_prompt.dart';
import 'package:openplayx/presentation/player/widgets/player_theme.dart';
import 'package:openplayx/l10n/generated/app_localizations.dart';

import 'player_page_test.dart' show FakeBackend;

class _Segments implements SkipSegmentStore {
  var values = [const SkipSegment('intro', 10000, 40000, .95)];
  final updates = StreamController<ResourceRef>.broadcast();
  @override
  Stream<ResourceRef> get changes => updates.stream;
  @override
  Future<List<SkipSegment>> segments(ResourceRef ref) async => values;
  @override
  Future<void> correct(ResourceRef ref, SkipSegment segment) async {
    values = [
      SkipSegment(
        segment.kind,
        segment.startMs,
        segment.endMs,
        1,
        corrected: true,
      ),
    ];
    updates.add(ref);
  }
}

void main() {
  testWidgets(
    'skip requires a tap; correction uses playback time; disabled controls hide it',
    (tester) async {
      final store = _Segments();
      final backend = FakeBackend()
        ..value = const PlayerSnapshot(
          status: PlaybackStatus.playing,
          position: Duration(seconds: 20),
          duration: Duration(minutes: 20),
        );
      final ref = ResourceRef('@local', '/test/episode');
      Future<void> show(bool enabled) async {
        await tester.pumpWidget(
          MaterialApp(
            locale: const Locale('en'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: PlayerTheme(
              child: Scaffold(
                body: PlayerSkipPrompt(
                  backend: backend,
                  ref: ref,
                  enabled: enabled,
                  seek: backend.seek,
                  store: store,
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
      }

      try {
        await show(true);
        expect(find.text('Skip intro'), findsOneWidget);
        expect(backend.seeks, isEmpty);
        await tester.tap(find.text('Skip intro'));
        expect(backend.seeks.single, const Duration(seconds: 40));
        await tester.tap(find.byTooltip('Adjust skip interval'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Set start to current position'));
        await tester.pumpAndSettle();
        expect(store.values.single.startMs, 20000);
        expect(store.values.single.corrected, isTrue);
        await show(false);
        expect(find.text('Skip intro'), findsNothing);
      } finally {
        await tester.pumpWidget(const SizedBox.shrink());
        backend.dispose();
        await store.updates.close();
      }
    },
  );
}
