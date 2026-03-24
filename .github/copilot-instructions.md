# AI Agent Instructions

These instructions auto-load for any AI agent working in this repository via VS Code Copilot.

---

## First Steps

1. **Read the general work prompt** before making any changes:

   - `docs/prompts/GENERAL_WORK_PROMPT.prompt.md`
   - This is the canonical onboarding document covering architecture,
     safety rules, coding standards, validation checklist, and common pitfalls.

2. **Understand the project**: Read the README.md for project purpose, architecture,
   and key decisions.

3. **Use the sandbox for testing**:
   ```
   test_output/sandbox/
   ```
   NEVER test destructive operations against production data unless the user explicitly requests it.

4. **Verify git hooks are active** (run once per session):
   ```bash
   [[ "$(git config core.hooksPath)" == "hooks/" ]] || git config core.hooksPath hooks/
   ```
   This ensures pre-commit (SOW enforcement) and pre-push (test evidence tagging)
   hooks are always current.

---

## Agentic Work Orchestration (Mandatory for Non-Trivial Tasks)

For any task beyond a single-file, single-concern edit, operate as an **overseer**
that decomposes, delegates, verifies, and iterates — not as a single worker
grinding through a monolithic implementation.

### The Four Phases

**Phase 1 — Decompose**
Before writing any code, break the task into discrete, independently verifiable
sub-problems. Write these out as a structured task list. Each sub-task must have:

- A clear deliverable (file, function, test, config change)
- An acceptance criterion (what "done" looks like)
- Identified dependencies on other sub-tasks

If a sub-task is still too large to hold in working memory, decompose it further.
Resist the urge to one-shot the whole implementation.

**Phase 2 — Execute (Parallelize Where Possible)**
Dispatch sub-agents to work on independent sub-tasks. Each worker should:

- Operate in isolation on its defined scope
- Produce a concrete artifact (code change, test result, analysis)
- Not make assumptions about what other workers are doing

For dependent tasks, sequence them explicitly. For independent tasks, run them
in parallel. Prefer many small, focused sub-agent calls over one large one.

**Phase 3 — Verify (Adversarial Review)**
After execution, dispatch a **review sub-agent** whose sole job is to challenge
the work. The reviewer must:

- Check that each sub-task's acceptance criterion is actually met
- Look for regressions, missed edge cases, and broken assumptions
- Verify integration — do the independently-produced pieces fit together?
- Run the validation steps (§ Mandatory Validation) and report results
- Be skeptical by default — its job is to find problems, not to approve

The reviewer must NOT be the same agent context that produced the work.
Fresh context is a feature, not a limitation — it catches errors that
the original worker has gone blind to.

**Phase 4 — Iterate or Accept**
As overseer, evaluate the review findings:

- If the review identifies real defects → fix them and re-run Phase 3
- If the review is clean and all acceptance criteria are met → accept
- If the approach itself is flawed (not just the implementation) → return
  to Phase 1 and re-decompose

**Do not accept work that you would not merge to main.** The bar is production
quality: tests pass, no regressions, code is idiomatic, and the change is
minimal for the stated goal.

### When to Apply This

| Task Complexity              | Orchestration Level                                  |
| ---------------------------- | ---------------------------------------------------- |
| Single-file typo/config fix  | Direct edit — no orchestration needed                |
| Targeted bug fix (1–3 files) | Decompose + Verify (skip parallelization)            |
| Feature implementation       | Full four-phase orchestration                        |
| Cross-cutting refactor       | Full four-phase, with sub-decomposition              |
| Scenario test + fix cycle    | Full four-phase (extends existing sub-agent pattern) |

### Anti-Patterns to Avoid

- **One-shotting complex work**: Writing a 200-line change in a single pass
  without intermediate verification. This is how errors propagate silently.
- **Skipping review because "it looks right"**: The review phase exists
  precisely because the worker's context is biased toward its own output.
- **Over-orchestrating trivial tasks**: Don't spin up sub-agents to fix a typo.
  Judgment about when to orchestrate is part of the overseer role.
- **Continuing on a broken approach**: If Phase 3 fails twice on the same
  sub-task, step back to Phase 1. The decomposition may be wrong.

---

## Statement of Work (SOW) — Required for Non-Trivial Tasks

For any task beyond a single-file fix (bug fix spanning 2+ files, new feature,
refactor), create a Statement of Work **before writing code**:

1. Copy `docs/templates/SOW.template.md` → `docs/work-current/{short-name}.md`
2. Create a branch from master:
   - Features: `git checkout -b feature/<short-name>`
   - Bug fixes: `git checkout -b bugfix/<short-name>`
3. Fill in the **Problem Statement** and **Pass/Fail Criteria**
4. **Commit the SOW immediately**: `git add docs/work-current/<short-name>.md && git commit -m 'docs: create SOW for <short-name>'`
5. Use the SOW as the living document throughout the task
6. On completion, rebase master onto the branch (or `git merge` if rebase is difficult) and move the SOW to `docs/work-history/`

**Why commit immediately?** The SOW is the AI→Human handoff artifact. It provides
evidence that the task was planned before implementation began. An uncommitted SOW
is invisible to other agents, reviewers, and the pre-commit hook. Commit it as the
**first commit on the feature branch** — before writing any code.

The SOW captures pass/fail criteria upfront and includes a mandatory artifact-hygiene
checklist and completion flow. See the template for details.

### Feature Tail-End Completion (Non-Negotiable)

The most common AI failure mode is declaring victory after code + unit tests while
leaving tail-end work undone. After implementing a change:

1. **Update scenario test plan** if behavior changed (thoughtful, resilient checks)
2. **Update test fixtures** if the change affects output — do a fresh run and
   commit updated fixtures so the checked-in state reflects reality
3. **Run the full scenario test plan** via sub-agents (overseer pattern)
4. **If scenario fails** → fix → re-evaluate whether to re-run scenario
5. **Repeat until**: scenario passes AND no new code changes since last pass
6. **Commit on branch** with descriptive message
7. **Rebase master onto the branch** (`git checkout master && git rebase <branch>`).
   This keeps history linear. If the rebase hits difficult conflicts, abort
   and fall back to `git merge <branch>` instead.
   NEVER cherry-pick or re-commit branch work onto master — this orphans
   commits and strands tags.
8. **Delete the merged branch**: `git branch -d <branch>`
9. **Verify `git status` clean**

---

## Mandatory Validation (Every Code Change)

After every code change, run these five steps:

1. **Smoke test**: `{SMOKE_TEST_COMMAND}`
2. **Real run**: Execute against sandbox/test environment
3. **Static check**: `{STATIC_CHECK_COMMAND}` (e.g., `python -m py_compile`, `tsc --noEmit`, `cargo check`)
4. **Tests**: `{TEST_COMMAND}` (e.g., `./run_tests.sh`, `npm test`, `cargo test`)
5. **Stale refs**: `grep -r "old_function_name" {SOURCE_DIR}/`

---

## Master Test Plan

All testing is organized under a single entry point:

- **`docs/prompts/AI_TEST_PLAN.prompt.md`** — master orchestration document for all test suites

Use the quick-reference table there to determine which tests to run based on what changed.

## Core Change Scenario Gate (Mandatory for Core Changes)

Any change to core workflows, integrations, config loading, parsing, rendering,
or data pipelines **must** pass the scenario test:

- **Prompt**: `docs/scenario-test-plan/SCENARIO_TEST_PROMPT.md`
- **Quick checklist**: `docs/scenario-test-plan/SCENARIO_RUN_CARD.md`
- **PASS report template**: `docs/scenario-test-plan/PASS_REPORT_TEMPLATE.md`
- **FAIL report template**: `docs/scenario-test-plan/FAIL_REPORT_TEMPLATE.md`

### Sub-Agent Pattern for Scenario Runs

When instructed to implement a fix or feature:

1. Implement the change and run unit tests.
2. Act as an **overseer** for scenario execution: split the scenario into
   worker-runnable packets and dispatch execution-capable sub-agents per packet.
3. After each worker packet, validate outputs against packet acceptance criteria.
4. If a worker reports FAIL or drifts scope, fix/re-dispatch that packet.
5. Repeat until all packets PASS. Only then write the PASS report artifact.

Sub-agent selection hints:

- Use read-only exploration agents only for code search/Q&A.
- Use execution-capable agents for scenario/test runs.
- For execution tasks, include this line in the dispatch prompt:
  - `You MUST run terminal commands and include exact command outputs.`

---

## Key Files and Directories

| Path                                    | Purpose                                         |
| --------------------------------------- | ----------------------------------------------- |
| `docs/prompts/GENERAL_WORK_PROMPT.prompt.md` | Full onboarding context for AI agents      |
| `docs/scenario-test-plan/`              | Scenario test prompts, templates, and reports    |
| `docs/scenario-test-plan/test-artifacts/` | PASS reports (committed) and FAIL reports (git-ignored) |
| `docs/work-history/`                    | AI work session logs (commit context)            |
| `docs/templates/`                       | SOW template and other project templates         |
| `test_output/sandbox/`                  | Safe sandbox for testing — use this, not production |
| `tests/`                                | Test suite                                       |

---

## Critical Rules (Summary)

1. **Configuration drives behavior** — derive behavior from config, not text heuristics
2. **Workflows return status codes** (0/1), never call `sys.exit()`
3. **Additive changes only** — create new code, verify, then remove old code
4. **Backward compatibility** — existing projects/users must continue working
5. **Test every change** — all five validation steps, every time

---

## Source Control Policy

### Format Before Commit (Non-Negotiable)

AI tool edits bypass VS Code's format-on-save. **Before every `git add`, run your
project's formatter on all changed files:**

```bash
# Example for Python:
git diff --name-only --diff-filter=d HEAD | grep '\.py$' | xargs -r black --line-length 120

# Example for TypeScript:
git diff --name-only --diff-filter=d HEAD | grep '\.[tj]sx\?$' | xargs -r npx prettier --write

# Example for Rust:
cargo fmt
```

**Verify no formatting drift remains before committing:**

```bash
# Python: black --check
# TypeScript: npx prettier --check
# Rust: cargo fmt --check
```

### Commit Early and Often

AI agents **must** commit completed work promptly with detailed messages. Do not
leave finished work uncommitted — committed history is durable context that survives
across sessions.

**Commit message format:**

```
<type>(<scope>): <short summary>

- bullet points explaining what changed and why
- files affected
- test results
```

Types: `fix`, `feat`, `refactor`, `docs`, `test`, `chore`

### Sync Before Branch, Sync Before Merge (Non-Negotiable)

Always `git fetch origin` and rebase onto `origin/master` (or `origin/main`):

- **Before creating** a feature/bugfix branch
- **Before merging** back to master/main
- **Before pushing** to origin

```bash
git fetch origin && git rebase origin/master
```

If the rebase introduces upstream changes, re-run the test suite before proceeding.

### Artifact Locations (Committed vs. Transient)

| Artifact               | Location                                           | Git Status                            |
| ---------------------- | -------------------------------------------------- | ------------------------------------- |
| PASS reports           | `docs/scenario-test-plan/test-artifacts/PASS_*.md` | **Committed** — permanent evidence    |
| FAIL reports           | `docs/scenario-test-plan/test-artifacts/FAIL_*.md` | **Git-ignored** — transient           |
| Work history logs      | `docs/work-history/`                               | **Committed** — institutional memory  |
| Scenario templates     | `docs/scenario-test-plan/*_TEMPLATE.md`            | **Committed** — reference docs        |

### FAIL Report Lifecycle

1. Scenario fails → create `docs/scenario-test-plan/test-artifacts/FAIL_<date>_<time>_<issue>.md`
2. Next session reads it, fixes the issue, re-runs scenario
3. Scenario passes → **delete the FAIL file**, write PASS report

FAIL files are git-ignored so they don't pollute `git status`. They are designed
to be ephemeral handoffs between AI sessions.

---

## Work History Convention

After completing significant work, create a log entry in `docs/work-history/`:

**Filename**: `YYYY-MM-DD_short-description.md`

**Contents**:

- **What changed** and **why**
- Files modified/created
- Test results (unit tests + scenario outcome if applicable)
- Tags for discoverability (e.g., `#bugfix`, `#feature`, `#refactor`)

This provides future AI agents with institutional memory.
