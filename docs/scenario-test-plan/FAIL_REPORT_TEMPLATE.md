# FAIL Report (Failure Handoff)

Use this template when the core-change scenario test fails.

## Mandatory Directive to Next AI

You must execute this fix through to completion. Do not stop at analysis.
Implement, validate, and re-run the full scenario before declaring success.

**IMPORTANT**: Once the FAIL issue is fully resolved and all validation passes,
you MUST delete this FAIL file.

---

## 1) Issue Summary
- Short title:
- Severity (critical / high / medium / low):
- Impacted user workflow:
- Why this is release-blocking:

## 2) Environment
- Date/Time (local):
- AI Agent:
- Branch:
- Commit:
- Workspace Root:
- Language/Runtime Version:
- Project invocation details:
- Credentials mode:
- OS:
- Temp projects created during this session:

## 3) Exact Reproduction Steps

Provide precise, executable steps in order. Include all edits and commands.

1.
2.
3.

## 4) Expected vs Actual

### Expected
-

### Actual
-

## 5) Evidence (Required)
- Command outputs (key excerpts):
- IDs / records affected:
- File diffs summary:
- Before/after snippets:
- Any logs/errors:

## 6) Suspected Root Cause
- Candidate modules/files:
- Candidate functions/symbols:
- Why these are likely root cause:
- Ruled-out hypotheses:

## 7) Fix Requirements (Strict)
- Required behavior after fix:
- Backward compatibility constraints:
- Data safety constraints:
- Prohibited shortcuts:
- Non-regression expectations:

## 8) Validation Plan

Run at minimum:
- Targeted test(s) for changed logic
- Scenario step rerun for failing step
- Full scenario rerun end-to-end
- Broader regression checks as needed

Document each command and outcome.

## 9) Definition of Done
- [ ] Root cause fixed (not symptom-only patch)
- [ ] Failing scenario step now passes
- [ ] Full scenario passes end-to-end
- [ ] No anomalies detected
- [ ] No unrelated regressions introduced
- [ ] All AI-created test data tracked and cleaned up
- [ ] All temp projects deleted (unless user requests retention)

## 10) Cleanup Status (Mandatory)
- AI-created test data deleted before handoff:
- Any data intentionally retained by user:
- Temp projects deleted before handoff:
- Any cleanup blockers:
- Manual cleanup command(s) if blocked:

## 11) Scope for Next AI
- Files likely to change:
- Files that must not be modified unless necessary:
- Known constraints and caveats:
- Suggested implementation order:

## 12) Failure Classification
- Category (choose one or more):
  - Command failure
  - Data loss/corruption
  - Missing/incorrect output
  - Ordering/placement regression
  - Migration regression
  - Config/schema regression
  - Performance regression
  - Other:

## 13) Handoff Notes
- What was already tried:
- What remains unresolved:
- Priority recommendation:
