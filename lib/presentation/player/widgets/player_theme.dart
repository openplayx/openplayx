import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../shared/foundations/theme/app_theme.dart';
import '../../shared/foundations/theme/material_theme_adapter.dart';

/// The player is dark whatever the App theme is. Both widget libraries need to
/// know: Material controls would otherwise keep light-theme colors, such as
/// black disabled labels, on the player's dark panels.
class PlayerTheme extends StatelessWidget {
  const PlayerTheme({super.key, required this.child});
  final Widget child;

  static final _material = ThemeData.dark();

  @override
  Widget build(BuildContext context) => ShadTheme(
    data: AppTheme.dark,
    child: Builder(
      builder: (context) => Theme(
        data: MaterialThemeAdapter.adapt(context, base: _material),
        child: MaterialThemeAdapter.modernTheme(child: child),
      ),
    ),
  );
}
