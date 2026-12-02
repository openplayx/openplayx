# CI quality gate

CI enforces at least 87.5% Dart line coverage, at least 85.2% overall
SonarCloud coverage on main, and waits for the SonarCloud quality gate.
The Sonar gate continues to require 80% coverage on new code.
All Dart libraries are imported during the coverage run so untested files
cannot disappear from the denominator. Reports are retained as CI artifacts.
The configured analytics lifecycle runs separately with a fixture token and a
mocked SDK transport; its LCOV is merged with the default debug test run.
Theme compiler LCOV and native Go coverage are uploaded alongside Dart LCOV.
Generated Flutter plugin registrants and test suites are classified separately
from production code.
Build output directories, including checked-in Gradle problem reports under
`android/build/`, are generated artifacts and are excluded from source analysis.

## Scoped security rule exceptions

The following protocol and fixture choices are intentional. Each exception in
`sonar-project.properties` applies to one rule in one file, rather than
disabling security analysis for a directory or language.

- `dart:S2245` in `artwork_loading_performance_test.dart`: `Random(id)` generates
  reproducible synthetic poster pixels for performance comparisons. It never
  generates credentials, identifiers or cryptographic material. Replacing it
  with secure randomness would make the fixture nondeterministic.
- `python:S5332` in `tool/source_services/bootstrap.py`: this helper initializes
  disposable Jellyfin, Plex and Emby Compose fixtures, which expose HTTP ports
  without TLS. Its credentials are test-only; it must only be run against the
  disposable test services on a trusted development network. This exception
  does not apply to application networking or production account services.
- `xml:S5332` in `AndroidManifest.xml`: Android must permit user-configured HTTP
  media sources such as LAN NAS, Jellyfin and WebDAV servers without TLS.
  Their hostnames and addresses are supplied by users at runtime, so a static
  domain allowlist would break this supported use. Account and platform API
  defaults remain HTTPS. Users choosing HTTP sources accept plaintext
  transport on their network; changing that product policy requires a
  separate compatibility decision.
- `javascript:S1523` in `tool/web_playback_l10n_test.mjs`: the test reads a
  fixed repository-owned Dart asset through a literal relative URL, compiles
  the shipped script to check its syntax, and executes only its locale/DOM
  initialization against test globals. No command-line, network or user
  input supplies executable code. Node VM is used to supply browser-like
  globals, not as a security boundary for untrusted code. This exception
  does not apply to application code or other scripts.

Coverage CLI paths are resolved and checked against the checkout root before
reading or writing, including symlink targets. Regression tests cover parent
traversal, external absolute paths, symlinked directories and report files.
