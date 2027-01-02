import 'dart:convert';
import 'dart:developer' show CreationLocation;
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

/// Finds text and icons that are hard to read on what is painted behind them.
///
/// `flutter_test_config.dart` installs it for every suite, so each settled
/// screen any widget test shows is checked, including menus and dialogs that
/// the test closes again. The background is read from rendered pixels: colors in
/// the widget tree cannot tell what translucent layers add up to.
class ContrastGuard {
  ContrastGuard._();
  static final instance = ContrastGuard._();

  /// What WCAG AA asks of text.
  static const minimumText = 4.5;

  /// What WCAG AA asks of icons and of large text: 24 px, or 18.66 px in bold.
  static const minimumLarge = 3.0;

  /// WCAG asks nothing of disabled controls. They may look faint, but what they
  /// say must still be there to see.
  static const minimumDisabled = 1.5;

  /// Places that stay below the standard until their new look is decided in
  /// OPENP-496: the file, the color of the text or icon, and the contrast it has
  /// now, so that it cannot become worse. This list may only shrink. Do not add
  /// a place to make a test pass.
  static const _undecided = [
    // The amber icons of the desktop sidebar on its light fill.
    ('app_sidebar.dart', 0xFFFFA800, 1.45),
    // The white icon on the orange circle of the account there.
    ('app_sidebar.dart', 0xFFFFFFFF, 2.3),
    // On light, the picture behind the hero fades to the white page: the
    // overview and the focused button on TV, and "Details" on the desktop.
    ('home_hero_tv.dart', 0xCCFFFFFF, 2.3),
    ('home_hero_tv.dart', 0xFF18181B, 3.7),
    ('home_hero_desktop.dart', 0xFFFFFFFF, 3.4),
    // The glass buttons of the player over a bright picture, and the seconds in
    // their arrows.
    ('player_widgets.dart', 0xFFFAFAFA, 2.5),
    // The white icon on the orange tile of a settings category.
    ('settings_split_view.dart', 0xFFFFFFFF, 2.0),
  ];

  /// Set to a directory to write every measurement there as JSON lines, with
  /// pictures of the screens that need attention, instead of failing.
  static final _report = Platform.environment['OPENPLAYX_CONTRAST_REPORT'];

  /// App theme to run the suites in, such as `light`; empty is the default one.
  static final theme = Platform.environment['OPENPLAYX_TEST_THEME'] ?? '';

  bool _installed = false;
  bool _enabled = true;
  final _seen = <int>{};
  int _pictures = 0;
  static const _settling = Duration(milliseconds: 100);
  final _moving = <RenderView, (int?, Duration, int)>{};
  final _frames = <_Frame>[];

  /// Turns the check off for the current test, which has to say why.
  void skip(String reason) {
    assert(reason.isNotEmpty);
    _enabled = false;
    _clear();
  }

  void start() {
    _enabled = true;
    _seen.clear();
    _moving.clear();
    _clear();
    if (_installed) return;
    _installed = true;
    WidgetsBinding.instance.addPersistentFrameCallback((_) => _capture());
  }

  void _clear() {
    for (final frame in _frames) {
      frame.image.dispose();
    }
    _frames.clear();
  }

  void _capture() {
    if (!_enabled) return;
    final scheduler = SchedulerBinding.instance;
    final now = scheduler.currentFrameTimeStamp;
    for (final view in RendererBinding.instance.renderViews) {
      final layer = view.debugLayer;
      if (layer is! OffsetLayer || view.debugNeedsPaint) continue;
      final (last, since, same) = _moving[view] ?? (null, Duration.zero, 0);
      final moving = scheduler.transientCallbackCount > 0;
      if (moving && last != null && now >= since && now - since < _settling) {
        continue;
      }
      final marks = <_Mark>[];
      final fills = <Object?>[];
      _collect(view, view, 1, false, false, marks, fills, {});
      if (marks.isEmpty) continue;
      // Focus and selection may change only what is behind the text.
      final signature = Object.hash(
        Object.hashAll(marks.map((m) => m.signature)),
        Object.hashAll(fills),
      );
      // Transitions fade content in and out; judge settled screens only. Where
      // something keeps moving, such as a progress ring, a screen is settled
      // once the rest looks the same three times in a row. Twice also happens
      // to a transition that turns back.
      final steady = last == signature ? same + 1 : 0;
      _moving[view] = (signature, now, steady);
      if (moving && steady < 2) continue;
      if (!_seen.add(signature)) continue;
      _frames.add(
        _Frame(
          layer.toImageSync(
            view.paintBounds,
            pixelRatio: 1 / view.flutterView.devicePixelRatio,
          ),
          marks,
        ),
      );
    }
  }

  void _collect(
    RenderView view,
    RenderObject node,
    double opacity,
    bool masked,
    bool disabled,
    List<_Mark> marks,
    List<Object?> fills,
    Set<Object> painted,
  ) {
    painted.add(node);
    final widget = (node.debugCreator as DebugCreator?)?.element.widget;
    if (widget is ImageFiltered && widget.enabled) return; // Blurred.
    if (node is RenderSemanticsAnnotations) {
      disabled = switch (node.properties.enabled) {
        final enabled? => !enabled,
        null => disabled,
      };
    }
    // Controls that say nothing to screen readers are faded and take no touch.
    if (node is RenderAbsorbPointer && node.absorbing && opacity < 1) {
      disabled = true;
    }
    // A page in transition is a picture of itself that fades, while what is
    // painted into that picture stays the same.
    if (widget is SnapshotWidget && widget.controller.allowSnapshotting) {
      fills.add(SchedulerBinding.instance.currentFrameTimeStamp);
    }
    fills.add(switch (node) {
      RenderDecoratedBox() => node.decoration,
      RenderPhysicalModel() => node.color,
      RenderPhysicalShape() => node.color,
      _ => switch (widget) {
        ColoredBox(:final color) => color,
        _ => null,
      },
    });
    if (node is RenderBackdropFilter && node.enabled) {
      // What is below it is blurred, and not there to be read.
      final blurred = _clip(view, node);
      marks.removeWhere((mark) => mark.rect.overlaps(blurred));
    }
    if (node is RenderShaderMask) masked = true;
    if (node is RenderOpacity) opacity *= node.opacity;
    if (node is RenderAnimatedOpacity) opacity *= node.opacity.value;
    if (opacity < .05) return;
    final InlineSpan? span = switch (node) {
      RenderParagraph() => node.text,
      RenderEditable() => node.text,
      _ => null,
    };
    if (span != null) {
      final box = node as RenderBox;
      // The view's own transform scales to device pixels; undo it.
      final physical = MatrixUtils.transformRect(
        box.getTransformTo(view),
        Offset.zero & box.size,
      );
      final scale = 1 / view.flutterView.devicePixelRatio;
      final rect = physical.topLeft * scale & physical.size * scale;
      if (!rect.isEmpty && _onTop(view, box, rect, painted)) {
        void add(InlineSpan child, TextStyle? inherited) {
          if (child is! TextSpan) return;
          final style = inherited?.merge(child.style) ?? child.style;
          final size = switch (node) {
            RenderParagraph() => node.textScaler,
            RenderEditable() => node.textScaler,
            _ => TextScaler.noScaling,
          }.scale(style?.fontSize ?? 14);
          final text = child.text?.trim() ?? '';
          final color = style?.color;
          if (text.isNotEmpty &&
              color != null &&
              color.a > .05 &&
              style?.foreground == null) {
            marks.add(
              _Mark(
                text,
                rect,
                color,
                opacity,
                masked,
                _tightFill(box),
                disabled
                    ? _Kind.disabled
                    : _isIcon(text)
                    ? _Kind.icon
                    : size >= 24 ||
                          size >= 18.66 &&
                              (style?.fontWeight ?? FontWeight.normal).value >=
                                  700
                    ? _Kind.large
                    : _Kind.text,
                style?.shadows?.isNotEmpty ?? false,
                _creators(box),
              ),
            );
          }
          for (final next in child.children ?? const <InlineSpan>[]) {
            add(next, style);
          }
        }

        add(span, null);
      }
    }
    final only = node is RenderIndexedStack ? node.index : null;
    var index = 0;
    void visit(RenderObject child) {
      if (only != null && only != index++) return;
      if (!node.paintsChild(child)) return;
      _collect(view, child, opacity, masked, disabled, marks, fills, painted);
    }

    // Icons are excluded from the semantics children, so those are used only
    // where they are what tells a page below an opaque one from a shown one.
    if (node.runtimeType.toString() == '_RenderTheater') {
      node.visitChildrenForSemantics(visit);
    } else {
      node.visitChildren(visit);
    }
  }

  /// The widgets that made [box], closest first. Where those were written is
  /// looked up only once there is something to report.
  static List<Widget> _creators(RenderBox box) {
    final element = (box.debugCreator as DebugCreator?)?.element;
    if (element == null) return const [];
    final widgets = [element.widget];
    element.visitAncestorElements((parent) {
      widgets.add(parent.widget);
      return widgets.length < 60;
    });
    return widgets;
  }

  /// The path of [file] in the App, whose folder can have any name; null for
  /// Flutter and packages.
  static String? pathInApp(String file, {Uri? app}) {
    final root = '${app ?? Directory.current.uri}';
    return file.startsWith(root) ? file.substring(root.length) : null;
  }

  /// The lines of this project that made the text or icon, closest first.
  static List<String> _lines(List<Widget> creators) {
    final lines = <String>{};
    for (final widget in creators) {
      final location = CreationLocation.of(widget);
      final file = location == null ? null : pathInApp(location.file);
      if (file == null) continue;
      lines.add('$file:${location!.line} ${widget.runtimeType}');
    }
    return [...lines];
  }

  static String _where(List<Widget> creators) =>
      _lines(creators).take(4).join(' ← ');

  /// Whether [mark] is one of the [_undecided] places and not worse than then.
  static bool _isUndecided(double ratio, _Mark mark) {
    // The page that uses it, not the shared button it is made of.
    final place = _lines(mark.creators)
        .where((line) => !line.contains('/shared/'))
        .firstOrNull;
    return _undecided.any((entry) {
      final (file, color, least) = entry;
      return ratio >= least &&
          mark.color.toARGB32() == color &&
          (place?.contains('/$file:') ?? false);
    });
  }

  /// The color of a box that [box] fills to its edges, as the check of a
  /// checkbox does. Nothing of it is left to read around the text.
  static Color? _tightFill(RenderBox box) {
    for (var up = box.parent; up is RenderBox; up = up.parent) {
      if (up.size.width > box.size.width + 2 ||
          up.size.height > box.size.height + 2) {
        return null;
      }
      final color = switch (up) {
        RenderDecoratedBox(decoration: BoxDecoration(:final color)) => color,
        RenderDecoratedBox(decoration: ShapeDecoration(:final color)) => color,
        _ => null,
      };
      if (color != null && color.a == 1) return color;
    }
    return null;
  }

  /// Icon fonts use the private areas of Unicode.
  static bool _isIcon(String text) => text.runes.every(
    (rune) => rune >= 0xE000 && rune <= 0xF8FF || rune >= 0xF0000,
  );

  /// Text below a dialog, sheet or another page is not on this screen, and
  /// around text scrolled halfway under a bar the pixels belong to that bar.
  ///
  /// [painted] holds what is painted before [box], and its ancestors.
  bool _onTop(RenderView view, RenderBox box, Rect rect, Set<Object> painted) {
    late final clip = _clip(view, box);
    bool shows(Offset point, Set<Object> targets) {
      if (!(Offset.zero & view.size).contains(point)) return false;
      final result = HitTestResult();
      view.hitTest(result, position: point);
      // A menu may let touches through to what it covers.
      for (final entry in result.path) {
        if (targets.contains(entry.target)) break;
        if (!painted.contains(entry.target) && _isOpaque(entry.target)) {
          return false;
        }
      }
      if (result.path.any((entry) => targets.contains(entry.target))) {
        return true;
      }
      // Content may let touches through, as IgnorePointer does. Then it shows
      // unless what takes the touch instead is painted later, so above it.
      return painted.contains(result.path.first.target) && clip.contains(point);
    }

    if (!shows(rect.center, {box})) return false;
    // Controls may pass a hit near the label's edge to another of their parts,
    // as chips do, so its closest parents count too.
    final near = <Object>{box};
    for (RenderObject? up = box.parent; up != null && near.length < 4;) {
      near.add(up);
      up = up.parent;
    }
    final inner = rect.deflate(math.min(1, rect.shortestSide / 4));
    return [
      inner.topLeft,
      inner.topRight,
      inner.bottomLeft,
      inner.bottomRight,
    ].every((point) => shows(point, near));
  }

  static bool _isOpaque(Object target) {
    final color = switch (target) {
      RenderDecoratedBox(decoration: BoxDecoration(:final color)) => color,
      RenderDecoratedBox(decoration: ShapeDecoration(:final color)) => color,
      RenderPhysicalModel(:final color) => color,
      RenderPhysicalShape(:final color) => color,
      _ => null,
    };
    return color != null && color.a > .9;
  }

  /// The part of [view] that the scroll views and clips around [box] leave it.
  Rect _clip(RenderView view, RenderObject box) {
    final scale = 1 / view.flutterView.devicePixelRatio;
    var clip = Offset.zero & view.size;
    for (var child = box; child.parent != null; child = child.parent!) {
      final parent = child.parent!;
      final own = parent.describeApproximatePaintClip(child);
      if (own == null || parent == view) continue;
      final physical = MatrixUtils.transformRect(
        parent.getTransformTo(view),
        own,
      );
      clip = clip.intersect(physical.topLeft * scale & physical.size * scale);
    }
    return clip;
  }

  /// Fails the test if a screen it showed has text or icons that are hard to read.
  Future<void> verify() async {
    final failures = await findings();
    if (_report != null || failures.isEmpty) return;
    fail(
      'Text or icons are hard to read on their background '
      '(theme ${theme.isEmpty ? 'default' : theme}):\n'
      '  ${failures.join('\n  ')}',
    );
  }

  /// Judges the screens seen so far and forgets them.
  Future<Set<String>> findings() async {
    final report = _report;
    final failures = <String>{};
    final lines = StringBuffer();
    try {
      for (final (index, frame) in _frames.indexed) {
        String? picture;
        final data = await frame.image.toByteData();
        if (data == null) continue;
        for (final mark in frame.marks) {
          final (ratio, background) = _measure(data, frame, mark);
          if (background == null) continue;
          if (report != null) {
            if (ratio < mark.kind.minimum && picture == null) {
              picture = '$pid-${_pictures++}-$index.png';
              final png = await frame.image.toByteData(
                format: ui.ImageByteFormat.png,
              );
              Directory(report).createSync(recursive: true);
              File('$report/$picture')
                  .writeAsBytesSync(png!.buffer.asUint8List());
            }
            lines.writeln(
              jsonEncode({
                'text': mark.text,
                'ratio': ratio,
                'color': _hex(mark.color),
                'background': _hex(background),
                'kind': mark.kind.name,
                'undecided':
                    ratio < mark.kind.minimum && _isUndecided(ratio, mark),
                'size': '${mark.rect.size}',
                'shadow': mark.shadow,
                'rect': '${mark.rect}',
                'picture': ratio < mark.kind.minimum ? picture : null,
                'where': _lines(mark.creators).take(12).join(' ← '),
              }),
            );
          }
          if (ratio < mark.kind.minimum && !_isUndecided(ratio, mark)) {
            failures.add(
              '"${mark.text}" ${_hex(mark.color)} on ${_hex(background)} '
              'is ${ratio.toStringAsFixed(2)}:1, '
              '${mark.kind.name} needs ${mark.kind.minimum}:1\n'
              '    ${_where(mark.creators)}',
            );
          }
        }
      }
    } finally {
      _clear();
    }
    if (report != null) {
      // Suites run in parallel processes.
      Directory(report).createSync(recursive: true);
      File('$report/$pid.jsonl')
          .writeAsStringSync('$lines', mode: FileMode.append);
    }
    return failures;
  }

  /// The contrast that half of the pixels behind the text stay below, and one
  /// of those pixels. They are read around the text, which keeps its own glyphs
  /// out. Counting pixels rather than one average color also covers gradients
  /// and artwork.
  (double, Color?) _measure(ByteData data, _Frame frame, _Mark mark) {
    final image = frame.image;
    final fill = mark.fill;
    if (fill != null) {
      return (_contrast(Color.alphaBlend(mark.color, fill), fill), fill);
    }
    // Lines set tightly above each other reach into the ring that is read.
    final others = [
      for (final other in frame.marks)
        if (other.rect.overlaps(mark.rect.inflate(2)) &&
            !other.rect.overlaps(mark.rect.deflate(1)))
          other.rect,
    ];
    if (mark.shadow) {
      final beside = _besideGlyphs(data, image, mark);
      if (beside != null) return beside;
    }
    final rect = mark.rect;
    final left = rect.left.floor() - 1, right = rect.right.ceil();
    final top = rect.top.floor() - 1, bottom = rect.bottom.ceil();

    /// The median around the text, [away] pixels from the closest ones.
    (double, Color)? around(int away) {
      final counts = <int, int>{};
      var total = 0;
      void read(int x, int y) {
        if (x < 0 || y < 0 || x >= image.width || y >= image.height) return;
        final color = data.getUint32((y * image.width + x) * 4);
        if (color & 0xFF != 0xFF) return; // Nothing opaque was painted there.
        final pixel = Offset(x + .5, y + .5);
        if (others.any((rect) => rect.contains(pixel))) return;
        counts[color] = (counts[color] ?? 0) + 1;
        total++;
      }

      for (var x = left - away; x <= right + away; x++) {
        read(x, top - away);
        read(x, bottom + away);
      }
      for (var y = top + 1 - away; y < bottom + away; y++) {
        read(left - away, y);
        read(right + away, y);
      }
      final measured = [
        for (final MapEntry(key: rgba, value: count) in counts.entries)
          () {
            final background = Color(0xFF000000 | rgba >> 8);
            final shown = Color.alphaBlend(mark.color, background);
            return (
              mark.masked || mark.opacity < 1
                  ? _strongest(data, image, mark.rect, background)
                  : _contrast(shown, background),
              background,
              count,
            );
          }(),
      ]..sort((a, b) => a.$1.compareTo(b.$1));
      var passed = 0;
      for (final (ratio, background, count) in measured) {
        passed += count;
        if (passed >= total * .5) return (ratio, background);
      }
      return null;
    }

    var nearest = around(0);
    if (nearest == null) return (0, null);
    if (nearest.$1 < mark.kind.minimum) {
      // Glyphs may reach a little into the closest pixels.
      final next = around(1);
      if (next != null && _isTinted(nearest.$2, next.$2, mark.color)) {
        nearest = next;
      }
    }
    final (ratio, background) = nearest;
    if (ratio >= mark.kind.minimum) return (ratio, background);

    // The closest pixels may be the smoothed edge of the glyphs themselves or
    // of an icon around them, like the "10" in the arrow of a jump button.
    if (mark.color.a == 1 && !mark.masked && mark.opacity == 1) {
      final beside = _besideGlyphs(data, image, mark);
      if (beside != null && beside.$1 >= mark.kind.minimum) return beside;
    }

    // What is around may belong to a neighbor: a line right above, a card that
    // ends there. Then the background is the one color between the glyphs.
    final inside = <int, int>{};
    for (
      var y = math.max(0, top + 1);
      y < math.min(image.height, bottom);
      y++
    ) {
      for (
        var x = math.max(0, left + 1);
        x < math.min(image.width, right);
        x++
      ) {
        final rgba = data.getUint32((y * image.width + x) * 4);
        inside[rgba] = (inside[rgba] ?? 0) + 1;
      }
    }
    if (mark.color.a == 1 && !mark.masked && mark.opacity == 1) {
      // A menu or tooltip that lets touches through covers it.
      if (!inside.keys.any((rgba) => _isGlyph(rgba, mark.color))) {
        return (0, null);
      }
      inside.removeWhere((rgba, _) => _isGlyph(rgba, mark.color));
      final rest = inside.values.fold(0, (sum, count) => sum + count);
      if (rest > 0) {
        final most = inside.entries.reduce(
          (a, b) => a.value >= b.value ? a : b,
        );
        final color = Color(0xFF000000 | most.key >> 8);
        final between = _contrast(mark.color, color);
        if (most.value >= rest * .3 && between > ratio) return (between, color);
      }
    }
    return (ratio, background);
  }

  /// Whether [color] is [background] with at most a quarter of [glyph] in it.
  static bool _isTinted(Color color, Color background, Color glyph) {
    bool near(double a, double b) => (a - b).abs() < 5 / 255;
    for (var part = 0.0; part <= .25; part += .01) {
      final mixed = Color.lerp(background, glyph, part)!;
      if (near(mixed.r, color.r) &&
          near(mixed.g, color.g) &&
          near(mixed.b, color.b)) {
        return true;
      }
    }
    return false;
  }

  static bool _isGlyph(int rgba, Color color) {
    final pixel = Color(0xFF000000 | rgba >> 8);
    bool near(double a, double b) => (a - b).abs() < 3 / 255;
    return near(pixel.r, color.r) &&
        near(pixel.g, color.g) &&
        near(pixel.b, color.b);
  }

  /// A shadow helps where it is darkest, close to the glyphs: the median of
  /// what is two pixels away from them, past their smoothed edges.
  static (double, Color)? _besideGlyphs(
    ByteData data,
    ui.Image image,
    _Mark mark,
  ) {
    final area = mark.rect
        .inflate(2)
        .intersect(Rect.fromLTRB(2, 2, image.width - 3, image.height - 3));
    int at(int x, int y) => data.getUint32((y * image.width + x) * 4);
    final found = <(double, Color)>[];
    for (var y = area.top.ceil(); y <= area.bottom; y++) {
      for (var x = area.left.ceil(); x <= area.right; x++) {
        final here = Color(0xFF000000 | at(x, y) >> 8);
        // Translucent text takes on some of what is below it.
        final painted = Color.alphaBlend(mark.color, here);
        bool glyph(int dx, int dy) => _isGlyph(at(x + dx, y + dy), painted);
        if (glyph(0, 0) ||
            glyph(1, 0) ||
            glyph(-1, 0) ||
            glyph(0, 1) ||
            glyph(0, -1)) {
          continue;
        }
        // A bar next to the text may have its color, but is none of its glyphs.
        bool own(int dx, int dy) =>
            mark.rect.contains(Offset(x + dx + .5, y + dy + .5)) &&
            glyph(dx, dy);
        if (own(2, 0) || own(-2, 0) || own(0, 2) || own(0, -2)) {
          found.add((_contrast(painted, here), here));
        }
      }
    }
    // Text in the color of its background has no edge. The few other pixels are
    // those of a neighbor.
    final outline = 2 * (mark.rect.width + mark.rect.height);
    if (found.length < outline / 4) return null;
    found.sort((a, b) => a.$1.compareTo(b.$1));
    return found[found.length ~/ 2];
  }

  /// The contrast of what was painted inside [rect]. A layer that fades text
  /// together with its background, or recolors it, leaves no other way to tell the text color.
  static double _strongest(
    ByteData data,
    ui.Image image,
    Rect rect,
    Color background,
  ) {
    final colors = <int>{
      for (
        var y = math.max(0, rect.top.ceil());
        y < math.min(image.height, rect.bottom);
        y++
      )
        for (
          var x = math.max(0, rect.left.ceil());
          x < math.min(image.width, rect.right);
          x++
        )
          data.getUint32((y * image.width + x) * 4),
    };
    return colors.fold(
      1,
      (most, rgba) =>
          math.max(most, _contrast(Color(0xFF000000 | rgba >> 8), background)),
    );
  }

  static double _contrast(Color a, Color b) {
    final x = a.computeLuminance(), y = b.computeLuminance();
    return (math.max(x, y) + .05) / (math.min(x, y) + .05);
  }

  static String _hex(Color color) =>
      '#${color.toARGB32().toRadixString(16).padLeft(8, '0')}';
}

enum _Kind {
  text(ContrastGuard.minimumText),
  large(ContrastGuard.minimumLarge),
  icon(ContrastGuard.minimumLarge),
  disabled(ContrastGuard.minimumDisabled);

  const _Kind(this.minimum);
  final double minimum;
}

class _Frame {
  _Frame(this.image, this.marks);
  final ui.Image image;
  final List<_Mark> marks;
}

class _Mark {
  _Mark(
    this.text,
    this.rect,
    this.color,
    this.opacity,
    this.masked,
    this.fill,
    this.kind,
    this.shadow,
    this.creators,
  );
  final String text;
  final Rect rect;
  final Color color;

  /// Of the layers around it, each of which is faded as a whole.
  final double opacity;

  /// Recolored by a gradient, such as the one that sweeps over a running task.
  final bool masked;
  final Color? fill;
  final _Kind kind;
  final bool shadow;
  final List<Widget> creators;
  int get signature => Object.hash(text, rect, color, opacity, kind);
}
