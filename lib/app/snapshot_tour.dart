import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
// ignore: deprecated_member_use
import 'package:flutter/widgets.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';

import '../capabilities/space/space_model.dart';
import '../data/storage/app_directories.dart';
import '../presentation/settings/app_theme_controller.dart';
import '../presentation/shared/components/surfaces/glass.dart';
import '../presentation/shared/foundations/theme/app_palette.dart';
import '../presentation/shared/adaptive/snapshot_navigation.dart';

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
/// `theme` takes any [AppPalette] name.
///
/// Events are printed as `TAG BASE64(JSON)`: the tvOS log reader quotes lines
/// and cuts them at the first `"`, so payloads carry no quotes or spaces.
/// `OPX_SNAPSHOT_START` names `ackDir`. At each `shot` the tour waits for
/// frames to settle, prints `OPX_SNAPSHOT {"seq":…,"name":…}` and waits until
/// the host creates `<ackDir>/ack-<seq>` (or `ackTimeoutMs` passes). A step that cannot run
/// prints `OPX_SNAPSHOT_STEP_FAILED` and the tour continues, so one missing
/// page never hides the others; `"optional": true` steps fail silently.
/// Automatic discovery reports page links and tab switches via
/// `OPX_SNAPSHOT_TRANSITION` with `from`, `to`, and `kind`.
/// `holdPlayerOpen` keeps the player in its loading state and
/// `pinPlayerControls` shows its controls and stops them from auto-hiding. `spaceOverride`
/// substitutes Space display values (see [SpaceModel.debugDisplayOverride]);
/// `{}` clears them. `tapKeyPrefix` taps the first visible control whose key
/// starts with the prefix (rows keyed by a server-made id). `prepareMedia`
/// installs the plan's `mediaFixture` in the library. `"last": true`
/// makes a tap or wait prefer the last match in the tree. The tour ends with `OPX_SNAPSHOT_DONE`.
abstract final class SnapshotTour {
  static const defineKey = 'OPENPLAYX_SNAPSHOT_TOUR';
  static const _encoded = snapshotTourDefine;
  static const _captureMode = String.fromEnvironment(
    'OPENPLAYX_SNAPSHOT_CAPTURE',
  );
  static const _outDir = String.fromEnvironment('OPENPLAYX_SNAPSHOT_OUT_DIR');
  static const _pixelRatioRaw = String.fromEnvironment(
    'OPENPLAYX_SNAPSHOT_PIXEL_RATIO',
  );
  static const marker = 'OPX_SNAPSHOT';

  static bool get requested => snapshotTourRequested;

  static Completer<void>? _openHold;
  static bool discovering = false;

  /// The player awaits this after it starts opening a title, so the tour can
  /// capture the loading state; completes at once unless a
  /// `holdPlayerOpen` step is active (released after a minute regardless).
  static Future<void> playerOpenHold() {
    final hold = _openHold;
    if (hold == null) return Future.value();
    return hold.future.timeout(const Duration(minutes: 1), onTimeout: () {});
  }

  /// While set, the player shows its controls and never auto-hides them.
  static final pinnedControls = ValueNotifier(false);
  static bool get pinPlayerControls => pinnedControls.value;

  static void _releaseOpenHold() {
    _openHold?.complete();
    _openHold = null;
  }

  /// Called from main() after runApp; never throws.
  static void startIfRequested(AppThemeController appearance) {
    if (!requested) return;
    Glass.nativeGlassEnabled = false;
    unawaited(_run(appearance));
  }

  static Future<void> _run(AppThemeController appearance) async {
    try {
      final String source;
      if (_encoded.startsWith('@')) {
        final file = File(_encoded.substring(1));
        if (vegaSnapshotBuild) {
          final deadline = DateTime.now().add(const Duration(seconds: 30));
          while (!await file.exists() && DateTime.now().isBefore(deadline)) {
            await Future<void>.delayed(const Duration(milliseconds: 100));
          }
        }
        source = await file.readAsString();
      } else {
        source = utf8.decode(base64.decode(_encoded));
      }
      final plan = jsonDecode(source) as Map<String, dynamic>;
      await runPlan(
        appearance,
        plan,
        Directory('${(await appSupportDirectory()).path}/snapshot-tour'),
      );
    } catch (error, stack) {
      _emit('${marker}_ERROR', {'error': '$error', 'stack': '$stack'});
    }
  }

  /// Runs a decoded plan against the current widget tree. The caller supplies
  /// the acknowledgement directory so tests never touch application data.
  @visibleForTesting
  static Future<void> runPlan(
    AppThemeController appearance,
    Map<String, dynamic> plan,
    Directory acknowledgements,
  ) => _TourRunner(appearance, plan, acknowledgements).run();

  static void _emit(String tag, Map<String, Object?> data) {
    final line = '$tag ${base64.encode(utf8.encode(jsonEncode(data)))}';
    if (vegaSnapshotBuild) {
      try {
        File('/scratch/openplayx-snapshot/events.log')
            .writeAsStringSync('$line\n', mode: FileMode.append, flush: true);
      } on FileSystemException {
        debugPrint(line, wrapWidth: null);
      }
    } else if (kDebugMode) {
      debugPrint(line, wrapWidth: null);
    } else {
      // Outside debug builds diagnostics turn `debugPrint` into breadcrumbs,
      // and the capture script would never see the line.
      Zone.root.print(line);
    }
  }
}

class _TourRunner {
  void _dispatchKey(KeyEvent event) {
    HardwareKeyboard.instance.handleKeyEvent(event);
    // Flutter still dispatches focus through KeyMessage after hardware state.
    // ignore: deprecated_member_use
    ServicesBinding.instance.keyEventManager.keyMessageHandler?.call(
      KeyMessage([event], null),
    );
  }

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
    final steps = (plan['steps'] as List? ?? const [])
        .cast<Map<String, dynamic>>();
    SnapshotTour._emit('${SnapshotTour.marker}_START', {
      'steps': steps.length,
      'discover': plan['discover'] == true,
      'platform': Platform.operatingSystem,
      'ackDir': ackDir.path,
    });
    for (var i = 0; i < steps.length; i++) {
      final step = steps[i];
      try {
        await _step(step);
      } catch (error) {
        if (step['optional'] == true) continue;
        SnapshotTour._emit('${SnapshotTour.marker}_STEP_FAILED', {
          'index': i,
          'step': step,
          'error': '$error',
        });
        if (step['required'] == true) break;
      }
    }
    if (plan['discover'] == true) {
      SnapshotTour.discovering = true;
      SnapshotTour.pinnedControls.value = true;
      try {
        await _discoverPages();
      } finally {
        SnapshotTour.discovering = false;
        SnapshotTour.pinnedControls.value = false;
      }
    }
    SnapshotTour._releaseOpenHold();
    SnapshotTour.pinnedControls.value = false;
    SpaceModel.debugDisplayOverride.value = const {};
    SnapshotTour._emit('${SnapshotTour.marker}_DONE', {'shots': _seq});
  }

  final _visitedPages = <String>{};
  final _transitions = <(String, String, String)>{};

  void _recordTransition(String from, String to, String kind) {
    if (from == to || !_transitions.add((from, to, kind))) return;
    SnapshotTour._emit('${SnapshotTour.marker}_TRANSITION', {
      'from': from,
      'to': to,
      'kind': kind,
    });
  }

  SnapshotTabs? get _tabs =>
      _matching((widget) => widget is SnapshotTabs).firstOrNull?.widget
          as SnapshotTabs?;

  Future<void> _prepareMedia() async {
    final fixture = plan['mediaFixture'] as Map<String, dynamic>;
    await _tabs!.prepareMedia!(fixture.cast<String, String>()).timeout(
      const Duration(seconds: 60),
    );
    await SchedulerBinding.instance.endOfFrame;
  }

  Future<void> _discoverPages() async {
    final deadline = DateTime.now().add(const Duration(seconds: 15));
    var tabs = _tabs;
    while (tabs == null && DateTime.now().isBefore(deadline)) {
      await Future<void>.delayed(const Duration(milliseconds: 100));
      tabs = _tabs;
    }
    if (tabs == null) {
      _reportPageFailure('tabs', StateError('no snapshot navigation found'));
      return;
    }
    if (plan.containsKey('mediaFixture') && tabs.prepareMedia != null) {
      try {
        await _prepareMedia();
      } catch (error) {
        _reportPageFailure('prepare-media', error);
      }
    }
    final original = tabs.selected;
    for (final (index, id) in tabs.tabs.indexed) {
      try {
        if (_tabs?.selected != index) {
          _tabs!.select(index);
          await SchedulerBinding.instance.endOfFrame;
        }
        final currentTabs = _tabs;
        if (currentTabs == null || currentTabs.selected != index) {
          throw StateError('tab selection did not change');
        }
        for (final destination in currentTabs.tabs) {
          _recordTransition(id, destination, 'tab');
        }
        await _visitPage(id);
      } catch (error) {
        _reportPageFailure(id, error);
      }
    }
    _tabs?.select(original);
  }

  Future<void> _visitPage(
    String id, {
    ModalRoute<dynamic>? route,
    Element? content,
    String? from,
    SnapshotState? state,
  }) async {
    if (!_visitedPages.add(id)) return;
    try {
      await _step({
        'shot': id,
        if (state != null) 'state': state.name,
        if (state != null) 'parent': from,
      });
    } catch (error) {
      _reportPageFailure(id, error);
    }

    // Re-read after returning from each page. Navigation and availability can
    // change during the tour, and mounted widgets may have been replaced.
    final attempted = <String>{};
    while (true) {
      SnapshotPageLink? nextLink;
      for (final element in _matching((widget) => widget is SnapshotPageLink)) {
        final link = element.widget as SnapshotPageLink;
        if (link.open == null || !_pageLinkInScope(element, route, content)) {
          continue;
        }
        if (_visitedPages.contains(link.id)) {
          _recordTransition(id, link.id, 'open');
        } else if (!attempted.contains(link.id)) {
          nextLink ??= link;
        }
      }
      if (nextLink == null) return;
      attempted.add(nextLink.id);
      try {
        await _openPage(id, nextLink, content);
      } catch (error) {
        _reportPageFailure(nextLink.id, error);
      }
    }
  }

  bool _pageLinkInScope(
    Element element,
    ModalRoute<dynamic>? scope,
    Element? content,
  ) {
    if (!TickerMode.valuesOf(element).enabled) return false;
    Element? nearestContent;
    var offstage = false;
    element.visitAncestorElements((ancestor) {
      final widget = ancestor.widget;
      if (widget is Offstage && widget.offstage) offstage = true;
      if (widget is SnapshotPageContent && widget.active) {
        nearestContent ??= ancestor;
      }
      return !offstage;
    });
    if (offstage || nearestContent != content) return false;
    // Check this route and its outer navigators. A nested route can be current
    // in its own Navigator while a root dialog covers the whole shell.
    var route = ModalRoute.of(element);
    var inScope = scope == null;
    while (route != null) {
      if (!route.isCurrent) return false;
      if (identical(route, scope)) inScope = true;
      final navigator = route.navigator;
      route = navigator == null ? null : ModalRoute.of(navigator.context);
    }
    return inScope;
  }

  Map<NavigatorState, ModalRoute<dynamic>> _currentRoutes() => {
    for (final element in _matching((widget) => widget is Navigator))
      if (element is StatefulElement && TickerMode.valuesOf(element).enabled)
        element.state as NavigatorState: ?_topRoute(
          element.state as NavigatorState,
        ),
  };

  ModalRoute<dynamic>? _topRoute(NavigatorState navigator) {
    ModalRoute<dynamic>? current;
    navigator.popUntil((route) {
      if (route is ModalRoute<dynamic>) current = route;
      return true;
    });
    return current;
  }

  Future<void> _openPage(
    String from,
    SnapshotPageLink link,
    Element? parentContent,
  ) async {
    if (!RegExp(r'^[a-zA-Z0-9]+(?:-[a-zA-Z0-9]+)*$').hasMatch(link.id)) {
      throw ArgumentError.value(link.id, 'id', 'invalid snapshot page ID');
    }
    final before = _currentRoutes();
    final previousTab = _tabs?.selected;
    final deadline = DateTime.now().add(
      Duration(milliseconds: _int('navigationTimeoutMs', 10000)),
    );
    ModalRoute<dynamic>? openedRoute;
    FutureOr<void> Function()? closeInline;
    try {
      link.open!();
      await SchedulerBinding.instance.endOfFrame;
      do {
        final tabs = _tabs;
        if (previousTab != null &&
            tabs != null &&
            tabs.selected != previousTab) {
          _recordTransition(from, tabs.tabs[tabs.selected], 'open');
          tabs.select(previousTab);
          await SchedulerBinding.instance.endOfFrame;
          return;
        }
        // When an outer route and its nested navigator appear in the same frame,
        // visit the outer route and return via its original navigator.
        for (final entry in _currentRoutes().entries) {
          if (before.containsKey(entry.key) &&
              !identical(before[entry.key], entry.value)) {
            openedRoute = entry.value;
            break;
          }
        }
        if (openedRoute != null) {
          _recordTransition(from, link.id, 'open');
          await _visitPage(
            link.id,
            route: openedRoute,
            from: from,
            state:
                link.state ??
                (openedRoute is PopupRoute<dynamic>
                    ? SnapshotState.dialog
                    : null),
          );
          return;
        }
        final content =
            _matching(
                  (widget) =>
                      widget is SnapshotPageContent &&
                      widget.active &&
                      widget.id == link.id,
                )
                .where(
                  (element) => _pageLinkInScope(element, null, parentContent),
                )
                .firstOrNull;
        if (content != null) {
          closeInline =
              link.restore ?? (content.widget as SnapshotPageContent).close;
          if (closeInline == null) {
            throw StateError('inline page has no way back');
          }
          _recordTransition(from, link.id, 'open');
          await _visitPage(
            link.id,
            content: content,
            from: from,
            state: link.state,
          );
          return;
        }
        await Future<void>.delayed(const Duration(milliseconds: 100));
      } while (DateTime.now().isBefore(deadline));
      throw StateError('opening the page did not change navigation');
    } finally {
      final route = openedRoute;
      if (route != null && route.isCurrent) {
        final navigator = route.navigator!;
        await navigator.maybePop();
        if (route.isCurrent) throw StateError('page could not be closed');
        await route.completed.timeout(const Duration(seconds: 3));
      } else if (closeInline != null) {
        await closeInline();
        await SchedulerBinding.instance.endOfFrame;
      }
    }
  }

  void _reportPageFailure(String id, Object error) {
    SnapshotTour._emit('${SnapshotTour.marker}_STEP_FAILED', {
      'step': {'visit': id},
      'error': '$error',
    });
  }

  Future<void> _step(Map<String, dynamic> step) async {
    if (step['shot'] case final String name) {
      await _settle(step);
      final seq = ++_seq;
      final capturedPath = await _captureLayerIfRequested(name, seq, step);
      final ack = File('${ackDir.path}/ack-$seq');
      final view = WidgetsBinding.instance.platformDispatcher.views.first;
      SnapshotTour._emit(SnapshotTour.marker, {
        'seq': seq,
        'name': name,
        'theme': appearance.mode.name,
        'width': view.physicalSize.width / view.devicePixelRatio,
        'height': view.physicalSize.height / view.devicePixelRatio,
        'file': ?capturedPath,
        if (step['state'] case final String state) 'state': state,
        if (step['parent'] case final String parent) 'parent': parent,
      });
      final deadline = DateTime.now().add(
        Duration(milliseconds: _int('ackTimeoutMs', 20000)),
      );
      while (!await ack.exists() && DateTime.now().isBefore(deadline)) {
        await Future<void>.delayed(const Duration(milliseconds: 100));
      }
    } else if (step['tap'] case final String key) {
      await _tap(() => _byKey(key), 'key $key', step);
    } else if (step['tapKeyPrefix'] case final String prefix) {
      await _tap(() => _byKeyPrefix(prefix), 'key prefix $prefix', step);
    } else if (step['spaceOverride'] case final Map<String, dynamic> values) {
      SpaceModel.debugDisplayOverride.value = Map.unmodifiable(values);
      await SchedulerBinding.instance.endOfFrame;
    } else if (step['tapText'] case final String text) {
      await _tap(() => _byText(text), 'text "$text"', step);
    } else if (step['key'] case final String key) {
      final (logical, physical) = switch (key) {
        'left' => (LogicalKeyboardKey.arrowLeft, PhysicalKeyboardKey.arrowLeft),
        'right' => (
          LogicalKeyboardKey.arrowRight,
          PhysicalKeyboardKey.arrowRight,
        ),
        'up' => (LogicalKeyboardKey.arrowUp, PhysicalKeyboardKey.arrowUp),
        'down' => (LogicalKeyboardKey.arrowDown, PhysicalKeyboardKey.arrowDown),
        'escape' => (LogicalKeyboardKey.escape, PhysicalKeyboardKey.escape),
        _ => throw ArgumentError('unsupported tour key $key'),
      };
      _dispatchKey(
        KeyDownEvent(
          logicalKey: logical,
          physicalKey: physical,
          timeStamp: Duration.zero,
        ),
      );
      _dispatchKey(
        KeyUpEvent(
          logicalKey: logical,
          physicalKey: physical,
          timeStamp: Duration.zero,
        ),
      );
      await SchedulerBinding.instance.endOfFrame;
    } else if (step['back'] == true) {
      await _back();
    } else if (step['theme'] case final String palette) {
      await appearance.setPalette(AppPalette.values.byName(palette));
    } else if (step['language'] case final String language) {
      await appearance.setLanguage(language);
    } else if (step['waitFor'] case final String key) {
      await _waitFor(() => _byKey(key), 'key $key', step);
    } else if (step['waitForText'] case final String text) {
      await _waitFor(() => _byText(text), 'text "$text"', step);
    } else if (step['holdPlayerOpen'] case final bool hold) {
      if (hold) {
        SnapshotTour._openHold ??= Completer<void>();
      } else {
        SnapshotTour._releaseOpenHold();
      }
    } else if (step['pinPlayerControls'] case final bool pin) {
      SnapshotTour.pinnedControls.value = pin;
    } else if (step['prepareMedia'] == true) {
      await _prepareMedia();
    } else if (step['waitMs'] case final num ms) {
      await Future<void>.delayed(Duration(milliseconds: ms.toInt()));
    } else {
      throw ArgumentError('unknown step');
    }
  }

  /// Frames stop being scheduled once animations and image decoding finish.
  /// Spinners never settle, so this gives up after `settleTimeoutMs`.
  Future<String?> _captureLayerIfRequested(
    String name,
    int seq,
    Map<String, dynamic> step,
  ) async {
    final mode =
        (step['capture'] as String?) ??
        (plan['capture'] as String?) ??
        SnapshotTour._captureMode;
    final outDir = (plan['outDir'] as String?) ?? SnapshotTour._outDir;
    final useLayer = mode == 'layer' || (mode.isEmpty && outDir.isNotEmpty);
    if (!useLayer) return null;

    final views = WidgetsBinding.instance.renderViews;
    if (views.isEmpty) return null;
    final renderView = views.first;
    // ignore: invalid_use_of_protected_member
    final layer = renderView.layer;
    if (layer is! OffsetLayer) return null;

    final ratio =
        (step['pixelRatio'] as num?)?.toDouble() ??
        (plan['pixelRatio'] as num?)?.toDouble() ??
        double.tryParse(SnapshotTour._pixelRatioRaw) ??
        1.0;
    final bounds = renderView.paintBounds;
    final targetW = (bounds.width * ratio).round();
    final targetH = (bounds.height * ratio).round();
    // Offscreen OffsetLayer.toImage runs without hardware MSAA; render at 2x
    // supersampling and downsample with FilterQuality.high for smooth edges.
    // Liquid glass shaders compute in the screen's own pixels and draw stripes
    // at any other scale; the root layer is already in those pixels.
    final rawRatio = vegaSnapshotBuild
        ? ratio
        : Glass.materialOf(WidgetsBinding.instance.rootElement!) ==
              GlassMaterial.liquid
        ? 1.0
        : ratio * 2;
    final rawImage = await layer.toImage(bounds, pixelRatio: rawRatio);
    ui.Image? finalImage;
    try {
      if (rawImage.width != targetW || rawImage.height != targetH) {
        final recorder = ui.PictureRecorder();
        final canvas = ui.Canvas(recorder);
        canvas.drawImageRect(
          rawImage,
          ui.Rect.fromLTWH(
            0,
            0,
            rawImage.width.toDouble(),
            rawImage.height.toDouble(),
          ),
          ui.Rect.fromLTWH(0, 0, targetW.toDouble(), targetH.toDouble()),
          ui.Paint()..filterQuality = ui.FilterQuality.high,
        );
        final picture = recorder.endRecording();
        try {
          finalImage = await picture.toImage(targetW, targetH);
        } finally {
          picture.dispose();
        }
      }
      final bytes = await (finalImage ?? rawImage).toByteData(
        format: ui.ImageByteFormat.png,
      );
      if (bytes == null) return null;
      final target = outDir.isNotEmpty
          ? File('$outDir/$name.png')
          : File('${ackDir.path}/shot-$seq.png');
      await target.parent.create(recursive: true);
      await target.writeAsBytes(bytes.buffer.asUint8List());
      return target.path;
    } finally {
      finalImage?.dispose();
      rawImage.dispose();
    }
  }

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

  List<Element> _byKeyPrefix(String prefix) => _matching(
    (w) =>
        w.key is ValueKey<String> &&
        (w.key! as ValueKey<String>).value.startsWith(prefix),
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
    // Route transitions also block taps briefly; nudge only after that.
    var lastNudge = DateTime.now();
    while (true) {
      // A dialog's button often repeats the title or the row behind it; the
      // newest route is built last in the tree.
      final candidates = step['last'] == true
          ? find().reversed.toList()
          : find();
      final hit = _hittable(candidates);
      if (hit != null) return hit;
      // Present but off screen: bring the first onstage one into view. A
      // scrollable ignores pointers while it animates, so give each nudge
      // time to finish before hit-testing again.
      final now = DateTime.now();
      if (now.difference(lastNudge).inMilliseconds >= 700) {
        for (final element in candidates) {
          if (!TickerMode.valuesOf(element).enabled) continue;
          final scrollable = Scrollable.maybeOf(element);
          if (scrollable == null) continue;
          lastNudge = now;
          await _reveal(element, scrollable);
          break;
        }
      }
      if (DateTime.now().isAfter(deadline)) {
        throw StateError(
          'no tappable $what (${candidates.length} in tree; '
          '${candidates.map(_describe).join('; ')})',
        );
      }
      await Future<void>.delayed(const Duration(milliseconds: 200));
    }
  }

  /// Where a candidate sits and what a tap at its centre would reach.
  String _describe(Element element) {
    final box = _box(element);
    if (box == null) return 'no box';
    final rect = box.localToGlobal(Offset.zero) & box.size;
    final result = HitTestResult();
    final view = WidgetsBinding.instance.platformDispatcher.views.first;
    WidgetsBinding.instance.hitTestInView(result, rect.center, view.viewId);
    final top = result.path.take(3).map((e) => e.target.runtimeType).join('>');
    return 'rect $rect in ${view.physicalSize / view.devicePixelRatio}, '
        'onstage ${TickerMode.valuesOf(element).enabled}, hits $top';
  }

  /// A row far down a lazy list may be built but not laid out, with a stale
  /// rect that ensureVisible cannot use. Then step through the list by most
  /// of a viewport, as flutter_test's scrollUntilVisible does, wrapping to
  /// the start once the end is reached.
  Future<void> _reveal(Element element, ScrollableState scrollable) async {
    final box = _box(element);
    final view = WidgetsBinding.instance.platformDispatcher.views.first;
    final screen = Offset.zero & view.physicalSize / view.devicePixelRatio;
    final rect = box == null ? null : box.localToGlobal(Offset.zero) & box.size;
    if (rect != null &&
        rect.height <= screen.height * 2 &&
        rect.overlaps(screen.inflate(screen.height * 3))) {
      await Scrollable.ensureVisible(element, alignment: .3);
      return;
    }
    final position = scrollable.position;
    final next = position.pixels >= position.maxScrollExtent
        ? position.minScrollExtent
        : (position.pixels + position.viewportDimension * .8).clamp(
            position.minScrollExtent,
            position.maxScrollExtent,
          );
    position.jumpTo(next);
    await SchedulerBinding.instance.endOfFrame;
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
