# Scenario Run Card (One-Page Checklist)

Use this while executing the full core-change scenario. Check each box only after
verifying expected outcomes.

---

## Setup
- [ ] Confirm required credentials / services are available
- [ ] Confirm CLI / entry points are functional
- [ ] Confirm test runner works
- [ ] Set unique temp project name: `scenario-<YYYYMMDD>-<HHMM>-<tag>`
- [ ] Set temp project path: `<repo-root>/.tmp/<PROJECT_NAME>`
- [ ] Start cleanup tracker (record every temp path and created item ID)

## CWD Guard (Mandatory for Every Step)
- [ ] Before each numbered step, run `pwd` and verify expected directory
- [ ] If wrong, `cd <expected-dir>` and verify with `pwd` before commands
- [ ] Expected default CWD for most steps: `<repo-root>/.tmp/<PROJECT_NAME>`
- [ ] Step {N} uses different CWD — verify explicitly

## Failure Control (Mandatory)
- [ ] If any step fails or any failure gate triggers, stop immediately
- [ ] Jump straight to cleanup; do not continue remaining steps
- [ ] In FAIL report, record first failing step and list later steps as unexecuted

---

## Step 1: Environment Setup
- [ ] Create temp directory: `mkdir -p .tmp && cd .tmp`
- [ ] Initialize: `{INIT_COMMAND}`
- [ ] Verify setup complete
- [ ] Add to cleanup tracker

## Step 2: Core Read Operation
- [ ] Verify CWD
- [ ] Execute read: `{READ_COMMAND}`
- [ ] Verify output complete and correct
- [ ] Record baseline

## Step 3: Targeted Write + Verification
- [ ] Verify CWD
- [ ] Make targeted edit
- [ ] Stage canary value
- [ ] Execute targeted write: `{WRITE_COMMAND}`
- [ ] Verify only intended data changed
- [ ] Verify canary preserved
- [ ] Verify ordering maintained

## Step 4: Full Write + Verification
- [ ] Verify CWD
- [ ] Execute full write
- [ ] Verify all data correct
- [ ] Verify no unintended changes

## Step 5: Edge Cases
- [ ] Verify CWD
- [ ] Test edge case 1
- [ ] Test edge case 2
- [ ] All edge cases pass

## Step 6: New Data Creation
- [ ] Verify CWD
- [ ] Create items at various positions
- [ ] Label with `AI-GENERATED` tag
- [ ] Record all IDs in tracker
- [ ] Verify correct placement

## Step 7: Config Migration Check
- [ ] Verify CWD (different from default!)
- [ ] Run migration command
- [ ] Verify config updates
- [ ] Verify idempotence

## Step 8: Ordering Check
- [ ] Verify CWD
- [ ] Run sort/reorder
- [ ] Verify correct order
- [ ] Verify no data loss

## Step 9: Cleanup
- [ ] Delete all created items
- [ ] Verify each deletion
- [ ] Fresh read confirms clean state
- [ ] Zero AI-generated items remain

---

## Final
- [ ] All steps PASS → write PASS report
- [ ] Any step FAIL → write FAIL report + cleanup
- [ ] Temp directories deleted
- [ ] Cleanup tracker empty
