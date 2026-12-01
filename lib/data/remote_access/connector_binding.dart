/// A binding QR carries a short-lived approval code, never machine proof.
/// Version 2 adds the Connector's X25519 public key (`pk`): the App seals the
/// space key to it, so the key is taken from the Connector's screen and never
/// from the API. A typed code has no key and can only bind.
abstract final class ConnectorBindingCode {
  static String parse(String value) => read(value).code;

  /// The public key of a v2 QR code, or null for v1 and typed codes.
  static String? publicKey(String value) => read(value).publicKey;

  static ({String code, String? publicKey}) read(String value) {
    var code = value.trim();
    String? publicKey;
    if (code.contains('://')) {
      final uri = Uri.tryParse(code);
      final version = uri?.queryParametersAll['v']?.singleOrNull;
      if (uri == null ||
          uri.scheme != 'openplayx' ||
          uri.host != 'connector-bind' ||
          uri.path.isNotEmpty ||
          uri.userInfo.isNotEmpty ||
          uri.hasPort ||
          uri.hasFragment ||
          !(version == '1' && uri.queryParametersAll.length == 2 ||
              version == '2' && uri.queryParametersAll.length == 3) ||
          uri.queryParametersAll['code']?.length != 1) {
        throw const FormatException('Invalid Connector pairing code');
      }
      if (version == '2') {
        publicKey = uri.queryParametersAll['pk']?.singleOrNull;
        if (publicKey == null ||
            !RegExp(r'^[A-Za-z0-9_-]{43}$').hasMatch(publicKey)) {
          throw const FormatException('Invalid Connector pairing code');
        }
      }
      code = uri.queryParameters['code']!;
    }
    code = code.replaceAll('-', '').toUpperCase();
    if (!RegExp(r'^[A-HJ-NP-Z2-9]{10}$').hasMatch(code)) {
      throw const FormatException('Invalid Connector pairing code');
    }
    return (code: code, publicKey: publicKey);
  }
}
