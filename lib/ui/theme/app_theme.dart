import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../tokens/app_metrics.dart';
import 'app_palette.dart';

abstract final class AppTheme {
  static const _fontFallback = [
    'PingFang SC',
    'PingFang TC',
    'Microsoft YaHei',
    'Noto Sans CJK SC',
    'sans-serif',
  ];
  static ShadThemeData build(Brightness brightness, {AppPalette? palette}) {
    final dark = brightness == Brightness.dark;
    final p = palette == null || palette == AppPalette.system
        ? (dark ? AppPalette.systemDark : AppPalette.systemLight)
        : palette;
    final base = dark
        ? const ShadZincColorScheme.dark()
        : const ShadZincColorScheme.light();
    final colors = base.copyWith(
      background: p.background,
      foreground: p.foreground,
      card: p.panel,
      cardForeground: p.foreground,
      popover: p.panel,
      popoverForeground: p.foreground,
      primary: p.primary,
      primaryForeground: p.primaryForeground,
      secondary: p.panel,
      secondaryForeground: p.foreground,
      muted: p.panel,
      mutedForeground: p.muted,
      accent: p.panel,
      accentForeground: p.foreground,
      border: p.border,
      input: p.border,
      ring: p.primary,
      selection: p.primary.withValues(alpha: p.selectionAlpha),
      destructive: p.destructive,
      destructiveForeground: p.destructiveForeground,
      custom: p.semanticColors,
    );
    return ShadThemeData(
      brightness: brightness,
      colorScheme: colors,
      radius: AppMetrics.controlRadius,
      textTheme: ShadTextTheme(family: 'Geist', package: 'shadcn_ui')
          .apply(
            displayColor: colors.foreground,
            bodyColor: colors.foreground,
            fontFamilyFallback: _fontFallback,
          )
          .copyWith(
            muted: ShadTextTheme().muted.copyWith(
              color: colors.mutedForeground,
              fontFamilyFallback: _fontFallback,
            ),
          ),
      // Entered text in full foreground, hints clearly lighter: a hint must
      // never look like a value that is already filled in. (shadcn_ui
      // otherwise renders both in the muted color.)
      inputTheme: ShadInputTheme(
        style: TextStyle(color: colors.foreground),
        placeholderStyle: TextStyle(color: hintColor(brightness, palette: p)),
      ),
      primaryButtonTheme: const ShadButtonTheme(height: AppMetrics.touchTarget),
      secondaryButtonTheme: const ShadButtonTheme(
        height: AppMetrics.touchTarget,
      ),
      outlineButtonTheme: ShadButtonTheme(
        height: AppMetrics.touchTarget,
        foregroundColor: colors.foreground,
        hoverForegroundColor: colors.accentForeground,
      ),
      ghostButtonTheme: ShadButtonTheme(
        height: AppMetrics.touchTarget,
        foregroundColor: colors.foreground,
        hoverForegroundColor: colors.accentForeground,
      ),
      destructiveButtonTheme: const ShadButtonTheme(
        height: AppMetrics.touchTarget,
      ),
      cardTheme: const ShadCardTheme(
        radius: AppMetrics.panelRadius,
        padding: EdgeInsets.all(16),
      ),
      // Feedback appearance shared by every AppAlert / showAppToast
      // (ui/components/feedback). Unset fields keep shadcn_ui defaults.
      primaryAlertTheme: const ShadAlertTheme(
        iconPadding: EdgeInsetsDirectional.only(end: 12),
      ),
      destructiveAlertTheme: const ShadAlertTheme(
        iconPadding: EdgeInsetsDirectional.only(end: 12),
      ),
      // Toasts at the top centre: form buttons sit bottom right (desktop) or
      // at the bottom (phone), and page actions top right, so a toast there
      // never covers what the user may tap next. Safe-area aware by default.
      primaryToastTheme: const ShadToastTheme(
        alignment: _toastAlignment,
        duration: _toastDuration,
      ),
      destructiveToastTheme: const ShadToastTheme(
        alignment: _toastAlignment,
        duration: _toastDuration,
      ),
    );
  }

  /// Readable placeholder text, visually quieter than an entered value.
  static Color hintColor(Brightness brightness, {AppPalette? palette}) =>
      (palette == null || palette == AppPalette.system
              ? (brightness == Brightness.dark
                    ? AppPalette.systemDark
                    : AppPalette.systemLight)
              : palette)
          .muted;

  static const _toastDuration = Duration(seconds: 5);
  static const _toastAlignment = Alignment.topCenter;

  static final light = build(Brightness.light);
  static final dark = build(Brightness.dark);
}
