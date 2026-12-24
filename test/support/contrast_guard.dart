import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

/// Finds text and icons that blend into what is painted behind them.
///
/// `flutter_test_config.dart` installs it for every suite, so each settled
/// screen any widget test shows is checked, including menus and dialogs that
/// the test closes again. The background is read from rendered pixels: colors in
/// the widget tree cannot tell what translucent layers add up to.
class ContrastGuard {
  ContrastGuard._();
  static final instance = ContrastGuard._();

  /// Below this, text or an icon is practically invisible. This is not the WCAG
  /// reading contrast (4.5:1), which disabled controls need not meet.
  static const minimum = 1.4;

  /// Set to a directory to write every measurement there as JSON lines instead
  /// of failing.
  static final _report = Platform.environment['OPENPLAYX_CONTRAST_REPORT'];

  /// App theme to run the suites in, such as `light`; empty is the default one.
  static final theme = Platform.environment['OPENPLAYX_TEST_THEME'] ?? '';

  bool _installed = false;
  bool _enabled = true;
  final _seen = <int>{};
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
    // Transitions fade content in and out; judge settled screens only.
    if (!_enabled || SchedulerBinding.instance.transientCallbackCount > 0) {
      return;
    }
    for (final view in RendererBinding.instance.renderViews) {
      final layer = view.debugLayer;
      if (layer is! OffsetLayer || view.debugNeedsPaint) continue;
      final marks = <_Mark>[];
      _collect(view, view, 1, marks);
      if (marks.isEmpty) continue;
      if (!_seen.add(Object.hashAll(marks.map((m) => m.signature)))) continue;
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
    List<_Mark> marks,
  ) {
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
      if (!rect.isEmpty && _onTop(view, box, rect)) {
        void add(InlineSpan child, TextStyle? inherited) {
          if (child is! TextSpan) return;
          final style = inherited?.merge(child.style) ?? child.style;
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
                color.withValues(alpha: color.a * opacity),
                style?.shadows?.isNotEmpty ?? false,
                (box.debugCreator as DebugCreator?)?.element
                        .debugGetCreatorChain(12) ??
                    '',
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
    // Not the semantics children: icons are excluded from those.
    node.visitChildren((child) => _collect(view, child, opacity, marks));
  }

  /// Text below a dialog, sheet or another page is not on this screen, and
  /// around text scrolled halfway under a bar the pixels belong to that bar.
  bool _onTop(RenderView view, RenderBox box, Rect rect) {
    bool hits(Offset point, Set<Object> targets) {
      if (!(Offset.zero & view.size).contains(point)) return false;
      final result = HitTestResult();
      view.hitTest(result, position: point);
      return result.path.any((entry) => targets.contains(entry.target));
    }

    if (!hits(rect.center, {box})) return false;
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
    ].every((point) => hits(point, near));
  }

  /// Fails the test if a screen it showed has invisible text or icons.
  Future<void> verify() async {
    final failures = await findings();
    if (_report != null || failures.isEmpty) return;
    fail(
      'Text or icons are invisible on their background '
      '(theme ${theme.isEmpty ? 'default' : theme}, needs $minimum:1):\n'
      '  ${failures.join('\n  ')}',
    );
  }

  /// Judges the screens seen so far and forgets them.
  Future<Set<String>> findings() async {
    final report = _report;
    final failures = <String>{};
    final lines = StringBuffer();
    try {
      for (final frame in _frames) {
        final data = await frame.image.toByteData();
        if (data == null) continue;
        for (final mark in frame.marks) {
          final (ratio, background) = _measure(data, frame.image, mark);
          if (background == null) continue;
          if (report != null) {
            lines.writeln(
              jsonEncode({
                'text': mark.text,
                'ratio': ratio,
                'color': _hex(mark.color),
                'background': _hex(background),
                'shadow': mark.shadow,
                'where': mark.where,
              }),
            );
          }
          if (ratio < minimum && !mark.shadow) {
            failures.add(
              '"${mark.text}" ${_hex(mark.color)} on ${_hex(background)} '
              'is ${ratio.toStringAsFixed(2)}:1\n    ${mark.where}',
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

  /// The contrast that most pixels around the text stay below, and one of those
  /// pixels. Reading around the text keeps its own glyphs out, and counting
  /// pixels rather than one average color also covers gradients and artwork.
  (double, Color?) _measure(ByteData data, ui.Image image, _Mark mark) {
    final counts = <int, int>{};
    var total = 0;
    void read(int x, int y) {
      if (x < 0 || y < 0 || x >= image.width || y >= image.height) return;
      final color = data.getUint32((y * image.width + x) * 4);
      if (color & 0xFF != 0xFF) return; // Nothing opaque was painted there.
      counts[color] = (counts[color] ?? 0) + 1;
      total++;
    }

    final rect = mark.rect;
    final left = rect.left.floor() - 1, right = rect.right.ceil();
    final top = rect.top.floor() - 1, bottom = rect.bottom.ceil();
    for (var x = left; x <= right; x++) {
      read(x, top);
      read(x, bottom);
    }
    for (var y = top + 1; y < bottom; y++) {
      read(left, y);
      read(right, y);
    }
    if (total == 0) return (0, null);
    final measured = [
      for (final MapEntry(key: rgba, value: count) in counts.entries)
        () {
          final background = Color(0xFF000000 | rgba >> 8);
          final shown = Color.alphaBlend(mark.color, background);
          return (_contrast(shown, background), background, count);
        }(),
    ]..sort((a, b) => a.$1.compareTo(b.$1));
    var passed = 0;
    for (final (ratio, background, count) in measured) {
      passed += count;
      if (passed >= total * .8) return (ratio, background);
    }
    return (measured.last.$1, measured.last.$2);
  }

  static double _contrast(Color a, Color b) {
    final x = a.computeLuminance(), y = b.computeLuminance();
    return (math.max(x, y) + .05) / (math.min(x, y) + .05);
  }

  static String _hex(Color color) =>
      '#${color.toARGB32().toRadixString(16).padLeft(8, '0')}';
}

class _Frame {
  _Frame(this.image, this.marks);
  final ui.Image image;
  final List<_Mark> marks;
}

class _Mark {
  _Mark(this.text, this.rect, this.color, this.shadow, this.where);
  final String text;
  final Rect rect;
  final Color color;
  final bool shadow;
  final String where;
  int get signature => Object.hash(text, rect, color);
}
