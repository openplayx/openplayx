import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../foundations/theme/app_background.dart';
import '../../foundations/theme/system_ui.dart';

/// Artwork-led pages share the application's theme and backdrop.
/// Controls drawn directly over artwork provide their own contrast.
class MediaCanvas extends StatelessWidget {
  const MediaCanvas({super.key, required this.child, this.background = true});
  final Widget child;
  final bool background;

  @override
  Widget build(BuildContext context) => AnnotatedRegion<SystemUiOverlayStyle>(
    value: appSystemUiStyle(ShadTheme.of(context).brightness),
    child: background ? AppBackground(child: child) : child,
  );
}
