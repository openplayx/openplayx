import 'dart:convert';
import 'dart:math';

import 'package:cryptography/cryptography.dart';

/// The space key: random, created on a device and never sent to the API in
/// the clear. Source passwords are sealed with it before they are synced.
class SpaceKey {
  const SpaceKey(this.id, this.bytes);
  final String id;
  final List<int> bytes;

  static SpaceKey generate() => SpaceKey(
    SpaceCrypto.encode(SpaceCrypto.random(16)),
    SpaceCrypto.random(32),
  );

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
    List<int> recipient,
  ) async {
    final shared = await _x25519.sharedSecretKey(
      keyPair: own,
      remotePublicKey: SimplePublicKey(peer, type: KeyPairType.x25519),
    );
    return _derive(
      await shared.extractBytes(),
      'opx-pairing-wrap-v1',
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
    return '${digits.substring(0, 3)} ${digits.substring(3)}';
  }
}
