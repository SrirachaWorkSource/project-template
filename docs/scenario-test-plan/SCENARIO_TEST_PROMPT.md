# Core Change Scenario Test Prompt

## Mission

End-to-end validation of core workflows after any change to business logic,
data pipelines, integrations, config loading, parsing, rendering, or
migration logic.

This scenario exercises the full user workflow from setup through teardown,
validating that real operations produce correct, complete results.

---

## Non-Negotiable Rules

1. **Use only realistic user workflows** — no hidden shortcuts or internal-only APIs
2. **Do not skip verification steps** — every step has expected outcomes that must be checked
3. **Treat anomalies as failures** — unexpected warnings, missing data, or format changes are failures
4. **Capture evidence as you go** — IDs, commands, outputs, diffs
5. **Fail fast** — stop at the first numbered step failure
6. **Clean up after yourself** — delete test data, temp projects, created items

---

## Preflight Requirements

Before starting the scenario:

- [ ] Required credentials / services are available
- [ ] CLI / entry points are functional (`{SMOKE_TEST_COMMAND}`)
- [ ] Test runner works (`{TEST_COMMAND}`)
- [ ] Unique temp project/directory name: `scenario-<YYYYMMDD>-<HHMM>-<tag>`
- [ ] Temp directory in `.tmp/` (git-ignored, keeps workspace tidy)
- [ ] Track all created test data in `CREATED_TEST_DATA` list

### CWD Discipline (Mandatory)

Sub-agents and automated tools frequently drift to wrong directories. This causes
silent failures or operations against wrong data.

**Before every numbered step:**
1. Run `pwd` and verify you are in the expected directory
2. If wrong, `cd <expected-dir>` and `pwd` again before running any commands
3. A step executed from the wrong CWD is invalid — it must be re-run from the correct location

---

## Scenario Steps

<!-- CUSTOMIZE: Replace these template steps with your project's actual end-to-end scenario.
     Each step should:
     - Test a specific, atomic piece of functionality
     - Have clear expected outcomes
     - Be independently verifiable
     - Build on previous steps where necessary
-->

### Step 1: Environment Setup

**Expected CWD**: `{repo-root}/.tmp/`

- [ ] Create temp project/directory: `mkdir -p .tmp && cd .tmp`
- [ ] Initialize test environment: `{INIT_COMMAND}`
- [ ] Verify setup completed successfully
- [ ] Record project path in cleanup tracker

**Failure gate**: If init fails, STOP. No further steps are valid.

### Step 2: Core Read Operation

**Expected CWD**: `{repo-root}/.tmp/{PROJECT_NAME}`

- [ ] Verify CWD
- [ ] Execute core read: `{READ_COMMAND}`
- [ ] Verify output is complete (no truncation, corruption)
- [ ] Verify data structure is correct
- [ ] Record baseline state for comparison

**Failure gate**: If read fails or produces corrupted data, STOP.

### Step 3: Targeted Write + Verification

**Expected CWD**: `{repo-root}/.tmp/{PROJECT_NAME}`

- [ ] Make a targeted, deterministic edit to test data
- [ ] Stage a canary value in a separate record (should survive unaffected)
- [ ] Execute targeted write: `{WRITE_COMMAND}`
- [ ] Verify only intended data changed
- [ ] Verify canary value is preserved
- [ ] Verify ordering/position is maintained

**Failure gate**: If write corrupts data or affects canary, STOP.

### Step 4: Full Write + Verification

**Expected CWD**: `{repo-root}/.tmp/{PROJECT_NAME}`

- [ ] Execute full write: `{FULL_WRITE_COMMAND}`
- [ ] Verify all data processed correctly
- [ ] Verify no unexpected changes to unedited items

### Step 5: Edge Case Verification

**Expected CWD**: `{repo-root}/.tmp/{PROJECT_NAME}`

<!-- CUSTOMIZE: Add your domain-specific edge cases -->

- [ ] Test edge case 1: {description}
- [ ] Test edge case 2: {description}
- [ ] Verify all edge cases handled correctly

### Step 6: New Data Creation

**Expected CWD**: `{repo-root}/.tmp/{PROJECT_NAME}`

- [ ] Create new test data items at various positions
- [ ] Label created items with `AI-GENERATED` tag for tracking
- [ ] Record all created IDs in `CREATED_TEST_DATA`
- [ ] Verify items appear in correct positions
- [ ] Verify existing data not disrupted

### Step 7: Configuration Migration Check

**Expected CWD**: `{repo-root}/test_output/sandbox`

- [ ] Verify CWD (different from other steps!)
- [ ] Run migration/reinit command
- [ ] Verify config updated correctly
- [ ] Verify user customizations preserved
- [ ] Verify idempotence (run again, no changes)

### Step 8: Ordering / Sort Check

**Expected CWD**: `{repo-root}/.tmp/{PROJECT_NAME}`

- [ ] Run sort/reorder command
- [ ] Verify ordering is correct
- [ ] Verify no data lost during reorder

### Step 9: Cleanup Verification

**Expected CWD**: `{repo-root}/.tmp/{PROJECT_NAME}`

- [ ] Delete all items in `CREATED_TEST_DATA` list
- [ ] Verify each deleted item is truly absent
- [ ] Run a fresh full read to verify clean state
- [ ] Verify zero AI-generated items remain

---

## Failure Handling

When any step fails:

1. **Stop immediately** — do not execute remaining steps
2. **Record the failure** — which step, exact error, expected vs. actual
3. **Write FAIL report** to `docs/scenario-test-plan/test-artifacts/FAIL_<date>_<time>_<issue>.md`
4. **Perform mandatory cleanup** — delete created test data, temp directories
5. **Do NOT continue** for extra evidence unless user explicitly requests it

---

## Mandatory Cleanup (Always — Even on Failure)

Before ending the scenario run:

1. Delete all items tracked in `CREATED_TEST_DATA`
2. Verify deletion (fresh read, confirm absence)
3. Delete temp project directories
4. Record cleanup status in report

---

## Artifacts

### On PASS
- Write PASS report to `docs/scenario-test-plan/test-artifacts/PASS_<date>_<time>_<name>.md`
- Commit the PASS report
- Apply tag: `git tag scenario-pass/YYYYMMDD-HHMM`

### On FAIL
- Write FAIL report to `docs/scenario-test-plan/test-artifacts/FAIL_<date>_<time>_<issue>.md`
- Do NOT commit (FAIL reports are git-ignored)
- FAIL report must include root-cause hypothesis and fix requirements
- Next session must address the FAIL before any other work
