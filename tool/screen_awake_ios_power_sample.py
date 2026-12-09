#!/usr/bin/env python3
"""Sample iPhone LCD brightness and lock state through read-only diagnostics.

pymobiledevice3 is an optional test dependency. The full IORegistry response
is kept only in memory; evidence retains no panel serial or registry dump.
"""
import argparse
from datetime import datetime, timezone
import json
from pathlib import Path
import re
import subprocess
import tempfile

_IDENTIFIER_RE = re.compile(r'^[A-Za-z0-9][A-Za-z0-9._-]{0,127}$')
_ALLOWED_CLIS = {
    ('pymobiledevice3',): ('pymobiledevice3',),
    ('uvx', 'pymobiledevice3'): ('uvx', 'pymobiledevice3'),
    ('python3', '-m', 'pymobiledevice3'): ('python3', '-m', 'pymobiledevice3'),
}


def validate_identifier(value, label):
    if not isinstance(value, str):
        raise ValueError(f'{label} must be a string')
    match = _IDENTIFIER_RE.fullmatch(value)
    if match is None:
        raise ValueError(f'{label} contains unsupported characters: {value!r}')
    return match.group(0)


def validate_cli(cli_json):
    cli = json.loads(cli_json)
    if not isinstance(cli, list) or not cli or any(not isinstance(arg, str) for arg in cli):
        raise ValueError('--cli-json must be a nonempty JSON array of strings')
    key = tuple(cli)
    if key not in _ALLOWED_CLIS:
        raise ValueError(f'Unsupported --cli-json command prefix: {cli!r}')
    return list(_ALLOWED_CLIS[key])


def run(args):
    return subprocess.run(args, text=True, capture_output=True, check=True, timeout=60)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--device', required=True)
    parser.add_argument('--directory', required=True, type=Path)
    parser.add_argument('--package', default='com.openplayx.client')
    parser.add_argument('--cli-json', default='["pymobiledevice3"]', help='JSON argv prefix, e.g. ["uvx","pymobiledevice3"]')
    args = parser.parse_args()
    try:
        device = validate_identifier(args.device, '--device')
        package = validate_identifier(args.package, '--package')
        cli = validate_cli(args.cli_json)
    except (ValueError, json.JSONDecodeError) as exc:
        parser.error(str(exc))
    args.directory.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(prefix='awake-ios-power-') as temporary:
        report = Path(temporary) / 'report.jsonl'
        run(['xcrun', 'devicectl', 'device', 'copy', 'from', '--device', device,
             '--source', 'Documents/screen_awake_acceptance.jsonl', '--destination', str(report),
             '--domain-type', 'appDataContainer', '--domain-identifier', package])
        app = [json.loads(line) for line in report.read_text().splitlines() if line.strip()]
        phase = next(e for e in reversed(app) if e['event'] in ('playing_started', 'paused'))
        framebuffer = json.loads(run([*cli, 'diagnostics', 'ioregistry', '--udid', device,
                                      '--ioclass', 'IOMobileFramebuffer']).stdout)
        brightness = framebuffer['IOMFBBrightnessLevel']
        if not isinstance(brightness, (int, float)):
            raise ValueError('Display driver did not return a numeric brightness')
        lock_file = Path(temporary) / 'lock.json'
        run(['xcrun', 'devicectl', 'device', 'info', 'lockState', '--device', device,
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
