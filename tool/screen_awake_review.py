#!/usr/bin/env python3
"""Review app + independent display evidence without waking the last paused player."""
import argparse
from datetime import datetime
import json
from pathlib import Path


def timestamp(value):
    return datetime.fromisoformat(value.replace('Z', '+00:00'))


def review(app, observations, platform, framebuffer_samples=()):
    if any(event['event'] == 'failed' for event in app):
        raise ValueError('The acceptance app recorded a failure')
    result = {}
    def active_framebuffer_sample(sample):
        if sample.get('phase') != 'playing' or sample.get('brightness', 0) <= 0 or sample.get('locked') is not False:
            return False
        engine = sample.get('engine')
        start = next((e for e in app if e['event'] == 'playing_started' and e.get('engine') == engine), None)
        end = next((e for e in app if e['event'] == 'paused' and e.get('engine') == engine), None)
        return bool(start and end and timestamp(start['at']) <= timestamp(sample['at']) <= timestamp(end['at']))
    for engine in ['libvlc', 'mpv']:
        started = next((e for e in app if e['event'] == 'playing_started' and e.get('engine') == engine), None)
        paused = next((e for e in app if e['event'] == 'paused' and e.get('engine') == engine), None)
        if not started or not paused:
            raise ValueError(f'{engine}: playback/pause evidence is incomplete')
        duration = (timestamp(paused['at']) - timestamp(started['at'])).total_seconds()
        if paused['playedSeconds'] < 600 or duration < 600 or paused['nativeEnabled'] is not False:
            raise ValueError(f'{engine}: ten-minute playback and native release were not established')
        progress = [e for e in app if e['event'] == 'playing_sample' and e.get('engine') == engine]
        if len(progress) < 20 or max(e['seconds'] for e in progress) < 600 or any(e['nativeEnabled'] is not True for e in progress):
            raise ValueError(f'{engine}: incomplete native wake-lock samples')
        display = [e for e in observations if e['event'] == 'display_sample' and e.get('engine') == engine
                   and e.get('phase') == 'playing_started'
                   and timestamp(started['at']) <= timestamp(e['at']) <= timestamp(paused['at'])]
        if len(display) < 25:
            raise ValueError(f'{engine}: insufficient independent screen samples')
        for sample in display:
            if platform == 'android':
                if sample['wakefulness'] != 'Awake' or sample['stayOn'] != 'false':
                    raise ValueError(f'{engine}: screen off or charging stay-awake contaminated playback')
            elif sample['backlight'] != 'activeOn':
                raise ValueError(f'{engine}: iPhone screen was not active during playback')
        off = next((e for e in observations if e['event'] == 'pause_screen_off' and e.get('engine') == engine
                    and timestamp(e['at']) >= timestamp(paused['at'])), None)
        off_source = 'display_observation'
        if not off and platform == 'ios' and any(active_framebuffer_sample(s) for s in framebuffer_samples):
            # Some older iOS/CoreDevice combinations report activeOn even
            # while locked with a zero LCD backlight. Require a calibrated
            # positive reading during playback plus an independent lock read.
            off = next((s for s in framebuffer_samples if s.get('engine') == engine
                        and s.get('phase') == 'paused' and s.get('brightness') == 0
                        and s.get('locked') is True and timestamp(s['at']) >= timestamp(paused['at'])), None)
            off_source = 'ioregistry_and_lock_state'
        if not off:
            raise ValueError(f'{engine}: no independent automatic screen-off observation')
        off_seconds = (timestamp(off['at']) - timestamp(paused['at'])).total_seconds()
        if off_source == 'display_observation' and off_seconds > paused['observeScreenOffForSeconds']:
            raise ValueError(f'{engine}: screen-off observation arrived after the acceptance window')
        result[engine] = {
            'playedSeconds': paused['playedSeconds'], 'nativeSamples': len(progress),
            'displaySamples': len(display), 'screenOffObservedAfterSeconds': round(off_seconds, 2),
            'nativeReleased': True,
            'screenOffEvidence': off_source,
            'lateStateConfirmation': off_source == 'ioregistry_and_lock_state' and off_seconds > paused['observeScreenOffForSeconds'],
        }
    return {'passed': True, 'platform': platform, 'engines': result}



def report_output(directory, output):
    """Keep reports inside the supplied evidence directory, including symlinks."""
    directory = directory.resolve(strict=True)
    output = output.resolve()
    if not output.is_relative_to(directory):
        raise ValueError('Report output must be inside the evidence directory')
    return output


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--platform', required=True, choices=['android', 'ios'])
    parser.add_argument('--directory', type=Path, required=True)
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    def read(name):
        return [json.loads(line) for line in (args.directory / name).read_text().splitlines() if line.strip()]
    framebuffer = read('framebuffer-samples.jsonl') if (args.directory / 'framebuffer-samples.jsonl').exists() else []
    result = review(read('app-report.jsonl'), read('display-observations.jsonl'), args.platform, framebuffer)
    output = report_output(args.directory, args.output)
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_text(json.dumps(result, ensure_ascii=False, indent=2) + '\n')
    print(json.dumps(result, ensure_ascii=False))


if __name__ == '__main__':
    main()
