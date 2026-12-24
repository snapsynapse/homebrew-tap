# Harnessie 1.6.0 Homebrew verification

Tested December 23, 2026 (America/Denver) against the local candidate based on `d4c2054`. The installed formula matched candidate Git blob `a19bf7d2372858d5959418fe85884b3d9fe2fc2c` byte for byte.

The [PyPI source archive](https://files.pythonhosted.org/packages/8c/50/7a3f0ce36688e8944802091d2fd9b029e0137149c349a43539e95db258e7/harnessie-1.6.0.tar.gz) had SHA-256 `3ff8d7035520b0fd26ebb7a65d260a52666adde17c187fec728db4d61dea3ede`. A separate download matched PyPI metadata and the Homebrew cache. Homebrew verified all six unchanged resource pins.

## Installation and isolation

The initial source build passed the formula test and strict audit. Its virtual environment inherited host Python packages, and pip reported that the host wheel 0.48.0 lacked packaging. The final formula sets `system_site_packages: false`. A source reinstall in the test prefix passed the following checks.

| Check | Observed result |
|---|---|
| Formula style and strict audit | Zero style offenses and successful strict audit. |
| Formula test and installed CLI | Scaffold created, guided initialization reported readiness, and ownership returned allowed with schema version 1. |
| Dependency consistency | The brewed Python ran pip check against the keg interpreter and found no broken requirements. |
| Installed distributions | Only Harnessie 1.6.0, attrs 26.1.0, jsonschema 4.26.0, jsonschema-specifications 2025.9.1, PyYAML 6.0.3, referencing 0.37.0 and rpds-py 2026.9.1 were visible. All resolved inside the keg. |
| Directory comparison | The same grep check failed on the original file and passed on the changed file. The CLI exited 0 and produced Markdown and JSON receipts. The JSON recorded both outcomes. |

The nonstandard test prefix used copied Homebrew dependencies on arm64 macOS 26.7.5 with Homebrew 7.0.21-193-g1a1f9ff, Python 3.13.18, Rust 1.100.1 and libyaml 0.2.7. Homebrew classified this as Tier 3. The default prefix retained Harnessie 1.5.1. An in-place upgrade from 1.5.1 and installation from a published tap revision remain untested.
