import 'dart:async';
import 'dart:ui';

import 'package:flutter/foundation.dart';

import '../../capabilities/playback/adapters/player_engines.dart';
import '../../data/analytics/analytics_service.dart';
import '../../data/updates/app_update_installation.dart';
import '../../platform/experience/device_experience.dart';
import '../../platform/glass/native_glass_view.dart';
import '../../platform/input/tvos_remote_input.dart';
import '../../presentation/shared/adaptive/app_experience.dart';
import '../../presentation/shared/components/surfaces/glass.dart';

/// Every window has its own isolate, so player windows call this as well.
void installNativeGlass() {
  if (systemHasNativeGlass) Glass.nativeBuilder = NativeGlassView.new;
}

Future<void> initializeAppExperience() async {
  final television = await const DeviceExperience().isTelevision();
  AppExperience.configure(television: television);
  AppUpdateInstallation.configure(television: television);
  configurePlayback(television: television);
  AnalyticsService.instance.configure(television: television);
  unawaited(Glass.preload(television: television));
  await initializeTvosRemoteInput();
  if (television && defaultTargetPlatform == TargetPlatform.iOS) {
    ignoreNativeScrollPositions(PlatformDispatcher.instance);
  }
}

/// With semantics on (always in the simulator, with VoiceOver on a device) the
/// tvOS engine mirrors every list in a native scroll view and reports that
/// view's old position back, which undoes the scroll that follows the remote's
/// focus. Nothing else on a television scrolls natively.
@visibleForTesting
void ignoreNativeScrollPositions(PlatformDispatcher dispatcher) {
  final handle = dispatcher.onSemanticsActionEvent;
  dispatcher.onSemanticsActionEvent = (event) {
    if (event.type != SemanticsAction.scrollToOffset) handle?.call(event);
  };
}
