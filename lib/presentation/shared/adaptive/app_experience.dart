import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// Interaction differs from window size: a narrow desktop is still a desktop,
/// and an Android television must never inherit phone gestures.
enum AppInteraction { mobile, desktop, tv }

/// Device interaction mode is independent of window size and attached keyboards.
/// OPX_TV is also useful for previewing the TV presentation on a desktop.
class AppExperience extends InheritedWidget {
  const AppExperience({
    super.key,
    required this.television,
    required super.child,
  });

  final bool television;
  static bool _nativeTelevision = const bool.fromEnvironment('OPX_TV');

  /// App bootstrap supplies native detection before mounting the UI.
  static void configure({required bool television}) =>
      _nativeTelevision = television;

  static AppInteraction interactionOf(BuildContext context) {
    if (isTelevision(context)) return AppInteraction.tv;
    return !kIsWeb &&
            (defaultTargetPlatform == TargetPlatform.android ||
                defaultTargetPlatform == TargetPlatform.iOS)
        ? AppInteraction.mobile
        : AppInteraction.desktop;
  }

  /// Non-listening lookup while mounted. Cache it before using it in dispose,
  /// where Flutter no longer permits ancestor lookups.
  static bool isTelevision(BuildContext context) =>
      context.getInheritedWidgetOfExactType<AppExperience>()?.television ??
      _nativeTelevision;

  @override
  bool updateShouldNotify(AppExperience oldWidget) =>
      television != oldWidget.television;
}
