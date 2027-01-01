import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/space/cloud_sign_in_handoff.dart';
import 'package:openplayx/core/app_platform.dart';
import 'package:openplayx/data/remote_access/relay_subscription.dart';
import 'package:openplayx/data/sources/cloud_oauth.dart';
import 'package:openplayx/data/sources/source_config.dart';
import 'package:openplayx/data/sync/space_crypto.dart';

import '../../support/fake_sign_in_api.dart';

final _tokens = CloudTokens(
  'access-secret',
  'refresh-secret',
  DateTime.utc(2030),
);

Matcher _state(String code) =>
    throwsA(isA<StateError>().having((e) => e.message, 'message', code));

void main() {
  tearDown(() => AppPlatform.debugOperatingSystem = null);

  late FakeSignInApi api;
  late CloudSignInHandoff tv, phone;
  setUp(() {
    AppPlatform.debugOperatingSystem = 'ios';
    api = FakeSignInApi();
    tv = api.device().cloudSignIn;
    phone = api.device().cloudSignIn;
  });

  test(
    'only the television that asked can read what the phone signed in',
    () async {
      final request = await tv.start(
        SourceKind.googledrive,
        account: 'lin@example.com',
      );
      expect((await tv.claim(request)).$1, CloudSignInStatus.waiting);

      final offer = await phone.lookup(request.qr);
      expect(offer.kind, SourceKind.googledrive);
      expect(offer.name, '客厅电视');
      expect(offer.account, 'lin@example.com');
      expect(offer.safetyCode, request.safetyCode);
      expect((await tv.claim(request)).$1, CloudSignInStatus.scanned);

      await phone.deliver(offer, _tokens);
      final (status, received) = await tv.claim(request);
      expect(status, CloudSignInStatus.delivered);
      expect(received?.encode(), _tokens.encode());
      await tv.finish(request);
      expect(await phone.status(offer), CloudSignInStatus.received);

      // The API never saw the tokens or the private key.
      final seen = api.bodies.join();
      expect(seen, isNot(contains('secret')));
      expect(seen, isNot(contains('client')));
    },
  );

  test('a delivery for another key or request stays closed', () async {
    final request = await tv.start(SourceKind.dropbox);
    final offer = await phone.lookup(request.code.toLowerCase());
    await phone.deliver(offer, _tokens);
    final sealed = api.envelope;
    final next = await tv.start(SourceKind.dropbox);
    api
      ..status = 'delivered'
      ..envelope = sealed;
    await expectLater(tv.claim(next), _state('sign_in_unreadable'));
  });

  test('tokens of another client are refused', () async {
    final request = await tv.start(SourceKind.googledrive);
    final body = api.request!;
    api
      ..status = 'delivered'
      ..envelope = await SpaceCrypto.sealSignIn(
        '{"client":"desktop","tokens":"{}"}',
        request.publicKey,
        request: body['requestId'] as String,
        kind: 'googledrive',
      );
    await expectLater(tv.claim(request), _state('sign_in_unreadable'));
    api.envelope = await SpaceCrypto.sealSignIn(
      '{"client":"desktop","tokens":${_quoted(_tokens.encode())}}',
      request.publicKey,
      request: body['requestId'] as String,
      kind: 'googledrive',
    );
    await expectLater(tv.claim(request), _state('sign_in_client_mismatch'));
  });

  test('a key that differs from the scanned one stops the phone', () async {
    final request = await tv.start(SourceKind.googledrive);
    api.forgedKey = (await SpaceCrypto.newPairingKeyPair()).publicKey;
    await expectLater(phone.lookup(request.qr), _state('sign_in_key_mismatch'));
    // Typed, the safety codes differ on the two screens.
    final offer = await phone.lookup(request.code);
    expect(offer.safetyCode, isNot(request.safetyCode));
  });

  test('the scanner accepts only the codes of televisions', () async {
    final request = await tv.start(SourceKind.googledrive);
    expect(CloudSignInHandoff.scannedCode(request.qr), 'K7M4Q2XR9T');
    expect(CloudSignInHandoff.code(' k7m4q 2xr9t '), 'K7M4Q2XR9T');
    for (final other in [
      'K7M4Q2XR9T',
      'openplayx://sync-pair?code=K7M4Q2XR9T&k=${request.publicKey}',
      'openplayx://tv-sign-in?code=K7M4Q2XR9T',
      'https://example.com',
    ]) {
      expect(
        () => CloudSignInHandoff.scannedCode(other),
        throwsFormatException,
        reason: other,
      );
    }
    expect(() => CloudSignInHandoff.code('K7M4Q2XR9I'), throwsFormatException);
  });

  test('a device without a Space cannot take part', () async {
    final alone = api.device(joined: false).cloudSignIn;
    await expectLater(
      alone.start(SourceKind.googledrive),
      _state('space_required'),
    );
    await expectLater(alone.lookup('K7M4Q2XR9T'), _state('space_required'));
  });

  test('an API without the feature or out of reach offers nothing', () async {
    api.supported = false;
    await phone.refresh();
    expect(phone.available, isFalse);
    expect(phone.supports(SourceKind.googledrive), isFalse);

    // Unknown is asked again, known is not.
    api
      ..supported = true
      ..offline = true;
    await tv.refresh();
    expect(tv.available, isFalse);
    api.offline = false;
    await tv.refresh();
    await tv.refresh();
    expect(tv.supports(SourceKind.googledrive), isTrue);
    expect(tv.supports(SourceKind.dropbox), isTrue);
    expect(tv.supports(SourceKind.onedrive), isFalse);
    expect(api.paths.where((path) => path == 'sign-ins'), hasLength(1));
  });

  test('an expired code is reported as such', () async {
    final request = await tv.start(SourceKind.googledrive);
    api.status = 'expired';
    await expectLater(
      tv.claim(request),
      throwsA(
        isA<RelayApiException>().having(
          (e) => e.code,
          'code',
          'sign_in_expired',
        ),
      ),
    );
  });
}

String _quoted(String value) => '"${value.replaceAll('"', r'\"')}"';
