import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';

/// Without an icon in the package, Fire TV shows a gray "APP" tile (OPENP-482).
void main() {
  test('the Vega package has an icon', () {
    expect(
      File('vega/manifest.toml').readAsStringSync(),
      matches(RegExp(r'^icon = "@image/icon\.png"', multiLine: true)),
    );
    expect(
      File('tool/vega/build_app.sh').readAsStringSync(),
      contains(r'cp vega/icon.png "$stage/assets/image/"'),
    );
    final icon = File('vega/icon.png').readAsBytesSync();
    final header = ByteData.sublistView(icon, 16, 24);
    expect((header.getUint32(0), header.getUint32(4)), (512, 512));
    expect(icon.length, lessThan(1 << 20));
  });
}
