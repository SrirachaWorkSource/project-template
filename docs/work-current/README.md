# Work in Progress

This directory holds active Statements of Work (SOWs) for features and bug fixes
currently under development.

## Convention

- Copy `../templates/SOW.template.md` here as `<short-name>.md`
- Commit the SOW as the **first commit** on your feature/bugfix branch
- The pre-commit hook enforces SOW presence on `feature/*` and `bugfix/*` branches

## Lifecycle

1. **Created**: When starting a non-trivial task
2. **Active**: Updated throughout development as a living document
3. **Completed**: Moved to `docs/work-history/` after merging to master/main

## Rules

- One SOW per feature/bugfix
- Fill in Problem Statement and Pass/Fail Criteria before writing code
- Keep the Work Log updated with chronological progress notes
- Don't delete — move to `work-history/` when complete
