import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../../capabilities/space/cloud_sign_in_handoff.dart';
import '../../../capabilities/space/space_model.dart';
import '../../../core/capabilities/source_capability.dart';
import '../../../data/remote_access/relay_subscription.dart';
import '../../../data/sources/cloud_oauth.dart';
import '../../../data/sources/source_config.dart';
import '../../../l10n/l10n.dart';

enum CloudHandoffStep {
  idle,

  /// The television has to join the phone's Space first.
  needsSpace,
  preparing,
  waiting,

  /// A phone scanned the code and is about to sign in.
  scanned,
  expired,
  rejected,
  failed,
}

/// A television waiting for a phone to sign in to a cloud drive for it.
class CloudHandoffController extends ChangeNotifier {
  CloudHandoffController(
    this.space, {
    this.pollEvery = const Duration(seconds: 3),
  });
  final SpaceModel space;
  final Duration pollEvery;
  CloudSignInHandoff get _handoff => space.cloudSignIn;

  CloudHandoffStep _step = CloudHandoffStep.idle;
  CloudHandoffStep get step => _step;
  CloudSignInRequest? _request;
  CloudSignInRequest? get request => _request;
  Duration _remaining = Duration.zero;
  Duration get remaining => _remaining;

  Completer<CloudTokens?>? _result;
  late SourceKind _kind;
  String? _account;
  Timer? _ticker, _poller;
  final _age = Stopwatch();
  bool _polling = false, _disposed = false;

  /// Answers that belong to an earlier code are dropped.
  int _turn = 0;

  bool supports(SourceKind kind) => _handoff.supports(kind);

  Future<void> refresh() async {
    await _handoff.refresh();
    _notify();
  }

  /// Ends with the tokens, or null when the user gives up. An expired or
  /// rejected code stays on screen until [retry] or [cancel].
  Future<CloudTokens?> run(SourceKind kind, {String? account}) {
    cancel();
    _kind = kind;
    _account = account;
    final result = _result = Completer<CloudTokens?>();
    unawaited(_start());
    return result.future;
  }

  void retry() {
    if (_result != null) unawaited(_start());
  }

  void cancel() {
    final result = _result;
    _result = null;
    _forget();
    _show(CloudHandoffStep.idle);
    result?.complete(null);
  }

  /// Stops waiting and takes the code back.
  void _forget() {
    _turn++;
    _stopTimers();
    final request = _request;
    _request = null;
    if (request != null) {
      unawaited(_handoff.cancel(request).catchError((Object _) {}));
    }
  }

  void _stopTimers() {
    _ticker?.cancel();
    _poller?.cancel();
    _age.stop();
  }

  Future<void> _start() async {
    _forget();
    final turn = _turn;
    if (space.accountId == null) return _show(CloudHandoffStep.needsSpace);
    _show(CloudHandoffStep.preparing);
    final CloudSignInRequest request;
    try {
      request = await _handoff.start(_kind, account: _account);
    } catch (_) {
      if (turn == _turn) _show(CloudHandoffStep.failed);
      return;
    }
    if (turn != _turn) {
      unawaited(_handoff.cancel(request).catchError((Object _) {}));
      return;
    }
    _request = request;
    _remaining = request.lifetime;
    _age
      ..reset()
      ..start();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
    _poller = Timer.periodic(pollEvery, (_) => unawaited(_poll()));
    _show(CloudHandoffStep.waiting);
  }

  void _tick() {
    final left = _request!.lifetime - _age.elapsed;
    if (left <= Duration.zero) return _end(CloudHandoffStep.expired);
    _remaining = left;
    _notify();
  }

  /// The code is used up; its key is not needed any more.
  void _end(CloudHandoffStep step) {
    _turn++;
    _stopTimers();
    _request = null;
    _show(step);
  }

  Future<void> _poll() async {
    final request = _request, turn = _turn;
    if (_polling || request == null) return;
    _polling = true;
    try {
      final (status, tokens) = await _handoff.claim(request);
      if (turn != _turn) return;
      if (tokens != null) {
        final result = _result;
        _result = null;
        _end(CloudHandoffStep.idle);
        unawaited(_finish(request));
        result?.complete(tokens);
        return;
      }
      switch (status) {
        case CloudSignInStatus.scanned:
          _show(CloudHandoffStep.scanned);
        case CloudSignInStatus.rejected:
          _end(CloudHandoffStep.rejected);
        case CloudSignInStatus.cancelled || CloudSignInStatus.received:
          _end(CloudHandoffStep.expired);
        case CloudSignInStatus.waiting || CloudSignInStatus.delivered:
          break;
      }
    } on RelayApiException catch (error) {
      if (turn != _turn) return;
      // A busy or unreachable API is asked again until the code expires.
      switch (error.code) {
        case 'sign_in_expired' || 'sign_in_cancelled' || 'invalid_sign_in':
          _end(CloudHandoffStep.expired);
        default:
          if (error.status == 401 || error.status == 403) {
            _end(CloudHandoffStep.failed);
          }
      }
    } on StateError {
      if (turn != _turn) return;
      // The Space changed, or what arrived is not meant for this television.
      final result = _result;
      _result = null;
      _forget();
      _show(CloudHandoffStep.idle);
      result?.completeError(
        PluginException('unsupported', appStrings.cloudSignInFailed),
      );
    } catch (_) {
      // Offline for a moment.
    } finally {
      _polling = false;
    }
  }

  /// The phone waits for this answer, so a short interruption is bridged.
  Future<void> _finish(CloudSignInRequest request) async {
    for (var attempt = 0; attempt < 5; attempt++) {
      try {
        return await _handoff.finish(request);
      } on RelayApiException catch (error) {
        if (error.status < 500 && error.status != 429) return;
      } catch (_) {
        // Tried again below.
      }
      await Future<void>.delayed(pollEvery);
    }
  }

  void _show(CloudHandoffStep step) {
    _step = step;
    _notify();
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    cancel();
    _disposed = true;
    super.dispose();
  }
}
