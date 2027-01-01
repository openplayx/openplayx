import '../../support/space_key_fixture.dart';

import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/data/sync/space_crypto.dart';

void main() {
  const space = 'space_b55c1265-b3ae-4c50-85a2-b82d7c434581';
  const recovery = 'LBQgO-EoyhoiKbb1N0GdflyVBQ5YShtQLZFSj10O5uM';

  test(
    'the API-facing recovery proof never reveals the recovery key',
    () async {
      final proof = await SpaceCrypto.recoveryProof(recovery);
      expect(proof, matches(RegExp(r'^[A-Za-z0-9_-]{43}$')));
      expect(proof, isNot(recovery));
      expect(await SpaceCrypto.recoveryProof(recovery), proof);
    },
  );

  test('a recovery backup is deterministic and opens only with its recovery key and space', () async {
    final key = spaceKeyFixture();
    final backup = await SpaceCrypto.backup(key, recovery, space);
    expect(await SpaceCrypto.backup(key, recovery, space), backup);
    expect(backup['kid'], matches(RegExp(r'^[A-Za-z0-9_-]{22}$')));
    expect(backup['n'], matches(RegExp(r'^[A-Za-z0-9_-]{16}$')));
    final opened = await SpaceCrypto.openBackup(backup, recovery, space);
    expect(opened.id, key.id);
    expect(opened.bytes, key.bytes);
    await expectLater(
      SpaceCrypto.openBackup(backup, '${recovery}x', space),
      throwsA(anything),
    );
    await expectLater(
      SpaceCrypto.openBackup(backup, recovery, 'space_other'),
      throwsA(anything),
    );
  });

  test('a pairing envelope opens only with the recipient seed', () async {
    final key = spaceKeyFixture(),
        recipient = await SpaceCrypto.newPairingKeyPair();
    final other = await SpaceCrypto.newPairingKeyPair();
    expect(recipient.publicKey, matches(RegExp(r'^[A-Za-z0-9_-]{43}$')));
    final envelope = await SpaceCrypto.envelope(
      key,
      recipient.publicKey,
      space,
    );
    final opened = await SpaceCrypto.openEnvelope(
      envelope,
      recipient.seed,
      space,
    );
    expect(opened.bytes, key.bytes);
    await expectLater(
      SpaceCrypto.openEnvelope(envelope, other.seed, space),
      throwsA(anything),
    );
  });

  test('sealed secrets are bound to their source and key', () async {
    final key = spaceKeyFixture();
    final sealed = await SpaceCrypto.sealSecret(key, 'hunter2', space, 'src-a');
    expect(sealed.toString(), isNot(contains('hunter2')));
    expect(
      await SpaceCrypto.openSecret(key, sealed, space, 'src-a'),
      'hunter2',
    );
    await expectLater(
      SpaceCrypto.openSecret(key, sealed, space, 'src-b'),
      throwsA(anything),
    );
    expect(
      await SpaceCrypto.openSecret(spaceKeyFixture(), sealed, space, 'src-a'),
      isNull,
    );
  });

  test('both screens derive the same six-digit safety code', () async {
    final pair = await SpaceCrypto.newPairingKeyPair();
    final code = await SpaceCrypto.safetyCode(pair.publicKey);
    expect(await SpaceCrypto.safetyCode(pair.publicKey), code);

    // An Arabic television and a German phone must show the same order.
    final text = TextPainter(
      text: TextSpan(text: 'رمز الأمان $code'),
      textDirection: TextDirection.rtl,
    )..layout();
    double left(int offset) => text
        .getBoxesForSelection(
          TextSelection(baseOffset: offset, extentOffset: offset + 1),
        )
        .single
        .left;
    final start = text.plainText.length - code.length;
    expect(left(start), lessThan(left(start + code.length - 1)));
    text.dispose();
    expect(code, matches(RegExp(r'^\d{3}\u00a0\d{3}$')));
  });
}
