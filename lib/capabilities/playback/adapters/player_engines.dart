import 'package:openplayx_media/openplayx_media.dart';

import '../../../core/app_platform.dart';
import 'smart_tv_player_backend.dart';

/// Whether this device has a playback engine (libVLC or libmpv).
bool get playbackEngineSupported =>
    AppPlatform.isSmartTv ||
    LibVlcBackend.isSupported ||
    MpvBackend.isSupported;

/// The app's player: package-media's engine router, which picks libmpv or
/// libVLC for each media and falls back to the other engine when the first
/// cannot open it.
PlayerBackend createPlayerBackend() {
  // Vega OS has no system player for Flutter; its runner bundles libmpv only.
  final vega = AppPlatform.operatingSystem == 'vega';
  if (AppPlatform.isSmartTv && !vega) return SmartTvPlayerBackend();
  return RoutedPlayerBackend(
    router: EngineRouter(
      available: {
        if (!vega && LibVlcBackend.isSupported) MediaEngine.vlc,
        if (MpvBackend.isSupported) MediaEngine.mpv,
      },
    ),
  );
}

/// Call before the first player: some of what an engine offers was only tested
/// on one kind of device.
void configurePlayback({required bool television}) =>
    MpvBackend.television = television;

/// Stable telemetry label; never expose native debug strings or source URIs.
String playbackEngineName(PlayerBackend backend) => switch (backend) {
  RoutedPlayerBackend routed => routed.engine?.name ?? 'unknown',
  LibVlcBackend() => 'vlc',
  SmartTvPlayerBackend() => 'system',
  MpvBackend() || MacOSMpvBackend() => 'mpv',
  _ => 'unknown',
};

/// Whether the router already opened this media with a second engine.
bool playbackCompatibilityTried(PlayerBackend backend) =>
    backend is RoutedPlayerBackend && backend.fellBack;

bool get playbackLoudnessSupported =>
    (!AppPlatform.isSmartTv || AppPlatform.operatingSystem == 'vega') &&
    MpvBackend.isSupported;

Future<void> setPlaybackLoudnessNormalization(
  PlayerBackend backend,
  bool enabled,
) => switch (backend) {
  RoutedPlayerBackend routed => routed.setLoudnessNormalization(enabled),
  MacOSMpvBackend mac => mac.setLoudnessNormalization(enabled),
  MpvBackend mpv => mpv.setLoudnessNormalization(enabled),
  _ => Future.value(),
};
