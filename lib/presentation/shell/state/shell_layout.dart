import '../../shared/foundations/tokens/app_metrics.dart';

enum ShellNavigationLayout { bottom, sidebar, tv }

/// Shared navigation policy. Available space controls bottom bar vs sidebar,
/// independently of the operating system or presence of a keyboard.
class ShellLayout {
  const ShellLayout._(this.navigation, this.wide);

  factory ShellLayout.resolve({
    required double width,
    required double textScale,
    required bool television,
  }) {
    final effectiveWidth = width / textScale.clamp(1, 2);
    return ShellLayout._(
      television
          ? ShellNavigationLayout.tv
          : effectiveWidth >= AppMetrics.compactBreakpoint
          ? ShellNavigationLayout.sidebar
          : ShellNavigationLayout.bottom,
      effectiveWidth >= AppMetrics.wideBreakpoint,
    );
  }

  final ShellNavigationLayout navigation;
  final bool wide;

  bool get television => navigation == ShellNavigationLayout.tv;
  bool get sidebar => navigation != ShellNavigationLayout.bottom;
}
