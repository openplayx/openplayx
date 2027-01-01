import 'dart:convert';

import '../../core/app_platform.dart';
import '../../data/remote_access/relay_subscription.dart';
import '../../data/sources/cloud_oauth.dart';
import '../../data/sources/source_config.dart';
import '../../data/sync/space_crypto.dart';
import '../../data/sync/sync_routes.dart';
import '../../data/sync/sync_store.dart';

/// Where a request stands, as the API tells both devices.
enum CloudSignInStatus {
  waiting,
  scanned,
  delivered,
  received,
  rejected,
  cancelled,
}

/// What a television shows while it waits. The private key stays in memory and
/// is gone with this object.
class CloudSignInRequest {
  CloudSignInRequest._(
    this._owner,
    this._id,
    this._seed,
    this.kind,
    this.code,
    this.publicKey,
    this.safetyCode,
    this.lifetime,
  );
  final String _owner, _id;
  final List<int> _seed;
  final SourceKind kind;
  final String code, publicKey, safetyCode;

  /// Counted from now on, because televisions often have a wrong clock.
  final Duration lifetime;

  String get qr => 'openplayx://tv-sign-in?code=$code&k=$publicKey';
}

/// The television a phone is about to sign in for.
class CloudSignInOffer {
  CloudSignInOffer._(
    this._owner,
    this._id,
    this._publicKey,
    this.code,
    this.kind,
    this.name,
    this.platform,
    this.account,
    this.safetyCode,
  );
  final String _owner, _id, _publicKey;
  final String code, name, platform, safetyCode;
  final SourceKind kind;

  /// The account the television used before, when it signs in again.
  final String? account;
}

/// A phone signs in to Google Drive or Dropbox for a television of the same
/// Space and hands the result over. The tokens are sealed for the television's
/// one-time key; neither the API nor the Space can read or keep them.
class CloudSignInHandoff {
  CloudSignInHandoff(this._account);
  final RelaySubscription Function() _account;

  Set<String> _kinds = const {};
  DateTime? _checked;
  Future<void>? _checking;

  /// Devices that share the OAuth client televisions refresh their tokens
  /// with. Windows and Linux sign in with another one.
  static bool get deviceCanHelp =>
      const {'ios', 'android', 'macos'}.contains(AppPlatform.operatingSystem);

  /// Known after [refresh]; false as long as the API has no such feature.
  bool supports(SourceKind kind) => _kinds.contains(kind.name);
  bool get available => _kinds.isNotEmpty;

  /// Asks the API what it supports. Failing keeps what is known.
  Future<void> refresh() {
    final checked = _checked;
    if (checked != null &&
        DateTime.now().difference(checked).abs() <
            const Duration(minutes: 10)) {
      return Future.value();
    }
    return _checking ??= _refresh().whenComplete(() => _checking = null);
  }

  Future<void> _refresh() async {
    try {
      final result = await _account().requestSignInKinds();
      _kinds = {...(result['kinds'] as List).whereType<String>()};
      _checked = DateTime.now();
    } on RelayApiException catch (error) {
      if (error.status == 404) {
        _kinds = const {};
        _checked = DateTime.now();
      }
    } catch (_) {
      // Offline: asked again with the next page that needs to know.
    }
  }

  (RelaySubscription, String) _identity() {
    final account = _account()..load();
    final owner = account.syncSpaceId ?? account.userId;
    if (owner == null) throw StateError('space_required');
    return (account, owner);
  }

  Future<Map<String, dynamic>> _send(
    String action,
    String owner,
    Map<String, dynamic> body,
  ) async => _account().requestAccount(
    SyncRoutes.space('/sign-ins/$action'),
    method: 'POST',
    expectedAccount: owner,
    body: body,
  );

  static CloudSignInStatus _status(Map<String, dynamic> value) =>
      CloudSignInStatus.values.asNameMap()[value['status']] ??
      (throw const FormatException('invalid_sign_in'));

  // ---- Television --------------------------------------------------------------

  Future<CloudSignInRequest> start(SourceKind kind, {String? account}) async {
    final (_, owner) = _identity();
    final keys = await SpaceCrypto.newPairingKeyPair();
    final id = SyncStore.newId();
    final result = await _send('start', owner, {
      'request_id': id,
      'kind': kind.name,
      'public_key': keys.publicKey,
      if (account != null && account.isNotEmpty && account.length <= 254)
        'account': account,
    });
    return CloudSignInRequest._(
      owner,
      id,
      keys.seed,
      kind,
      result['code'] as String,
      keys.publicKey,
      await SpaceCrypto.safetyCode(keys.publicKey),
      Duration(seconds: (result['expiresIn'] as num).toInt()),
    );
  }

  /// The status, with the tokens once the phone delivered them.
  Future<(CloudSignInStatus, CloudTokens?)> claim(
    CloudSignInRequest request,
  ) async {
    final result = await _send('claim', request._owner, {
      'request_id': request._id,
    });
    final status = _status(result);
    final envelope = result['envelope'];
    if (status != CloudSignInStatus.delivered || envelope is! Map) {
      return (status, null);
    }
    final CloudTokens tokens;
    final String? client;
    try {
      final clear = jsonDecode(
        await SpaceCrypto.openSignIn(
          Map<String, dynamic>.from(envelope),
          request._seed,
          request: request._id,
          kind: request.kind.name,
        ),
      ) as Map<String, dynamic>;
      client = clear['client'] as String?;
      tokens = CloudTokens.decode(clear['tokens'] as String);
    } catch (_) {
      throw StateError('sign_in_unreadable');
    }
    // Only the client that was given the tokens can refresh them.
    if (client != CloudOAuthApp.forDevice(request.kind).clientId) {
      throw StateError('sign_in_client_mismatch');
    }
    return (status, tokens);
  }

  /// Tells the phone that the television has the tokens.
  Future<void> finish(CloudSignInRequest request) =>
      _send('finish', request._owner, {'request_id': request._id});

  Future<void> cancel(CloudSignInRequest request) =>
      _send('cancel', request._owner, {'request_id': request._id});

  // ---- Phone -------------------------------------------------------------------

  static Uri? _link(String input) {
    final uri = Uri.tryParse(input.trim());
    return uri?.scheme == 'openplayx' && uri?.host == 'tv-sign-in' ? uri : null;
  }

  /// The code in a scanned QR code or typed by the user.
  static String code(String input) {
    final raw = _link(input)?.queryParameters['code'] ?? input;
    final value = raw.replaceAll(RegExp(r'[\s-]'), '').toUpperCase();
    if (!RegExp(r'^[A-HJ-NP-Z2-9]{10}$').hasMatch(value)) {
      throw const FormatException('invalid_sign_in');
    }
    return value;
  }

  /// Like [code], but only for the QR code of a television: the scanner must
  /// not take the codes of other pairings for it.
  static String scannedCode(String input) {
    final key = _link(input)?.queryParameters['k'] ?? '';
    if (!RegExp(r'^[A-Za-z0-9_-]{43}$').hasMatch(key)) {
      throw const FormatException('invalid_sign_in');
    }
    return code(input);
  }

  /// Finds the television behind [input]. A scanned key has to be the one the
  /// API knows; a typed code leaves that check to the safety code.
  Future<CloudSignInOffer> lookup(String input) async {
    final value = code(input);
    final scanned = _link(input)?.queryParameters['k'];
    final (_, owner) = _identity();
    final result = await _send('lookup', owner, {'code': value});
    final key = result['public_key'] as String;
    if (scanned != null && scanned != key) {
      throw StateError('sign_in_key_mismatch');
    }
    final kind = SourceKind.values.asNameMap()[result['kind']];
    if (kind == null || !CloudOAuth.available(kind)) {
      throw StateError('sign_in_kind_unsupported');
    }
    return CloudSignInOffer._(
      owner,
      result['request_id'] as String,
      key,
      value,
      kind,
      result['name'] as String,
      result['platform'] as String? ?? '',
      result['account'] as String?,
      await SpaceCrypto.safetyCode(key),
    );
  }

  Future<void> deliver(CloudSignInOffer offer, CloudTokens tokens) async {
    final envelope = await SpaceCrypto.sealSignIn(
      jsonEncode({
        'client': CloudOAuthApp.forDevice(offer.kind).clientId,
        'tokens': tokens.encode(),
      }),
      offer._publicKey,
      request: offer._id,
      kind: offer.kind.name,
    );
    await _send('deliver', offer._owner, {
      'code': offer.code,
      'envelope': envelope,
    });
  }

  Future<CloudSignInStatus> status(CloudSignInOffer offer) async =>
      _status(await _send('status', offer._owner, {'code': offer.code}));

  Future<void> reject(CloudSignInOffer offer) =>
      _send('reject', offer._owner, {'code': offer.code});
}
