# Project Template: Professional Software Engineering Standards

A GitHub template repository encoding battle-tested engineering practices for
maintaining healthy, well-organized software projects over years and across
many contributors — including AI agents.

## What This Template Provides

### 🔧 Git Hooks (Enforcement)
- **pre-commit**: Blocks commits on `feature/*` and `bugfix/*` branches unless a
  Statement of Work exists in `docs/work-current/`
- **pre-push**: Warns when pushing to `master`/`main` without test-evidence tags

### 📋 Statement of Work (SOW) Discipline
- Template for planning work before implementation
- Pass/fail criteria defined upfront
- Mandatory artifact hygiene checklist
- 12-step completion flow with test-evidence tagging
- Work history as institutional memory

### 🤖 AI Agent Orchestration
- Four-phase agentic workflow: Decompose → Execute → Verify → Iterate
- Sub-agent patterns for parallelizable work
- Adversarial review phase (fresh context catches blind spots)
- CWD discipline for sub-agent reliability

### 🧪 Testing Framework
- Master test plan with impact-scope matrix ("what changed → what to run")
- End-to-end scenario test prompt with numbered, atomic steps
- One-page run card for quick execution tracking
- PASS/FAIL report templates with structured evidence capture
- Fail-fast discipline with mandatory cleanup
- FAIL-to-PASS lifecycle for cross-session handoff

### 📚 Documentation Standards
- General work prompt (canonical onboarding document)
- Copilot instructions (auto-loaded in VS Code)
- Work history convention for institutional memory

### 🔀 Source Control Policy
- Format before commit (AI edits bypass format-on-save)
- Commit early and often with descriptive messages
- Sync before branch, sync before merge
- Linear history via rebase discipline
- Test-evidence tags for release readiness

---

## Quick Start

### 1. Create a Repo from This Template

Click **"Use this template"** on GitHub, or:
```bash
gh repo create my-project --template <your-org>/project-template
cd my-project
```

### 2. Run Setup
```bash
chmod +x setup.sh
./setup.sh
```
This configures git hooks and creates required directories.

### 3. Customize for Your Project

See [TEMPLATE_USAGE.md](TEMPLATE_USAGE.md) for a complete customization guide.

Key files to customize:
- `.github/copilot-instructions.md` — Replace `{PLACEHOLDERS}` with your project's commands
- `docs/prompts/GENERAL_WORK_PROMPT.prompt.md` — Fill in project overview, layout, sandbox details
- `docs/prompts/AI_TEST_PLAN.prompt.md` — Fill in test suites and triggers
- `docs/scenario-test-plan/SCENARIO_TEST_PROMPT.md` — Define your end-to-end scenario steps
- `docs/scenario-test-plan/SCENARIO_RUN_CARD.md` — Mirror your scenario steps as checkboxes

### 4. Start Working

```bash
# Create a feature branch
git checkout -b feature/my-feature

# Create SOW (required by pre-commit hook)
cp docs/templates/SOW.template.md docs/work-current/my-feature.md
# Fill in Problem Statement + Pass/Fail Criteria
git add docs/work-current/my-feature.md
git commit -m 'docs: create SOW for my-feature'

# Now implement...
```

---

## Repository Structure

```
.github/
├── copilot-instructions.md          ← Auto-loaded by VS Code AI agents
docs/
├── prompts/
│   ├── GENERAL_WORK_PROMPT.prompt.md ← Canonical onboarding for AI/humans
│   └── AI_TEST_PLAN.prompt.md        ← Master test orchestration
├── scenario-test-plan/
│   ├── SCENARIO_TEST_PROMPT.md       ← End-to-end test specification
│   ├── SCENARIO_RUN_CARD.md          ← One-page execution checklist
│   ├── PASS_REPORT_TEMPLATE.md       ← Evidence capture (success)
│   ├── FAIL_REPORT_TEMPLATE.md       ← Evidence capture (failure + handoff)
│   └── test-artifacts/               ← PASS reports (committed), FAIL reports (git-ignored)
├── templates/
│   └── SOW.template.md               ← Work planning artifact
├── work-current/                     ← Active SOWs (pre-commit gated)
└── work-history/                     ← Completed work logs
hooks/
├── pre-commit                        ← SOW enforcement
└── pre-push                          ← Test evidence tagging
test_output/
└── sandbox/                          ← Safe testing environment
.tmp/                                 ← Ephemeral scenario test directories (git-ignored)
```

---

## Core Principles

1. **Plan before you code** — SOW with pass/fail criteria before implementation
2. **Test what you change** — Impact-scope matrix determines required tests
3. **Fail fast, fail structured** — FAIL reports ensure no lost context between sessions
4. **Evidence over trust** — PASS reports and test-evidence tags prove what ran
5. **Linear history** — Rebase discipline keeps `git log` clean and bisectable
6. **Institutional memory** — Work history survives across sessions, contributors, and years
7. **AI-native** — Instructions auto-load, sub-agent patterns are documented, CWD discipline prevents drift

---

## Test Evidence Tags

Every push to `master`/`main` should have one of these tags:

| Tag Pattern | Meaning |
|-------------|---------|
| `scenario-pass/YYYYMMDD-HHMM` | Full scenario test passed |
| `sow-done/<short-name>` | SOW completed successfully |
| `unit-tests-only/YYYYMMDD-<desc>` | Only unit tests needed for this change |
| `no-tests-needed/YYYYMMDD-<desc>` | Docs/config only, no functional code changed |

```bash
git tag scenario-pass/20260324-1400
git push origin master --tags
```

---

## License

<!-- CUSTOMIZE: Add your license -->
