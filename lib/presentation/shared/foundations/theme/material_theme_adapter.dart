import 'package:flutter/material.dart';
import 'package:material_ui/material_ui.dart' as modern;
import 'package:shadcn_ui/shadcn_ui.dart';

import 'app_palette.dart';

/// Retains the library-generated Material infrastructure and text mappings.
abstract final class MaterialThemeAdapter {
  /// The same colors for the widgets of material_ui. They look up a theme of
  /// their own and are light purple without it.
  static Widget modernTheme({required Widget child}) => Builder(
    builder: (context) {
      final theme = Theme.of(context);
      final colors = theme.colorScheme;
      return modern.Theme(
        data: modern.ThemeData(
          brightness: theme.brightness,
          colorScheme: modern.ColorScheme(
            brightness: theme.brightness,
            primary: colors.primary,
            onPrimary: colors.onPrimary,
            primaryContainer: colors.primaryContainer,
            onPrimaryContainer: colors.onPrimaryContainer,
            secondary: colors.secondary,
            onSecondary: colors.onSecondary,
            secondaryContainer: colors.secondaryContainer,
            onSecondaryContainer: colors.onSecondaryContainer,
            surface: colors.surface,
            onSurface: colors.onSurface,
            surfaceContainerLowest: colors.surfaceContainerLowest,
            surfaceContainerLow: colors.surfaceContainerLow,
            surfaceContainer: colors.surfaceContainer,
            surfaceContainerHigh: colors.surfaceContainerHigh,
            surfaceContainerHighest: colors.surfaceContainerHighest,
            onSurfaceVariant: colors.onSurfaceVariant,
            outline: colors.outline,
            outlineVariant: colors.outlineVariant,
            surfaceTint: colors.surfaceTint,
            error: colors.error,
            onError: colors.onError,
          ),
          scaffoldBackgroundColor: theme.scaffoldBackgroundColor,
          dividerColor: theme.dividerColor,
          focusColor: theme.focusColor,
          hoverColor: theme.hoverColor,
          highlightColor: theme.highlightColor,
          splashFactory: modern.NoSplash.splashFactory,
        ),
        child: child,
      );
    },
  );

  /// [base] supplies what the mapping leaves alone; the ambient theme if null.
  static ThemeData adapt(BuildContext context, {ThemeData? base}) {
    final shad = ShadTheme.of(context);
    base ??= Theme.of(context);
    final colors = shad.colorScheme;
    return base.copyWith(
      colorScheme: base.colorScheme.copyWith(
        primary: colors.primary,
        onPrimary: colors.primaryForeground,
        primaryContainer: colors.accent,
        onPrimaryContainer: colors.accentForeground,
        secondary: colors.secondary,
        onSecondary: colors.secondaryForeground,
        secondaryContainer: colors.secondary,
        onSecondaryContainer: colors.secondaryForeground,
        surface: colors.card,
        onSurface: colors.foreground,
        surfaceContainerLowest: colors.background,
        surfaceContainerLow: colors.card,
        surfaceContainer: colors.card,
        surfaceContainerHigh: colors.popover,
        surfaceContainerHighest: colors.muted,
        onSurfaceVariant: colors.mutedForeground,
        outline: colors.border,
        outlineVariant: colors.border,
        surfaceTint: Colors.transparent,
        error: colors.destructive,
        onError: colors.destructiveForeground,
      ),
      iconTheme: base.iconTheme.copyWith(color: colors.foreground),
      primaryIconTheme: base.primaryIconTheme.copyWith(
        color: colors.primaryForeground,
      ),
      dividerColor: colors.border,
      hintColor: colors.mutedForeground,
      disabledColor: colors.foreground.withValues(alpha: AppPalette.disabledAlpha),
      focusColor: colors.primary.withValues(alpha: AppPalette.focusAlpha),
      hoverColor: colors.primary.withValues(alpha: AppPalette.hoverAlpha),
      highlightColor: colors.primary.withValues(alpha: AppPalette.highlightAlpha),
      scaffoldBackgroundColor: Colors.transparent,
      textTheme: base.textTheme
          .apply(
            bodyColor: colors.foreground,
            displayColor: colors.foreground,
            fontFamilyFallback: shad.textTheme.p.fontFamilyFallback,
          )
          .copyWith(
            headlineSmall: shad.textTheme.h3,
            titleLarge: shad.textTheme.h4,
            bodyMedium: shad.textTheme.p,
            bodySmall: shad.textTheme.muted,
          ),
      splashFactory: NoSplash.splashFactory,
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: shad.colorScheme.popover,
          borderRadius: shad.radius,
          border: Border.all(color: shad.colorScheme.border),
        ),
        textStyle: shad.textTheme.small.copyWith(
          color: shad.colorScheme.popoverForeground,
        ),
      ),
    );
  }
}
