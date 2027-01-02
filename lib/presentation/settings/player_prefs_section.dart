import 'dart:async';

import 'package:flutter/material.dart';
import 'package:openplayx_playback/playback.dart' show PlayerVolumeLeveling;
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../capabilities/playback/adapters/player_engines.dart';
import '../../capabilities/playback/smooth_motion_model.dart';
import '../../core/format/byte_size.dart';
import '../../data/analytics/analytics_service.dart';
import '../../l10n/generated/app_localizations.dart';
import '../player/state/desktop_chrome.dart';
import '../player/state/player_prefs.dart';
import '../shared/adaptive/app_experience.dart';
import '../shared/components/settings/settings_adaptive.dart';
import '../shared/components/settings/settings_section.dart';
import 'app_theme_controller.dart';
import 'player_keys_page.dart';

/// How the player reacts to input on this device: only what its kind of input
/// can use.
class PlayerPrefsSection extends StatelessWidget {
  const PlayerPrefsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = AppAppearance.of(context);
    final prefs = settings.playerPrefs;
    final l = AppLocalizations.of(context);
    final interaction = AppExperience.interactionOf(context);
    final tv = interaction == AppInteraction.tv;

    ValueKey<String> key(String id) => ValueKey('player-pref-$id');

    Widget seconds(
      String id,
      String title,
      Duration value,
      List<int> choices,
      PlayerPrefs Function(Duration value) change, {
      String? description,
    }) => SettingsChoiceRow<int>(
      key: key(id),
      title: title,
      description: description,
      value: value.inSeconds,
      options: {
        for (final s in choices)
          s: s == 0 ? l.plSleepOff : l.plJumpSeconds('$s'),
      },
      onChanged: (s) => settings.setPlayerPrefs(change(Duration(seconds: s))),
    );

    Widget toggle(
      String id,
      String title,
      bool value,
      PlayerPrefs Function(bool value) change, {
      String? description,
      bool enabled = true,
    }) => SettingsRow(
      key: key(id),
      title: title,
      description: description,
      control: ShadSwitch(
        value: value,
        enabled: enabled,
        onChanged: (value) => settings.setPlayerPrefs(change(value)),
      ),
    );

    Widget controls(
      String id,
      String title,
      DesktopControlsMode value,
      PlayerPrefs Function(DesktopControlsMode value) change,
    ) => SettingsChoiceRow<DesktopControlsMode>(
      key: key(id),
      title: title,
      value: value,
      options: {
        DesktopControlsMode.classic: l.plPrefControlsAnywhere,
        DesktopControlsMode.edge: l.plPrefControlsEdge,
      },
      onChanged: (value) => settings.setPlayerPrefs(change(value)),
    );

    // The choices of the double tap besides a length.
    const sameAsButtons = -1, off = 0;

    Future<void> reset() async {
      final confirmed = await showSettingsConfirm(
        context,
        title: l.scanExtensionsRestoreDefaults,
        message: l.plPrefResetMessage,
        confirmLabel: l.scanExtensionsRestoreDefaults,
        cancelLabel: MaterialLocalizations.of(context).cancelButtonLabel,
      );
      if (confirmed) await settings.setPlayerPrefs(const PlayerPrefs());
    }

    final model = SmoothMotionModel.instance;
    Future<void> removeModel() async {
      final confirmed = await showSettingsConfirm(
        context,
        title: l.plSmoothMotionModel,
        message: l.plSmoothMotionModelRemove,
        confirmLabel: l.asrModelRemove,
        cancelLabel: MaterialLocalizations.of(context).cancelButtonLabel,
        destructive: true,
      );
      if (!confirmed) return;
      if (settings.smoothMotion) {
        unawaited(
          AnalyticsService.instance.capture('smooth_motion_changed', {
            'smooth_motion': false,
          }),
        );
      }
      await settings.setSmoothMotion(false);
      await model.remove();
    }

    Widget section() => SettingsSection(
      title: l.plMenuPlaybackControl,
      children: [
        if (playbackLoudnessSupported) ...[
          toggle(
            'normalize-loudness',
            l.plPrefNormalizeLoudness,
            prefs.normalizeLoudness,
            (value) => prefs.copyWith(normalizeLoudness: value),
            description: l.plPrefNormalizeLoudnessHint,
          ),
          SettingsChoiceRow<PlayerVolumeLeveling>(
            key: key('volume-leveling'),
            title: l.plVolumeLeveling,
            description: l.plVolumeLevelingHint,
            value: prefs.volumeLeveling,
            options: {
              PlayerVolumeLeveling.off: l.plInvertColorsOff,
              PlayerVolumeLeveling.standard: l.plVolumeLevelingStandard,
              PlayerVolumeLeveling.strong: l.plVolumeLevelingStrong,
            },
            onChanged: (value) =>
                settings.setPlayerPrefs(prefs.copyWith(volumeLeveling: value)),
          ),
        ],
        seconds(
          'back',
          l.plPrefBack,
          prefs.jumpBack,
          PlayerPrefs.jumpSteps,
          (value) => prefs.copyWith(jumpBack: value),
        ),
        seconds(
          'forward',
          l.plPrefForward,
          prefs.jumpForward,
          PlayerPrefs.jumpSteps,
          (value) => prefs.copyWith(jumpForward: value),
        ),
        ...switch (interaction) {
          AppInteraction.mobile => [
            SettingsChoiceRow<int>(
              key: key('double-tap'),
              title: l.plPrefDoubleTap,
              value: prefs.doubleTapJump?.inSeconds ?? sameAsButtons,
              options: {
                sameAsButtons: l.plPrefSameAsButtons,
                for (final s in PlayerPrefs.jumpSteps) s: l.plJumpSeconds('$s'),
                off: l.plSleepOff,
              },
              onChanged: (s) => settings.setPlayerPrefs(
                prefs.copyWith(
                  doubleTapJump: () =>
                      s == sameAsButtons ? null : Duration(seconds: s),
                ),
              ),
            ),
            toggle(
              'swipe',
              l.plPrefSwipe,
              prefs.swipeGestures,
              (value) => prefs.copyWith(swipeGestures: value),
              description: l.plPrefSwipeHint,
            ),
          ],
          AppInteraction.desktop => [
            toggle(
              'center-buttons',
              l.plPrefCenterButtons,
              prefs.centerButtons,
              (value) => prefs.copyWith(centerButtons: value),
              description: l.plPrefCenterButtonsHint,
            ),
            controls(
              'window-controls',
              l.plPrefWindowControls,
              prefs.windowControls,
              (value) => prefs.copyWith(windowControls: value),
            ),
            controls(
              'fullscreen-controls',
              l.plPrefFullscreenControls,
              prefs.fullscreenControls,
              (value) => prefs.copyWith(fullscreenControls: value),
            ),
            if (prefs.windowControls == DesktopControlsMode.edge ||
                prefs.fullscreenControls == DesktopControlsMode.edge)
              toggle(
                'edge-progress',
                l.plPrefEdgeProgress,
                prefs.edgeProgress,
                (value) => prefs.copyWith(edgeProgress: value),
                description: l.plPrefEdgeProgressHint,
              ),
            toggle(
              'click-pause',
              l.plPrefClickPause,
              prefs.clickToPause,
              (value) => prefs.copyWith(clickToPause: value),
              description: l.plPrefClickPauseHint,
            ),
            toggle(
              'digit-seek',
              l.plPrefDigitSeek,
              prefs.digitSeek,
              (value) => prefs.copyWith(digitSeek: value),
              description: l.plPrefDigitSeekHint,
            ),
            SettingsRow(
              key: key('shortcuts'),
              snapshotPage: 'player-keys',
              title: l.plShortcuts,
              chevron: true,
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  settings: const RouteSettings(
                    name: 'settings_player_shortcuts',
                  ),
                  builder: (_) => const PlayerKeysPage(),
                ),
              ),
            ),
          ],
          AppInteraction.tv => [
            seconds(
              'tv-fast-jump',
              l.plPrefTvFastJump,
              prefs.tvFastJump,
              PlayerPrefs.tvFastJumps,
              (value) => prefs.copyWith(tvFastJump: value),
              description: l.plPrefTvFastJumpHint,
            ),
            toggle(
              'tv-direct',
              l.plPrefTvDirect,
              prefs.tvDirectControl,
              (value) => prefs.copyWith(tvDirectControl: value),
              description: l.plPrefTvDirectHint,
            ),
          ],
        },
        toggle(
          'boost',
          tv ? l.plPrefBoostTv : l.plPrefBoost,
          prefs.holdToBoost && (!tv || prefs.tvDirectControl),
          (value) => prefs.copyWith(holdToBoost: value),
          description: l.plPrefBoostHint,
          // Without it OK only brings up the controls.
          enabled: !tv || prefs.tvDirectControl,
        ),
        seconds(
          'resume-rewind',
          l.plPrefResumeRewind,
          prefs.resumeRewind,
          PlayerPrefs.resumeRewinds,
          (value) => prefs.copyWith(resumeRewind: value),
          description: l.plPrefResumeRewindHint,
        ),
        switch (interaction) {
          AppInteraction.mobile => seconds(
            'hide-delay',
            l.plPrefHideDelay,
            prefs.mobileHideDelay,
            PlayerPrefs.mobileHideDelays,
            (value) => prefs.copyWith(mobileHideDelay: value),
          ),
          AppInteraction.desktop => seconds(
            'hide-delay',
            l.plPrefHideDelay,
            prefs.desktopHideDelay,
            PlayerPrefs.desktopHideDelays,
            (value) => prefs.copyWith(desktopHideDelay: value),
          ),
          AppInteraction.tv => seconds(
            'hide-delay',
            l.plPrefHideDelay,
            prefs.tvNavigationHideDelay,
            PlayerPrefs.tvHideDelays,
            (value) => prefs.copyWith(tvNavigationHideDelay: value),
          ),
        },
        toggle(
          'enhancement-layer',
          l.plPrefLayerNotice,
          prefs.enhancementLayerNotice,
          (value) => prefs.copyWith(enhancementLayerNotice: value),
          description: l.plPrefLayerNoticeHint,
        ),
        if (model.path != null)
          SettingsRow(
            key: key('smooth-motion-model'),
            title: l.plSmoothMotionModel,
            description: formatBytes(model.bytes, locale: l.localeName),
            control: ShadButton.outline(
              size: ShadButtonSize.sm,
              onPressed: removeModel,
              child: Text(l.asrModelRemove),
            ),
          ),
        SettingsRow(
          key: key('reset'),
          title: l.scanExtensionsRestoreDefaults,
          accent: true,
          onTap: reset,
        ),
      ],
    );
    return ListenableBuilder(listenable: model, builder: (_, _) => section());
  }
}
