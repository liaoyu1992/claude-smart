---
name: verify
description: Run the project's CI validation checks locally (py_compile, YAML frontmatter, JSON validation) before committing. Use before pushing or opening a PR.
---

Run the full CI verification suite for this project. Report pass/fail for each step. If any step fails, fix the issue before reporting completion.

## Step 1: Syntax-check all CI-tracked Python files

```bash
python -m py_compile .claude/bin/observe.py
python -m py_compile .claude/bin/observations_rotate.py
python -m py_compile .claude/bin/auto-analyze-instincts.py
python -m py_compile .claude/bin/auto-evolve.py
python -m py_compile .claude/bin/extract_memory.py
python -m py_compile .claude/memory/embed.py
python -m py_compile .claude/memory/vector_store.py
python -m py_compile .claude/memory/inject_memory_context.py
```

## Step 2: Syntax-check pipeline scripts NOT in CI (CI gap)

```bash
python -m py_compile .claude/bin/consolidate_instincts.py
python -m py_compile .claude/bin/promote-to-team.py
python -m py_compile .claude/bin/adopt-instinct.py
python -m py_compile .claude/bin/sync-team.py
python -m py_compile .claude/bin/_gateway.py
```

## Step 3: Validate YAML frontmatter on team instincts

```bash
python -c "import yaml, glob; [yaml.safe_load(open(f).read().split('---')[2]) for f in glob.glob('.claude/homunculus/instincts/team/*.md')]"
```

## Step 4: Validate settings.local.json (if it exists)

```bash
test -f .claude/settings.local.json && python -c "import json; json.load(open('.claude/settings.local.json')); print('OK')" || echo "Skipped (untracked)"
```
