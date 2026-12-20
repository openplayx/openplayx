import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/data/analytics/analytics_service.dart';

void main() {
  test(
    'billing keeps only known plans and providers without purchase credentials',
    () {
      expect(
        AnalyticsService.sanitize({
          'provider': 'stripe',
          'plan_id': 'relay30',
          'purchase_token': 'private',
          'account_id': 'private',
        }),
        {'provider': 'stripe', 'plan_id': 'relay30'},
      );
      expect(
        AnalyticsService.sanitize({
          'provider': 'private',
          'plan_id': 'private',
        }),
        isEmpty,
      );
    },
  );

  test('bounded metrics survive sanitization while invalid values and identifiers do not', () {
    expect(
      AnalyticsService.sanitize({
        'duration_ms': 1234,
        'playing_ms': 42,
        'screen_name': 'MediaDetailPage',
        'playback_id': 'attempt-123',
        'completed': true,
        'timezone_offset_minutes': -660,
        'startup_ms': double.nan,
        'buffering_ms': double.infinity,
        'item_count': 999999999999,
        'filename': 'private.mp4',
        'email': 'private@example.com',
        r'$screen_name': '/Users/private/media',
      }),
      {
        'duration_ms': 1234,
        'playing_ms': 42,
        'screen_name': 'MediaDetailPage',
        'playback_id': 'attempt-123',
        'completed': true,
        'timezone_offset_minutes': -660,
      },
    );
  });
  test('private paths, credentials, conversations and forged enum values are dropped', () {
    final safe = AnalyticsService.sanitize({
      'source_type': 'smb',
      'success': true,
      'server': 'smb://private-host/films',
      'filename': 'Private Movie.mkv',
      'password': 'must-not-leave-device',
      'prompt': 'private conversation',
      'error_category': 'failed at /Users/example/private.mkv',
    });
    expect(safe, {'source_type': 'smb', 'success': true});
  });
  test('unconfigured debug builds do not initialize analytics', () async {
    expect(AnalyticsService.instance.configured, isFalse);
    await AnalyticsService.instance.load();
    expect(AnalyticsService.instance.enabled, isFalse);
    await AnalyticsService.instance.capture('playback_started');
    await AnalyticsService.instance.capture('unexpected_event', {
      'secret': 'private',
    });
    expect(AnalyticsService.instance.enabled, isFalse);
  });

  test('decoding reports keep formats and hardware models but no paths', () {
    const report = <String, Object>{
      'decode_mode': 'software',
      'dynamic_range': 'hdr10',
      'video_codec': 'hevc',
      'video_profile': 'Main 10',
      'video_level': 153,
      'software_reason': 'format_unsupported',
      'video_fps': 23.976,
      'video_bit_depth': 10,
      'pixel_format': 'yuv420p10',
      'device_model': 'MacBook Pro (16-inch, 2021)',
      'device_identifier': 'iPhone14,2',
      'gpu_model': 'Intel UHD Graphics 770 + NVIDIA GeForce RTX 4070',
      'gpu_driver': '32.0.101.6078 + 32.0.15.6094',
      'physical_device': true,
    };
    expect(AnalyticsService.events, contains('playback_video_decoding'));
    expect(AnalyticsService.sanitize(report), report);
    expect(
      AnalyticsService.sanitize({
        'title': 'Private Movie',
        'device_model': '/Users/private/media',
        'video_codec': 'Private Movie',
        'decode_mode': 'auto',
        'software_reason': 'failed at /Users/private/movie.mkv',
      }),
      isEmpty,
    );
  });
}
