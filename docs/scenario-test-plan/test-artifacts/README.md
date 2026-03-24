# Test Artifacts

This directory contains scenario test evidence.

## Contents

- **`PASS_*.md`** — Committed PASS reports. Permanent evidence of successful scenario runs.
- **`FAIL_*.md`** — Git-ignored FAIL reports. Transient handoff artifacts between sessions.

## Lifecycle

### PASS Reports
- Created when a full scenario run passes
- Committed to the repository as permanent evidence
- Filename: `PASS_<date>_<time>_<description>.md`

### FAIL Reports
- Created when a scenario step fails
- NOT committed (git-ignored) — ephemeral handoff to next session
- Next session reads the FAIL report, fixes the issue, re-runs the scenario
- Once the issue is resolved and scenario passes, the FAIL report is deleted
- Filename: `FAIL_<date>_<time>_<issue>.md`
