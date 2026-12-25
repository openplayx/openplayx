import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/playback/models/subtitle_language.dart';
import 'package:openplayx/capabilities/playback/models/playback_intent.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/media_chapter.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/l10n/generated/app_localizations.dart';
import 'package:openplayx/presentation/player/player_page.dart';
import 'package:openplayx/presentation/player/widgets/player_widgets.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx_playback/playback.dart';

import '../../support/player_harness.dart';
import '../../support/series_library.dart';

const _enter = LogicalKeyboardKey.enter;
const _escape = LogicalKeyboardKey.escape;
const _down = LogicalKeyboardKey.arrowDown;
const _up = LogicalKeyboardKey.arrowUp;

final _field = find.byKey(const Key('player-list-search'));
final _noMatch = find.byKey(const Key('player-list-no-match'));
final _audioPanel = find.byKey(const Key('panel-audio'));
final _subtitlePanel = find.byKey(const Key('panel-subtitles'));

AppLocalizations _l(WidgetTester tester) =>
    AppLocalizations.of(tester.element(find.byType(PlayerPage)));

/// 24 tracks whose ids are neither their places nor in order.
List<PlayerAudioTrack> _tracks() => [
  for (var i = 0; i < 24; i++)
    PlayerAudioTrack(
      id: 1000 - i * 7,
      name: switch (i) {
        3 => 'English 5.1',
        9 || 15 || 21 => 'Commentary',
        12 => '导演评论 国语',
        18 => 'Русский дубляж',
        20 => '',
        _ => 'Dub ${String.fromCharCode(65 + i)}',
      },
      language: i == 20 ? 'ja' : null,
    ),
];

int _id(int index) => _tracks()[index].id;

Future<PlayerHarness> _open(
  WidgetTester tester, {
  AppInteraction interaction = AppInteraction.desktop,
  TargetPlatform? platform,
  List<PlayerAudioTrack>? audio,
  List<PlayerSubtitleTrack>? subtitles,
  List<MediaChapter> chapters = const [],
  Duration position = Duration.zero,
}) async {
  final h = await PlayerHarness.open(
    tester,
    interaction,
    platform: platform,
    chapters: chapters,
    position: position,
  );
  h.backend
    ..audioTracks = audio
    ..subtitleTracks = subtitles;
  return h;
}

extension on ControlledBackend {
  int? get audioTrack => audioSelections.lastOrNull;
  int? get subtitle => subtitleSelections.lastOrNull;
}

Future<void> _panel(PlayerHarness h, String Function(AppLocalizations) name) =>
    _tap(h, find.byTooltip(name(_l(h.tester))));

Future<void> _tap(PlayerHarness h, Finder finder) async {
  await h.tap(finder);
  await h.tester.pumpAndSettle();
}

Future<void> _press(PlayerHarness h, LogicalKeyboardKey key) async {
  await h.press(key);
  await h.tester.pumpAndSettle();
}

/// What an input method reports; with [composing] all of it is undecided.
Future<void> _type(
  WidgetTester tester,
  String text, {
  bool composing = false,
}) async {
  tester.testTextInput.updateEditingValue(
    TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
      composing: composing
          ? TextRange(start: 0, end: text.length)
          : TextRange.empty,
    ),
  );
  await tester.pumpAndSettle();
}

List<String> _labels(WidgetTester tester, Finder panel) => [
  for (final row in tester.widgetList<PlayerMenuRow>(
    find.descendant(
      of: find.descendant(
        of: panel,
        matching: find.byKey(const Key('player-list-rows')),
      ),
      matching: find.byType(PlayerMenuRow),
    ),
  ))
    row.label,
];

String _text(WidgetTester tester) => tester
    .widget<EditableText>(
      find.descendant(of: _field, matching: find.byType(EditableText)),
    )
    .controller
    .text;

bool _typing(WidgetTester tester) => tester
    .widget<EditableText>(
      find.descendant(of: _field, matching: find.byType(EditableText)),
    )
    .focusNode
    .hasPrimaryFocus;

Future<void> _end(PlayerHarness h) async {
  await h.tester.pumpWidget(const SizedBox());
  await h.tester.pumpAndSettle();
}

void main() {
  testWidgets('short lists have no field, long ones start in it at the '
      'current choice', (tester) async {
    final h = await _open(tester);
    for (final (count, shown) in [(11, false), (12, true), (24, true)]) {
      h.backend.audioTracks = _tracks().take(count).toList();
      await h.openNext();
      await _panel(h, (l) => l.audioTrack);
      expect(_audioPanel, findsOneWidget);
      expect(_field, shown ? findsOneWidget : findsNothing, reason: '$count');
      if (shown) {
        expect(_typing(tester), isTrue);
        final list = tester.getRect(find.byKey(const Key('player-list-rows')));
        expect(list.height, lessThan(400));
      }
      await _press(h, _escape);
      expect(_audioPanel, findsNothing);
    }
    // The chosen one is far down the list, and in view.
    await h.page.controller.audio.select(_id(20));
    await _panel(h, (l) => l.audioTrack);
    final list = tester.getRect(find.byKey(const Key('player-list-rows')));
    final row = tester.getRect(find.byKey(ValueKey('audio-${_id(20)}')));
    expect(list.top <= row.top && row.bottom <= list.bottom, isTrue);
    // Enter keeps it, the arrows go on from it.
    await _press(h, _enter);
    expect(h.backend.audioTrack, _id(20));
    await _press(h, _down);
    await _press(h, _enter);
    expect(h.backend.audioTrack, _id(21));
    await _press(h, _up);
    await _press(h, _up);
    await _press(h, _enter);
    expect(h.backend.audioTrack, _id(19));
    expect(h.backend.seeks, isEmpty);
    expect(h.backend.volumes, isEmpty);
    await _end(h);
  });

  testWidgets('phones and televisions keep their lists', (tester) async {
    for (final interaction in [AppInteraction.mobile, AppInteraction.tv]) {
      final chapters = [
        for (var i = 0; i < 24; i++) MediaChapter(Duration(seconds: i * 10)),
      ];
      final h = await _open(
        tester,
        interaction: interaction,
        audio: _tracks(),
        chapters: chapters,
      );
      if (interaction == AppInteraction.mobile) {
        await _tap(h, find.byTooltip(_l(tester).morePlaybackSettings));
        final row = find.byKey(const Key('playback-menu-chapters'));
        await tester.ensureVisible(row);
        await _tap(h, row);
      } else {
        await h.focusTv('audio');
        await _press(h, LogicalKeyboardKey.select);
      }
      expect(
        find.text(
          interaction == AppInteraction.tv
              ? 'Dub A'
              : _l(tester).plChapterNumber(1),
        ),
        findsOneWidget,
      );
      expect(_field, findsNothing);
      expect(find.byType(EditableText), findsNothing);
      await _end(h);
    }
  });

  testWidgets('typing finds by any part, in any case and script', (
    tester,
  ) async {
    final h = await _open(tester, audio: _tracks());
    await _panel(h, (l) => l.audioTrack);
    for (final (text, index) in [
      ('ENGLISH', 3),
      ('5.1 eng', 3),
      ('评论', 12),
      ('国语', 12),
      ('рУССКИЙ', 18),
      // Untitled, so it is named after its language.
      ('日语', 20),
      ('dub x', 23),
    ]) {
      await _type(tester, text);
      expect(_labels(tester, _audioPanel), hasLength(1), reason: text);
      await _press(h, _enter);
      expect(h.backend.audioTrack, _id(index), reason: text);
    }
    await _end(h);
  });

  testWidgets('no match says so and confirms nothing', (tester) async {
    final h = await _open(tester, audio: _tracks());
    await _panel(h, (l) => l.audioTrack);
    expect(_noMatch, findsNothing);
    await _type(tester, 'zzz');
    expect(_labels(tester, _audioPanel), [_l(tester).plListNoMatch]);
    expect(_noMatch, findsOneWidget);
    await _press(h, _down);
    await _press(h, _enter);
    expect(h.backend.audioTrack, isNull);
    expect(_audioPanel, findsOneWidget);
    expect(_typing(tester), isTrue);
    await _end(h);
  });

  testWidgets('equal names are told apart, and the one meant is chosen', (
    tester,
  ) async {
    final h = await _open(tester, audio: _tracks());
    await _panel(h, (l) => l.audioTrack);
    await _type(tester, 'commentary');
    final rows = tester.widgetList<PlayerMenuRow>(
      find.descendant(of: _audioPanel, matching: find.byType(PlayerMenuRow)),
    );
    expect(
      [
        for (final row in rows)
          if (row.label == 'Commentary') row.subtitle,
      ],
      ['#1', '#2', '#3'],
    );
    await _press(h, _down);
    // The one Enter will choose is outlined.
    final outlined = tester
        .widgetList<DecoratedBox>(
          find.descendant(
            of: find.byKey(const Key('player-list-rows')),
            matching: find.byWidgetPredicate(
              (w) =>
                  w is DecoratedBox &&
                  w.child is PlayerMenuRow &&
                  (w.decoration as BoxDecoration).border != null,
            ),
          ),
        )
        .single;
    expect((outlined.child! as PlayerMenuRow).subtitle, '#2');
    await _press(h, _enter);
    expect(h.backend.audioTrack, _id(15));
    await _type(tester, 'commentary #3');
    await _press(h, _enter);
    expect(h.backend.audioTrack, _id(21));
    // The mouse as well.
    await _type(tester, 'comm');
    await _tap(h, find.byKey(ValueKey('audio-${_id(9)}')));
    expect(h.backend.audioTrack, _id(9));
    await _end(h);
  });

  testWidgets('what was picked stays picked while the list and the current '
      'choice change', (tester) async {
    final h = await _open(tester, audio: _tracks());
    await _panel(h, (l) => l.audioTrack);
    await _type(tester, 'commentary');
    await _press(h, _down);
    // Another one plays now, and tracks appear above and go away.
    await h.page.controller.audio.select(_id(3));
    h.backend.audioTracks = [
      const PlayerAudioTrack(id: 1, name: 'Commentary'),
      ..._tracks().where((track) => track.id != _id(9)),
    ];
    await h.page.controller.audio.refresh();
    await tester.pumpAndSettle();
    expect(_labels(tester, _audioPanel), hasLength(3));
    await _press(h, _enter);
    expect(h.backend.audioTrack, _id(15));
    // Without any key the first match was meant.
    await _type(tester, 'comm');
    h.backend.audioTracks = [
      const PlayerAudioTrack(id: 2, name: 'Commentary'),
      ...h.backend.audioTracks!,
    ];
    await h.page.controller.audio.refresh();
    await tester.pumpAndSettle();
    await _press(h, _enter);
    expect(h.backend.audioTrack, 1);
    // One that is gone is not chosen by its old place.
    h.backend.audioTracks = _tracks()
        .where((track) => track.id != _id(9))
        .toList();
    await h.page.controller.audio.refresh();
    await tester.pumpAndSettle();
    await _press(h, _enter);
    expect(h.backend.audioTrack, _id(15));
    // A list that became short keeps the field it is used with.
    h.backend.audioTracks = _tracks().skip(14).take(3).toList();
    await h.page.controller.audio.refresh();
    await tester.pumpAndSettle();
    expect(_field, findsOneWidget);
    expect(_typing(tester), isTrue);
    await _end(h);
  });

  testWidgets('tracks of a DVD are named by language and format, never by the '
      'ids of the player', (tester) async {
    final h = await _open(
      tester,
      audio: const [
        PlayerAudioTrack(
          id: 48512,
          name: 'Track 1 - [English]',
          language: 'en',
          format: 'AC-3 5.1',
        ),
        PlayerAudioTrack(
          id: 48513,
          name: 'Track 2 - [English]',
          language: 'en',
          format: 'AC-3 2.0',
        ),
        PlayerAudioTrack(id: 48514, name: 'Track 3', format: 'DTS 5.1'),
        PlayerAudioTrack(id: 48515, name: 'Track 4'),
      ],
      subtitles: const [
        PlayerSubtitleTrack(id: 48416, name: 'Track 1', language: 'fr'),
        PlayerSubtitleTrack(id: 48417, name: 'Track 2'),
      ],
    );
    final l = _l(tester);
    final english = languageDisplayName('en', l.localeName);
    await _panel(h, (l) => l.audioTrack);
    for (final label in [
      '$english · AC-3 5.1',
      '$english · AC-3 2.0',
      '${l.numberedAudioTrack(3)} · DTS 5.1',
      l.numberedAudioTrack(4),
    ]) {
      expect(find.text(label), findsWidgets, reason: label);
    }
    expect(find.textContaining('4851'), findsNothing);
    await _press(h, LogicalKeyboardKey.escape);
    await _panel(h, (l) => l.subtitleTrack);
    expect(find.text(languageDisplayName('fr', l.localeName)!), findsWidgets);
    expect(find.text(l.numberedSubtitleTrack(2)), findsWidgets);
    expect(find.textContaining('4841'), findsNothing);
    await _end(h);
  });

  testWidgets('titled tracks show their language by name, and are found by its '
      'code too', (tester) async {
    final h = await _open(
      tester,
      audio: const [
        PlayerAudioTrack(id: 1, name: 'Commentary', language: 'jpn'),
        PlayerAudioTrack(id: 2, name: 'Stereo', language: 'und'),
      ],
      subtitles: [
        const PlayerSubtitleTrack(id: 1, name: 'SDH', language: 'jpn'),
        const PlayerSubtitleTrack(id: 2, name: 'Latin', language: 'srp'),
        const PlayerSubtitleTrack(id: 3, name: 'Brazil', language: 'pt-BR'),
        const PlayerSubtitleTrack(id: 4, name: 'Odd', language: 'xyz'),
        for (var i = 5; i < 25; i++)
          PlayerSubtitleTrack(id: i, name: 'Forced $i', language: 'eng'),
      ],
    );
    final l = _l(tester);
    String name(String tag) => languageDisplayName(tag, l.localeName)!;
    await _panel(h, (l) => l.audioTrack);
    expect(find.text(name('ja')), findsOneWidget);
    expect(find.text('jpn'), findsNothing);
    expect(find.text('und'), findsNothing);
    await _press(h, LogicalKeyboardKey.escape);
    await _panel(h, (l) => l.subtitleTrack);
    for (final detail in [
      name('ja'),
      name('sr'),
      '${name('pt')} (pt-BR)',
      'xyz',
    ]) {
      expect(find.text(detail), findsOneWidget, reason: detail);
    }
    expect(find.text('srp'), findsNothing);
    await _type(tester, 'jpn');
    expect(_labels(tester, _subtitlePanel), ['SDH']);
    await _end(h);
  });

  testWidgets('an input method keeps Enter, Escape and the arrows', (
    tester,
  ) async {
    final h = await _open(tester, audio: _tracks());
    await _panel(h, (l) => l.audioTrack);
    await _type(tester, 'ping', composing: true);
    // Letters that are not text yet hide nothing.
    expect(_labels(tester, _audioPanel), hasLength(24));
    expect(_noMatch, findsNothing);
    for (final key in [_enter, _escape, _down, _up]) {
      // Not taken either: the input method needs it.
      expect(await tester.sendKeyEvent(key), isFalse, reason: '$key');
      await tester.pumpAndSettle();
      expect(_text(tester), 'ping');
    }
    expect(h.backend.audioTrack, isNull);
    expect(_audioPanel, findsOneWidget);
    await _type(tester, '评论');
    expect(_labels(tester, _audioPanel), hasLength(1));
    await _press(h, _enter);
    expect(h.backend.audioTrack, _id(12));
    // What input methods send once they are done does not leave the field.
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(_typing(tester), isTrue);
    await _end(h);
  });

  testWidgets('Escape clears the search, then closes the panel', (
    tester,
  ) async {
    final h = await _open(tester, audio: _tracks());
    await _panel(h, (l) => l.audioTrack);
    await _type(tester, 'comm');
    // Held, it is still one press.
    await h.keyDown(_escape);
    await h.keyRepeat(_escape);
    await h.keyRepeat(_escape);
    await h.keyUp(_escape);
    await tester.pumpAndSettle();
    expect(_audioPanel, findsOneWidget);
    expect(_text(tester), isEmpty);
    expect(_labels(tester, _audioPanel), hasLength(24));
    await _press(h, _escape);
    expect(_audioPanel, findsNothing);
    expect(h.exits, 0);
    // Wherever the focus is: a click gives it to the player.
    await _panel(h, (l) => l.audioTrack);
    expect(_text(tester), isEmpty);
    await _type(tester, 'comm');
    await _tap(h, find.byKey(ValueKey('audio-${_id(9)}')));
    expect(_typing(tester), isFalse);
    await _tap(h, _field);
    expect(_typing(tester), isTrue);
    expect(_text(tester), 'comm');
    await _tap(h, find.byKey(ValueKey('audio-${_id(9)}')));
    await _press(h, _escape);
    expect(_audioPanel, findsOneWidget);
    expect(_labels(tester, _audioPanel), hasLength(24));
    await _press(h, _escape);
    expect(_audioPanel, findsNothing);
    // The keys are the player's again.
    await _press(h, LogicalKeyboardKey.space);
    expect(h.backend.value.status, PlaybackStatus.paused);
    expect(h.exits, 0);
    await _end(h);
  });

  testWidgets('typing is never a shortcut', (tester) async {
    final h = await _open(tester, audio: _tracks());
    await _panel(h, (l) => l.audioTrack);
    for (final key in [
      LogicalKeyboardKey.keyJ,
      LogicalKeyboardKey.keyK,
      LogicalKeyboardKey.keyL,
      LogicalKeyboardKey.keyD,
      LogicalKeyboardKey.keyN,
      LogicalKeyboardKey.space,
      LogicalKeyboardKey.digit5,
      LogicalKeyboardKey.numpad5,
      LogicalKeyboardKey.arrowLeft,
      LogicalKeyboardKey.home,
    ]) {
      await _press(h, key);
      // Nor with the focus back at the player.
      await _press(h, LogicalKeyboardKey.shiftLeft);
    }
    expect(h.backend.seeks, isEmpty);
    expect(h.backend.audioDelays, isEmpty);
    expect(h.backend.value.status, PlaybackStatus.playing);
    expect(h.page.controller.tools.state.repeatOne, isFalse);
    expect(h.page.previewTarget, isNull);
    expect(_audioPanel, findsOneWidget);
    await _end(h);
  });

  testWidgets('Tab goes on to the rows, and back to where it came from', (
    tester,
  ) async {
    final h = await _open(tester, audio: _tracks());
    await _panel(h, (l) => l.audioTrack);
    await _type(tester, 'comm');
    await _press(h, LogicalKeyboardKey.tab);
    expect(
      FocusManager.instance.primaryFocus!.context
          ?.findAncestorWidgetOfExactType<PlayerMenuRow>()
          ?.key,
      ValueKey('audio-${_id(9)}'),
    );
    await _press(h, _enter);
    expect(h.backend.audioTrack, _id(9));
    await _end(h);
  });

  testWidgets('subtitles: by their key, with captions only over matches', (
    tester,
  ) async {
    final h = await _open(
      tester,
      subtitles: [
        for (var i = 0; i < 20; i++)
          PlayerSubtitleTrack(
            id: 500 - i,
            name: i.isEven ? 'Forced' : '字幕 $i',
            language: i == 6 ? 'pt-BR' : 'en',
          ),
      ],
    );
    await _panel(h, (l) => l.subtitleTrack);
    await _type(tester, 'pt-br');
    expect(_labels(tester, _subtitlePanel), ['Forced']);
    await _press(h, _enter);
    expect(h.backend.subtitle, 494);
    await _type(tester, '字幕 17');
    await _press(h, _enter);
    expect(h.backend.subtitle, 483);
    await _type(tester, _l(tester).subtitleOff);
    await _press(h, _enter);
    expect(h.page.controller.subtitles.state.isOff, isTrue);
    await _end(h);
  });

  testWidgets('chapters: untitled ones by number and time', (tester) async {
    final h = await _open(
      tester,
      position: const Duration(seconds: 65),
      chapters: [
        for (var i = 0; i < 24; i++)
          MediaChapter(Duration(seconds: i * 20), i.isEven ? 'Part' : null),
      ],
    );
    Future<void> open() => _tap(h, find.byKey(const Key('player-chapters')));
    final l = _l(tester);
    await open();
    expect(
      tester
          .widget<PlayerMenuRow>(find.byKey(const ValueKey('chapter-60000')))
          .selected,
      isTrue,
    );
    await _type(tester, l.plChapterNumber(18));
    // Playback goes on into another chapter meanwhile.
    h.backend.report(position: const Duration(seconds: 125));
    await tester.pumpAndSettle();
    await _press(h, _enter);
    expect(h.backend.seeks, [const Duration(seconds: 340)]);
    expect(find.byKey(const Key('panel-chapters')), findsNothing);
    // Named alike: the time tells them apart.
    await open();
    await _type(tester, 'part 06:40');
    await _press(h, _enter);
    expect(h.backend.seeks.last, const Duration(seconds: 400));
    expect(h.log.intents(PlaybackIntentKind.chapterJump), hasLength(2));
    await _end(h);
  });

  testWidgets('episodes: the file of the one meant', (tester) async {
    final library = SeriesLibrary();
    for (var i = 1; i <= 22; i++) {
      library.add(i, title: i == 7 ? '重逢 Reunion' : null);
    }
    // Another file of episode 9 that was not recognized as the same one.
    library.add(9, file: const ResourceRef('test', '/show/again.mkv'));
    addTearDown(library.service.close);
    final requests = <ResourceRef>[];
    final h = await PlayerHarness.open(
      tester,
      AppInteraction.desktop,
      library: library.service,
      selectMedia: (ref, name, {entry, startFromBeginning = false, wanted}) {
        requests.add(ref);
        return Future.value();
      },
    );
    await h.page.playSelection(
      SourceSelection(
        's1e2.mkv',
        PlayableStream(Uri.https('media.example.test', '/e2')),
        ref: SeriesLibrary.ref(2),
      ),
    );
    for (var i = 0; i < 5; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 10)),
      );
      await tester.pump(const Duration(milliseconds: 50));
    }
    Future<void> pick(String text, [int down = 0]) async {
      await _tap(h, find.byKey(const Key('player-episodes')));
      await _type(tester, text);
      for (var i = 0; i < down; i++) {
        await _press(h, _down);
      }
      await _press(h, _enter);
      expect(find.byKey(const Key('panel-episodes')), findsNothing);
    }

    final l = _l(tester);
    await pick('REUNION');
    expect(requests.last.id, '/show/s1e7.mkv');
    await pick('重逢');
    expect(requests, hasLength(2));
    expect(requests.last.id, '/show/s1e7.mkv');
    await pick(l.seasonEpisodeShort(1, 20));
    expect(requests.last.id, '/show/s1e20.mkv');
    await pick('again');
    expect(requests.last.id, '/show/again.mkv');
    await pick('s1e9.mkv');
    expect(requests.last.id, '/show/s1e9.mkv');
    // The playing one is not opened again.
    await _tap(h, find.byKey(const Key('player-episodes')));
    await _press(h, _enter);
    expect(requests, hasLength(5));
    await _end(h);
  });

  testWidgets('fits small windows, large text and right to left', (
    tester,
  ) async {
    for (final size in const [Size(320, 480), Size(480, 360)]) {
      final h = await PlayerHarness.open(
        tester,
        AppInteraction.desktop,
        size: size,
        wrap: (page) => Builder(
          builder: (context) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: const TextScaler.linear(2)),
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: page,
            ),
          ),
        ),
      );
      h.backend.subtitleTracks = [
        for (var i = 0; i < 24; i++)
          PlayerSubtitleTrack(id: i, name: 'Subtitle $i', language: 'en'),
      ];
      await _panel(h, (l) => l.subtitleTrack);
      expect(_field.hitTestable(), findsOneWidget);
      await _type(tester, '17');
      expect(tester.takeException(), isNull);
      await _press(h, _enter);
      expect(h.backend.subtitle, 17);
      await _end(h);
    }
  });

  for (final platform in [TargetPlatform.macOS, TargetPlatform.windows]) {
    testWidgets('the context menu leads to a long list (${platform.name})', (
      tester,
    ) async {
      final h = await _open(tester, platform: platform, audio: _tracks());
      final l = _l(tester);
      final mouse = await tester.createGesture(
        kind: PointerDeviceKind.mouse,
        buttons: kSecondaryButton,
      );
      addTearDown(mouse.removePointer);
      await mouse.addPointer(location: h.videoAt(.2, .3));
      await mouse.down(h.videoAt(.2, .3));
      await mouse.up();
      await tester.pumpAndSettle();
      if (platform == TargetPlatform.windows) {
        await h.tap(find.text(l.plMenuAudio));
      } else {
        await mouse.moveTo(tester.getCenter(find.text(l.plMenuAudio)));
      }
      await tester.pumpAndSettle();
      expect(find.text('Dub B'), findsNothing);
      await h.tap(find.text('Dub A'));
      await tester.pumpAndSettle();
      expect(_audioPanel, findsOneWidget);
      expect(_typing(tester), isTrue);
      await _type(tester, 'english');
      await _press(h, _enter);
      expect(h.backend.audioTrack, _id(3));
      await _end(h);
    });
  }
}
