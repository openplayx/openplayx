import 'package:openplayx/data/sync/space_crypto.dart';

int _sequence = 0;

/// Distinct deterministic fixture material; never a business key generator.
SpaceKey spaceKeyFixture() {
  final value = ++_sequence;
  return SpaceKey(
    SpaceCrypto.encode(List.generate(16, (i) => (value + i) & 255)),
    List.generate(32, (i) => (value * 7 + i) & 255),
  );
}
