import 'dart:math' as math;

/// When the desktop controls come up while something plays.
enum DesktopControlsMode {
  /// Any mouse movement shows all of them.
  classic,

  /// The mouse near the top or bottom edge shows only the bar there.
  edge,
}

/// The parts of the desktop controls, each shown and hidden on its own.
enum ChromeLayer { top, center, bottom }

/// The layers on screen; the first rule that applies wins.
///
/// [full] is on from an error, a dialog, a pause or an explicit request until
/// the controls time out. [held] are the layers something is being done with:
/// a previewed position, the keyboard focus, an open panel. [lit] is the bar
/// the mouse is at, or was until a moment ago.
Set<ChromeLayer> resolveDesktopChrome({
  required DesktopControlsMode mode,
  required bool locked,
  required bool full,
  Set<ChromeLayer> held = const {},
  ChromeLayer? lit,
}) {
  if (locked) return const {};
  if (full) return ChromeLayer.values.toSet();
  return switch (mode) {
    // All or nothing: what is being done only keeps [full] from ending.
    DesktopControlsMode.classic => const {},
    DesktopControlsMode.edge => {...held, ?lit},
  };
}

/// The bar whose edge is near [y] in a player of [height], null in between.
/// Short windows keep half of their height free.
ChromeLayer? chromeLayerNear(double y, double height) {
  if (y < 0 || y > height) return null;
  if (y < math.min(72, height / 4)) return ChromeLayer.top;
  if (y > height - math.min(120, height / 4)) return ChromeLayer.bottom;
  return null;
}
