import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../foundations/theme/app_theme.dart';
import '../../foundations/theme/app_background.dart';
import '../../foundations/theme/material_theme_adapter.dart';
import '../../foundations/theme/system_ui.dart';

/// Artwork-led pages retain a dark canvas and legible controls in either
/// application theme. Forms and settings continue to use the chosen theme.
class MediaCanvas extends StatelessWidget {
  const MediaCanvas({super.key, required this.child, this.background = true});
  final Widget child;
  final bool background;

  @override
  Widget build(BuildContext context) => ShadTheme(
    data: AppTheme.dark,
    child: Builder(
      builder: (context) => Theme(
        data: MaterialThemeAdapter.adapt(context),
        child: AnnotatedRegion<SystemUiOverlayStyle>(
          value: appSystemUiStyle(Brightness.dark),
          child: background
              ? AppBackground(
                  decoration: BoxDecoration(
                    color: AppTheme.dark.colorScheme.background,
                  ),
                  child: child,
                )
              : child,
        ),
      ),
    ),
  );
}
