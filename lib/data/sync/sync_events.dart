part of 'sync_service.dart';

/// Opens the Space change-hint socket. Replaced by tests, which route it to
/// their local API.
typedef SpaceEventSocketFactory = Future<WebSocket> Function(
  Uri url,
  Map<String, String> headers,
);

Future<WebSocket> _connectEventSocket(Uri url, Map<String, String> headers) =>
    WebSocket.connect(
      url.toString(),
      headers: headers,
    ).timeout(const Duration(seconds: 15));

/// Server-sent change hints (`/v1/data/events`) while the App is in the
/// foreground. A hint only says that the Space changed; data still comes from
/// the cursor-based `/changes` pull, so a lost hint costs latency, never data,
/// and the periodic sync stays the fallback. The server never hints a device
/// about its own writes.
extension _SpaceEvents on AccountSyncService {
  static const _renewAfter = Duration(minutes: 14);
  static const _hintDebounce = Duration(milliseconds: 150);

  void _openEvents() {
    if (_closed ||
        !_foreground ||
        _timer == null ||
        !enabled ||
        _eventsConnecting) {
      return;
    }
    if (_eventsSocket != null) {
      // Account or Space switched: reconnect with the new identity.
      if (_eventsOwner != accountId) unawaited(_eventsSocket!.close(1000));
      return;
    }
    _eventsRetry?.cancel();
    _eventsRetry = null;
    _eventsConnecting = true;
    unawaited(_runEvents());
  }

  void _closeEvents() {
    _eventsRetry?.cancel();
    _eventsRetry = null;
    _hintTimer?.cancel();
    _hintTimer = null;
    unawaited(_eventsSocket?.close(1000));
  }

  Future<void> _runEvents() async {
    WebSocket? socket;
    var ready = false;
    try {
      final owner = accountId;
      if (owner == null) return;
      final channel = await account.eventChannel(owner);
      final installed = kReleaseMode
          ? await AppUpdateInstallation.installed()
          : null;
      socket = await eventSocket(channel.url, {
        ...?installed?.headers,
        'Authorization': 'Bearer ${channel.token}',
      });
      if (_closed || !_foreground || !enabled || owner != accountId) {
        await socket.close(1000);
        return;
      }
      _eventsSocket = socket;
      _eventsOwner = owner;
      _eventsConnecting = false;
      // Protocol pings keep NAT mappings alive; the server does not bill them.
      socket.pingInterval = const Duration(seconds: 45);
      // The server closes a socket when the token that opened it expires.
      _eventsRenew?.cancel();
      _eventsRenew = Timer(_renewAfter, () => socket?.close(1000));
      await for (final message in socket) {
        if (message is! String) continue;
        final Object? hint;
        try {
          hint = jsonDecode(message);
        } on FormatException {
          continue;
        }
        if (hint is! Map) continue;
        if (hint['t'] == 'ready') {
          ready = true;
          _eventsFailures = 0;
          eventsConnected = true;
          // Catch up on what changed while there was no socket.
          _onHint(null);
          _notifyDataChanged();
        } else if (hint['t'] == 'changed') {
          _onHint(hint);
        }
      }
    } on Object {
      // Unreachable, offline, refused (401/403) or a server without the
      // event channel (404): keep polling and retry with backoff.
    } finally {
      _eventsConnecting = false;
      if (identical(_eventsSocket, socket)) _eventsSocket = null;
      _eventsRenew?.cancel();
      _eventsRenew = null;
      final wasConnected = eventsConnected;
      eventsConnected = false;
      if (wasConnected) _notifyDataChanged();
      _retryEvents(socket?.closeCode, ready);
    }
  }

  void _retryEvents(int? code, bool ready) {
    if (_closed || !_foreground || _timer == null || !enabled) return;
    if (code == 4003) {
      // Revoked: the next sync reports it; do not reconnect.
      unawaited(synchronize());
      return;
    }
    Duration delay;
    if (ready && (code == 1000 || code == 4001)) {
      // Token renewal or expiry after a healthy connection.
      delay = Duration.zero;
    } else {
      _eventsFailures++;
      final seconds = min(300, 1 << min(_eventsFailures, 9));
      delay = Duration(
        milliseconds:
            (seconds *
                    1000 *
                    (0.5 + AccountSyncService._random.nextDouble() / 2))
                .round(),
      );
    }
    _eventsRetry?.cancel();
    _eventsRetry = Timer(delay, () {
      _eventsRetry = null;
      _openEvents();
    });
  }

  void _onHint(Map<dynamic, dynamic>? hint) {
    if (hint != null) {
      final owner = accountId;
      if (owner == null) return;
      final kinds = [
        for (final kind in hint['kinds'] as List? ?? const []) '$kind',
      ];
      final groups = [
        for (final group in hint['groups'] as List? ?? const []) '$group',
      ];
      if (kinds.isEmpty) return;
      final onlyProgress = kinds.every((kind) => kind == 'progress');
      // Another viewing group's progress is not shown on this device.
      if (onlyProgress && !groups.contains(store.watchGroup(owner))) return;
      if (!onlyProgress) _hintFull = true;
    }
    _hintTimer ??= Timer(_hintDebounce, () {
      _hintTimer = null;
      final full = _hintFull;
      _hintFull = false;
      unawaited(full ? synchronize() : synchronizeChanges());
    });
  }
}
