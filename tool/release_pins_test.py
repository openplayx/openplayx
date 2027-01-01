"""Release branches use recorded dependency commits, even after main moves."""
import contextlib
import io
import json
from pathlib import Path
import re
import subprocess
import tempfile
import unittest

import release_pins

WORKFLOW = Path(__file__).resolve().parent.parent / '.github/workflows/ci.yml'


class ReleasePinsTest(unittest.TestCase):
    def setUp(self):
        temporary = tempfile.TemporaryDirectory()
        self.addCleanup(temporary.cleanup)
        self.base = Path(temporary.name).resolve()
        self.root = self.base / 'workspace/openplayx'
        self.root.mkdir(parents=True)
        self.set_version('1.2.9+49')
        self.names = ['ffmpeg-package', 'package-media', 'test-integration']
        self.tips = {name: self.commit(name, 'first') for name in self.names}
        self.tips['build'] = self.commit_build(self.names)

    def git(self, folder, *args):
        return subprocess.run(
            ['git', '-c', 'user.name=t', '-c', 'user.email=t@example.com', '-c', 'commit.gpgsign=false', *args],
            cwd=folder, check=True, text=True, capture_output=True).stdout.strip()

    def commit(self, name, text, path='file'):
        folder = self.base / 'remotes' / name
        if not folder.exists():
            folder.mkdir(parents=True)
            self.git(folder, 'init', '-q', '-b', 'main')
        (folder / path).parent.mkdir(parents=True, exist_ok=True)
        (folder / path).write_text(text)
        self.git(folder, 'add', '.')
        self.git(folder, 'commit', '-q', '--allow-empty', '-m', 'change')
        return self.git(folder, 'rev-parse', 'HEAD')

    def commit_build(self, names, publisher='reads release-pins.json'):
        self.commit('build', publisher, release_pins.PUBLISHER)
        items = ''.join(f"  - name: {n}\n    repository: {self.base / 'remotes' / n}\n"
                        '    ref: refs/heads/main\n    targets: [x]\n' for n in names)
        return self.commit('build', f'schema_version: 1\n# note\ncompanions:\n{items}defaults:\n  x: {len(names)}{publisher}\n',
                           release_pins.PROJECT)

    def set_version(self, version):
        (self.root / 'pubspec.yaml').write_text(f'name: openplayx\nversion: {version}\n')

    def run_tool(self, *args):
        out, err = io.StringIO(), io.StringIO()
        with contextlib.redirect_stdout(out), contextlib.redirect_stderr(err):
            code = release_pins.main(['--build-repository', str(self.base / 'remotes/build'), *args], self.root)
        return code, out.getvalue(), err.getvalue()

    def pins(self):
        return json.loads((self.root / release_pins.FILE).read_text())

    def assert_fails(self, text, *args):
        code, _, err = self.run_tool(*args)
        self.assertEqual(code, 1)
        self.assertIn(text, err)

    def test_pins_stay_when_every_main_moves(self):
        self.assertEqual(self.run_tool('create')[0], 0)
        expected = {'version': '1.2.9', 'build': self.tips['build'],
                    'companions': {n: self.tips[n] for n in self.names}}
        self.assertEqual(self.pins(), expected)
        for name in self.names:
            self.commit(name, 'newer')
        self.commit_build([*self.names, 'package-new'])
        self.assertEqual(self.run_tool('check')[0], 0)
        self.assertEqual(self.run_tool('outputs', '--branch', 'release/v1.2.9')[1].split(),
                         [f'{n}={self.tips[n]}' for n in sorted(self.names)])
        self.assertEqual(self.run_tool('show', 'build')[1].strip(), self.tips['build'])
        self.assertEqual(self.run_tool('show', 'companion-shas')[1].strip(),
                         ','.join(f'{n}={self.tips[n]}' for n in sorted(self.names)))
        self.assert_fails('already pins this version', 'create')
        self.assertEqual(self.pins(), expected)

    def test_update_moves_only_the_named_repository(self):
        self.run_tool('create')
        fixed = self.commit('package-media', 'fix')
        self.commit('package-media', 'later')
        self.commit('ffmpeg-package', 'later')
        self.assertEqual(self.run_tool('update', f'package-media={fixed}')[0], 0)
        self.assertEqual(self.pins()['companions'], {**{n: self.tips[n] for n in self.names}, 'package-media': fixed})
        newest = self.commit('ffmpeg-package', 'newest')
        self.assertEqual(self.run_tool('update', 'ffmpeg-package')[0], 0)
        self.assertEqual(self.pins()['companions']['ffmpeg-package'], newest)
        before = self.pins()
        self.assert_fails('unknown repository', 'update', 'other')
        self.assert_fails('full commit', 'update', 'package-media=abc')
        self.assert_fails('git fetch', 'update', 'package-media=' + 'f' * 40)
        self.assertEqual(self.pins(), before)

    def test_update_build_follows_its_companion_list(self):
        self.run_tool('create')
        new = self.commit('package-new', 'first')
        build = self.commit_build(['ffmpeg-package', 'package-media', 'package-new'])
        self.commit('package-media', 'later')
        self.assertEqual(self.run_tool('update', 'build')[0], 0)
        self.assertEqual(self.pins()['build'], build)
        self.assertEqual(self.pins()['companions'],
                         {'ffmpeg-package': self.tips['ffmpeg-package'],
                          'package-media': self.tips['package-media'], 'package-new': new})

    def test_refuses_a_build_commit_that_ignores_the_file(self):
        self.commit_build(self.names, publisher='old')
        self.assert_fails('does not support', 'create')
        self.assertFalse((self.root / release_pins.FILE).exists())

    def test_next_version_replaces_the_merged_file(self):
        self.run_tool('create')
        self.set_version('1.2.10+50')
        self.assert_fails('is for 1.2.9', 'outputs', '--branch', 'release/v1.2.10')
        newer = self.commit('package-media', 'newer')
        self.assertEqual(self.run_tool('create')[0], 0)
        self.assertEqual(self.pins()['version'], '1.2.10')
        self.assertEqual(self.pins()['companions']['package-media'], newer)

    def test_refuses_missing_or_damaged_files(self):
        self.assert_fails('is missing', 'outputs', '--branch', 'release/v1.2.9')
        self.run_tool('create')
        self.assert_fails('does not match', 'outputs', '--branch', 'release/v1.2.8')
        good = self.pins()
        gone = {**good, 'companions': {**good['companions'], 'package-media': 'f' * 40}}
        (self.root / release_pins.FILE).write_text(json.dumps(gone))
        self.assert_fails('git fetch', 'check')
        for bad in [{**good, 'build': 'main'}, {**good, 'companions': {}},
                    {**good, 'companions': {'package-media': good['build'][:10]}}, [], {}]:
            with self.subTest(bad=bad):
                (self.root / release_pins.FILE).write_text(json.dumps(bad))
                self.assert_fails('release-pins.json', 'outputs', '--branch', 'release/v1.2.9')

    def test_verify_compares_checkouts(self):
        self.run_tool('create')
        workspace = self.root.parent
        self.assert_fails('no dependency checkouts', 'verify', str(workspace))
        for name in ['ffmpeg-package', 'package-media']:
            self.git(workspace, 'clone', '-q', str(self.base / 'remotes' / name), name)
        (workspace / 'package-recognition').mkdir()
        self.assertEqual(self.run_tool('verify', str(workspace))[0], 0)
        self.commit('package-media', 'newer')
        self.git(workspace / 'package-media', 'pull', '-q')
        self.assert_fails('package-media is at', 'verify', str(workspace))


class WorkflowTest(unittest.TestCase):
    def test_every_dependency_checkout_uses_its_pin_only_on_release_branches(self):
        steps = re.split(r'^      - name: ', WORKFLOW.read_text(), flags=re.M)[1:]
        names = [step.splitlines()[0] for step in steps]
        dependencies = [s for s in steps if 'uses: actions/checkout@' in s and 'repository:' in s]
        self.assertEqual(len(dependencies), 7)
        for step in dependencies:
            path = re.search(r'^          path: (\S+)$', step, re.M)[1]
            self.assertIn(f'          ref: ${{{{ steps.pins.outputs.{path} }}}}\n', step)
        read = names.index('Read release dependency commits')
        verify = names.index('Check release dependency commits')
        checkouts = [i for i, s in enumerate(steps) if s in dependencies]
        self.assertTrue(read < min(checkouts) and max(checkouts) < verify)
        for index in (read, verify):
            self.assertIn("        if: startsWith(github.ref, 'refs/heads/release/v')\n", steps[index])


if __name__ == '__main__':
    unittest.main()
