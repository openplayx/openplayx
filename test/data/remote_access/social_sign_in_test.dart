import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/data/remote_access/social_sign_in.dart';

void main() {
  test('parseAppleWebCallback extracts id_token and optional display_name', () {
    final cred = SocialSignIn.parseAppleWebCallback(
      'com.openplayx.client://oauth/apple#state=state123456789012&id_token=tok.abc.def&display_name=Ada+L',
      expectedState: 'state123456789012',
      nonce: 'nonce-1',
    );
    expect(cred, isNotNull);
    expect(cred!.provider, SocialProvider.apple);
    expect(cred.idToken, 'tok.abc.def');
    expect(cred.nonce, 'nonce-1');
    expect(cred.displayName, 'Ada L');
  });

  test('parseAppleWebCallback returns null on user cancellation', () {
    final cred = SocialSignIn.parseAppleWebCallback(
      'com.openplayx.client://oauth/apple#state=state123456789012&error=user_cancelled_authorize',
      expectedState: 'state123456789012',
      nonce: 'nonce-1',
    );
    expect(cred, isNull);
  });

  test('parseAppleWebCallback rejects wrong state, scheme, or missing token', () {
    expect(
      () => SocialSignIn.parseAppleWebCallback(
        'com.openplayx.client://oauth/apple#state=wrong&id_token=tok',
        expectedState: 'state123456789012',
        nonce: 'nonce-1',
      ),
      throwsA(isA<SocialSignInException>()),
    );
    expect(
      () => SocialSignIn.parseAppleWebCallback(
        'https://evil.test/oauth/apple#state=state123456789012&id_token=tok',
        expectedState: 'state123456789012',
        nonce: 'nonce-1',
      ),
      throwsA(isA<SocialSignInException>()),
    );
    expect(
      () => SocialSignIn.parseAppleWebCallback(
        'com.openplayx.client://oauth/apple#state=state123456789012',
        expectedState: 'state123456789012',
        nonce: 'nonce-1',
      ),
      throwsA(isA<SocialSignInException>()),
    );
  });
}
