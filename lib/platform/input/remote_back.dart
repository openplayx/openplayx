import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:webos_navigation/webos_navigation.dart';

import '../../core/app_platform.dart';

/// The Back button of an LG or Vega OS remote arrives as Escape, without the
/// route pop that other platforms send. Pages see the key first; whatever they
/// leave goes back one route, and the first screen leaves the app: webOS asks
/// to confirm, Vega OS goes to its home screen.
class RemoteBack extends StatelessWidget {
  const RemoteBack({
    super.key,
    required this.navigator,
    required this.child,
    this.exit,
  });

  final GlobalKey<NavigatorState> navigator;
  final Widget child;
  final Future<void> Function()? exit;

  static Widget wrap(GlobalKey<NavigatorState> navigator, Widget child) =>
      switch (AppPlatform.operatingSystem) {
        'webos' => RemoteBack(navigator: navigator, child: child),
        'vega' => RemoteBack(
          navigator: navigator,
          exit: SystemNavigator.pop,
          child: child,
        ),
        _ => child,
      };

  Future<void> _back() async {
    if (await navigator.currentState?.maybePop() ?? false) return;
    await (exit ?? WebOSNavigation().platformBack)();
  }

  @override
  Widget build(BuildContext context) => Focus(
    canRequestFocus: false,
    skipTraversal: true,
    onKeyEvent: (_, event) {
      if (event.logicalKey != LogicalKeyboardKey.escape) {
        return KeyEventResult.ignored;
      }
      if (event is KeyDownEvent) unawaited(_back());
      return KeyEventResult.handled;
    },
    child: child,
  );
}
