#!/usr/bin/env python3
"""Observe real screen power during the standalone screen_awake_probe app.

Android settings are restored on every normal/error/interrupt exit. Evidence
contains the app's JSONL plus independently sampled OS display state.
"""
import argparse
from datetime import datetime, timezone
import json
from pathlib import Path
import re
import signal
import subprocess
import time


def command(*args, check=True):
    result = subprocess.run(args, text=True, capture_output=True, timeout=45)
    if check and result.returncode:
        raise RuntimeError(result.stderr or result.stdout)
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--android', required=True, help='ADB device serial')
    parser.add_argument('--adb', default='adb')
    parser.add_argument('--package', default='com.openplayx.awakeacceptance')
    parser.add_argument('--apk', type=Path, required=True)
    parser.add_argument('--attach', action='store_true', help='Observe an already running probe without relaunching it')
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    args.output.mkdir(parents=True, exist_ok=True)
    observations = args.output / 'display-observations.jsonl'
    def adb(*parts, **kwargs):
        return command(args.adb, '-s', args.android, *parts, **kwargs)
    def record(event, **data):
        entry = {'at': datetime.now(timezone.utc).isoformat(), 'event': event, **data}
        with observations.open('a') as output:
            output.write(json.dumps(entry) + '\n')
        print(json.dumps(entry), flush=True)
    original = {
        'timeout': adb('shell', 'settings', 'get', 'system', 'screen_off_timeout').stdout.strip(),
        'stay_on': adb('shell', 'settings', 'get', 'global', 'stay_on_while_plugged_in').stdout.strip(),
    }
    (args.output / 'original-settings.json').write_text(json.dumps(original))
    def interrupted(*_):
        raise KeyboardInterrupt
    signal.signal(signal.SIGTERM, interrupted)
    try:
        if not args.attach:
            adb('install', '-r', str(args.apk))
            adb('shell', 'am', 'force-stop', args.package)
            adb('shell', 'run-as', args.package, 'rm', '-f', 'app_flutter/screen_awake_acceptance.jsonl')
        adb('shell', 'settings', 'put', 'system', 'screen_off_timeout', '15000' if args.attach else '120000')
        adb('shell', 'settings', 'put', 'global', 'stay_on_while_plugged_in', '0')
        if not args.attach:
            adb('shell', 'input', 'keyevent', 'KEYCODE_WAKEUP')
            adb('shell', 'input', 'keyevent', 'KEYCODE_MENU')
            adb('shell', 'am', 'start', '-n', f'{args.package}/com.openplayx.openplayx.MainActivity')
        for _ in range(20):
            if adb('shell', 'pidof', args.package, check=False).stdout.strip():
                break
            time.sleep(1)
        deadline = time.monotonic() + 2400
        off_engines = set()
        woke_engines = set()
        samples = {'libvlc': 0, 'mpv': 0}
        last_phase = None
        short_timeout = args.attach
        while time.monotonic() < deadline:
            if not adb('shell', 'pidof', args.package, check=False).stdout.strip():
                raise RuntimeError('Acceptance app exited before completion; inspect Android exit-info')
            report = adb('shell', 'run-as', args.package, 'cat', 'app_flutter/screen_awake_acceptance.jsonl', check=False)
            if report.returncode:
                time.sleep(5)
                continue
            (args.output / 'app-report.jsonl').write_text(report.stdout)
            events = [json.loads(line) for line in report.stdout.splitlines() if line.strip()]
            if not events:
                time.sleep(5)
                continue
            failed = next((e for e in events if e['event'] == 'failed'), None)
            if failed:
                raise RuntimeError(f'Acceptance app failed: {failed}')
            phase = next((e for e in reversed(events) if e['event'] in ['playing_started', 'paused', 'completed']), events[-1])
            engine = phase.get('engine')
            power = adb('shell', 'dumpsys', 'power').stdout
            match = re.search(r'mWakefulness=(\w+)', power)
            state = match.group(1) if match else 'unknown'
            stay_on = re.search(r'mStayOn=(\w+)', power)
            held = adb('shell', 'dumpsys', 'window', 'windows').stdout
            hold_windows = re.findall(r'mHoldScreenWindow=.*', held)
            record('display_sample', phase=phase['event'], engine=engine,
                   wakefulness=state, stayOn=stay_on.group(1) if stay_on else None,
                   holdScreenWindow=hold_windows)
            if phase['event'] == 'playing_started':
                if not short_timeout:
                    adb('shell', 'settings', 'put', 'system', 'screen_off_timeout', '15000')
                    short_timeout = True
                if state != 'Awake':
                    raise RuntimeError(f'Screen powered down while {engine} was playing: {state}')
                if stay_on and stay_on.group(1) != 'false':
                    raise RuntimeError('Charging stay-awake setting contaminated acceptance')
                samples[engine] += 1
            elif phase['event'] == 'paused':
                if phase['playedSeconds'] < 600:
                    raise RuntimeError(f'{engine} did not play for at least ten minutes')
                # AOD-enabled Pixels enter Dozing after automatic screen-off.
                if state in {'Asleep', 'Dozing'}:
                    if engine not in off_engines:
                        record('pause_screen_off', engine=engine)
                    off_engines.add(engine)
                paused_at = datetime.fromisoformat(phase['at'].replace('Z', '+00:00'))
                paused_for = (datetime.now(timezone.utc) - paused_at).total_seconds()
                if paused_for > phase['observeScreenOffForSeconds'] + 5 and engine not in woke_engines:
                    if engine not in off_engines:
                        raise RuntimeError(f'Screen never powered down after {engine} paused')
                    adb('shell', 'input', 'keyevent', 'KEYCODE_WAKEUP')
                    adb('shell', 'input', 'keyevent', 'KEYCODE_MENU')
                    woke_engines.add(engine)
                    record('woke_for_next_stage', engine=engine)
            elif phase['event'] == 'completed':
                if off_engines != {'libvlc', 'mpv'} or any(count < 35 for count in samples.values()):
                    raise RuntimeError(f'Incomplete display evidence: off={off_engines}, samples={samples}')
                record('passed', samples=samples, pauseScreenOff=sorted(off_engines))
                return
            if (phase['event'], engine) != last_phase:
                record('phase_changed', phase=phase['event'], engine=engine)
                last_phase = (phase['event'], engine)
            time.sleep(15)
        raise TimeoutError('Acceptance did not finish within 40 minutes')
    finally:
        adb('shell', 'am', 'force-stop', args.package, check=False)
        for namespace, name, value in [
            ('system', 'screen_off_timeout', original['timeout']),
            ('global', 'stay_on_while_plugged_in', original['stay_on']),
        ]:
            action = ['delete', namespace, name] if value == 'null' else ['put', namespace, name, value]
            adb('shell', 'settings', *action, check=False)
        record('settings_restored', **original)


if __name__ == '__main__':
    main()
