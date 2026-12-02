"""Regression tests for coverage reporting and checkout path confinement."""
import contextlib
import importlib.util
import io
import json
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch

spec = importlib.util.spec_from_file_location("coverage_helper", Path(__file__).with_name("coverage.py"))
coverage = importlib.util.module_from_spec(spec)
spec.loader.exec_module(coverage)


class CoverageTest(unittest.TestCase):
    def setUp(self):
        self.temporary = tempfile.TemporaryDirectory()
        self.addCleanup(self.temporary.cleanup)
        self.root = Path(self.temporary.name).resolve()
        self.checkout = self.root / "app"
        self.checkout.mkdir()
        self.patch = patch.object(coverage, "PROJECT_ROOT", self.checkout)
        self.patch.start()
        self.addCleanup(self.patch.stop)

    def lcov(self, name="lcov.info", hits=(1, 0)):
        path = self.checkout / name
        path.write_text("SF:lib/example.dart\n" + "".join(
            f"DA:{i},{hit}\n" for i, hit in enumerate(hits, 1)
        ) + "end_of_record\n", encoding="utf-8")
        return path

    def test_report_enforces_threshold_and_writes_machine_readable_evidence(self):
        source = self.lcov()
        output = self.checkout / "coverage"
        with contextlib.redirect_stdout(io.StringIO()):
            self.assertEqual(coverage.report(source, output, 51), 1)
            self.assertEqual(coverage.report(source, output, 50), 0)
        report = json.loads((output / "coverage.json").read_text())
        self.assertEqual(report["lines_hit"], 1)
        self.assertEqual(report["lines_total"], 2)
        self.assertTrue(report["passed"])

    def test_merge_counts_a_line_hit_in_either_run(self):
        first = self.lcov("first.info", (1, 0))
        second = self.lcov("second.info", (0, 2))
        merged = self.checkout / "merged.info"
        coverage.merge(merged, [first, second])
        self.assertEqual(coverage.parse(merged), {"lib/example.dart": [2, 2]})

    def test_absolute_and_parent_traversal_inputs_are_rejected(self):
        external = self.root / "outside.info"
        external.write_text("private", encoding="utf-8")
        for path in [external, self.checkout / ".." / "outside.info"]:
            with self.subTest(path=path), self.assertRaises(ValueError):
                coverage.parse(path)
        with self.assertRaises(ValueError):
            coverage.merge(external, [self.lcov()])
        self.assertEqual(external.read_text(), "private")

    def test_symlinked_input_directory_and_report_file_cannot_escape(self):
        external = self.root / "outside"
        external.mkdir()
        secret = external / "coverage.json"
        secret.write_text("private", encoding="utf-8")
        link = self.checkout / "link"
        link.symlink_to(external, target_is_directory=True)
        with self.assertRaises(ValueError):
            coverage.parse(link / "coverage.json")
        source = self.lcov()
        with self.assertRaises(ValueError), contextlib.redirect_stdout(io.StringIO()):
            coverage.report(source, link, 0)
        output = self.checkout / "coverage"
        output.mkdir()
        (output / "coverage.json").symlink_to(secret)
        with self.assertRaises(ValueError), contextlib.redirect_stdout(io.StringIO()):
            coverage.report(source, output, 0)
        self.assertEqual(secret.read_text(), "private")

    def test_import_generation_rejects_external_sources_and_output(self):
        lib = self.checkout / "lib"
        lib.mkdir()
        (lib / "example.dart").write_text("void example() {}", encoding="utf-8")
        generated = self.checkout / "imports.dart"
        coverage.imports(lib, generated, "app")
        self.assertIn("package:app/example.dart", generated.read_text())
        with self.assertRaises(ValueError):
            coverage.imports(lib, self.root / "outside.dart", "app")
        (lib / "outside.dart").symlink_to(self.root / "outside.dart")
        with self.assertRaises(ValueError):
            coverage.imports(lib, generated, "app")


if __name__ == "__main__":
    unittest.main()
