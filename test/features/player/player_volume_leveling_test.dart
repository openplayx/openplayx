import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/presentation/player/widgets/player_widgets.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx/presentation/shared/foundations/icons/app_icons.dart';
import 'package:openplayx_playback/playback.dart';

import '../../support/player_harness.dart';
import '../../support/shown_controls.dart';

void main() {
  testWidgets('switches volume leveling live from playback settings menu', (
    tester,
  ) async {
    final h = await PlayerHarness.open(tester, AppInteraction.desktop);
    await h.page.playSelectionShown(
      SourceSelection('film.mkv', PlayableStream(Uri.file('/film.mkv'))),
    );
    await tester.pump(const Duration(milliseconds: 700));
    // On without the viewer having chosen anything.
    expect(h.backend.volumeLevelings, [PlayerVolumeLeveling.standard]);

    await h.tap(find.byIcon(AppIcons.effects));
    await tester.pumpAndSettle();
    await h.tap(find.byTooltip(h.page.l.plMenuPlaybackControl));
    await tester.pumpAndSettle();

    final row = find.byKey(const Key('playback-menu-volume-leveling'));
    await tester.ensureVisible(row);
    await h.tap(row);
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('panel-volumeLeveling')), findsOneWidget);
    await h.tap(find.byKey(const Key('volume-leveling-strong')));
    await tester.pumpAndSettle();
    expect(h.backend.volumeLevelings, [
      PlayerVolumeLeveling.standard,
      PlayerVolumeLeveling.strong,
    ]);

    // When bypassed (e.g. music or passthrough), the panel explains why.
    h.backend.volumeLevelingActiveOverride = false;
    h.backend.notifyListeners();
    await tester.pumpAndSettle();
    expect(find.textContaining(h.page.l.plVolumeLevelingBypassed), findsOneWidget);

    await h.tap(find.byKey(const Key('volume-leveling-off')));
    await tester.pumpAndSettle();
    expect(h.backend.volumeLevelings.last, PlayerVolumeLeveling.off);

    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  });

  testWidgets('disables volume leveling row when engine does not support it (libVLC fallback)', (
    tester,
  ) async {
    final h = await PlayerHarness.open(tester, AppInteraction.desktop);
    h.backend.volumeLevelingSupported = false;
    await h.page.playSelectionShown(
      SourceSelection('film.mkv', PlayableStream(Uri.file('/film.mkv'))),
    );
    await tester.pump(const Duration(milliseconds: 700));

    await h.tap(find.byIcon(AppIcons.effects));
    await tester.pumpAndSettle();
    await h.tap(find.byTooltip(h.page.l.plMenuPlaybackControl));
    await tester.pumpAndSettle();

    final rowFinder = find.byKey(const Key('playback-menu-volume-leveling'));
    expect(rowFinder, findsOneWidget);
    final row = tester.widget<PlayerMenuRow>(rowFinder);
    expect(row.enabled, isFalse);
    expect(row.value, h.page.l.plUnsupported);

    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  });
}
