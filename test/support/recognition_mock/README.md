# Public CI recognition mock

This package is a fixture-backed test double for the private
`openplayx/package-recognition` API. It contains public interface declarations
and the inputs/results exercised by this repository's public tests. It does not
contain or implement the private parsing and matching policies.

GitHub Actions copies this package to the sibling `package-recognition` path
before `flutter pub get --enforce-lockfile`. Its name and version match the lock
file, so the production pubspec and lock file stay unchanged. Normal development,
Jenkins and release builds continue using the real private dependency.

Unknown requests fail explicitly. Tests still execute the App's orchestration,
provider callbacks, persistence and UI; public CI does not certify the private
recognition algorithm. Those policies require the private package's own tests.
Mock rule identifiers are distinct so fixture runs cannot validate production
recognition caches by accident.

To refresh cases locally with authorized private dependency access:

```sh
python3 tool/record_recognition_mock.py
# Additional public tests can be passed as positional paths.
```

The recorder uses an isolated temporary checkout. Only public test boundary
observations are saved to `fixtures.json`; private source is never copied into
the public repository. Review the fixture diff before committing.
