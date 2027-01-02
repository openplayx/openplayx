import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/presentation/player/state/desktop_chrome.dart';
import 'package:openplayx/presentation/player/state/player_prefs.dart';
import 'package:openplayx_playback/playback.dart' show PlayerVolumeLeveling;

Duration _s(int seconds) => Duration(seconds: seconds);

/// Every field, also those that are not saved.
List<Object?> _all(PlayerPrefs p) => [
  p.extraShortJump,
  p.jumpBack,
  p.jumpForward,
  p.mediumJump,
  p.longJump,
  p.doubleTapJump,
  p.resumeRewind,
  p.tapBurstWindow,
  p.desktopHideDelay,
  p.mobileHideDelay,
  p.windowControls,
  p.fullscreenControls,
  p.centerButtons,
  p.edgeProgress,
  p.clickToPause,
  p.digitSeek,
  p.holdToBoost,
  p.swipeGestures,
  p.volumeStep,
  p.normalizeLoudness,
  p.volumeLeveling,
  p.enhancementLayerNotice,
  p.delayStep,
  p.tvDirectControl,
  p.tvFastJump,
  p.tvNavigationHideDelay,
];

void main() {
  const initial = PlayerPrefs();
  final changed = initial.copyWith(
    jumpBack: _s(5),
    jumpForward: _s(30),
    doubleTapJump: () => _s(15),
    resumeRewind: _s(5),
    windowControls: DesktopControlsMode.edge,
    fullscreenControls: DesktopControlsMode.edge,
    centerButtons: true,
    edgeProgress: false,
    clickToPause: false,
    digitSeek: true,
    holdToBoost: false,
    swipeGestures: false,
    normalizeLoudness: false,
    volumeLeveling: PlayerVolumeLeveling.strong,
    enhancementLayerNotice: false,
    desktopHideDelay: _s(5),
    mobileHideDelay: _s(10),
    tvDirectControl: false,
    tvFastJump: _s(60),
    tvNavigationHideDelay: _s(30),
  );

  test('the defaults are what the player did before it had settings', () {
    expect(_all(initial), [
      _s(3),
      _s(10),
      _s(10),
      _s(60),
      _s(300),
      null,
      Duration.zero,
      const Duration(milliseconds: 800),
      _s(2),
      _s(4),
      DesktopControlsMode.classic,
      DesktopControlsMode.classic,
      false,
      true,
      true,
      false,
      true,
      true,
      5,
      true,
      PlayerVolumeLeveling.standard,
      true,
      const Duration(milliseconds: 50),
      true,
      _s(30),
      _s(15),
    ]);
    // Without a length of its own, a double tap follows the buttons.
    expect(changed.copyWith(doubleTapJump: () => null).tapJump(true), _s(30));
    expect(changed.copyWith(doubleTapJump: () => null).tapJump(false), _s(5));
    expect(changed.tapJump(true), _s(15));
    expect(changed.tapJump(false), _s(15));
  });

  test('every default is one of the choices', () {
    expect(PlayerPrefs.jumpSteps, contains(initial.jumpBack.inSeconds));
    expect(PlayerPrefs.jumpSteps, contains(initial.jumpForward.inSeconds));
    expect(PlayerPrefs.resumeRewinds, contains(initial.resumeRewind.inSeconds));
    expect(PlayerPrefs.tvFastJumps, contains(initial.tvFastJump.inSeconds));
    expect(
      PlayerPrefs.desktopHideDelays,
      contains(initial.desktopHideDelay.inSeconds),
    );
    expect(
      PlayerPrefs.mobileHideDelays,
      contains(initial.mobileHideDelay.inSeconds),
    );
    expect(
      PlayerPrefs.tvHideDelays,
      contains(initial.tvNavigationHideDelay.inSeconds),
    );
  });

  test('every setting survives saving; only changes are saved', () {
    expect(jsonDecode(initial.encode()), {'version': 1});
    expect(_all(PlayerPrefs.decode(changed.encode())), _all(changed));
    expect((jsonDecode(changed.encode()) as Map), hasLength(21));
    final tapsOff = initial.copyWith(doubleTapJump: () => Duration.zero);
    expect(PlayerPrefs.decode(tapsOff.encode()).doubleTapJump, Duration.zero);
  });

  test('anything unreadable gives the defaults', () {
    for (final source in [
      null,
      '',
      'nonsense',
      '{"jumpBack":5',
      'null',
      '[]',
      '7',
      '"text"',
      '{}',
    ]) {
      expect(_all(PlayerPrefs.decode(source)), _all(initial), reason: source);
    }
  });

  test('loudness normalization defaults on and remembers an explicit off', () {
    expect(
      PlayerPrefs.decode('{"version":1,"jumpBack":5}').normalizeLoudness,
      isTrue,
    );
    final disabled = initial.copyWith(normalizeLoudness: false);
    expect(jsonDecode(disabled.encode()), {
      'version': 1,
      'normalizeLoudness': false,
    });
    expect(PlayerPrefs.decode(disabled.encode()).normalizeLoudness, isFalse);
  });

  test('volume leveling defaults to standard, and off survives saving', () {
    expect(
      PlayerPrefs.decode('{"version":1}').volumeLeveling,
      PlayerVolumeLeveling.standard,
    );
    final off = initial.copyWith(volumeLeveling: PlayerVolumeLeveling.off);
    expect(jsonDecode(off.encode()), {'version': 1, 'volumeLeveling': 'off'});
    expect(
      PlayerPrefs.decode(off.encode()).volumeLeveling,
      PlayerVolumeLeveling.off,
    );
    expect(
      PlayerPrefs.decode(
        '{"version":1,"volumeLeveling":"unknown"}',
      ).volumeLeveling,
      PlayerVolumeLeveling.standard,
    );
  });

  test('a field with a wrong value falls back alone', () {
    final good = jsonDecode(changed.encode()) as Map<String, dynamic>;
    for (final key in good.keys.where((key) => key != 'version')) {
      for (final bad in [
        null,
        'x',
        -5,
        0.5,
        7,
        1e300,
        <String, Object?>{},
        <Object?>[],
        '5',
        '10',
      ]) {
        final prefs = PlayerPrefs.decode(jsonEncode({...good, key: bad}));
        final reason = '$key: $bad';
        final expected = _all(
          PlayerPrefs.decode(jsonEncode({...good}..remove(key))),
        );
        expect(_all(prefs), expected, reason: reason);
        final differs = [
          for (final (i, value) in _all(prefs).indexed)
            if (value != _all(changed)[i]) value,
        ];
        expect(differs, hasLength(1), reason: reason);
      }
    }
    // Zero only means something for the double tap and the resume.
    expect(PlayerPrefs.decode('{"jumpBack":0}').jumpBack, _s(10));
    expect(PlayerPrefs.decode('{"mobileHideDelay":0}').mobileHideDelay, _s(4));
  });

  test('missing, additional and future data', () {
    final prefs = PlayerPrefs.decode(
      '{"version":9,"jumpBack":5,"windowControls":"hologram","later":{"a":1}}',
    );
    expect(_all(prefs), _all(initial.copyWith(jumpBack: _s(5))));
    // Data without a version is read the same way.
    expect(PlayerPrefs.decode('{"jumpForward":30}').jumpForward, _s(30));
    // Another JSON writer may have made a double of it.
    expect(PlayerPrefs.decode('{"jumpForward":30.0}').jumpForward, _s(30));
  });
}
