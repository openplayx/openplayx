/// A binding QR carries only a short-lived approval code, never machine proof.
abstract final class ConnectorBindingCode {
  static String parse(String value) {
    var code = value.trim();
    if (code.contains('://')) {
      final uri = Uri.tryParse(code);
      if (uri == null ||
          uri.scheme != 'openplayx' ||
          uri.host != 'connector-bind' ||
          uri.path.isNotEmpty ||
          uri.userInfo.isNotEmpty ||
          uri.hasPort ||
          uri.hasFragment ||
          uri.queryParametersAll.length != 2 ||
          uri.queryParametersAll['v']?.singleOrNull != '1' ||
          uri.queryParametersAll['code']?.length != 1) {
        throw const FormatException('Invalid Connector pairing code');
      }
      code = uri.queryParameters['code']!;
    }
    code = code.replaceAll('-', '').toUpperCase();
    if (!RegExp(r'^[A-HJ-NP-Z2-9]{10}$').hasMatch(code)) {
      throw const FormatException('Invalid Connector pairing code');
    }
    return code;
  }
}
