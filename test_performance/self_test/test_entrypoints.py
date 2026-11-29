"""Offline checks for opt-in boundaries; never launch Flutter or a device."""
import contextlib
import importlib.util
import io
import json
from pathlib import Path
import re
import subprocess
import tempfile
import unittest
from unittest.mock import patch

ROOT = Path(__file__).resolve().parents[2]


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


perf = load('performance_runner', ROOT / 'test_performance/run.py')
integration = load('integration_runner', ROOT / 'test_integration/run.py')


class Entrypoints(unittest.TestCase):
    def test_no_suite_or_device_is_selected_implicitly(self):
        for module, args in [(perf, []), (perf, ['artwork-device']),
                             (integration, []), (integration, ['device', 'playback_test.dart'])]:
            with self.subTest(args=args), patch.object(module.subprocess, 'run') as run:
                with contextlib.redirect_stderr(io.StringIO()), self.assertRaises(SystemExit) as error:
                    module.main(args)
                self.assertEqual(error.exception.code, 2)
                run.assert_not_called()

    def test_performance_local_is_separate_and_propagates_failures(self):
        with patch.object(perf.subprocess, 'run', return_value=subprocess.CompletedProcess([], 9)) as run:
            self.assertEqual(perf.main(['local']), 9)
            command = run.call_args.args[0]
            self.assertIn('test_performance/test', command)
            self.assertNotIn('test', command[2:])

    def test_device_performance_plan_never_connects_on_dry_run(self):
        output = io.StringIO()
        with patch.object(perf.subprocess, 'run') as run, contextlib.redirect_stdout(output):
            self.assertEqual(perf.main(['artwork-device', '--device', 'explicit-device', '--dry-run']), 0)
        data = json.loads(output.getvalue())
        self.assertIn('--target=test_performance/test_integration/artwork_loading_performance_test.dart', data['command'])
        self.assertEqual(data['benchmark_application_id'], 'com.openplayx.benchmark')
        run.assert_not_called()

    def test_native_adapter_exists_only_during_explicit_run_and_cleans_failure(self):
        with tempfile.TemporaryDirectory() as temporary:
            root = Path(temporary).resolve()
            source = root / 'test_integration/sample_test.dart'
            source.parent.mkdir()
            source.write_text('void main() {}')
            def invoke(command, **kwargs):
                wrapper = root / 'integration_test/sample_test.dart'
                self.assertTrue(wrapper.is_file())
                self.assertIn("../test_integration/sample_test.dart", wrapper.read_text())
                self.assertIn('integration_test/sample_test.dart', command)
                self.assertIn('--coverage', command)
                return subprocess.CompletedProcess(command, 7)
            with patch.object(integration, 'ROOT', root), patch.object(integration.subprocess, 'run', side_effect=invoke):
                self.assertEqual(integration.main(['device', '--device', 'macos', 'sample_test.dart', '--', '--coverage']), 7)
            self.assertFalse((root / 'integration_test').exists())

    def test_existing_directory_is_never_overwritten(self):
        with tempfile.TemporaryDirectory() as temporary:
            root = Path(temporary).resolve()
            directory = root / 'integration_test'
            directory.mkdir()
            kept = directory / 'keep.dart'
            kept.write_text('keep')
            with self.assertRaises(FileExistsError):
                with integration.native_wrappers(root, []):
                    self.fail('must refuse existing files')
            self.assertEqual(kept.read_text(), 'keep')

    def test_drive_keeps_the_real_multiwindow_entry_point(self):
        output = io.StringIO()
        with contextlib.redirect_stdout(output):
            integration.main(['drive', '--device', 'macos', 'player_window_test.dart', '--dry-run'])
        data = json.loads(output.getvalue())
        self.assertIn('--target=test_integration/player_window_test.dart', data['command'])
        self.assertFalse(data['temporary_flutter_adapter'])

    def test_default_sources_cannot_import_performance_tests(self):
        for directory in ['lib', 'test', 'test_integration', 'tool']:
            for path in (ROOT / directory).rglob('*.dart'):
                for ref in re.findall(r"^(?:import|export|part)\s+['\"]([^'\"]+)", path.read_text(), re.M):
                    if ':' not in ref:
                        target = (path.parent / ref).resolve()
                        self.assertFalse(target.is_relative_to(ROOT / 'test_performance'), str(path))

    def test_all_relative_dart_imports_resolve_after_moving(self):
        for directory in ['test_performance', 'test_integration']:
            for path in (ROOT / directory).rglob('*.dart'):
                for ref in re.findall(r"^(?:import|export|part)\s+['\"]([^'\"]+)", path.read_text(), re.M):
                    if ':' not in ref:
                        self.assertTrue((path.parent / ref).resolve().is_file(), f'{path}: {ref}')


if __name__ == '__main__':
    unittest.main()
