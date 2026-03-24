# Statement of Work: {TITLE}

**Date**: {YYYY-MM-DD}
**Branch**: {feature/short-name or bugfix/short-name}
**Triggered by**: {user request or bug report summary}

---

## References

| Document | Path |
|----------|------|
| General Work Prompt | `docs/prompts/GENERAL_WORK_PROMPT.prompt.md` |
| AI Test Plan | `docs/prompts/AI_TEST_PLAN.prompt.md` |
| Scenario Test Prompt | `docs/scenario-test-plan/SCENARIO_TEST_PROMPT.md` |
| Scenario Run Card | `docs/scenario-test-plan/SCENARIO_RUN_CARD.md` |

---

## Problem Statement

{What is broken or missing? Include specific symptoms, issue IDs,
user-reported behavior, and reproduction steps. Be concrete — "it doesn't work"
is not enough; include exact error messages, expected vs. actual behavior, and
the specific input that triggers the problem.}

---

## Pass / Fail Criteria

Define clear, actionable acceptance criteria **before** implementation begins.
These are the contract between AI and human for when work is "done."

### PASS when

- {Observable behavior — what the user would see or verify}
- {Existing workflow that must still work the same}
- {Unit test assertion}
- {Scenario test step that exercises the change}

### FAIL when

- {Specific symptom — e.g., "output still contains malformed data"}
- {Test fixture shows stale/pre-feature state}
- {Scenario step fails}

---

## Implementation Plan

{Decompose into numbered steps with concrete deliverables. Each step should
have one clear artifact (file, function, test, config change). Mark dependencies.}

1. {Step} — deliverable: {file or artifact}
2. {Step} — deliverable: {file or artifact}
3. {Step} — deliverable: {file or artifact}

---

## Artifact Hygiene Checklist (Mandatory)

Before declaring work complete, every item must be checked:

- [ ] **Test fixtures reflect reality**: Checked-in test fixtures and sandbox
  state demonstrate the feature working. A human opening these files should see
  the new behavior, not stale pre-feature content.

- [ ] **Scenario test plan updated**: If behavior changed, scenario test steps
  are updated with thoughtful, human-resilient verification logic. Tests should
  survive refactoring — use grep patterns, hash checks, and structural
  assertions rather than exact string matches that break on trivial edits.

- [ ] **Unit tests added/updated**: New tests cover the change and document
  expected behavior. All existing tests pass. Test names describe the scenario,
  not the implementation.

- [ ] **Full test suite passes**: `{TEST_COMMAND}` — 0 failures.

- [ ] **Scenario test plan executed**: Full scenario run per
  `SCENARIO_TEST_PROMPT.md` passes end-to-end.

- [ ] **No stale artifacts**: Grep for old patterns, function names, dead
  references. Remove anything that contradicts the current implementation.

- [ ] **Committed to master/main**: All changes committed with a descriptive message
  that explains what changed and why.

- [ ] **No pending changes**: `git status` is clean after commit.

- [ ] **Test evidence tag applied**: One of the following git tags applied to
  the merge commit on master/main:
  - `scenario-pass/YYYYMMDD-HHMM` — full scenario passed (+ PASS report committed)
  - `sow-done/<short-name>` — this SOW completed (use alongside scenario-pass)
  - `unit-tests-only/YYYYMMDD-<desc>` — only unit tests needed
  - `no-tests-needed/YYYYMMDD-<desc>` — docs/config only, no functional code
  Tags pushed with: `git push origin master --tags`

---

## Completion Flow (Non-Negotiable)

This is the tail-end sequence that must be followed after the code change is
implemented. Do not skip or reorder these steps.

```
0. Create a branch from master/main:
   ├─ Features:  git checkout -b feature/<short-name>
   └─ Bug fixes: git checkout -b bugfix/<short-name>
1. Implement the fix/feature
2. Add/update unit tests — verify all pass
3. Update scenario test plan if behavior changed
4. Update test fixtures if checked-in state should reflect new behavior
5. Run full scenario test plan (using sub-agents, overseer pattern)
   ├─ If any step FAILS → diagnose, fix, restart from step 5
   ├─ If fix required new code changes → evaluate:
   │   • Trivial fix (typo, off-by-one) → restart from step 5
   │   • Substantive change → restart from step 2
   └─ Repeat until clean pass with no new changes
6. Commit all changes with descriptive message
7. Verify `git status` is clean
8. Rebase master onto the branch for linear history:
   `git checkout master && git rebase <branch>`
   If rebase hits difficult conflicts, abort and fall back to `git merge <branch>`.
   NEVER cherry-pick or re-commit — only `git rebase` or `git merge` are acceptable.
9. Delete the merged branch: `git branch -d <branch>`
10. Apply test-evidence tag(s) to merge commit:
   ├─ `git tag scenario-pass/YYYYMMDD-HHMM`  (if scenario ran)
   ├─ `git tag sow-done/<short-name>`         (always for SOW work)
   └─ `git tag unit-tests-only/YYYYMMDD-...`  (if no scenario needed)
11. Push commits and tags: `git push origin master --tags`
12. Move this SOW to `docs/work-history/` as a completed work log
```

The loop in step 5 is the critical gate. Work is not done until:
- The scenario passes end-to-end, AND
- No new code changes were introduced since the last passing run

---

## Work Log

{Chronological notes as work progresses. Append entries, don't edit old ones.}

### {YYYY-MM-DD HH:MM} — Started
- {Initial observations}

### {YYYY-MM-DD HH:MM} — {Milestone}
- {What was done, what was discovered}
