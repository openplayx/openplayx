import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart' show ThemeMode;
import 'package:flutter/widgets.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';

import '../data/storage/app_directories.dart';
import '../features/settings/app_theme_controller.dart';

/// Walks the running App through a plan of pages so a host script can take
/// native simulator/emulator screenshots (openplayx/test-snapshot).
///
/// Never in release builds. The plan comes from
/// `--dart-define=OPENPLAYX_SNAPSHOT_TOUR=BASE64(JSON)`:
///
/// ```json
/// {"startDelayMs": 3000, "steps": [
///   {"shot": "home"},
///   {"tap": "nav-settings"}, {"tapText": "Appearance"}, {"shot": "appearance"},
///   {"back": true}, {"theme": "dark"}, {"waitMs": 500}
/// ]}
/// ```
///
/// Events are printed as `TAG BASE64(JSON)`: the tvOS log reader quotes lines
/// and cuts them at the first `"`, so payloads carry no quotes or spaces.
/// `OPX_SNAPSHOT_START` names `ackDir`. At each `shot` the tour waits for
/// frames to settle, prints `OPX_SNAPSHOT {"seq":…,"name":…}` and waits until
/// the host creates `<ackDir>/ack-<seq>` (or `ackTimeoutMs` passes). A step that cannot run
/// prints `OPX_SNAPSHOT_STEP_FAILED` and the tour continues, so one missing
/// page never hides the others. The tour ends with `OPX_SNAPSHOT_DONE`.
abstract final class SnapshotTour {
  static const defineKey = 'OPENPLAYX_SNAPSHOT_TOUR';
  static const _encoded = String.fromEnvironment(defineKey);
  static const marker = 'OPX_SNAPSHOT';

  static bool get requested => !kReleaseMode && _encoded.isNotEmpty;

  /// Called from main() after runApp; never throws.
  static void startIfRequested(AppThemeController appearance) {
    if (!requested) return;
    unawaited(_run(appearance));
  }

  static Future<void> _run(AppThemeController appearance) async {
    try {
      final plan = jsonDecode(
        utf8.decode(base64.decode(_encoded)),
      ) as Map<String, dynamic>;
      final runner = _TourRunner(
        appearance,
        plan,
        Directory('${(await appSupportDirectory()).path}/snapshot-tour'),
      );
      await runner.run();
    } catch (error, stack) {
      _emit('${marker}_ERROR', {'error': '$error', 'stack': '$stack'});
    }
  }

  static void _emit(String tag, Map<String, Object?> data) =>
      // One line per event: the host script parses stdout of `flutter run`.
      debugPrint(
        '$tag ${base64.encode(utf8.encode(jsonEncode(data)))}',
        wrapWidth: null,
      );
}

class _TourRunner {
  _TourRunner(this.appearance, this.plan, this.ackDir);
  final AppThemeController appearance;
  final Map<String, dynamic> plan;
  final Directory ackDir;
  var _seq = 0;
  var _pointer = 900000;

  int _int(String key, int fallback) =>
      (plan[key] as num?)?.toInt() ?? fallback;

  Future<void> run() async {
    if (await ackDir.exists()) await ackDir.delete(recursive: true);
    await ackDir.create(recursive: true);
    await SchedulerBinding.instance.endOfFrame;
    await Future<void>.delayed(
      Duration(milliseconds: _int('startDelayMs', 3000)),
    );
    final steps = (plan['steps'] as List).cast<Map<String, dynamic>>();
    SnapshotTour._emit('${SnapshotTour.marker}_START', {
      'steps': steps.length,
      'platform': Platform.operatingSystem,
      'ackDir': ackDir.path,
    });
    for (var i = 0; i < steps.length; i++) {
      final step = steps[i];
      try {
        await _step(step);
      } catch (error) {
        SnapshotTour._emit('${SnapshotTour.marker}_STEP_FAILED', {
          'index': i,
          'step': step,
          'error': '$error',
        });
        if (step['required'] == true) break;
      }
    }
    SnapshotTour._emit('${SnapshotTour.marker}_DONE', {'shots': _seq});
  }

  Future<void> _step(Map<String, dynamic> step) async {
    if (step['shot'] case final String name) {
      await _settle(step);
      final seq = ++_seq;
      final ack = File('${ackDir.path}/ack-$seq');
      final view = WidgetsBinding.instance.platformDispatcher.views.first;
      SnapshotTour._emit(SnapshotTour.marker, {
        'seq': seq,
        'name': name,
        'theme': appearance.mode.name,
        'width': view.physicalSize.width / view.devicePixelRatio,
        'height': view.physicalSize.height / view.devicePixelRatio,
      });
      final deadline = DateTime.now().add(
        Duration(milliseconds: _int('ackTimeoutMs', 20000)),
      );
      while (!await ack.exists() && DateTime.now().isBefore(deadline)) {
        await Future<void>.delayed(const Duration(milliseconds: 100));
      }
    } else if (step['tap'] case final String key) {
      await _tap(() => _byKey(key), 'key $key', step);
    } else if (step['tapText'] case final String text) {
      await _tap(() => _byText(text), 'text "$text"', step);
    } else if (step['back'] == true) {
      await _back();
    } else if (step['theme'] case final String mode) {
      await appearance.setMode(ThemeMode.values.byName(mode));
    } else if (step['language'] case final String language) {
      await appearance.setLanguage(language);
    } else if (step['waitFor'] case final String key) {
      await _waitFor(() => _byKey(key), 'key $key', step);
    } else if (step['waitForText'] case final String text) {
      await _waitFor(() => _byText(text), 'text "$text"', step);
    } else if (step['waitMs'] case final num ms) {
      await Future<void>.delayed(Duration(milliseconds: ms.toInt()));
    } else {
      throw ArgumentError('unknown step');
    }
  }

  /// Frames stop being scheduled once animations and image decoding finish.
  /// Spinners never settle, so this gives up after `settleTimeoutMs`.
  Future<void> _settle(Map<String, dynamic> step) async {
    final timeout = DateTime.now().add(
      Duration(
        milliseconds:
            (step['settleTimeoutMs'] as num?)?.toInt() ??
            _int('settleTimeoutMs', 8000),
      ),
    );
    var quietSince = DateTime.now();
    while (DateTime.now().isBefore(timeout)) {
      await Future<void>.delayed(const Duration(milliseconds: 50));
      if (SchedulerBinding.instance.hasScheduledFrame) {
        quietSince = DateTime.now();
      } else if (DateTime.now().difference(quietSince).inMilliseconds >= 600) {
        break;
      }
    }
    final extra =
        (step['delayMs'] as num?)?.toInt() ?? _int('shotDelayMs', 300);
    await Future<void>.delayed(Duration(milliseconds: extra));
  }

  List<Element> _matching(bool Function(Widget) test) {
    final found = <Element>[];
    void visit(Element element) {
      if (test(element.widget)) found.add(element);
      element.visitChildren(visit);
    }

    final root = WidgetsBinding.instance.rootElement;
    if (root != null) visit(root);
    return found;
  }

  List<Element> _byKey(String key) => _matching(
    (w) =>
        w.key is ValueKey<String> && (w.key! as ValueKey<String>).value == key,
  );

  List<Element> _byText(String text) => _matching(
    (w) =>
        (w is Text && (w.data ?? w.textSpan?.toPlainText()) == text) ||
        (w is RichText && w.text.toPlainText() == text),
  );

  RenderBox? _box(Element element) {
    final object = element.renderObject;
    return object is RenderBox && object.attached && object.hasSize
        ? object
        : null;
  }

  /// The candidate whose centre actually receives a tap: skips hidden tabs
  /// (IndexedStack), routes underneath and offstage player layers.
  (Element, Offset)? _hittable(List<Element> candidates) {
    for (final element in candidates) {
      final box = _box(element);
      if (box == null) continue;
      final center = box.localToGlobal(box.size.center(Offset.zero));
      final result = HitTestResult();
      final view = WidgetsBinding.instance.platformDispatcher.views.first;
      WidgetsBinding.instance.hitTestInView(result, center, view.viewId);
      if (result.path.any((entry) => _within(entry.target, box))) {
        return (element, center);
      }
    }
    return null;
  }

  bool _within(HitTestTarget target, RenderBox box) {
    if (target is! RenderObject) return false;
    for (RenderObject? node = target; node != null; node = node.parent) {
      if (identical(node, box)) return true;
    }
    return false;
  }

  Future<(Element, Offset)> _waitFor(
    List<Element> Function() find,
    String what,
    Map<String, dynamic> step,
  ) async {
    final deadline = DateTime.now().add(
      Duration(milliseconds: (step['timeoutMs'] as num?)?.toInt() ?? 10000),
    );
    var lastNudge = DateTime(0);
    while (true) {
      final candidates = find();
      final hit = _hittable(candidates);
      if (hit != null) return hit;
      // Present but off screen: bring the first onstage one into view. TV
      // pages keep the focused row visible and scroll back to it, so move
      // focus there as well. A scrollable ignores pointers while it animates,
      // so give each nudge time to finish before hit-testing again.
      final now = DateTime.now();
      if (now.difference(lastNudge).inMilliseconds >= 1500) {
        for (final element in candidates) {
          if (!TickerMode.valuesOf(element).enabled) continue;
          if (Scrollable.maybeOf(element) == null) continue;
          lastNudge = now;
          _focusWithin(element)?.requestFocus();
          await Scrollable.ensureVisible(element, alignment: .3);
          break;
        }
      }
      if (DateTime.now().isAfter(deadline)) {
        throw StateError('no tappable $what (${candidates.length} in tree)');
      }
      await Future<void>.delayed(const Duration(milliseconds: 200));
    }
  }

  /// The first focusable node inside [root], if any.
  FocusNode? _focusWithin(Element root) {
    FocusNode? found;
    void visit(Element element) {
      if (found != null) return;
      final widget = element.widget;
      if (widget is Focus && widget.focusNode != null) {
        found = widget.focusNode;
      } else if (element is StatefulElement && widget is Focus) {
        found = Focus.maybeOf(_firstChild(element) ?? element);
      }
      if (found == null) element.visitChildren(visit);
    }

    visit(root);
    return found != null && found!.canRequestFocus ? found : null;
  }

  Element? _firstChild(Element element) {
    Element? child;
    element.visitChildren((c) => child ??= c);
    return child;
  }

  Future<void> _tap(
    List<Element> Function() find,
    String what,
    Map<String, dynamic> step,
  ) async {
    final (_, center) = await _waitFor(find, what, step);
    await _press(center);
  }

  Future<void> _back() async {
    NavigatorState? target;
    void visit(Element element) {
      if (element is StatefulElement &&
          element.state is NavigatorState &&
          TickerMode.valuesOf(element).enabled) {
        final navigator = element.state as NavigatorState;
        if (navigator.canPop()) target = navigator;
      }
      element.visitChildren(visit);
    }

    final root = WidgetsBinding.instance.rootElement;
    if (root != null) visit(root);
    if (target == null) throw StateError('nothing to go back from');
    await target!.maybePop();
    await SchedulerBinding.instance.endOfFrame;
  }

  Future<void> _press(Offset position) async {
    final pointer = ++_pointer;
    final binding = GestureBinding.instance;
    binding.handlePointerEvent(
      PointerDownEvent(pointer: pointer, position: position),
    );
    await Future<void>.delayed(const Duration(milliseconds: 60));
    binding.handlePointerEvent(
      PointerUpEvent(pointer: pointer, position: position),
    );
    await SchedulerBinding.instance.endOfFrame;
  }
}
