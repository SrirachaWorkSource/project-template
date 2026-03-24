# AI-Assisted Test Plan

**Master orchestration document for all AI-executable test suites.**

This is the single entry point for humans or AI agents to kick off testing.
It organizes the individual test plans into a coherent workflow with clear
triggers, dependencies, and execution order.

---

## Quick Reference: Which Tests Do I Run?

<!-- CUSTOMIZE: Fill in with your project's test suites and triggers -->

| What Changed?                        | Run These                                | Time    | External Deps? |
| ------------------------------------ | ---------------------------------------- | ------- | -------------- |
| **Any code change**                  | [Unit Tests](#1-unit-tests-always)       | ~{N}s   | No             |
| **Core files** (business logic, data pipelines, integrations) | [Unit Tests](#1-unit-tests-always) + [Core Scenario](#2-core-change-scenario-test) | ~{N} min | {Yes/No} |
| **API/Integration changes**          | [Unit Tests](#1-unit-tests-always) + [Integration Tests](#3-integration-tests) | ~{N} min | **Yes** |
| **Build/deploy changes**             | [Unit Tests](#1-unit-tests-always) + [Build Smoke](#4-build-smoke-tests) | ~{N} min | No |
| **Config/schema changes**            | [Unit Tests](#1-unit-tests-always) + [Migration Tests](#5-migration-tests) | ~{N} min | No |
| **Pre-release / merge to main**      | [All of the above](#full-suite-pre-release) | ~{N} min | **Yes** |
| **New external integration added**   | All above + [extend Core Scenario](#extending-tests-for-new-features) | ~{N} min | **Yes** |

---

## For Humans: One-Command Kick-Off

### Run everything automated (no external dependencies)

```bash
cd /path/to/project

# 1. Unit tests (fast, mocked)
{UNIT_TEST_COMMAND}

# 2. Build smoke tests
{BUILD_SMOKE_COMMAND}

# 3. Lint / static analysis
{LINT_COMMAND}
```

### Run core scenario (requires external services)

```bash
# Ensure credentials / services are available
{CREDENTIAL_SETUP_COMMANDS}

# Then hand to an AI agent with this prompt:
# "Run the core change scenario test per docs/scenario-test-plan/SCENARIO_TEST_PROMPT.md"
```

### Run full suite pre-release

```bash
# Automated portion
{FULL_AUTOMATED_SUITE_COMMAND}

# Then dispatch AI agent for core scenario (see above)
```

---

## For AI Agents: Dispatch Instructions

When you are an AI agent asked to "run tests" or "validate changes," follow this
decision tree:

```
Start
  │
  ├─ What files changed?
  │    │
  │    ├─ {core_path}/**  ────────────► Run §1 + §2 (Unit + Core Scenario)
  │    ├─ {api_path}/**  ─────────────► Run §1 + §3 (Unit + Integration)
  │    ├─ {build_path}/**  ───────────► Run §1 + §4 (Unit + Build Smoke)
  │    ├─ {config_path}/**  ──────────► Run §1 + §5 (Unit + Migration)
  │    ├─ tests/**  ──────────────────► Run §1
  │    ├─ docs/** only  ──────────────► No tests required
  │    └─ Unknown / multiple  ────────► Run §1, then decide §2-§5 by scope
  │
  └─ Is this a pre-release?
       └─ YES → Run all suites
```

---

## 1. Unit Tests (Always)

**When**: After every code change, no exceptions.

**Command**:
```bash
{UNIT_TEST_COMMAND}
```

**Pass criteria**: All tests pass. If pre-existing failures exist in unrelated
areas, note them in the work log but don't fix (avoid scope creep).

**Fail action**: Fix any failures in code you touched. If all failures are
pre-existing and unrelated, proceed with caution.

---

## 2. Core Change Scenario Test

**When**: Any change to core business logic, data pipelines, integrations,
config loading, parsing, or rendering.

**Prompt**: `docs/scenario-test-plan/SCENARIO_TEST_PROMPT.md`
**Quick checklist**: `docs/scenario-test-plan/SCENARIO_RUN_CARD.md`

**Pass criteria**: All scenario steps pass. PASS report committed to
`docs/scenario-test-plan/test-artifacts/`.

**Fail action**: Stop at first failure. Write FAIL report. Fix and re-run.

### Sub-Agent Execution Pattern

For complex scenario runs:

1. **Overseer** reads the full scenario prompt and decomposes into packets
2. **Workers** execute individual packets (numbered step groups)
3. **Overseer** validates outputs against acceptance criteria after each packet
4. **If a packet fails**: fix, re-dispatch that packet only
5. **Gate**: ALL packets must PASS before writing the PASS report
6. **Never**: Accept a single worker's self-assessment as final — overseer verifies

**Sub-agent dispatch contract** (include in every worker prompt):
```
You MUST run terminal commands and include exact command outputs.
You MUST verify CWD before every numbered step.
You MUST stop at first failure and report back immediately.
```

---

## 3. Integration Tests

<!-- CUSTOMIZE: Your integration test details -->

**When**: Changes to external service integrations, API clients, or data exchange.

**Command**:
```bash
{INTEGRATION_TEST_COMMAND}
```

**Requirements**: External services must be available (credentials, test servers, etc.)

---

## 4. Build Smoke Tests

<!-- CUSTOMIZE: Your build verification -->

**When**: Changes to build configuration, CI/CD, packaging, or install scripts.

**Command**:
```bash
{BUILD_SMOKE_COMMAND}
```

---

## 5. Migration Tests

<!-- CUSTOMIZE: Schema/config migration tests -->

**When**: Changes to config schemas, data formats, or migration logic.

**Command**:
```bash
{MIGRATION_TEST_COMMAND}
```

**Key checks**:
- Old configs still work with new code
- Migration is idempotent (running twice is safe)
- User customizations are preserved

---

## Full Suite Pre-Release

Run ALL of the above before merging to main or releasing:

```bash
# 1. Unit tests
{UNIT_TEST_COMMAND}

# 2. Build smoke
{BUILD_SMOKE_COMMAND}

# 3. Integration tests (if applicable)
{INTEGRATION_TEST_COMMAND}

# 4. Core scenario (via AI agent)
# "Run the core change scenario test per docs/scenario-test-plan/SCENARIO_TEST_PROMPT.md"

echo "=== ALL TESTS PASSED ==="
```

---

## Extending Tests for New Features

When adding a new external integration or major feature:

1. **Add unit tests** covering the new code paths
2. **Add a scenario step** to `SCENARIO_TEST_PROMPT.md` that exercises the
   feature end-to-end
3. **Update the run card** with checkboxes for the new step
4. **Update this test plan** — add the new trigger to the quick-reference table
5. **Run the full suite** to verify the new step integrates correctly

The test plan must **grow with the codebase**. Untested code paths are a liability.

---

## Post-Scenario Commit Flow

After a scenario run passes:

1. Write PASS report to `docs/scenario-test-plan/test-artifacts/PASS_<date>_<time>_<name>.md`
2. Commit PASS report
3. Apply test-evidence tag: `git tag scenario-pass/YYYYMMDD-HHMM`
4. If a FAIL report existed for this issue, **delete it** — it's now resolved
5. Push: `git push origin master --tags`

If the scenario fails:
1. Write FAIL report to `docs/scenario-test-plan/test-artifacts/FAIL_<date>_<time>_<issue>.md`
2. Do NOT commit FAIL reports (they're git-ignored)
3. Fix the issue
4. Re-run the full scenario
5. Only after PASS → follow the PASS flow above
