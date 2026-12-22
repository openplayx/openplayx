import 'dart:ui';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/playback/models/playback_tools_state.dart';
import 'package:openplayx/presentation/player/state/player_action.dart';
import 'package:openplayx/presentation/player/input/player_keymap.dart';
import 'package:openplayx/presentation/player/player_page.dart';
import 'package:openplayx/presentation/player/state/video_frame.dart';

PlayerAction? key(
  LogicalKeyboardKey key, {
  bool shift = false,
  bool alt = false,
  bool primary = false,
  bool other = false,
}) => PlayerKeymap.standard.resolve(
  key,
  shift: shift,
  alt: alt,
  primary: primary,
  otherModifier: other,
);

void main() {
  test('TV remote and media keys', () {
    expect(key(LogicalKeyboardKey.select), PlayerAction.togglePlay);
    expect(key(LogicalKeyboardKey.mediaPlayPause), PlayerAction.togglePlay);
    expect(key(LogicalKeyboardKey.mediaStop), PlayerAction.stop);
    expect(
      key(LogicalKeyboardKey.mediaFastForward),
      PlayerAction.jumpForwardMedium,
    );
    expect(key(LogicalKeyboardKey.mediaRewind), PlayerAction.jumpBackMedium);
    expect(
      key(LogicalKeyboardKey.closedCaptionToggle),
      PlayerAction.nextSubtitle,
    );
    expect(
      key(LogicalKeyboardKey.mediaAudioTrack),
      PlayerAction.nextAudioTrack,
    );
    expect(key(LogicalKeyboardKey.info), PlayerAction.showPosition);
    expect(key(LogicalKeyboardKey.contextMenu), PlayerAction.toggleControls);
    expect(key(LogicalKeyboardKey.select, shift: true), isNull);
  });

  group('keymap follows VLC Qt defaults', () {
    test('four jump lengths by modifier', () {
      const left = LogicalKeyboardKey.arrowLeft;
      const right = LogicalKeyboardKey.arrowRight;
      expect(key(left, shift: true), PlayerAction.jumpBackExtraShort);
      expect(key(right), PlayerAction.jumpForwardShort);
      expect(key(right, alt: true), PlayerAction.jumpForwardShort);
      expect(key(left, primary: true), PlayerAction.jumpBackMedium);
      expect(
        key(right, primary: true, alt: true),
        PlayerAction.jumpForwardLong,
      );
      expect(key(right, shift: true, primary: true), isNull);
    });

    test('letters keep VLC meanings, not the old K/L bindings', () {
      expect(key(LogicalKeyboardKey.space), PlayerAction.togglePlay);
      expect(key(LogicalKeyboardKey.keyK), PlayerAction.audioDelayUp);
      expect(key(LogicalKeyboardKey.keyJ), PlayerAction.audioDelayDown);
      expect(key(LogicalKeyboardKey.keyH), PlayerAction.subtitleDelayUp);
      expect(key(LogicalKeyboardKey.keyG), PlayerAction.subtitleDelayDown);
      expect(key(LogicalKeyboardKey.keyL), PlayerAction.cycleRepeat);
      expect(key(LogicalKeyboardKey.keyS), PlayerAction.stop);
      expect(key(LogicalKeyboardKey.keyS, shift: true), PlayerAction.snapshot);
      expect(key(LogicalKeyboardKey.keyV), PlayerAction.nextSubtitle);
      expect(
        key(LogicalKeyboardKey.keyV, alt: true),
        PlayerAction.previousSubtitle,
      );
      expect(
        key(LogicalKeyboardKey.keyV, shift: true),
        PlayerAction.toggleSubtitles,
      );
      expect(key(LogicalKeyboardKey.keyB), PlayerAction.nextAudioTrack);
      expect(key(LogicalKeyboardKey.keyF), PlayerAction.toggleFullscreen);
      expect(
        key(LogicalKeyboardKey.keyT, primary: true),
        PlayerAction.jumpToTime,
      );
      expect(
        key(LogicalKeyboardKey.keyO, primary: true),
        PlayerAction.openFile,
      );
    });

    test('speed keys: + − ] [ =', () {
      expect(key(LogicalKeyboardKey.equal, shift: true), PlayerAction.faster);
      expect(key(LogicalKeyboardKey.equal), PlayerAction.normalSpeed);
      expect(key(LogicalKeyboardKey.minus), PlayerAction.slower);
      expect(key(LogicalKeyboardKey.bracketRight), PlayerAction.fasterFine);
      expect(key(LogicalKeyboardKey.bracketLeft), PlayerAction.slowerFine);
    });

    test('the non-primary modifier never triggers a shortcut', () {
      expect(key(LogicalKeyboardKey.space, other: true), isNull);
      expect(key(LogicalKeyboardKey.space, primary: true), isNull);
    });

    test('function keys are not player shortcuts', () {
      expect(key(LogicalKeyboardKey.f3), isNull);
      expect(key(LogicalKeyboardKey.f10, primary: true), isNull);
    });

    test('labels use the platform modifier', () {
      expect(
        PlayerKeymap.standard.label([PlayerAction.jumpToTime], apple: true),
        '⌘T',
      );
      expect(
        PlayerKeymap.standard.label([PlayerAction.jumpToTime], apple: false),
        'Ctrl+T',
      );
      expect(
        PlayerKeymap.standard.label([PlayerAction.snapshot], apple: false),
        'Shift+S',
      );
    });
  });

  group('portrait video rect', () {
    test('full width at 16:9 centered in the screen', () {
      final rect = portraitVideoRect(const Size(402, 874), 118, null);
      expect(rect.center, const Offset(201, 437));
      expect(rect.width, 402);
      expect(rect.height, closeTo(402 * 9 / 16, 1e-9));
    });

    test('tall videos leave symmetric room for overlay controls', () {
      final rect = portraitVideoRect(
        const Size(402, 874),
        118,
        const Size(1080, 1920), // tall video
      );
      expect(rect.height, closeTo(874 - 2 * 118, 1e-9));
      expect(rect.center, const Offset(201, 437));
    });

    // Regression: ArgumentError "Invalid argument(s): 0.0" from clamp when
    // the layout box was shorter than the top inset + bar (iPhone17,2).
    test('box shorter than the top bar does not throw', () {
      for (final h in [0.0, 50.0, 117.9]) {
        final rect = portraitVideoRect(Size(402, h), 118, null);
        expect(rect.height, 0, reason: 'height $h');
        expect(rect.width, 402);
      }
    });

    test('non-finite and empty inputs do not throw', () {
      expect(
        portraitVideoRect(const Size(402, double.infinity), 118, null).height,
        closeTo(402 * 9 / 16, 1e-9),
      );
      expect(
        portraitVideoRect(const Size(double.infinity, 874), 118, null).width,
        0,
      );
      expect(portraitVideoRect(Size.zero, 118, Size.zero), Rect.zero);
    });
  });

  group('video frame layout', () {
    const area = Size(1600, 900);
    const video = Size(1920, 800); // 2.4:1

    test('default fit leaves the native view to letterbox itself', () {
      expect(
        layoutVideo(area, video, const VideoFrameSettings()),
        const VideoLayout(area),
      );
    });

    test('fill covers the area', () {
      final layout = layoutVideo(
        area,
        video,
        const VideoFrameSettings(mode: VideoFitMode.fill),
      );
      expect(layout.size.height, 900);
      expect(layout.size.width, closeTo(2160, 0.01));
      expect(layout.scaleX, closeTo(1, 1e-9));
    });

    test('forced 4:3 stretches the source-ratio box', () {
      final layout = layoutVideo(
        area,
        video,
        const VideoFrameSettings(aspectIndex: 2),
      );
      // 4:3 inside 1600×900 → 1200×900 shown.
      expect(layout.size.height, 900);
      expect(layout.size.width * layout.scaleX, closeTo(1200, 0.01));
    });

    test('original size and zoom', () {
      final original = layoutVideo(
        area,
        video,
        const VideoFrameSettings(mode: VideoFitMode.original, zoom: 0.5),
      );
      expect(original.size, const Size(960, 400));
    });

    test('unknown video size keeps the full area', () {
      expect(
        layoutVideo(area, null, const VideoFrameSettings(aspectIndex: 1)),
        const VideoLayout(area),
      );
    });

    test('zoom steps cycle both ways', () {
      expect(nextZoomStep(1), 2);
      expect(nextZoomStep(2), 0.25);
      expect(nextZoomStep(0.25, reverse: true), 2);
    });
  });

  group('speed, A-B, delays and clock parsing', () {
    test('presets and limits', () {
      expect(nextSpeedPreset(1, faster: true), 1.25);
      expect(nextSpeedPreset(1, faster: false), 0.75);
      expect(nextSpeedPreset(4, faster: true), 4);
      expect(nextSpeedPreset(0.5, faster: false), 0.25);
      expect(clampSpeed(9), 4);
      expect(formatSpeed(1), '1×');
      expect(formatSpeed(1.25), '1.25×');
      expect(formatSpeed(0.5), '0.5×');
    });

    test('long-press boost: 2×, or +1× from 2× up, at most 4×', () {
      expect(boostSpeed(1), 2);
      expect(boostSpeed(1.75), 2);
      expect(boostSpeed(2), 3);
      expect(boostSpeed(3.5), maxSpeed);
      expect(boostSpeed(7.5), maxSpeed);
    });

    test('A-B: set A, set B (ordered), loop back, clear', () {
      var ab = const AbLoop();
      ab = ab.advance(const Duration(seconds: 30));
      expect(ab.phase, AbPhase.aSet);
      ab = ab.advance(const Duration(seconds: 10));
      expect(ab.a, const Duration(seconds: 10));
      expect(ab.b, const Duration(seconds: 30));
      expect(ab.jumpFor(const Duration(seconds: 20)), isNull);
      expect(
        ab.jumpFor(const Duration(seconds: 30)),
        const Duration(seconds: 10),
      );
      expect(ab.advance(Duration.zero).phase, AbPhase.off);
    });

    test('delay labels and clock input', () {
      expect(formatDelay(const Duration(milliseconds: 300)), '+0.30 s');
      expect(formatDelay(const Duration(milliseconds: -50)), '-0.05 s');
      expect(formatDelay(Duration.zero), '0.00 s');
      expect(
        parseClock('1:23:45'),
        const Duration(hours: 1, minutes: 23, seconds: 45),
      );
      expect(parseClock('12:30'), const Duration(minutes: 12, seconds: 30));
      expect(parseClock('90'), const Duration(seconds: 90));
      expect(parseClock('1:x'), isNull);
      expect(parseClock('1:2:3:4'), isNull);
    });
  });
}
