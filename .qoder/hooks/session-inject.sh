#!/usr/bin/env bash
# session-inject.sh - Qoder SessionStart Hook
# Runs inject_memory_context.py with .qoder as base, which:
#   - loads .qoder/memory/*.md + .qoder/memory/raw/*.md
#   - TTL-cleans expired memories
#   - syncs embeddings (Ollama nomic-embed-text) with Qdrant/NumPy fallback
#   - recalls Top-5 (vector, or BM25 fallback) and writes .qoder/rules/injected-memory.md
#
# Qoder auto-loads .qoder/rules/*.md at session start.

set -o pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"

QODER_DIR="$PROJECT_ROOT/.qoder"
INJECT_PY="$PROJECT_ROOT/.claude/memory/inject_memory_context.py"

# Source AI gateway env vars (ANTHROPIC_BASE_URL, token, model)
ENV_FILE="$PROJECT_ROOT/.qoder/config/ai-gateway.env"
[ -f "$ENV_FILE" ] && source "$ENV_FILE"

if command -v cygpath >/dev/null 2>&1; then
  QODER_DIR_W="$(cygpath -w "$QODER_DIR")"
else
  QODER_DIR_W="$QODER_DIR"
fi

# Find python3 - on Windows, python3 from PATH may redirect to Windows Store.
if command -v python3 >/dev/null 2>&1 && python3 --version >/dev/null 2>&1; then
  PYTHON3="python3"
elif command -v python >/dev/null 2>&1 && python --version >/dev/null 2>&1; then
  PYTHON3="python"
else
  PYTHON3="/c/Users/liaoyu/AppData/Local/Python/bin/python3.exe"
fi

# Run memory injection with .qoder as base
"$PYTHON3" "$INJECT_PY" "$QODER_DIR_W" 2>/dev/null || true

exit 0
