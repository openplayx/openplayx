import 'dart:async';
import 'dart:js_interop';

@JS('navigator')
external _Navigator get _navigator;
@JS('document')
external _Document get _document;

extension type _Navigator(JSObject _) implements JSObject {
  external _WakeLock? get wakeLock;
}

extension type _Document(JSObject _) implements JSObject {
  external String get visibilityState;
  external void addEventListener(String type, JSFunction listener);
}

extension type _WakeLock(JSObject _) implements JSObject {
  external JSPromise<_Sentinel> request(String type);
}

extension type _Sentinel(JSObject _) implements JSObject {
  external bool get released;
  external JSPromise<JSAny?> release();
}

/// Browsers may refuse or revoke a lock (HTTPS, visibility, battery policy).
/// Reacquire on return to the tab only while playback still requests it.
class ScreenAwakePlatform {
  bool _enabled = false;
  bool _listening = false;
  _Sentinel? _lock;
  Future<void> _pending = Future.value();

  Future<void> setEnabled(bool enabled) {
    _enabled = enabled;
    if (!_listening) {
      _listening = true;
      _document.addEventListener(
        'visibilitychange',
        (() {
          // Browser denial must not become an unhandled asynchronous error.
          unawaited(_sync().catchError((Object _) {}));
        }).toJS,
      );
    }
    return _sync();
  }

  Future<void> _sync() {
    final next = _pending.then((_) async {
      if (!_enabled || _document.visibilityState != 'visible') {
        final lock = _lock;
        _lock = null;
        if (lock != null && !lock.released) await lock.release().toDart;
        return;
      }
      if (_lock != null && !_lock!.released) return;
      final api = _navigator.wakeLock;
      if (api == null) return;
      final lock = await api.request('screen').toDart;
      if (!_enabled || _document.visibilityState != 'visible') {
        await lock.release().toDart;
      } else {
        _lock = lock;
      }
    });
    _pending = next.catchError((Object _) {});
    return next;
  }
}
