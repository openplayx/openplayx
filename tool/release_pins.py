#!/usr/bin/env python3
"""One fixed set of dependency commits for a release branch (release/vX.Y.Z).

release-pins.json records the full commit of every companion repository in
build/projects/openplayx.yaml and of build itself. On a release branch, CI checks
out these commits and the Jenkins publish job builds from them, so every main
branch can keep moving while a version is released.

    tool/release_pins.py create                 # after the version bump on the release branch
    tool/release_pins.py update package-media   # take its current main (or NAME=COMMIT)
    tool/release_pins.py check                  # file, version and every commit on the remotes
    tool/release_pins.py show build             # one commit, e.g. for BUILD_REF
    tool/release_pins.py show companion-shas    # the COMPANION_SHAS job parameter
    tool/release_pins.py outputs --branch NAME  # CI: step outputs
    tool/release_pins.py verify WORKSPACE       # CI: sibling checkouts match the file

Commits come from the remotes, never from local checkouts. main keeps the file of
the last merged release; CI and nightly builds of main do not use it.
"""
import argparse
import json
from pathlib import Path
import re
import subprocess
import sys
import tempfile

BUILD_REPOSITORY = 'https://github.com/openplayx/build.git'
PROJECT = 'projects/openplayx.yaml'
PUBLISHER = 'shared-library/vars/opxPublish.groovy'
FILE = 'release-pins.json'
SHA = re.compile(r'[0-9a-f]{40}')
VERSION = re.compile(r'(?:0|[1-9]\d*)(?:\.(?:0|[1-9]\d*)){2}')


class PinError(Exception):
    pass


def git(*args, cwd=None):
    result = subprocess.run(['git', *args], cwd=cwd, text=True, capture_output=True)
    if result.returncode:
        raise PinError(f"git {' '.join(args)}: {result.stderr.strip()}")
    return result.stdout.strip()


def app_version(root):
    match = re.search(r'^version:\s*([^+\s]+)', (root / 'pubspec.yaml').read_text(), re.M)
    if not match or not VERSION.fullmatch(match[1]):
        raise PinError('pubspec.yaml must contain a release version X.Y.Z')
    return match[1]


def remote_tip(repository, ref='refs/heads/main'):
    for line in git('ls-remote', repository, ref).splitlines():
        sha, name = line.split()
        if name == ref:
            return sha
    raise PinError(f'{repository} has no {ref}')


def fetch(repository, sha, folder):
    """Fetch one commit; fails when the remote does not have it."""
    git('init', '-q', '--bare', folder)
    git('fetch', '-q', '--depth', '1', '--filter=blob:none', repository, sha, cwd=folder)


def companions_at(build_repository, sha):
    """name -> (repository, ref), as declared by the pinned build commit."""
    with tempfile.TemporaryDirectory() as folder:
        fetch(build_repository, sha, folder)
        # Blobs are fetched on demand from the same remote.
        git('remote', 'add', 'origin', build_repository, cwd=folder)
        git('config', 'remote.origin.promisor', 'true', cwd=folder)
        project = git('show', f'{sha}:{PROJECT}', cwd=folder)
        # An older publisher would ignore the file and build the latest main.
        if FILE not in git('show', f'{sha}:{PUBLISHER}', cwd=folder):
            raise PinError(f'build {sha} does not support {FILE}; pin a newer build commit')
    block = re.search(r'^companions:\n((?:[ #].*\n|\n)+)', project + '\n', re.M)
    found = {}
    for item in re.split(r'^  - ', block[1] if block else '', flags=re.M)[1:]:
        fields = dict(re.findall(r'^\s*(name|repository|ref):\s*(\S+)\s*$', item, re.M))
        if 'name' not in fields or 'repository' not in fields:
            raise PinError(f'cannot read companions from {PROJECT} at {sha}')
        found[fields['name']] = (fields['repository'], fields.get('ref', 'refs/heads/main'))
    if not found:
        raise PinError(f'no companions in {PROJECT} at {sha}')
    return found


def load(root):
    try:
        pins = json.loads((root / FILE).read_text())
    except FileNotFoundError:
        raise PinError(f'{FILE} is missing; run tool/release_pins.py create') from None
    except ValueError as error:
        raise PinError(f'{FILE} is not valid JSON: {error}') from None
    if not isinstance(pins, dict) or set(pins) != {'version', 'build', 'companions'} \
            or not isinstance(pins['companions'], dict) or not pins['companions']:
        raise PinError(f'{FILE} must contain version, build and companions')
    for name, sha in [('build', pins['build']), *pins['companions'].items()]:
        if not isinstance(sha, str) or not SHA.fullmatch(sha):
            raise PinError(f'{FILE}: {name} is not a full commit')
    version = app_version(root)
    if pins['version'] != version:
        raise PinError(f"{FILE} is for {pins['version']}, pubspec.yaml is {version}; "
                       'run tool/release_pins.py create')
    return pins


def save(root, build, companions):
    pins = {'version': app_version(root), 'build': build,
            'companions': dict(sorted(companions.items()))}
    (root / FILE).write_text(json.dumps(pins, indent=2) + '\n')
    for name, sha in [('build', build), *pins['companions'].items()]:
        print(f'{name} {sha}')


def create(root, build_repository):
    if (root / FILE).exists():
        try:
            load(root)
        except PinError:
            pass  # left by an earlier release, or unusable
        else:
            raise PinError(f'{FILE} already pins this version; use update NAME to move one commit')
    build = remote_tip(build_repository)
    save(root, build, {name: remote_tip(*source)
                       for name, source in companions_at(build_repository, build).items()})


def update(root, build_repository, changes):
    pins = load(root)
    requested = dict(change.partition('=')[::2] for change in changes)
    for name, sha in requested.items():
        if name != 'build' and name not in pins['companions'] and 'build' not in requested:
            raise PinError(f'unknown repository {name}')
        if sha and not SHA.fullmatch(sha):
            raise PinError(f'{name}: use a full commit')
    build = pins['build']
    if 'build' in requested:
        build = requested.pop('build') or remote_tip(build_repository)
    sources = companions_at(build_repository, build)
    if unknown := set(requested) - set(sources):
        raise PinError(f"unknown repository {', '.join(sorted(unknown))}")
    companions = {}
    for name, (repository, ref) in sources.items():
        sha = requested.get(name) or (None if name in requested else pins['companions'].get(name))
        companions[name] = sha or remote_tip(repository, ref)
        if requested.get(name):
            with tempfile.TemporaryDirectory() as folder:
                fetch(repository, sha, folder)
    save(root, build, companions)


def check(root, build_repository):
    pins = load(root)
    sources = companions_at(build_repository, pins['build'])
    if set(sources) != set(pins['companions']):
        raise PinError(f"{FILE} and {PROJECT} list different repositories: "
                       f"{', '.join(sorted(set(sources) ^ set(pins['companions'])))}")
    for name, sha in pins['companions'].items():
        with tempfile.TemporaryDirectory() as folder:
            fetch(sources[name][0], sha, folder)
    print(f"{FILE}: {pins['version']}, {len(sources) + 1} commits found")


def outputs(root, branch):
    pins = load(root)
    if branch != f"release/v{pins['version']}":
        raise PinError(f"branch {branch} does not match version {pins['version']}")
    for name, sha in pins['companions'].items():
        print(f'{name}={sha}')


def verify(root, workspace):
    companions = load(root)['companions']
    checked = 0
    for folder in sorted(workspace.iterdir()):
        if folder.resolve() == root or not (folder / '.git').exists():
            continue
        head = git('rev-parse', 'HEAD', cwd=folder)
        if companions.get(folder.name) != head:
            raise PinError(f'{folder.name} is at {head}, {FILE} has {companions.get(folder.name)}')
        print(f'{folder.name} {head}')
        checked += 1
    if not checked:
        raise PinError(f'no dependency checkouts in {workspace}')


def main(argv=None, root=Path(__file__).resolve().parent.parent):
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument('--build-repository', default=BUILD_REPOSITORY)
    commands = parser.add_subparsers(dest='command', required=True)
    commands.add_parser('create')
    commands.add_parser('update').add_argument('changes', nargs='+', metavar='NAME[=COMMIT]')
    commands.add_parser('check')
    commands.add_parser('show').add_argument('name')
    commands.add_parser('outputs').add_argument('--branch', required=True)
    commands.add_parser('verify').add_argument('workspace', type=Path)
    args = parser.parse_args(argv)
    try:
        if args.command == 'create':
            create(root, args.build_repository)
        elif args.command == 'update':
            update(root, args.build_repository, args.changes)
        elif args.command == 'check':
            check(root, args.build_repository)
        elif args.command == 'outputs':
            outputs(root, args.branch)
        elif args.command == 'verify':
            verify(root, args.workspace)
        else:
            pins = load(root)
            shas = {**pins['companions'], 'build': pins['build'],
                    'companion-shas': ','.join(f'{k}={v}' for k, v in pins['companions'].items())}
            if args.name not in shas:
                raise PinError(f'unknown repository {args.name}')
            print(shas[args.name])
    except PinError as error:
        print(f'release_pins: {error}', file=sys.stderr)
        return 1
    return 0


if __name__ == '__main__':
    sys.exit(main())
