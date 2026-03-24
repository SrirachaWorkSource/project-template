#!/bin/bash
# ─────────────────────────────────────────────────────────────────────
# Project Setup Script
# ─────────────────────────────────────────────────────────────────────
# Run this once after cloning to configure git hooks and verify
# the development environment.
# ─────────────────────────────────────────────────────────────────────

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "┌─────────────────────────────────────────────────────────────┐"
echo "│  Project Setup                                              │"
echo "└─────────────────────────────────────────────────────────────┘"
echo ""

# 1. Configure git hooks
echo "→ Configuring git hooks..."
git config core.hooksPath hooks/
chmod +x hooks/pre-commit hooks/pre-push
echo "  ✓ Git hooks configured (hooks/)"

# 2. Create required directories
echo "→ Creating directory structure..."
mkdir -p docs/work-current
mkdir -p docs/work-history
mkdir -p docs/scenario-test-plan/test-artifacts
mkdir -p test_output/sandbox
mkdir -p .tmp
echo "  ✓ Directories created"

# 3. Verify hooks
echo "→ Verifying hook configuration..."
HOOKS_PATH="$(git config core.hooksPath)"
if [ "$HOOKS_PATH" = "hooks/" ]; then
    echo "  ✓ Hooks path verified: $HOOKS_PATH"
else
    echo "  ✗ Hooks path unexpected: $HOOKS_PATH"
    exit 1
fi

echo ""
echo "┌─────────────────────────────────────────────────────────────┐"
echo "│  ✓ Setup complete                                           │"
echo "│                                                             │"
echo "│  Git hooks:                                                 │"
echo "│    pre-commit  → SOW enforcement on feature/bugfix branches │"
echo "│    pre-push    → Test evidence tag check on master/main     │"
echo "│                                                             │"
echo "│  Next steps:                                                │"
echo "│    1. Read docs/prompts/GENERAL_WORK_PROMPT.prompt.md       │"
echo "│    2. Customize the template for your project               │"
echo "│       (see TEMPLATE_USAGE.md for guidance)                  │"
echo "└─────────────────────────────────────────────────────────────┘"
