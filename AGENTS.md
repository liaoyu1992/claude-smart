# AGENTS.md

This file provides guidance to the AI agent when working with code in this repository.

## What This Project Is

**claude-smart** is a Claude Code self-evolution & memory system — NOT a traditional application. There is no build step, web server, or compiled binary. The product is a set of Python scripts and bash hooks under `.claude/` that give Claude Code persistent memory and learned behavioral patterns.

Pipeline: Observe (hooks → observe.py) → Distill (auto-analyze + extract_memory) → Aggregate (auto-evolve + consolidate) → Inject (inject_memory_context.py + Qdrant) → Auto-load next session.

Full architecture and setup: @README.md

## Shared Learning (Agent-Agnostic)

- At the start of a task, read `docs/learning/LEARNING.md`; open only the entries whose trigger conditions match the task.
- Apply each lesson within its stated scope. Current user instructions and project-specific requirements take precedence.
- `docs/learning/` is the canonical source for reusable, privacy-sanitized lessons. Keep Claude Code-specific behavior and injection rules under `.claude/`; do not duplicate the same lesson body in both places.
- Before adding a lesson, search the index and existing entries for duplicates. Record the trigger, cause, action, verification, evidence scope, and limitations; distinguish proposals from implemented or verified results.
- Never include credentials, private configuration values, local paths, device identifiers, or project-business details in shared lessons. Automated systems may propose candidates, but a person reviews them before publication or commit.

## Language & Runtime

- Python 3.12+ scripts + bash hooks. No manifest file (no package.json, requirements.txt, pyproject.toml).
- Install deps manually: `pip install qdrant-client numpy requests pyyaml`
- CI uses Python 3.12 — code must stay compatible with 3.12 even if local Python is newer.

## Code Style

- **Ruff** (`ruff.toml`): `python -m ruff check .claude/` to lint, `python -m ruff format .claude/` to format.
- Config: line-length 120, rules E/F/W, E501 (line length) ignored.
- Run `pip install ruff` if not already installed.

## Verification (the only test gate)

CI (`.github/workflows/ci.yml`) runs these checks. Run `/verify` locally before committing.

**CI gap:** `consolidate_instincts.py`, `promote-to-team.py`, `adopt-instinct.py`, `sync-team.py`, and `_gateway.py` are NOT in CI's py_compile list. Syntax-check any of these you change.

## Critical Rules

1. **Never shell out to `claude` from inside hooks.** A nested `claude -p` deadlocks while a session holds Claude Code's shared state. AI analysis from hooks must POST `/v1/messages` via `.claude/bin/_gateway.py` over HTTPS.

2. **All hook scripts must be fault-tolerant.** Use `|| true` on every command in the stop pipeline. One transient failure (e.g., HTTP 529) must not cascade and wipe a session's learning.

3. **Don't commit auto-generated files.** These are gitignored: `data/`, `qdrant/`, `homunculus/instincts/personal/`, `rules/auto-evolved.md`, `rules/injected-memory.md`, `promote-candidates.md`, `settings.local.json`.

## Git Conventions

- **Conventional Commits:** `type(scope): subject` — types: feat, fix, docs, ci, chore, refactor; scopes: memory, evolve, team, hooks, deps, ci.
- **Squash-merge** all PRs; PR number appended: `(#N)`.
- **Branch naming:** `<type>/<short-description>`.

## Environment

- **Ollama** with `nomic-embed-text` pulled for semantic vector search. Without it, degrades to BM25 keyword search.
- **`ANTHROPIC_AUTH_TOKEN`** (or `ANTHROPIC_API_KEY`), **`ANTHROPIC_BASE_URL`**, **`ANTHROPIC_DEFAULT_OPUS_MODEL`** power AI analysis in `_gateway.py`.
- **`TEAM_CANONICAL_DIR`** and **`TEAM_SYNC_TARGETS`** control cross-repo instinct syncing.

## Windows Gotchas

- `python3` redirects to the Microsoft Store stub — prefer `python` on Windows.
- If GitHub access requires a machine-local proxy, obtain its endpoint from local configuration or environment variables; do not hard-code or commit proxy hosts or ports.
