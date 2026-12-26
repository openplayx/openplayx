import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

/// Tells the controls whether glass can read the picture below them. Shaders
/// see a video drawn as a texture, but not one in a native view (libVLC and
/// HDR output on Apple devices).
class PlayerPictureScope extends InheritedNotifier<ValueNotifier<bool>> {
  const PlayerPictureScope({
    super.key,
    required ValueNotifier<bool> readable,
    required super.child,
  }) : super(notifier: readable);

  static bool readableOf(BuildContext context) =>
      context
          .dependOnInheritedWidgetOfExactType<PlayerPictureScope>()
          ?.notifier
          ?.value ??
      false;
}

/// Finds out how the video in [child] is drawn. The engine can change with
/// every media, and one engine can change its output, so this looks at what is
/// on screen each time [listenable] reports something.
class PlayerPictureProbe extends StatefulWidget {
  const PlayerPictureProbe({
    super.key,
    required this.listenable,
    required this.readable,
    required this.child,
  });
  final Listenable listenable;
  final ValueNotifier<bool> readable;
  final Widget child;

  @override
  State<PlayerPictureProbe> createState() => _PlayerPictureProbeState();
}

class _PlayerPictureProbeState extends State<PlayerPictureProbe> {
  bool _scheduled = false;

  @override
  void initState() {
    super.initState();
    widget.listenable.addListener(_schedule);
    _schedule();
  }

  @override
  void didUpdateWidget(PlayerPictureProbe oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.listenable != widget.listenable) {
      oldWidget.listenable.removeListener(_schedule);
      widget.listenable.addListener(_schedule);
    }
    _schedule();
  }

  @override
  void dispose() {
    widget.listenable.removeListener(_schedule);
    super.dispose();
  }

  void _schedule() {
    if (_scheduled) return;
    _scheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scheduled = false;
      if (mounted) widget.readable.value = _isTexture();
    });
  }

  bool _isTexture() {
    var texture = false, native = false;
    void visit(RenderObject object) {
      if (native) return;
      if (object is TextureBox) texture = true;
      if (object is RenderDarwinPlatformView ||
          object is PlatformViewRenderBox) {
        native = true;
      }
      object.visitChildren(visit);
    }

    if (context.findRenderObject() case final root?) visit(root);
    return texture && !native;
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
