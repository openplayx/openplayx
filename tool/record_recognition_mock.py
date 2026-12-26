#!/usr/bin/env python3
"""Refresh public recognition mock cases using an authorized private checkout.

Records only interface arguments/results exercised by public App tests. Private
implementation files stay outside the App checkout and are never copied here.
"""
import argparse
import json
from pathlib import Path
import shutil
import subprocess
import tempfile


def collect(directory):
    answers, aliases = {}, {}
    for path in sorted(directory.glob('records-*.jsonl')):
        for line in path.read_text().splitlines():
            key, value = json.loads(line)
            if json.loads(key)[0] == 'aliasMatch':
                variants = aliases.setdefault(key, [])
                if value not in variants:
                    variants.append(value)
            elif key in answers and answers[key] != value:
                raise ValueError(f'Conflicting public fixture: {key}')
            else:
                answers[key] = value
    answers.update(aliases)
    if not answers:
        raise ValueError('No recognition calls recorded')
    return dict(sorted(answers.items()))



def selected_tests(root, requested):
    """Only pass known repository test targets to Flutter, never CLI options."""
    available = {'test': 'test'}
    for path in (root / 'test').rglob('*_test.dart'):
        if path.is_symlink() or not path.resolve().is_relative_to(root.resolve() / 'test'):
            continue
        target = path.relative_to(root).as_posix()
        available[target] = target
        for parent in path.parents:
            if parent == root / 'test':
                break
            target = parent.relative_to(root).as_posix()
            available[target] = target
    if any(name not in available for name in requested):
        raise ValueError('Only existing repository test files or directories are allowed')
    return [available[name] for name in requested]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('tests', nargs='*', default=['test/metadata',
        'test/features/library/metadata_and_detail_extra_test.dart',
        'test/features/library/media_detail_navigation_test.dart',
        'test/data/sync/metadata_catalog_conflict_test.dart'])
    args = parser.parse_args()
    root = Path(__file__).resolve().parents[1]
    tests = selected_tests(root, args.tests)
    mock = root / 'test/support/recognition_mock'
    real = root.parent / 'package-recognition/lib/openplayx_recognition.dart'
    if not real.exists():
        parser.error('An authorized sibling package-recognition checkout is required to record cases')
    with tempfile.TemporaryDirectory(prefix='opx-recognition-record-') as folder:
        temporary = Path(folder)
        workspace = temporary / 'workspace'
        app = workspace / 'openplayx'
        app.mkdir(parents=True)
        archive = subprocess.run(['git', '-C', str(root), 'archive', 'HEAD'],
                                 check=True, capture_output=True).stdout
        subprocess.run(['tar', '-x', '-C', str(app)], input=archive, check=True)
        for name in [
            'package-libvlc', 'ffmpeg-package', 'package-media',
            'package-media-kit', 'package-media-kit-video', 'package-whisper',
            'package-sqlite3',
        ]:
            (workspace / name).symlink_to(root.parent / name, target_is_directory=True)
        dep = workspace / 'package-recognition'
        (dep / 'lib').mkdir(parents=True)
        shutil.copy2(mock / 'pubspec.yaml', dep / 'pubspec.yaml')
        shutil.copy2(mock / 'lib/mock_codec.dart', dep / 'lib/mock_codec.dart')
        # Give the temporary recording backend a distinct package identity.
        # Nothing from it is copied into the public App or mock package.
        backend = workspace / 'package-recognition-private'
        backend.mkdir()
        shutil.copytree(real.parent, backend / 'lib')
        (backend / 'pubspec.yaml').write_text(
            'name: openplayx_recognition_private\nversion: 0.1.0\n'
            'publish_to: none\nenvironment:\n  sdk: ^3.13.7\n')
        with (dep / 'pubspec.yaml').open('a') as file:
            file.write('dependencies:\n  openplayx_recognition_private:\n'
                       '    path: ../package-recognition-private\n')
        adapter = (mock / 'recording_adapter.dart.template').read_text()
        adapter = adapter.replace('__RECOGNITION_URI__',
            'package:openplayx_recognition_private/openplayx_recognition.dart')
        adapter = adapter.replace('__RECORD_DIRECTORY__', temporary.as_posix())
        (dep / 'lib/openplayx_recognition.dart').write_text(adapter)
        # Recording adds a local backend only in this disposable workspace.
        subprocess.run(['flutter', 'pub', 'get'], cwd=app, check=True)
        subprocess.run(['flutter', 'test', *tests], cwd=app, check=True)
        answers = collect(temporary)
        destination = mock / 'fixtures.json'
        existing = json.loads(destination.read_text()) if destination.exists() else {}
        for key, value in answers.items():
            if json.loads(key)[0] == 'aliasMatch':
                prior = existing.setdefault(key, [])
                prior.extend(item for item in value if item not in prior)
            else:
                existing[key] = value
        destination.write_text(json.dumps(dict(sorted(existing.items())), ensure_ascii=False, indent=2) + '\n')
        print(f'Recorded {len(answers)} public recognition cases; review fixtures.json before committing.')


if __name__ == '__main__':
    main()
