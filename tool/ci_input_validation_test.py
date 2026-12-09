import tempfile
from pathlib import Path
import unittest

from record_recognition_mock import selected_tests
from screen_awake_ios_power_sample import validate_cli, validate_identifier
from screen_awake_review import report_output


class RecordingTargetsTest(unittest.TestCase):
    def test_accepts_only_existing_repository_targets(self):
        with tempfile.TemporaryDirectory() as folder:
            root = Path(folder)
            tests = root / 'test' / 'metadata'
            tests.mkdir(parents=True)
            (tests / 'recognition_test.dart').touch()
            accepted = ['test', 'test/metadata', 'test/metadata/recognition_test.dart']
            self.assertEqual(selected_tests(root, accepted), accepted)
            for target in ['--update-goldens', '--reporter=json', '../other',
                           '/tmp/test.dart', 'test/metadata/missing_test.dart']:
                with self.subTest(target=target), self.assertRaises(ValueError):
                    selected_tests(root, [target])
            outside = root / 'outside_test.dart'
            outside.touch()
            (tests / 'escape_test.dart').symlink_to(outside)
            with self.assertRaises(ValueError):
                selected_tests(root, ['test/metadata/escape_test.dart'])


class ReportOutputTest(unittest.TestCase):
    def test_keeps_reports_under_evidence_and_rejects_symlink_escape(self):
        with tempfile.TemporaryDirectory() as folder:
            root = Path(folder)
            evidence = root / 'evidence'
            evidence.mkdir()
            output = evidence / 'reports' / 'result.json'
            self.assertEqual(report_output(evidence, output), output.resolve())
            for output in [root / 'result.json', evidence / '..' / 'result.json']:
                with self.subTest(output=output), self.assertRaises(ValueError):
                    report_output(evidence, output)
            outside = root / 'outside'
            outside.mkdir()
            (evidence / 'link').symlink_to(outside, target_is_directory=True)
            with self.assertRaises(ValueError):
                report_output(evidence, evidence / 'link' / 'result.json')
            existing = evidence / 'result.json'
            existing.symlink_to(outside / 'existing.json')
            with self.assertRaises(ValueError):
                report_output(evidence, existing)


class PowerSampleInputValidationTest(unittest.TestCase):
    def test_validates_device_and_package_identifiers(self):
        self.assertEqual(
            validate_identifier('00008020-001234567890002E', '--device'),
            '00008020-001234567890002E',
        )
        self.assertEqual(
            validate_identifier('com.openplayx.client', '--package'),
            'com.openplayx.client',
        )
        for bad in ['', '--help', '-d', 'device;id', 'a b', '../etc']:
            with self.subTest(bad=bad), self.assertRaises(ValueError):
                validate_identifier(bad, '--device')

    def test_allows_only_known_pymobiledevice3_cli_prefixes(self):
        self.assertEqual(validate_cli('["pymobiledevice3"]'), ['pymobiledevice3'])
        self.assertEqual(
            validate_cli('["uvx", "pymobiledevice3"]'),
            ['uvx', 'pymobiledevice3'],
        )
        for bad in ['[]', '["sh", "-c", "id"]', '["uvx", "--help"]', '["pymobiledevice3", "--bad"]']:
            with self.subTest(bad=bad), self.assertRaises(ValueError):
                validate_cli(bad)


if __name__ == '__main__':
    unittest.main()
