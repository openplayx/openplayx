#!/usr/bin/env python3
"""Observe actual iPhone backlight state during screen_awake_probe playback."""
import argparse
from datetime import datetime, timedelta, timezone
import json
from pathlib import Path
import subprocess
import time


def run(*args, check=True):
    result = subprocess.run(args, capture_output=True, text=True, timeout=60)
    if check and result.returncode:
        raise RuntimeError(result.stderr or result.stdout)
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--device', required=True)
    parser.add_argument('--app', required=True, type=Path)
    parser.add_argument('--attach', action='store_true', help='Observe a probe already opened manually after unlocking')
    parser.add_argument('--record-only', action='store_true', help='Collect evidence without treating backlight API results as an acceptance verdict')
    parser.add_argument('--package', default='com.openplayx.client')
    parser.add_argument('--output', required=True, type=Path)
    args = parser.parse_args()
    args.output.mkdir(parents=True, exist_ok=True)
    observations = args.output / 'display-observations.jsonl'
    def record(event, **data):
        entry = {'at': datetime.now(timezone.utc).isoformat(), 'event': event, **data}
        with observations.open('a') as output:
            output.write(json.dumps(entry) + '\n')
        print(json.dumps(entry), flush=True)
    def device(*parts, **kwargs):
        # launch treats trailing arguments after the bundle ID as app args.
        return run('xcrun', 'devicectl', 'device', *parts[:2], '--device', args.device, *parts[2:], **kwargs)
    if not args.attach:
        device('install', 'app', str(args.app))
    # Do not use --console, --start-stopped, Flutter, XCTest, or LLDB: no
    # attached test/debug runner may hold a usage assertion during acceptance.
    launched_at = datetime.now(timezone.utc)
    if not args.attach:
        device('process', 'launch', '--terminate-existing', args.package)
    deadline = time.monotonic() + 3000
    samples = {'libvlc': 0, 'mpv': 0}
    off_engines = set()
    wake_attempts = set()
    while time.monotonic() < deadline:
        report = args.output / 'app-report.jsonl'
        report.unlink(missing_ok=True)
        copied = device('copy', 'from', '--source', 'Documents/screen_awake_acceptance.jsonl',
                        '--destination', str(report), '--domain-type', 'appDataContainer',
                        '--domain-identifier', args.package, check=False)
        if copied.returncode or not report.exists():
            time.sleep(10)
            continue
        events = [json.loads(line) for line in report.read_text().splitlines() if line.strip()]
        if not events or (not args.attach and datetime.fromisoformat(events[0]['at'].replace('Z', '+00:00')) < launched_at - timedelta(seconds=30)):
            time.sleep(10)
            continue
        failed = next((e for e in events if e['event'] == 'failed'), None)
        if failed:
            raise RuntimeError(f'Acceptance app failed: {failed}')
        phase = next((e for e in reversed(events) if e['event'] in ['playing_started', 'paused', 'completed']), events[-1])
        engine = phase.get('engine')
        if args.record_only and phase['event'] == 'paused':
            paused_at = datetime.fromisoformat(phase['at'].replace('Z', '+00:00'))
            remaining = phase['observeScreenOffForSeconds'] - (datetime.now(timezone.utc) - paused_at).total_seconds()
            if remaining > 0:
                # Leave the device completely unqueried during the idle window.
                # Passive notification/syslog observers can record the transition.
                record('quiet_pause_started', engine=engine, seconds=round(remaining, 1))
                time.sleep(remaining)
                continue
        display_path = args.output / 'latest-display.json'
        device('info', 'displays', '--json-output', str(display_path))
        display = json.loads(display_path.read_text())['result']['backlightState']
        record('display_sample', phase=phase['event'], engine=engine, backlight=display)
        if phase['event'] == 'playing_started':
            if display != 'activeOn':
                raise RuntimeError(f'Screen was not active during {engine} playback: {display}')
            samples[engine] += 1
        elif phase['event'] == 'paused':
            if phase['playedSeconds'] < 600:
                raise RuntimeError(f'{engine} did not play for at least ten minutes')
            if 'off' in display.lower():
                if engine not in off_engines:
                    record('pause_screen_off', engine=engine)
                off_engines.add(engine)
            paused_at = datetime.fromisoformat(phase['at'].replace('Z', '+00:00'))
            paused_for = (datetime.now(timezone.utc) - paused_at).total_seconds()
            if paused_for > phase['observeScreenOffForSeconds'] + 5 and engine not in wake_attempts:
                if engine not in off_engines:
                    if not args.record_only:
                        raise RuntimeError(f'No automatic screen-off after {engine} paused')
                    wake_attempts.add(engine)
                    record('backlight_query_inconclusive', engine=engine, backlight=display)
                    continue
                wake_attempts.add(engine)
                launch = device('process', 'launch', args.package, check=False)
                record('resume_requested', engine=engine, accepted=launch.returncode == 0,
                       note='If the secure lock screen remains, unlock the iPhone manually for the next stage.')
        elif phase['event'] == 'completed':
            if args.record_only:
                record('collection_completed')
                return
            if off_engines != {'libvlc', 'mpv'} or any(count < 25 for count in samples.values()):
                raise RuntimeError(f'Incomplete display evidence: off={off_engines}, samples={samples}')
            record('passed', samples=samples, pauseScreenOff=sorted(off_engines))
            return
        time.sleep(15)
    raise TimeoutError('iPhone acceptance did not finish within 50 minutes')


if __name__ == '__main__':
    main()
