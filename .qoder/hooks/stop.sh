#!/usr/bin/env bash
# stop.sh - Qoder SessionEnd analysis pipeline (Stop Hook entry point)
#
# Runs the five self-learning scripts in sequence, each independently
# fault-tolerant (|| true). All scripts are shared from .claude/bin/ but
# operate on .qoder/ data (passed as base dir).
#
# Usage: bash stop.sh

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"

QODER_DIR="$PROJECT_ROOT/.qoder"
CLAUDE_BIN="$PROJECT_ROOT/.claude/bin"

# Source AI gateway env vars (ANTHROPIC_BASE_URL, token, model)
ENV_FILE="$PROJECT_ROOT/.qoder/config/ai-gateway.env"
[ -f "$ENV_FILE" ] && source "$ENV_FILE"

# 1. Analyze observations -> instinct files (statistical detectors + AI semantic)
python3 "$CLAUDE_BIN/auto-analyze-instincts.py" "$QODER_DIR" 2>/dev/null || true
# 2. Aggregate high-confidence instincts -> .qoder/rules/auto-evolved.md
python3 "$CLAUDE_BIN/auto-evolve.py" "$QODER_DIR" 2>/dev/null || true
# 3. Extract knowledge memories -> .qoder/memory/raw/
python3 "$CLAUDE_BIN/extract_memory.py" "$QODER_DIR" 2>/dev/null || true
# 4. Consolidate instincts -> GC deprecated backlog, merge near-dups, prune noise
python3 "$CLAUDE_BIN/consolidate_instincts.py" "$QODER_DIR" 2>/dev/null || true
# 5. Promote high-confidence instincts -> team review candidates (gitignored)
python3 "$CLAUDE_BIN/promote-to-team.py" "$QODER_DIR" 2>/dev/null || true

exit 0
