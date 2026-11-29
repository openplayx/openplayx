#!/usr/bin/env python3
"""Explicit entry points; no suite, device, or live service runs by default."""
import argparse
import json
import os
from pathlib import Path
import subprocess

ROOT = Path(__file__).resolve().parent.parent


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    suites = parser.add_subparsers(dest='suite', required=True)
    for name in ['local', 'artwork-device', 'library-device', 'smb-directory',
                 'smb-fixture', 'smb-throughput']:
        suite = suites.add_parser(name)
        suite.add_argument('--dry-run', action='store_true')
        if name.endswith('-device'):
            suite.add_argument('--device', required=True)
        if name in ['library-device', 'smb-directory']:
            suite.add_argument('--defines', type=Path, required=True)
        if name == 'smb-throughput':
            suite.add_argument('--config', type=Path, required=True)
    args = parser.parse_args(argv)
    env = os.environ.copy()
    flutter = env.get('FLUTTER_BIN', 'flutter')
    if args.suite == 'local':
        command = [flutter, 'test', '--no-pub', 'test_performance/test', '--reporter', 'expanded']
    elif args.suite.endswith('-device'):
        artwork = args.suite == 'artwork-device'
        command = [flutter, 'drive', '--no-pub', '--no-dds', '--profile',
                   '--driver=test_performance/test_driver/' + ('artwork' if artwork else 'library') + '_performance.dart',
                   '--target=test_performance/test_integration/' + ('artwork_loading' if artwork else 'large_library') + '_performance_test.dart',
                   '-d', args.device]
        env['ORG_GRADLE_PROJECT_openplayxApplicationId'] = 'com.openplayx.benchmark'
    elif args.suite in ['smb-directory', 'smb-fixture']:
        name = 'library_directory_perf_test.dart' if args.suite == 'smb-directory' else 'smb_fixture_probe_test.dart'
        command = [flutter, 'test', '--no-pub', 'test_performance/tool/' + name, '--reporter', 'expanded']
    else:
        command = [env.get('DART_BIN', 'dart'), 'run',
                   'test_performance/tool/smb_progressive_benchmark.dart']
    for option in ['defines', 'config']:
        path = getattr(args, option, None)
        if path is not None:
            path = path.resolve()
            if not path.is_file():
                parser.error(f'--{option} must name an existing local file')
            command.append('--dart-define-from-file=' + str(path) if option == 'defines' else str(path))
    if args.dry_run:
        print(json.dumps({'suite': args.suite, 'cwd': str(ROOT), 'command': command,
                          'benchmark_application_id': env.get('ORG_GRADLE_PROJECT_openplayxApplicationId')}, indent=2))
        return 0
    return subprocess.run(command, cwd=ROOT, env=env).returncode


if __name__ == '__main__':
    raise SystemExit(main())
