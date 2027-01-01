import 'dart:convert';
import 'dart:math';

import 'package:cryptography/cryptography.dart';
import 'package:flutter/foundation.dart';

/// The service-credential key is derived from a user-entered space password.
/// It is never sent to the API in the clear. Legacy keys remain readable.
class SpaceKey {
  const SpaceKey(this.id, this.bytes);
  final String id;
  final List<int> bytes;

  Map<String, dynamic> toJson() => {'kid': id, 'k': SpaceCrypto.encode(bytes)};
  static SpaceKey fromJson(Map<String, dynamic> json) =>
      SpaceKey(json['kid'] as String, SpaceCrypto.decode(json['k'] as String));
}

/// A pairing key pair; only the public half leaves the joining device.
class PairingKeyPair {
  const PairingKeyPair(this.seed, this.publicKey);
  final List<int> seed;
  final String publicKey;
}

/// End-to-end primitives for a sync space.
///
/// * A recovery key yields two independent values: an authentication proof
///   (the only part the API sees) and a wrapping key for the space key backup.
/// * Pairing wraps the space key to the joining device's X25519 public key,
///   which the approving device takes from the QR code, not from the API.
/// * Secrets are sealed with AES-256-GCM, bound to their space and source.
abstract final class SpaceCrypto {
  static final _aes = AesGcm.with256bits();
  static final _x25519 = X25519();
  static final _random = Random.secure();

  static List<int> random(int length) =>
      List<int>.generate(length, (_) => _random.nextInt(256));
  static String encode(List<int> bytes) =>
      base64UrlEncode(bytes).replaceAll('=', '');
  static List<int> decode(String value) =>
      base64Url.decode(base64Url.normalize(value));

  static void validatePassword(String password) {
    if (password.runes.length < 12 || utf8.encode(password).length > 1024) {
      throw const FormatException('space_password_length');
    }
  }

  static Future<List<int>> _passwordKdf((String, List<int>) input) async {
    final key = await Argon2id(
      parallelism: 1,
      memory: 19456,
      iterations: 2,
      hashLength: 32,
    ).deriveKey(secretKey: SecretKey(utf8.encode(input.$1)), nonce: input.$2);
    return key.extractBytes();
  }

  /// Passwords never leave the device. A separate derived proof authorizes
  /// password changes without exposing the key that decrypts the backup.
  static Future<({SpaceKey key, Map<String, dynamic> backup, String proof})>
  passwordBackup(SpaceKey? key, String password, String space) async {
    validatePassword(password);
    final salt = random(16);
    final root = await compute(_passwordKdf, (password, salt));
    key ??= await _passwordDataKey(root, space);
    final wrap = await _derive(root, 'opx-password-wrap-v1|$space');
    return (
      key: key,
      backup: {
        'v': 1,
        'kid': key.id,
        'salt': encode(salt),
        ...await _seal(wrap, key.bytes, 'opx-password-v1|$space|${key.id}'),
      },
      proof: encode(await _derive(root, 'opx-password-auth-v1|$space')),
    );
  }

  /// A fixed password, salt and space produce the same credential key. The
  /// random salt is public KDF input, never an independently generated key.
  static Future<SpaceKey> derivePasswordKey(
    String password,
    String space,
    List<int> salt,
  ) async {
    validatePassword(password);
    if (salt.length != 16) throw const FormatException('invalid_password_salt');
    return _passwordDataKey(
      await compute(_passwordKdf, (password, salt)),
      space,
    );
  }

  static Future<SpaceKey> _passwordDataKey(
    List<int> root,
    String space,
  ) async => SpaceKey(
    encode(
      (await _derive(root, 'opx-password-data-id-v1|$space')).sublist(0, 16),
    ),
    await _derive(root, 'opx-password-data-key-v1|$space'),
  );

  static Future<({SpaceKey key, String proof})> openPasswordBackup(
    Map<String, dynamic> backup,
    String password,
    String space,
  ) async {
    final salt = decode(backup['salt'] as String);
    final kid = backup['kid'] as String;
    if (backup['v'] != 1 ||
        salt.length != 16 ||
        decode(kid).length != 16 ||
        decode(backup['n'] as String).length != 12 ||
        decode(backup['c'] as String).length != 48 ||
        utf8.encode(password).length > 1024) {
      throw const FormatException('invalid_password_backup');
    }
    final root = await compute(_passwordKdf, (password, salt));
    final wrap = await _derive(root, 'opx-password-wrap-v1|$space');
    final bytes = await _open(wrap, backup, 'opx-password-v1|$space|$kid');
    return (
      key: SpaceKey(kid, bytes),
      proof: encode(await _derive(root, 'opx-password-auth-v1|$space')),
    );
  }

  static Future<List<int>> _derive(
    List<int> secret,
    String info, {
    List<int> salt = const [],
  }) async {
    final key = await Hkdf(hmac: Hmac.sha256(), outputLength: 32).deriveKey(
      secretKey: SecretKey(secret),
      nonce: salt,
      info: utf8.encode(info),
    );
    return key.extractBytes();
  }

  static Future<Map<String, String>> _seal(
    List<int> key,
    List<int> clear,
    String aad, {
    List<int>? nonce,
  }) async {
    final box = await _aes.encrypt(
      clear,
      secretKey: SecretKey(key),
      nonce: nonce ?? random(12),
      aad: utf8.encode(aad),
    );
    return {
      'n': encode(box.nonce),
      'c': encode([...box.cipherText, ...box.mac.bytes]),
    };
  }

  static Future<List<int>> _open(
    List<int> key,
    Map<String, dynamic> sealed,
    String aad,
  ) async {
    final all = decode(sealed['c'] as String);
    if (all.length < 16) throw const FormatException('invalid_sealed_value');
    return _aes.decrypt(
      SecretBox(
        all.sublist(0, all.length - 16),
        nonce: decode(sealed['n'] as String),
        mac: Mac(all.sublist(all.length - 16)),
      ),
      secretKey: SecretKey(key),
      aad: utf8.encode(aad),
    );
  }

  static String _keyAad(String space, String kid) =>
      'opx-space-key-v1|$space|$kid';

  /// The value sent to the API in place of the recovery key itself.
  static Future<String> recoveryProof(String recovery) async =>
      encode(await _derive(utf8.encode(recovery), 'opx-recovery-auth-v1'));

  /// The space key sealed by the recovery key. Deterministic for one recovery
  /// key and space key, so a retried request carries an identical body.
  static Future<Map<String, dynamic>> backup(
    SpaceKey key,
    String recovery,
    String space,
  ) async {
    final secret = utf8.encode(recovery);
    final wrap = await _derive(secret, 'opx-recovery-wrap-v1');
    final nonce = (await _derive(
      secret,
      'opx-recovery-nonce-v1|${key.id}',
    )).sublist(0, 12);
    return {
      'v': 1,
      'kid': key.id,
      ...await _seal(wrap, key.bytes, _keyAad(space, key.id), nonce: nonce),
    };
  }

  static Future<SpaceKey> openBackup(
    Map<String, dynamic> backup,
    String recovery,
    String space,
  ) async {
    final kid = backup['kid'] as String;
    final wrap = await _derive(utf8.encode(recovery), 'opx-recovery-wrap-v1');
    return SpaceKey(kid, await _open(wrap, backup, _keyAad(space, kid)));
  }

  static Future<PairingKeyPair> newPairingKeyPair() =>
      pairingKeyPairFromSeed(random(32));

  static Future<PairingKeyPair> pairingKeyPairFromSeed(List<int> seed) async {
    final pair = await _x25519.newKeyPairFromSeed(seed);
    return PairingKeyPair(seed, encode((await pair.extractPublicKey()).bytes));
  }

  static Future<List<int>> _pairingWrap(
    SimpleKeyPair own,
    List<int> peer,
    List<int> sender,
    List<int> recipient, {
    String info = 'opx-pairing-wrap-v1',
  }) async {
    final shared = await _x25519.sharedSecretKey(
      keyPair: own,
      remotePublicKey: SimplePublicKey(peer, type: KeyPairType.x25519),
    );
    return _derive(
      await shared.extractBytes(),
      info,
      salt: [...sender, ...recipient],
    );
  }

  /// Seals [key] so only the holder of [recipient]'s private half opens it.
  static Future<Map<String, dynamic>> envelope(
    SpaceKey key,
    String recipient,
    String space,
  ) async {
    final ephemeral = await _x25519.newKeyPair();
    final sender = (await ephemeral.extractPublicKey()).bytes;
    final peer = decode(recipient);
    final wrap = await _pairingWrap(ephemeral, peer, sender, peer);
    return {
      'v': 1,
      'kid': key.id,
      'epk': encode(sender),
      ...await _seal(wrap, key.bytes, _keyAad(space, key.id)),
    };
  }

  static Future<SpaceKey> openEnvelope(
    Map<String, dynamic> envelope,
    List<int> seed,
    String space,
  ) async {
    final own = await _x25519.newKeyPairFromSeed(seed);
    final recipient = (await own.extractPublicKey()).bytes;
    final sender = decode(envelope['epk'] as String);
    final wrap = await _pairingWrap(own, sender, sender, recipient);
    final kid = envelope['kid'] as String;
    return SpaceKey(kid, await _open(wrap, envelope, _keyAad(space, kid)));
  }

  static const _signInInfo = 'opx-cloud-sign-in-v1';
  static String _signInAad(String request, String kind) =>
      '$_signInInfo|$request|$kind';

  /// Seals a cloud drive sign-in so only the television that made [request]
  /// with [recipient]'s private half can read it.
  static Future<Map<String, dynamic>> sealSignIn(
    String clear,
    String recipient, {
    required String request,
    required String kind,
  }) async {
    final ephemeral = await _x25519.newKeyPair();
    final sender = (await ephemeral.extractPublicKey()).bytes;
    final peer = decode(recipient);
    final wrap = await _pairingWrap(
      ephemeral,
      peer,
      sender,
      peer,
      info: _signInInfo,
    );
    return {
      'v': 1,
      'epk': encode(sender),
      ...await _seal(wrap, utf8.encode(clear), _signInAad(request, kind)),
    };
  }

  static Future<String> openSignIn(
    Map<String, dynamic> envelope,
    List<int> seed, {
    required String request,
    required String kind,
  }) async {
    final own = await _x25519.newKeyPairFromSeed(seed);
    final recipient = (await own.extractPublicKey()).bytes;
    final sender = decode(envelope['epk'] as String);
    final wrap = await _pairingWrap(
      own,
      sender,
      sender,
      recipient,
      info: _signInInfo,
    );
    return utf8.decode(await _open(wrap, envelope, _signInAad(request, kind)));
  }

  static String _secretAad(String space, String source) =>
      'opx-source-secret-v1|$space|$source';

  static Future<Map<String, dynamic>> sealSecret(
    SpaceKey key,
    String secret,
    String space,
    String source,
  ) async => {
    'v': 1,
    'kid': key.id,
    ...await _seal(
      await _derive(key.bytes, 'opx-source-secret-v1'),
      utf8.encode(secret),
      _secretAad(space, source),
    ),
  };

  /// Null when [sealed] belongs to another space key.
  static Future<String?> openSecret(
    SpaceKey key,
    Map<String, dynamic> sealed,
    String space,
    String source,
  ) async {
    if (sealed['kid'] != key.id) return null;
    return utf8.decode(
      await _open(
        await _derive(key.bytes, 'opx-source-secret-v1'),
        sealed,
        _secretAad(space, source),
      ),
    );
  }

  /// A keyed digest for change tracking that cannot be checked offline
  /// without the space key.
  static Future<String> digest(SpaceKey key, String value) async {
    final mac = await Hmac.sha256().calculateMac(
      utf8.encode(value),
      secretKey: SecretKey(await _derive(key.bytes, 'opx-digest-v1')),
    );
    return encode(mac.bytes);
  }

  /// Six digits both screens show, so a typed pairing code can be checked
  /// against the key the API forwarded.
  static Future<String> safetyCode(String publicKey) async {
    final hash = (await Sha256().hash(decode(publicKey))).bytes;
    final value =
        ((hash[0] << 24) | (hash[1] << 16) | (hash[2] << 8) | hash[3]) %
        1000000;
    final digits = value.toString().padLeft(6, '0');
    // A no-break space keeps the halves in order in right-to-left text, where
    // a plain one swaps them and the two devices seem to differ.
    return '${digits.substring(0, 3)}\u00a0${digits.substring(3)}';
  }
}
