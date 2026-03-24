# Template Usage Guide

This document explains how to customize the project template for your specific project.

---

## Step 1: Search and Replace Placeholders

The following placeholders appear throughout the template files. Replace them with
your project-specific values.

| Placeholder | Description | Example |
|-------------|-------------|---------|
| `{PROJECT_NAME}` | Your project name | `myapp`, `data-pipeline` |
| `{DESCRIPTION}` | One-line project description | `A REST API for inventory management` |
| `{WORKFLOW_DIAGRAM}` | ASCII diagram of core user workflow | `User → API → Database` |
| `{SOURCE_DIR}` | Path to source code | `src/`, `myapp/`, `lib/` |
| `{TEST_COMMAND}` | Command to run full test suite | `./run_tests.sh`, `npm test`, `cargo test` |
| `{UNIT_TEST_COMMAND}` | Command for unit tests only | `pytest tests/unit/`, `npm run test:unit` |
| `{SMOKE_TEST_COMMAND}` | Quick smoke test command | `python -m myapp --help`, `npm run build` |
| `{STATIC_CHECK_COMMAND}` | Static analysis / type check | `mypy src/`, `tsc --noEmit`, `cargo check` |
| `{LINT_COMMAND}` | Linter command | `flake8`, `eslint .`, `clippy` |
| `{INTEGRATION_TEST_COMMAND}` | Integration test command | `pytest tests/integration/` |
| `{BUILD_SMOKE_COMMAND}` | Build verification command | `docker build .`, `npm run build` |
| `{MIGRATION_TEST_COMMAND}` | Config/schema migration tests | `pytest tests/migration/` |
| `{INIT_COMMAND}` | Scenario: environment init | Project-specific setup command |
| `{READ_COMMAND}` | Scenario: core read operation | Project-specific read command |
| `{WRITE_COMMAND}` | Scenario: core write operation | Project-specific write command |
| `{FULL_WRITE_COMMAND}` | Scenario: full write operation | Project-specific full write |
| `{CREDENTIAL_SETUP_COMMANDS}` | How to set up credentials | `export API_KEY=...` |
| `{FULL_AUTOMATED_SUITE_COMMAND}` | Full automated test suite | Chained test commands |
| `{TEST_SCENARIO_COMMANDS}` | Sandbox test workflow | Project-specific commands |
| `{VERIFICATION_COMMANDS}` | Sandbox verification | Project-specific verification |

### Quick find-and-replace

```bash
# Find all placeholders in the template
grep -rn '{[A-Z_]*}' docs/ .github/ --include='*.md'
```

---

## Step 2: Customize Key Files

### `.github/copilot-instructions.md`
This file auto-loads for any AI agent in VS Code.

1. Replace all `{PLACEHOLDER}` values
2. Update the "Key Files and Directories" table with your project's layout
3. Add any project-specific critical rules
4. Add your formatter command in the "Format Before Commit" section

### `docs/prompts/GENERAL_WORK_PROMPT.prompt.md`
This is the canonical onboarding document for AI and human contributors.

1. Fill in §1 (Project Overview) with your project description, commands, and workflow
2. Fill in §2 (Project Layout) with your directory structure
3. Fill in §4 (Safety Rules) with your test environment path
4. Fill in §5 (Testing Strategy) with your test runner and conventions
5. Add domain-specific pitfalls to §7
6. Fill in §9 (Sandbox) with your test environment details
7. Add project-specific task patterns to §11

### `docs/prompts/AI_TEST_PLAN.prompt.md`
This is the master test orchestration document.

1. Fill in the quick-reference table with your test suites
2. Fill in the "For Humans" commands
3. Update the AI decision tree with your source paths
4. Fill in each test section (§1-§5) with your specific commands and criteria

### `docs/scenario-test-plan/SCENARIO_TEST_PROMPT.md`
This defines your end-to-end scenario test.

1. Replace the template steps with your actual workflow steps
2. Each step should test one atomic piece of functionality
3. Define clear expected outcomes for each step
4. Add your domain-specific edge cases to Step 5
5. Define what "cleanup" means for your project in Step 9

### `docs/scenario-test-plan/SCENARIO_RUN_CARD.md`
This mirrors the scenario prompt as a one-page checklist.

1. Update checkboxes to match your scenario steps
2. Keep it concise — one line per check item
3. Include the specific commands to run

### `docs/scenario-test-plan/PASS_REPORT_TEMPLATE.md`
Update the step-by-step results section to match your scenario steps.

### `docs/templates/SOW.template.md`
Update the references table at the top to point to your project's documents.

---

## Step 3: Remove Template Meta-Files

After customizing, you can remove or repurpose:

- `TEMPLATE_USAGE.md` (this file) — delete after customization is complete
- Update `README.md` to describe your actual project

---

## Step 4: Verify Setup

```bash
# Run setup to configure hooks
./setup.sh

# Verify hooks work
git checkout -b feature/test-hooks
git commit --allow-empty -m "test"
# Should be blocked by pre-commit hook (no SOW)

# Create SOW and verify
cp docs/templates/SOW.template.md docs/work-current/test-hooks.md
git add docs/work-current/test-hooks.md
git commit -m "docs: SOW for test-hooks"
# Should succeed

# Clean up
git checkout master
git branch -d feature/test-hooks
```

---

## Optional: Add Domain-Specific Skills

The `.github/skills/` directory can contain narrowly-scoped work packages for
recurring tasks. Each skill has:

```
.github/skills/<skill-name>/
├── SKILL.md           ← Instructions (YAML frontmatter + markdown)
└── references/        ← Supporting analysis documents
```

**SKILL.md format:**
```yaml
---
name: skill-name
description: "**IMPLEMENTATION SKILL** — Brief description of what this does"
argument-hint: "When to invoke this skill"
---

# Skill Name

## What This Produces
...

## When to Use
...

## Prerequisites
...

## Procedure
1. ...
2. ...
```

---

## Optional: Add Custom Agents

Define custom agent configurations in `.github/agents/`:

```yaml
# .github/agents/reviewer.agent.md
---
name: Reviewer
description: "Adversarial code review agent"
tools:
  - grep_search
  - read_file
  - semantic_search
---

You are a code review agent. Your job is to find problems, not to approve.
...
```

---

## Language-Specific Setup

### Python Projects
```bash
# In setup.sh, add:
python -m venv .venv
source .venv/bin/activate
pip install -e ".[dev]"
```

Formatter: `.venv/bin/black --line-length 120`
Linter: `.venv/bin/flake8` or `.venv/bin/ruff check`
Tests: `python -m pytest tests/ -v`

### TypeScript/JavaScript Projects
```bash
# In setup.sh, add:
npm install
```

Formatter: `npx prettier --write`
Linter: `npx eslint .`
Tests: `npm test`

### Rust Projects
Formatter: `cargo fmt`
Linter: `cargo clippy`
Tests: `cargo test`

### Go Projects
Formatter: `gofmt -w .` or `goimports -w .`
Linter: `golangci-lint run`
Tests: `go test ./...`

### C/C++ Projects
Formatter: `clang-format -i`
Linter: `clang-tidy`
Tests: `ctest --test-dir build`
