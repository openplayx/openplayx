#!/usr/bin/env python3
"""Sample iPhone LCD brightness and lock state through read-only diagnostics.

pymobiledevice3 is an optional test dependency. The full IORegistry response
is kept only in memory; evidence retains no panel serial or registry dump.
"""
import argparse
from datetime import datetime, timezone
import json
from pathlib import Path
import subprocess
import tempfile


def run(args):
    return subprocess.run(args, text=True, capture_output=True, check=True, timeout=60)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--device', required=True)
    parser.add_argument('--directory', required=True, type=Path)
    parser.add_argument('--package', default='com.openplayx.app')
    parser.add_argument('--cli-json', default='["pymobiledevice3"]', help='JSON argv prefix, e.g. ["uvx","pymobiledevice3"]')
    args = parser.parse_args()
    cli = json.loads(args.cli_json)
    if not isinstance(cli, list) or not cli or any(not isinstance(arg, str) for arg in cli):
        parser.error('--cli-json must be a nonempty JSON array of strings')
    args.directory.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(prefix='awake-ios-power-') as temporary:
        report = Path(temporary) / 'report.jsonl'
        run(['xcrun', 'devicectl', 'device', 'copy', 'from', '--device', args.device,
             '--source', 'Documents/screen_awake_acceptance.jsonl', '--destination', str(report),
             '--domain-type', 'appDataContainer', '--domain-identifier', args.package])
        app = [json.loads(line) for line in report.read_text().splitlines() if line.strip()]
        phase = next(e for e in reversed(app) if e['event'] in ('playing_started', 'paused'))
        framebuffer = json.loads(run(cli + ['diagnostics', 'ioregistry', '--udid', args.device,
                                           '--ioclass', 'IOMobileFramebuffer']).stdout)
        brightness = framebuffer['IOMFBBrightnessLevel']
        if not isinstance(brightness, (int, float)):
            raise ValueError('Display driver did not return a numeric brightness')
        lock_file = Path(temporary) / 'lock.json'
        run(['xcrun', 'devicectl', 'device', 'info', 'lockState', '--device', args.device,
             '--json-output', str(lock_file)])
        locked = json.loads(lock_file.read_text())['result']['passcodeRequired']
        sample = {
            'at': datetime.now(timezone.utc).isoformat(), 'engine': phase['engine'],
            'phase': 'playing' if phase['event'] == 'playing_started' else 'paused',
            'brightness': brightness, 'locked': locked,
            'source': 'diagnostics_ioregistry', 'ioClass': framebuffer.get('IOClass'),
        }
        with (args.directory / 'framebuffer-samples.jsonl').open('a') as output:
            output.write(json.dumps(sample) + '\n')
        (args.directory / 'app-report.jsonl').write_text(report.read_text())
        print(json.dumps(sample))


if __name__ == '__main__':
    main()
