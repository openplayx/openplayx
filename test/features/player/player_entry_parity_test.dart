import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openplayx/capabilities/playback/models/subtitle_state.dart';
import 'package:openplayx/capabilities/sources/source_manager.dart';
import 'package:openplayx/core/capabilities/media_chapter.dart';
import 'package:openplayx/core/capabilities/source_capability.dart';
import 'package:openplayx/l10n/generated/app_localizations.dart';
import 'package:openplayx/presentation/player/player_page.dart';
import 'package:openplayx/presentation/player/state/player_ui_state.dart';
import 'package:openplayx/presentation/player/widgets/player_widgets.dart';
import 'package:openplayx/presentation/shared/adaptations/tv/tv_action.dart';
import 'package:openplayx/presentation/shared/adaptive/app_experience.dart';
import 'package:openplayx_playback/playback.dart';

import '../../support/player_harness.dart';
import '../../support/series_library.dart';

/// Guards against a feature of the player that one kind of device lacks.
///
/// Every [PlayerPanel], every row of the shared menu and every [_features]
/// entry is reached in the real player of a phone, a desktop and a television,
/// or is an exception with its reason. To add one, register the way to it for
/// each device here; a device that does not get it needs an [_except].
void main() {
  test('every panel is registered for every device', () {
    expect(_panels.keys.toSet(), PlayerPanel.values.toSet());
    for (final MapEntry(key: panel, value: entry) in _panels.entries) {
      _expectComplete(panel.name, entry);
    }
    for (final MapEntry(key: name, value: entry) in _features.entries) {
      _expectComplete(name, entry);
    }
  });

  // The contrast check of all tests (test/support/contrast_guard.dart) judges
  // what is on screen, so every row has to be there with and without the focus.
  testWidgets('${_tv.name}: the focus is seen on every row of every panel', (
    tester,
  ) async {
    final p = await _Player.open(tester, _tv);
    final walked = <PlayerPanel, int>{};
    for (final MapEntry(key: panel, value: entry) in _panels.entries) {
      final way = entry[_tv];
      if (way is! _Way || panel == PlayerPanel.none) continue;
      expect(await p.follow(way.steps), isNull, reason: panel.name);
      walked[panel] = await p.focusEverything();
      await p.home();
    }
    expect(walked.values, everyElement(greaterThan(1)), reason: '$walked');
    expect(tester.takeException(), isNull);
    await p.end();
  });

  for (final device in AppInteraction.values) {
    testWidgets('${device.name}: every panel opens or is an exception', (
      tester,
    ) async {
      final p = await _Player.open(tester, device);
      final missing = <String>[], seen = <PlayerPanel>{};
      for (final MapEntry(key: panel, value: entry) in _panels.entries) {
        final way = entry[device];
        if (way is! _Way) continue;
        final problem = await p.follow(way.steps, seen: seen);
        if (problem != null || !p.shows(panel)) {
          missing.add('${panel.name}: ${problem ?? 'did not open'}');
        }
        await p.home();
      }
      expect(missing, isEmpty, reason: 'No way to these on ${device.name}');
      final excepted = {
        for (final MapEntry(key: panel, value: entry) in _panels.entries)
          if (entry[device] is _Except) panel,
      };
      expect(
        seen.intersection(excepted),
        isEmpty,
        reason: 'These exceptions are out of date on ${device.name}',
      );
      expect(tester.takeException(), isNull);
      await p.end();
    });

    testWidgets('${device.name}: every feature is there or an exception', (
      tester,
    ) async {
      final p = await _Player.open(tester, device);
      final missing = <String>[];
      for (final MapEntry(key: name, value: entry) in _features.entries) {
        final way = entry[device];
        if (way is! _Way) continue;
        final problem = await p.follow(way.steps, last: true);
        if (problem != null) missing.add('$name: $problem');
        await p.home();
      }
      expect(missing, isEmpty, reason: 'No way to these on ${device.name}');
      expect(tester.takeException(), isNull);
      await p.end();
    });

    testWidgets('${device.name}: the menu has the registered rows', (
      tester,
    ) async {
      final p = await _Player.open(tester, device);
      expect(await p.follow(_more[device]!), isNull);
      final rows = {
        for (final row in tester.widgetList<PlayerMenuRow>(
          find.byType(PlayerMenuRow),
        ))
          switch (row.key) {
            ValueKey<String>(:final value) => value,
            _ => row.label,
          },
      };
      // A new row belongs in [_features] or [_panels] and in this list.
      expect(rows, {
        // The phone has these two as large buttons above the rows.
        if (device != AppInteraction.mobile) ...{
          'playback-menu-speed',
          'playback-menu-sleep',
        },
        'playback-menu-episodes',
        'playback-menu-titles',
        'playback-menu-disc-menu',
        'playback-menu-chapters',
        'playback-menu-subtitles',
        p.l.plJumpToTime,
        'playback-menu-ab-loop',
        'playback-menu-repeat',
        'playback-menu-audio',
        'playback-menu-volume-leveling',
        'playback-menu-frame',
        'playback-menu-enhancement',
        'playback-menu-invert-colors',
        'playback-menu-deinterlace',
        'playback-menu-sync',
        'playback-menu-info',
      });
      await p.end();
    });
  }
}

const _phone = AppInteraction.mobile;
const _desktop = AppInteraction.desktop;
const _tv = AppInteraction.tv;

/// How a device gets to something, or why it does not.
sealed class _Entry {
  const _Entry();
}

/// Controls to press one after the other. Those of a feature end with the
/// control that changes it, which only has to be there and be enabled.
class _Way extends _Entry {
  const _Way(this.steps);
  final List<_Step> steps;
}

class _Except extends _Entry {
  const _Except(this.reason);
  final String reason;
}

/// A right click on the video.
const _contextMenu = 'context menu';

/// A control to press, a key of the keyboard or [_contextMenu].
typedef _Step = Object Function(AppLocalizations l);

_Step _key(String key) =>
    (_) => find.byKey(ValueKey(key));
_Step _tip(String Function(AppLocalizations l) tooltip) =>
    (l) => find.byTooltip(tooltip(l));
_Step _text(String Function(AppLocalizations l) text) =>
    (l) => find.text(text(l));
_Step _row(String Function(AppLocalizations l) label) =>
    (l) => find.byWidgetPredicate(
      (w) => w is PlayerMenuRow && w.label == label(l),
    );

/// The shared menu of all features.
final Map<AppInteraction, List<_Step>> _more = {
  _phone: [_key('player-more')],
  _desktop: [
    _tip((l) => l.plSettingsAndEffects),
    _tip((l) => l.plMenuPlaybackControl),
  ],
  _tv: [_key('tv-player-more')],
};
final Map<AppInteraction, List<_Step>> _subtitles = {
  _phone: [_key('player-subtitles')],
  _desktop: [_key('player-subtitles')],
  _tv: [_key('tv-player-subtitles')],
};
final Map<AppInteraction, List<_Step>> _speed = {
  _phone: [..._more[_phone]!, _text((l) => l.plSpeedShort)],
  _desktop: [..._more[_desktop]!, _key('playback-menu-speed')],
  _tv: [_key('tv-player-speed')],
};

Map<AppInteraction, _Entry> _all(
  Map<AppInteraction, List<_Step>> base, [
  List<_Step> then = const [],
]) => {
  for (final device in AppInteraction.values)
    device: _Way([...base[device]!, ...then]),
};
Map<AppInteraction, _Entry> _menu(List<_Step> then) => _all(_more, then);

const _noKeyboard = _Except('Lists the shortcuts of a keyboard');
const _noFiles = _Except(
  'Televisions have no file picker; subtitles are searched online',
);

final Map<PlayerPanel, Map<AppInteraction, _Entry>> _panels = {
  PlayerPanel.none: {
    for (final device in AppInteraction.values)
      device: const _Except('Stands for no open panel'),
  },
  PlayerPanel.tracks: {
    for (final device in AppInteraction.values)
      device: const _Except(
        'Nothing opens it any more: audio and subtitles have their own panels',
      ),
  },
  PlayerPanel.audio: {
    _phone: _Way([_key('player-audio')]),
    _desktop: _Way([_tip((l) => l.audioTrack)]),
    _tv: _Way([_key('tv-player-audio')]),
  },
  PlayerPanel.subtitles: _all(_subtitles),
  PlayerPanel.onlineSubtitles: _all(_subtitles, [
    _key('open-online-subtitles'),
  ]),
  PlayerPanel.alignment: _all(_subtitles, [_key('open-subtitle-alignment')]),
  PlayerPanel.speed: _all(_speed),
  PlayerPanel.settings: {
    _desktop: _Way([_tip((l) => l.plSettingsAndEffects)]),
    for (final device in [_phone, _tv])
      device: const _Except(
        'Side panel of the desktop; its three tabs are the panels frame, sync '
        'and info here',
      ),
  },
  PlayerPanel.more: _all(_more),
  PlayerPanel.sleep: {
    _phone: _Way([..._more[_phone]!, _text((l) => l.plSleepShort)]),
    for (final device in [_desktop, _tv])
      device: _Way([..._more[device]!, _key('playback-menu-sleep')]),
  },
  PlayerPanel.frame: _menu([_key('playback-menu-frame')]),
  PlayerPanel.enhancement: _menu([_key('playback-menu-enhancement')]),
  PlayerPanel.volumeLeveling: _menu([_key('playback-menu-volume-leveling')]),
  PlayerPanel.sync: _menu([_key('playback-menu-sync')]),
  PlayerPanel.info: _menu([_key('playback-menu-info')]),
  PlayerPanel.help: {
    _phone: _noKeyboard,
    _desktop: _Way([(_) => LogicalKeyboardKey.question]),
    _tv: _noKeyboard,
  },
  PlayerPanel.chapters: _menu([_key('playback-menu-chapters')]),
  PlayerPanel.episodes: _menu([_key('playback-menu-episodes')]),
  PlayerPanel.titles: _menu([_key('playback-menu-titles')]),
};

/// What is no panel of its own.
final Map<String, Map<AppInteraction, _Entry>> _features = {
  'episodes in the bar': {
    _phone: _Way([_key('player-episodes')]),
    _desktop: _Way([_key('player-episodes')]),
    _tv: _Way([_key('tv-player-episodes')]),
  },
  'disc menu': _menu([_key('playback-menu-disc-menu')]),
  'jump to time': _menu([_row((l) => l.plJumpToTime)]),
  'A-B loop': _menu([_key('playback-menu-ab-loop')]),
  'repeat': _menu([_key('playback-menu-repeat')]),
  'invert colors': _menu([_key('playback-menu-invert-colors')]),
  'picture enhancement': _menu([
    _key('playback-menu-enhancement'),
    _key('enhancement-movie'),
  ]),
  'volume leveling': _menu([
    _key('playback-menu-volume-leveling'),
    _key('volume-leveling-standard'),
  ]),
  'HDR highlights': _menu([
    _key('playback-menu-enhancement'),
    _key('enhancement-highlights'),
  ]),
  'deinterlace': _menu([_key('playback-menu-deinterlace')]),
  'fine speed': _all(_speed, [_tip((l) => l.plFaster)]),
  'audio delay': _menu([_key('playback-menu-sync'), _key('audio-delay-plus')]),
  'subtitle delay': _menu([
    _key('playback-menu-sync'),
    _key('subtitle-delay-plus'),
  ]),
  'subtitles off': {
    for (final device in [_phone, _desktop])
      device: _Way([..._subtitles[device]!, _text((l) => l.subtitleOff)]),
    _tv: _Way([..._subtitles[_tv]!, _key('tv-subtitle-switch')]),
  },
  'subtitle size': _all(_subtitles, [
    (_) => find.descendant(
      of: find.byKey(const Key('subtitle-size')),
      matching: find.text(formatSubtitleScale(1)),
    ),
  ]),
  'subtitle scope': _all(_subtitles, [_key('subtitle-scope')]),
  'load a subtitle file': {
    _phone: _Way([..._subtitles[_phone]!, _key('add-subtitle-header')]),
    _desktop: _Way([..._subtitles[_desktop]!, _text((l) => l.plLoadSubtitle)]),
    _tv: _noFiles,
  },
  'aspect ratio': _menu([_key('playback-menu-frame'), _text((_) => '16:9')]),
  'video rotation': _menu([_key('playback-menu-frame'), _text((_) => '90°')]),
  'screen orientation': {
    _phone: _Way([
      ..._more[_phone]!,
      _key('playback-menu-frame'),
      _row((l) => l.plSwitchToPortrait),
    ]),
    for (final device in [_desktop, _tv])
      device: const _Except('Its screen does not turn'),
  },
  'statistics overlay': _menu([
    _key('playback-menu-info'),
    _text((l) => l.plStatsOverlay),
  ]),
  'assistant': {
    _phone: _Way([_key('player-assistant')]),
    _desktop: _Way([_key('desktop-player-assistant')]),
    _tv: _Way([_key('tv-player-assistant')]),
  },
  // Told by a chip; [_Player.open] turns repeat on.
  'status': {
    for (final device in AppInteraction.values)
      device: _Way([(l) => find.widgetWithText(PlayerChip, l.plRepeatOne)]),
  },
  'snapshot': {
    _phone: _Way([..._more[_phone]!, _text((l) => l.plSnapshot)]),
    _desktop: _Way([
      (_) => _contextMenu,
      _text((l) => l.plMenuVideo),
      _text((l) => l.plSnapshot),
    ]),
    _tv: const _Except('Televisions have no gallery or folder to save it to'),
  },
  'lock': {
    _phone: _Way([..._more[_phone]!, _text((l) => l.plLockShort)]),
    for (final device in [_desktop, _tv])
      device: const _Except('Guards against touches of the screen'),
  },
  'picture in picture': {
    _phone: _Way([_tip((l) => l.plPictureInPicture)]),
    _desktop: _Way([_tip((l) => l.plPictureInPicture)]),
    _tv: const _Except('The player is always the whole screen'),
  },
  'fullscreen': {
    _desktop: _Way([_tip((l) => l.plFullscreen)]),
    for (final device in [_phone, _tv])
      device: const _Except('The player is always the whole screen'),
  },
};

void _expectComplete(String name, Map<AppInteraction, _Entry> entry) {
  expect(entry.keys.toSet(), AppInteraction.values.toSet(), reason: name);
  for (final value in entry.values) {
    switch (value) {
      case _Way(:final steps):
        expect(steps, isNotEmpty, reason: name);
      case _Except(:final reason):
        expect(reason.trim(), isNotEmpty, reason: name);
    }
  }
}

const _pip = MethodChannel('openplayx/picture_in_picture');

/// The real player of a device, with media and an engine that offer all there
/// is.
class _Player {
  _Player(this.h, this.device);
  final PlayerHarness h;
  final AppInteraction device;

  WidgetTester get tester => h.tester;
  AppLocalizations get l =>
      AppLocalizations.of(tester.element(find.byType(PlayerPage)));

  static Future<_Player> open(
    WidgetTester tester,
    AppInteraction device,
  ) async {
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(_pip, (_) async => true);
    addTearDown(() => messenger.setMockMethodCallHandler(_pip, null));
    final library = SeriesLibrary.season(3);
    // Closed after the player, also when a test fails.
    addTearDown(library.service.close);
    addTearDown(() => tester.pumpWidget(const SizedBox()));
    final h = await PlayerHarness.open(
      tester,
      device,
      library: library.service,
      selectMedia: (
        ref,
        name, {
        entry,
        startFromBeginning = false,
        wanted,
      }) async => null,
      onAssistantPressed: () {},
    );
    h.backend
      ..externalSubtitles = true
      ..snapshots = true
      ..subtitleSizes = true
      ..disc = const PlayerDiscState(
        titles: [
          PlayerDiscTitle(id: 0, isMenu: true),
          PlayerDiscTitle(id: 1, duration: Duration(minutes: 10)),
          PlayerDiscTitle(id: 2, duration: Duration(minutes: 2)),
        ],
        current: 1,
      );
    await h.page.playSelection(
      SourceSelection(
        'film.iso',
        PlayableStream(
          Uri.file('/discs/film.iso'),
          chapters: const [
            MediaChapter(Duration.zero, 'Opening'),
            MediaChapter(Duration(minutes: 2), 'The road'),
          ],
        ),
        ref: SeriesLibrary.ref(2),
      ),
    );
    // The library is real, the disc is asked again after a while.
    for (var i = 0; i < 5; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 10)),
      );
      await tester.pump(const Duration(milliseconds: 200));
    }
    // Paused media keeps its controls.
    await h.backend.pause();
    h.tools.setRepeat(true);
    await tester.pumpAndSettle();
    return _Player(h, device);
  }

  bool shows(PlayerPanel panel) => tester.any(
    find.byKey(
      ValueKey(switch (panel) {
        _ when device == _tv => 'tv-panel-${panel.name}',
        PlayerPanel.onlineSubtitles => 'panel-online-subtitles',
        _ => 'panel-${panel.name}',
      }),
    ),
  );

  /// Presses [steps] in turn, except the [last], which only has to be usable.
  /// Returns what is wrong, and adds the panels on the way to [seen].
  Future<String?> follow(
    List<_Step> steps, {
    bool last = false,
    Set<PlayerPanel>? seen,
  }) async {
    for (final (index, step) in steps.indexed) {
      final target = step(l);
      if (target is LogicalKeyboardKey) {
        await h.press(target);
      } else if (target == _contextMenu) {
        await h.click(h.videoAt(.3, .4), button: kSecondaryButton);
      } else {
        final finder = target as Finder;
        if (finder.evaluate().isEmpty) return 'step ${index + 1} is missing';
        final press = !last || index < steps.length - 1;
        final problem = await _use(finder.first, press: press);
        if (problem != null) return 'step ${index + 1} $problem';
      }
      await _settle();
      seen?.addAll(PlayerPanel.values.where(shows));
    }
    return null;
  }

  Future<String?> _use(Finder finder, {required bool press}) async {
    await tester.ensureVisible(finder);
    await _settle();
    // Tells only, on a television.
    if (finder.evaluate().single.widget is PlayerChip) return null;
    final row = find.ancestor(
      of: finder,
      matching: find.byType(PlayerMenuRow),
      matchRoot: true,
    );
    if (row.evaluate().isNotEmpty) {
      final widget = tester.widget<PlayerMenuRow>(row.first);
      if (!widget.enabled || widget.onTap == null) return 'is disabled';
    }
    if (device != _tv) {
      if (finder.hitTestable().evaluate().isEmpty) return 'cannot be touched';
      if (press) await tester.tap(finder);
      return null;
    }
    // The remote reaches what can have the focus, and presses that.
    final node = _focusNode(finder);
    if (node == null) return 'cannot have the focus';
    node.requestFocus();
    await tester.pump();
    if (!node.hasFocus) return 'did not get the focus';
    if (press) await h.press(LogicalKeyboardKey.select);
    return null;
  }

  /// Of the button at, in or around [finder].
  FocusNode? _focusNode(Finder finder) {
    var action = find.ancestor(
      of: finder,
      matching: find.byType(TvAction),
      matchRoot: true,
    );
    if (action.evaluate().isEmpty) {
      action = find.descendant(of: finder, matching: find.byType(TvAction));
    }
    if (action.evaluate().isEmpty) return null;
    final element = tester.element(action.first);
    for (final node in FocusManager.instance.rootScope.traversalDescendants) {
      var inside = false;
      node.context?.visitAncestorElements((ancestor) {
        inside = identical(ancestor, element);
        return !inside;
      });
      if (inside) return node;
    }
    return null;
  }

  /// Gives everything in the open panel of a television the focus in turn and
  /// returns how many there were.
  Future<int> focusEverything() async {
    final inside = find.descendant(
      of: find.byWidgetPredicate(
        (widget) => switch (widget.key) {
          ValueKey<String>(:final value) => value.startsWith('tv-panel-scope-'),
          _ => false,
        },
      ),
      matching: find.byType(TvAction),
    );
    final count = inside.evaluate().length;
    for (var i = 0; i < count; i++) {
      final node = _focusNode(inside.at(i));
      if (node == null || !node.canRequestFocus) continue;
      node.requestFocus();
      await _settle();
    }
    return count;
  }

  Future<void> _settle() async {
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump(const Duration(milliseconds: 400));
  }

  /// Back to the bare controls.
  Future<void> home() async {
    for (var i = 0; i < 4 && PlayerPanel.values.any(shows); i++) {
      if (device == _tv) {
        await h.press(LogicalKeyboardKey.goBack);
      } else if (device == _phone) {
        await tester.tapAt(const Offset(4, 4));
      } else {
        await h.press(LogicalKeyboardKey.escape);
      }
      await _settle();
    }
    expect(PlayerPanel.values.where(shows), isEmpty);
    expect(h.exits, 0);
  }

  Future<void> end() async {
    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  }
}
