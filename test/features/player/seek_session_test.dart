import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/presentation/player/state/seek_session.dart';
import 'package:openplayx/presentation/player/widgets/player_widgets.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

const _s10 = Duration(seconds: 10);
const _s20 = Duration(seconds: 20);
const _s60 = Duration(seconds: 60);

void main() {
  late int generation, cancels, changes;
  late bool canSeek;
  late Duration duration;
  late List<Duration> previews, commits;
  late SeekPreview preview;

  setUp(() {
    generation = 1;
    cancels = changes = 0;
    canSeek = true;
    duration = _s60;
    previews = [];
    commits = [];
    preview = SeekPreview(
      generation: () => generation,
      canSeek: () => canSeek,
      duration: () => duration,
      onPreview: previews.add,
      onCommit: commits.add,
      onCancel: () => cancels++,
      onChanged: () => changes++,
    );
  });

  test('100 updates submit nothing, a commit submits the last once', () {
    final session = preview.begin(_s10)!;
    expect((session.origin, session.target), (_s10, _s10));
    for (var i = 0; i < 100; i++) {
      session.update(Duration(milliseconds: 20000 + i));
    }
    expect(commits, isEmpty);
    expect(previews, hasLength(100));
    expect(preview.current, same(session));
    expect(session.commit(), isTrue);
    expect(session.commit(), isFalse);
    expect(session.cancel(), isFalse);
    expect(commits, [const Duration(milliseconds: 20099)]);
    expect(cancels, 0);
    expect(preview.current, isNull);
  });

  test('a cancelled session stays closed', () {
    final session = preview.begin(_s10)!..update(_s20);
    expect(preview.cancel(), isTrue);
    expect(preview.cancel(), isFalse);
    expect(session.active, isFalse);
    final before = changes;
    session.update(_s60);
    expect(session.commit(), isFalse);
    expect(session.target, _s20);
    expect(commits, isEmpty);
    expect((cancels, changes), (1, before));
  });

  test('targets are clamped to the media', () {
    final session = preview.begin(_s10)!;
    session.update(const Duration(seconds: -5));
    expect(session.target, Duration.zero);
    session.update(const Duration(hours: 1));
    expect(session.target, _s60);
    duration = _s20;
    session.update(_s60);
    expect(session.target, _s20);
  });

  test('a new session replaces the old one', () {
    final old = preview.begin(_s10)!..update(_s20);
    final next = preview.begin(_s10)!;
    expect(cancels, 1);
    old.update(_s60);
    expect(old.commit(), isFalse);
    expect(old.cancel(), isFalse);
    expect(next.active, isTrue);
    expect(next.target, _s10);
  });

  test('a session never reaches other media', () {
    for (final use in <void Function(SeekSession)>[
      (session) => expect(session.commit(), isFalse),
      (session) => session.update(_s60),
      (_) => preview.sync(),
    ]) {
      cancels = 0;
      final session = preview.begin(_s10)!..update(_s20);
      generation++;
      expect(preview.current, isNull);
      use(session);
      expect(cancels, 1);
      expect(session.commit(), isFalse);
      expect(cancels, 1);
    }
    expect(commits, isEmpty);
  });

  test('media that cannot seek has no session', () {
    canSeek = false;
    expect(preview.begin(_s10), isNull);
    canSeek = true;
    final session = preview.begin(_s10)!;
    preview.sync();
    expect(session.active, isTrue);
    canSeek = false;
    preview.sync();
    expect(cancels, 1);
    canSeek = true;
    expect(session.commit(), isFalse);
    expect(commits, isEmpty);
  });

  test('dispose reports the drop without another change', () {
    final session = preview.begin(_s10)!;
    final before = changes;
    preview.dispose();
    preview.dispose();
    expect(session.commit(), isFalse);
    expect(commits, isEmpty);
    expect((cancels, changes), (1, before));
  });

  testWidgets('a seek bar removed under the finger drops its preview', (
    tester,
  ) async {
    await tester.pumpWidget(
      ShadApp(
        home: Center(
          child: PlayerSeekBar(
            value: 0,
            max: 60000,
            enabled: true,
            label: 'position',
            previewing: true,
            onSeekStart: () => preview.begin(_s10),
          ),
        ),
      ),
    );
    final gesture = await tester.startGesture(
      tester.getCenter(find.byType(PlayerSeekBar)),
    );
    await gesture.moveBy(const Offset(60, 0));
    await gesture.moveBy(const Offset(60, 0));
    expect(preview.current, isNotNull);
    await tester.pumpWidget(const SizedBox());
    expect(preview.current, isNull);
    expect(cancels, 1);
    await gesture.up();
    expect(commits, isEmpty);
  });
}
