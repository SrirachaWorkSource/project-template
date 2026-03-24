# PASS Report Template

Use this template when the full core-change scenario test passes.

## Header
- Date/Time (local):
- AI Agent:
- Branch:
- Commit:
- Workspace Root:
- Scenario Prompt Version:

## Test Context
- Temp Project Name:
- Temp Project Path (must be under `<repo-root>/.tmp/`):
- Additional Temp Projects Created (if retries happened):
- Test Environment:
- Credentials Mode (env vars / config / other):
- Language/Runtime Version:
- Project Version/Invocation:

## Command Log (Exact)
List every command in execution order.

1.
2.
3.

## Step-by-Step Results

### 1) Environment Setup
- Command:
- Expected:
- Actual:
- Result: PASS/FAIL

### 2) Core Read Operation
- Command:
- Expected:
- Actual:
- Data completeness verified: YES/NO
- Result: PASS/FAIL

### 3) Targeted Write + Verification
- Target ID/record:
- Edit made:
- Canary value preserved: YES/NO
- Ordering maintained: YES/NO
- Commands:
- Result: PASS/FAIL

### 4) Full Write + Verification
- Commands:
- All data correct: YES/NO
- No unintended changes: YES/NO
- Result: PASS/FAIL

### 5) Edge Case Verification
- Edge case 1 result:
- Edge case 2 result:
- Commands:
- Result: PASS/FAIL

### 6) New Data Creation
- Items created (IDs):
- Correct positions: YES/NO
- Existing data undisrupted: YES/NO
- Commands:
- Result: PASS/FAIL

### 7) Config Migration Check
- Command:
- Config updated correctly: YES/NO
- Customizations preserved: YES/NO
- Idempotent: YES/NO
- Result: PASS/FAIL

### 8) Ordering Check
- Command:
- Correct order: YES/NO
- No data loss: YES/NO
- Result: PASS/FAIL

### 9) Cleanup
- Created items deleted: YES/NO
- Deletion verified: YES/NO
- Fresh read confirms clean state: YES/NO
- Zero AI-generated items remaining: YES/NO
- Result: PASS/FAIL

## Summary
- Total steps: {N}
- Passed: {N}
- Failed: 0
- Overall: **PASS**
