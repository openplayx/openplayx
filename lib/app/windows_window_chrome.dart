import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class WindowsWindowChrome extends StatefulWidget {
  const WindowsWindowChrome._({required this.background, required this.child});

  /// [background] is the color at the top of the window. The system still
  /// draws a thin resize border above the App, which must match it.
  static Widget wrap(Widget child, {required Color background}) =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.windows
      ? WindowsWindowChrome._(background: background, child: child)
      : child;

  final Color background;
  final Widget child;

  @override
  State<WindowsWindowChrome> createState() => _WindowsWindowChromeState();
}

class _WindowsWindowChromeState extends State<WindowsWindowChrome> {
  static const _channel = MethodChannel('openplayx/window_chrome');
  bool _maximized = false;
  bool _fullscreen = false;

  @override
  void initState() {
    super.initState();
    _channel.setMethodCallHandler((call) async {
      if (call.method == 'maximizedChanged') {
        _updateMaximized(call.arguments == true);
      } else if (call.method == 'fullScreenChanged' && mounted) {
        setState(() => _fullscreen = call.arguments == true);
      }
    });
    unawaited(_loadMaximized());
    unawaited(_syncBorder());
  }

  @override
  void didUpdateWidget(WindowsWindowChrome oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.background != widget.background) unawaited(_syncBorder());
  }

  Future<void> _syncBorder() async {
    final color = widget.background;
    try {
      await _channel.invokeMethod<void>('setBorder', {
        'rgb': color.toARGB32() & 0xFFFFFF,
        'dark': ThemeData.estimateBrightnessForColor(color) == Brightness.dark,
      });
    } on MissingPluginException {
      // The app can be hosted without a native runner in widget tests.
    }
  }

  Future<void> _loadMaximized() async {
    try {
      _updateMaximized(
        await _channel.invokeMethod<bool>('isMaximized') == true,
      );
    } on MissingPluginException {
      // The app can be hosted without a native runner in widget tests.
    }
  }

  void _updateMaximized(bool value) {
    if (mounted && _maximized != value) {
      setState(() => _maximized = value);
    }
  }

  @override
  void dispose() {
    _channel.setMethodCallHandler(null);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context);
    final (minimize, maximize, restore, close) = switch (locale.languageCode) {
      'ar' => ('تصغير', 'تكبير', 'استعادة', 'إغلاق'),
      'de' => ('Minimieren', 'Maximieren', 'Wiederherstellen', 'Schließen'),
      'es' => ('Minimizar', 'Maximizar', 'Restaurar', 'Cerrar'),
      'fr' => ('Réduire', 'Agrandir', 'Restaurer', 'Fermer'),
      'hi' => ('छोटा करें', 'बड़ा करें', 'पुनर्स्थापित करें', 'बंद करें'),
      'ja' => ('最小化', '最大化', '元に戻す', '閉じる'),
      'pt' => ('Minimizar', 'Maximizar', 'Restaurar', 'Fechar'),
      'zh' when locale.scriptCode == 'Hant' => ('最小化', '最大化', '還原', '關閉'),
      'zh' => ('最小化', '最大化', '还原', '关闭'),
      _ => ('Minimize', 'Maximize', 'Restore', 'Close'),
    };
    return Column(
      children: [
        if (!_fullscreen)
          Material(
            type: MaterialType.transparency,
            child: SizedBox(
              height: 32,
              child: Row(
                textDirection: TextDirection.ltr,
                children: [
                  Expanded(
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onPanStart: (_) =>
                          _channel.invokeMethod<void>('startDrag'),
                      onDoubleTap: () =>
                          _channel.invokeMethod<void>('toggleMaximize'),
                      child: const SizedBox.expand(),
                    ),
                  ),
                  _button(Icons.remove, minimize, 'minimize'),
                  _button(
                    _maximized ? Icons.filter_none : Icons.crop_square,
                    _maximized ? restore : maximize,
                    'toggleMaximize',
                  ),
                  _button(Icons.close, close, 'close'),
                ],
              ),
            ),
          ),
        Expanded(
          key: const ValueKey('windows-window-content'),
          child: widget.child,
        ),
      ],
    );
  }

  Widget _button(IconData icon, String label, String method) => SizedBox(
    width: 46,
    height: 32,
    child: Semantics(
      label: label,
      child: IconButton(
        icon: Icon(icon),
        iconSize: 16,
        padding: EdgeInsets.zero,
        onPressed: () => _channel.invokeMethod<void>(method),
      ),
    ),
  );
}
