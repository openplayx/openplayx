"""Validate signing arguments before staging files or executing the SDK."""
import contextlib
import io
from pathlib import Path
import sys
import tempfile
import unittest
from unittest.mock import patch

import build_tizen


class SigningArgumentsTest(unittest.TestCase):
    def rejected(self, *arguments):
        with patch.object(sys, 'argv', ['build_tizen.py', *arguments]), \
                patch.object(build_tizen.subprocess, 'run') as run, \
                contextlib.redirect_stderr(io.StringIO()), \
                self.assertRaises(SystemExit) as error:
            build_tizen.main()
        self.assertEqual(error.exception.code, 2)
        run.assert_not_called()

    def test_profile_cannot_inject_flags_or_control_characters(self):
        for profile in ['--help', 'name\n-s other', 'name;touch file', 'name$(whoami)', 'x' * 129]:
            with self.subTest(profile=profile):
                self.rejected('--profile', profile)

    def test_executable_must_be_the_sdk_entry_point(self):
        self.rejected('--profile', 'OpenPlayXTV', '--cli', '/bin/sh')

    def test_prepare_only_cannot_sign(self):
        self.rejected('--prepare-only', '--profile', 'OpenPlayXTV')

    def test_valid_profile_is_passed_as_one_argument_to_resolved_cli(self):
        with tempfile.TemporaryDirectory() as directory:
            cli = Path(directory) / 'tizen'
            cli.write_text('#!/bin/sh\nexit 0\n', encoding='utf-8')
            cli.chmod(0o700)
            output = Path(directory) / 'output'
            with patch.object(sys, 'argv', ['build_tizen.py', '--profile', 'OpenPlayX TV', '--cli', str(cli), '--output', str(output)]), \
                    patch.object(build_tizen.subprocess, 'run', side_effect=lambda command, **kwargs: (Path(command[-1]) / 'signed.wgt').write_bytes(b'signed')) as run, \
                    contextlib.redirect_stdout(io.StringIO()):
                build_tizen.main()
            command = run.call_args.args[0]
            self.assertEqual(command[0], str(cli.absolute()))
            self.assertEqual(command[command.index('-s') + 1], 'OpenPlayX TV')
            self.assertTrue(run.call_args.kwargs['check'])
            self.assertNotIn('shell', run.call_args.kwargs)
            self.assertTrue((output / 'OpenPlayX-tizen-unsigned.zip').is_file())


if __name__ == '__main__':
    unittest.main()
