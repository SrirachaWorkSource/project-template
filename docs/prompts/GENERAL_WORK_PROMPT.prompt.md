# General Work Prompt

Use this document as the canonical onboarding + context guide for any work on this project.
Any AI agent should be able to read this file and begin work with full understanding
of the system architecture, coding principles, validation strategies, and critical constraints.

---

## 1. Project Overview

<!-- CUSTOMIZE: Replace this section with your project's description -->

**{PROJECT_NAME}** is a {DESCRIPTION}.

The core user workflow is:
```
{WORKFLOW_DIAGRAM}
```

### Core CLI Commands / Entry Points

<!-- CUSTOMIZE: List your project's key commands, APIs, or entry points -->

| Command / Entry Point | Purpose |
| --------------------- | ------- |
| `{command_1}`         | {purpose} |
| `{command_2}`         | {purpose} |

---

## 2. Project Layout (Key Directories)

<!-- CUSTOMIZE: Document your project's directory structure -->

```
{project}/
├── {config_file}           # version, deps, entry point
├── {test_runner}            # test execution wrapper
├── src/                     # source code
├── tests/                   # test suite
├── docs/                    # documentation
│   ├── prompts/             # AI agent prompts
│   ├── templates/           # SOW and other templates
│   ├── scenario-test-plan/  # scenario tests and reports
│   ├── work-current/        # active SOWs
│   └── work-history/        # completed work logs
└── test_output/
    └── sandbox/             # safe testing environment
```

---

## 3. Core Architectural Principles

### 3.1 Configuration-Driven Behavior

**Rule**: Behavior MUST be driven by explicit configuration, NOT by heuristic
inspection of data content. Configuration is the source of truth for how data
is interpreted and processed.

### 3.2 Workflow / Command Pattern

Commands follow a canonical workflow pattern:

1. **Entry points are clear**: One function per command/workflow
2. **Workflows return status codes** (0=success, 1=error), never call `sys.exit()`
3. **Workflows handle their own errors** — callers don't need try/except
4. **CLI handlers** call workflows directly with minimal wrapper logic

### 3.3 Common Helpers (DRY)

**Rule**: Use shared helpers — don't duplicate core utilities like path resolution,
config loading, or URL parsing. If a helper exists, use it.

### 3.4 Additive Change Pattern

**Rule**: Make the smallest possible changes. Add new code, verify it works, then
remove old code.

Anti-pattern (risky):
```
# Delete old function, rewrite from scratch
```

Correct pattern (surgical):
```
# 1. Create new module/function
# 2. Wire it into the system
# 3. Verify it works with real data
# 4. Convert legacy code to thin delegate
# 5. Clean up stale imports/references
```

Never delete working code until new code is proven in production-like conditions.

---

## 4. Critical Safety Rules: "Check Your Flank"

Every change must be validated defensively. Data corruption, regressions, and
silent failures are unacceptable.

### 4.0 Test Isolation Rule (CRITICAL)

**ALWAYS use the sandbox/test environment for testing code changes:**

```
test_output/sandbox/
```

**NEVER test against production data** when developing/changing code.

**Exception cases** (when you MAY use production):
- User explicitly requests it
- Very narrow read-only operation that cannot corrupt data

### 4.1 Validation Strategy (Non-Negotiable)

After EVERY code change, execute ALL of these steps:

#### Step 1: Smoke Test
```bash
{SMOKE_TEST_COMMAND}  # e.g., python -m myapp --help, npm run build
```
Must complete without errors.

#### Step 2: Real Run
Execute the changed command against the **sandbox/test environment**.
Watch for:
- Unexpected errors or crashes
- Data corruption
- Changed behavior in unrelated features

#### Step 3: Static Check
```bash
{STATIC_CHECK_COMMAND}  # e.g., python -m py_compile, tsc --noEmit, cargo check
```

#### Step 4: Tests
```bash
{TEST_COMMAND}  # e.g., ./run_tests.sh, npm test, cargo test
```
If tests fail in **unrelated areas**, note them and move on — don't scope-creep.
Only fix failures directly related to your change.

#### Step 5: Grep for Stale References
After refactoring, search for old function/class names:
```bash
grep -r "old_function_name" {SOURCE_DIR}/
```
Ensure no callers remain pointing to deleted/renamed code.

### 4.2 Data Preservation Rules

**DO NOT** make changes that could:
- Silently lose or corrupt data
- Skip processing items without clear logging
- Misparse structured content
- Change behavior without explicit configuration

**DO** validate:
- Round-trip integrity where applicable
- Filter behavior (only intended items affected)
- Edge cases with real-world data

### 4.3 Backward Compatibility

**Rule**: Don't break existing users or interfaces.

- CLI flags and arguments must remain stable
- Config file schemas must be backward compatible (or have migration)
- Public APIs must maintain contracts
- Existing data formats must continue working

---

## 5. Testing Strategy

### Test Execution

<!-- CUSTOMIZE: Your test runner -->
```bash
{TEST_COMMAND}
```

### Test Scope

- Run tests after **every code change** (validation step 4)
- If tests fail in areas you didn't touch, note them but don't fix (avoid scope creep)
- If your change breaks a test, **you must fix it** before considering work complete

### Test Types

1. **Unit tests**: Fast, isolated, no external dependencies required.
   Test individual functions and modules with mocked dependencies.

2. **Integration tests**: Test component interactions with realistic data.
   May require test fixtures or sandbox environments.

3. **Scenario tests**: End-to-end validation of user workflows.
   Require full environment setup. Documented in `docs/scenario-test-plan/`.

4. **Regression tests**: Tests added specifically to prevent previously-fixed
   bugs from recurring.

### Adding New Tests

When fixing a bug:
1. Add a test that **fails with the bug** (demonstrates the problem)
2. Fix the bug
3. Verify the test now **passes** (proves the fix works)
4. Keep the test permanently (prevents regression)

When adding a feature:
1. Write tests that define expected behavior before or during implementation
2. Cover happy path, edge cases, and error conditions
3. Test names should describe the scenario, not the implementation
4. Tests should be resilient — use patterns/assertions that survive refactoring

### Test Naming Convention

Tests should describe **what behavior is being verified**, not implementation details:

```
# Good: describes the scenario
test_returns_empty_list_when_no_items_match_filter
test_raises_error_on_invalid_config_path
test_preserves_field_values_during_round_trip

# Bad: describes implementation
test_parse_function
test_line_42
test_the_bug
```

---

## 6. Coding Rules and Standards

### DO

- **Additive extraction**: Create new code, wire it, verify, then thin out legacy.
- **Explicit names**: Functions and variables should communicate intent.
- **Return codes, not exceptions**: Entry-point functions return 0/1, not raise.
- **Use common helpers**: Don't re-implement utilities that already exist.
- **One command at a time**: When refactoring multiple components, do them sequentially.
- **Preserve behavior**: Unless explicitly changing behavior, maintain identical output.
- **Document assumptions**: If code relies on specific structure, add a comment.

### DON'T

- **Don't rewrite multiple components at once**. Isolate changes.
- **Don't mix behavior changes with refactoring**. Separate concerns.
- **Don't create naming drift**. If renamed, update ALL references in the same commit.
- **Don't introduce silent fallbacks**. If something is wrong, fail loudly.
- **Don't re-implement helpers** that already exist.
- **Don't break backward compatibility** without explicit deprecation.
- **Don't ignore test failures** in areas you touched.
- **Don't skip validation steps**. All five, every time.

---

## 7. Common Pitfalls and How to Avoid Them

### Pitfall 1: Stale Import References
**Symptom**: Tests or commands import from old locations after refactoring.
**Prevention**: After moving or renaming, grep for all references:
```bash
grep -r "old_function_name" {SOURCE_DIR}/
```

### Pitfall 2: Silent Data Loss
**Symptom**: Processed data has missing or blanked fields.
**Prevention**: Always validate round-trip integrity. Add assertions for field preservation.

### Pitfall 3: Config Schema Drift
**Symptom**: New code expects config fields that don't exist in old installations.
**Prevention**: Add migration logic. Detect old schema, add missing fields with defaults.

### Pitfall 4: Exit Behavior
**Symptom**: Library code calls `sys.exit()` / `process.exit()`, killing parent processes.
**Prevention**: Functions return status codes. Only top-level entry points exit.

### Pitfall 5: Heuristic Parsing
**Symptom**: Data is interpreted based on text patterns instead of type configuration.
**Prevention**: Always check declared types from configuration before parsing.

---

## 8. Validation Checklist (Before Completing Work)

Use this checklist for EVERY code change:

- [ ] **Smoke test**: Entry-point commands work without errors
- [ ] **Real run**: Command executes successfully in sandbox environment
- [ ] **Data integrity**: Round-trip operations preserve all values
- [ ] **Static check**: No syntax, type, or import errors in changed files
- [ ] **Tests pass**: Test suite succeeds (or only has pre-existing failures)
- [ ] **Stale refs**: Grep confirms no orphaned references to moved/renamed code
- [ ] **Backward compat**: Existing interfaces and data still work
- [ ] **Documentation**: If behavior changed, docs/comments are updated
- [ ] **Formatter**: Code formatter applied to all changed files before commit

---

## 9. Working with the Sandbox / Test Environment

<!-- CUSTOMIZE: Document your project's test environment -->

### Primary sandbox (USE THIS)
```
test_output/sandbox/
```

This is the **primary sandbox** for testing code changes. It's an isolated
environment that's safe to break. Always use this unless you have a specific reason not to.

### Typical test workflow
```bash
# Navigate to sandbox
cd test_output/sandbox/

# Run your test scenario
{TEST_SCENARIO_COMMANDS}

# Verify results
{VERIFICATION_COMMANDS}
```

### What to watch for
- **Data preservation**: After operations, all fields/values match expectations
- **Ordering**: Operations maintain expected ordering
- **Edge cases**: Boundary conditions handled correctly
- **Error handling**: Invalid inputs produce clear error messages

---

## 10. Operator Philosophy

This project values **practical reliability over idealized architecture**.

### Guiding Principles

1. **Safety first**: Data corruption is unacceptable. Validate everything.
2. **Surgical changes**: Make the smallest possible change that solves the problem.
3. **Verify in production-like conditions**: Real data, real environments.
4. **One thing at a time**: Don't mix behavior changes with refactoring.
5. **Backward compatibility**: Don't break existing users.
6. **Document the non-obvious**: If code depends on a subtle contract, write it down.

### What "Done" Looks Like

Work is complete when:
- The change solves the stated problem
- All validation steps pass (§8 checklist)
- No new bugs introduced in related areas
- Existing features continue working
- Tests document the expected behavior
- Future maintainers can understand why the change was made

---

## 11. Common Tasks and Patterns

### Task: Fixing a Bug

1. Write a failing test that demonstrates the bug
2. Identify root cause
3. Fix with smallest possible change
4. Verify test passes
5. Add regression test with real-world example
6. Validate per checklist (§8)

### Task: Adding a Feature

1. Create SOW with pass/fail criteria
2. Create feature branch
3. Implement incrementally with tests at each step
4. Update scenario test plan if behavior changed
5. Run full validation
6. Follow completion flow from SOW

### Task: Refactoring

1. Create SOW documenting what's changing and why
2. Add new code alongside old code
3. Wire new code into the system
4. Verify new code works
5. Convert old code to delegate to new code
6. Remove old code once delegation is proven
7. Grep for all stale references
