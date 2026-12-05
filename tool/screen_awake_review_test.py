import copy
from datetime import datetime, timedelta, timezone
import unittest

from screen_awake_review import review


def evidence():
    """Synthetic unit-test data, never written as device acceptance evidence."""
    app, observations = [], []
    origin = datetime(2026, 1, 1, tzinfo=timezone.utc)
    def at(seconds):
        return (origin + timedelta(seconds=seconds)).isoformat()
    for index, engine in enumerate(['libvlc', 'mpv']):
        offset = index * 900
        app.append({'event': 'playing_started', 'engine': engine, 'at': at(offset)})
        for seconds in range(0, 601, 30):
            app.append({'event': 'playing_sample', 'engine': engine, 'at': at(offset + seconds),
                        'seconds': seconds, 'nativeEnabled': True})
        app.append({'event': 'paused', 'engine': engine, 'at': at(offset + 600),
                    'playedSeconds': 600, 'nativeEnabled': False, 'observeScreenOffForSeconds': 90})
        for seconds in range(0, 600, 20):
            observations.append({'event': 'display_sample', 'engine': engine, 'phase': 'playing_started',
                                 'at': at(offset + seconds), 'wakefulness': 'Awake',
                                 'stayOn': 'false', 'backlight': 'activeOn'})
        observations.append({'event': 'pause_screen_off', 'engine': engine, 'at': at(offset + 630)})
    return app, observations


class EvidenceReviewTest(unittest.TestCase):
    def test_complete_evidence_passes_without_unlocking_the_final_screen(self):
        app, observations = evidence()
        for platform in ['android', 'ios']:
            self.assertTrue(review(app, observations, platform)['passed'])

    def test_missing_screen_off_is_not_a_pass(self):
        app, observations = evidence()
        observations = [e for e in observations if e['event'] != 'pause_screen_off']
        with self.assertRaises(ValueError):
            review(app, observations, 'android')

    def test_charging_stay_awake_cannot_mask_a_broken_app(self):
        app, observations = evidence()
        observations[0]['stayOn'] = 'true'
        with self.assertRaises(ValueError):
            review(app, observations, 'android')

    def test_short_playback_and_an_unreleased_lock_are_rejected(self):
        original, observations = evidence()
        for field, value in [('playedSeconds', 599), ('nativeEnabled', True)]:
            app = copy.deepcopy(original)
            next(e for e in app if e['event'] == 'paused')[field] = value
            with self.assertRaises(ValueError):
                review(app, observations, 'ios')

    def test_reported_seconds_cannot_replace_actual_elapsed_time(self):
        app, observations = evidence()
        next(e for e in app if e['event'] == 'paused')['at'] = '2026-01-01T00:09:59+00:00'
        with self.assertRaises(ValueError):
            review(app, observations, 'ios')

    def test_an_app_failure_invalidates_otherwise_complete_samples(self):
        app, observations = evidence()
        app.append({'event': 'failed', 'error': 'lost native lock'})
        with self.assertRaises(ValueError):
            review(app, observations, 'android')

    def test_ios_driver_fallback_requires_both_calibration_and_lock_state(self):
        app, observations = evidence()
        observations = [e for e in observations if e['event'] != 'pause_screen_off']
        framebuffer = [
            {'engine': 'mpv', 'phase': 'playing', 'at': '2026-01-01T00:16:00+00:00', 'brightness': 1000, 'locked': False},
            {'engine': 'libvlc', 'phase': 'paused', 'at': '2026-01-01T00:12:00+00:00', 'brightness': 0, 'locked': True},
            {'engine': 'mpv', 'phase': 'paused', 'at': '2026-01-01T00:25:30+00:00', 'brightness': 0, 'locked': True},
        ]
        result = review(app, observations, 'ios', framebuffer)
        self.assertTrue(result['passed'])
        self.assertTrue(result['engines']['libvlc']['lateStateConfirmation'])
        with self.assertRaises(ValueError):
            review(app, observations, 'ios', framebuffer[1:])
        framebuffer[1]['locked'] = False
        with self.assertRaises(ValueError):
            review(app, observations, 'ios', framebuffer)


if __name__ == '__main__':
    unittest.main()
