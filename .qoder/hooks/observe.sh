#!/usr/bin/env bash
# observe.sh - Qoder Observation Hook Entry Point
# Called by Qoder hooks (PreToolUse / PostToolUse)
# Usage: observe.sh <pre|post>
# Reads JSON from stdin (Qoder passes tool call data via stdin)
#
# Delegates to the shared Python script in .claude/bin/, passing .qoder as
# the base directory so observations are stored separately from Claude Code's.

set -euo pipefail

PHASE="${1:-post}"

# Resolve project root from this script's location (../.. from .qoder/hooks/)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"

QODER_DIR="$PROJECT_ROOT/.qoder"
CLAUDE_BIN="$PROJECT_ROOT/.claude/bin"

OBSERVE_PY="$CLAUDE_BIN/observe.py"
ROTATE_PY="$CLAUDE_BIN/observations_rotate.py"

# Read all stdin into a variable
INPUT=$(cat)

# Only process if we have actual input
if [ -z "$INPUT" ]; then
    exit 0
fi

# Delegate to Python script, passing phase and Qoder base dir
echo "$INPUT" | python3 "$OBSERVE_PY" "$PHASE" "$QODER_DIR" 2>/dev/null || true

# Also run rotation check (silently)
python3 "$ROTATE_PY" "$QODER_DIR" 2>/dev/null || true

exit 0
