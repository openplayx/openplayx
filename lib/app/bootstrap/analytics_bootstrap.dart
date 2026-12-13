import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:posthog_flutter/posthog_flutter.dart';

import '../../data/analytics/analytics_service.dart';

/// Show the app before starting optional native analytics and replay services.
class AnalyticsBootstrap extends StatefulWidget {
  const AnalyticsBootstrap({super.key, required this.child});

  final Widget child;

  @override
  State<AnalyticsBootstrap> createState() => _AnalyticsBootstrapState();
}

class _AnalyticsBootstrapState extends State<AnalyticsBootstrap> {
  // Replay is mounted only after setup. Reparent the existing page subtree so
  // completing setup does not reset navigation, focus or an active player.
  final _contentKey = GlobalKey();
  bool _replayReady = AnalyticsService.instance.ownsSdk;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(_initialize());
    });
  }

  Future<void> _initialize() async {
    final service = AnalyticsService.instance;
    if (!mounted || service.forwarding || !service.configured) return;
    // Unlike a post-frame callback, this completes after the engine has
    // rasterized the first frame, before native setup can compete with it.
    await WidgetsBinding.instance.waitUntilFirstFrameRasterized;
    if (!mounted) return;
    await service.load();
    if (mounted && service.ownsSdk && !_replayReady) {
      setState(() => _replayReady = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final content = KeyedSubtree(key: _contentKey, child: widget.child);
    return _replayReady ? PostHogWidget(child: content) : content;
  }
}
