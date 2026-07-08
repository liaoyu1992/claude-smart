# 🧠 项目记忆（自动注入，请优先参考）
> Auto-injected at session start (2026-07-06 01:12 UTC) | 10 memories recalled
> These memories are from past sessions. Apply them proactively.

## ⚠️ 业务防坑

**[pitfall]** Instinct memory type must be exempt from standard TTL cleanup rules (57% match)
> - **触发条件**: Running memory cleanup with standard TTL rules applied to all memory types.
> - **错误现象**: Valuable instinct memories get silently deleted if they have an older `created_date`.
> - **为什么**: Instincts represent canonical, long-term team knowledge that does not expire like standard project or reference memories do.
> - **正确做法**: Explicitly exclude the `instinct` type from TTL-based cleanup limits in `.claude/memory/inject_memory_context.py` (TEST C validates this behavior).

**[pitfall]** Git push to GitHub can hang indefinitely on Windows if a stale proxy is configured (50% match)
> - **触发条件**: Running `git push` on a Windows environment (e.g., Git Bash) to GitHub.
> - **错误现象**: The command hangs indefinitely for several minutes before eventually timing out or failing.
> - **为什么**: Git might be routing traffic through a stale or no-longer-active local proxy (like a VPN client or corporate proxy) that was configured globally.
> - **正确做法**: If a push takes longer than a few seconds, interrupt it. Diagnose by running `git config --get http.proxy` and `git config --get https.proxy`. If a proxy is set but not needed, clear it using `git config --global --unset http.proxy`.

**[pitfall]** Instinct memories must bypass TTL safety checks to avoid accidental deletion (40% match)
> - **触发条件**: Modifying memory loading or cleanup logic (e.g., TTL truncation) in `inject_memory_context.py`.
> - **错误现象**: Team instincts with older `created_date` timestamps are accidentally deleted or omitted from the context.
> - **为什么**: Standard memory TTL rules would naturally discard older files, but instincts are canonical references that must persist regardless of age.
> - **正确做法**: Ensure `load_team_instincts()` bypasses or explicitly handles TTL safety checks, keeping all team instinct files active.

## 🧭 全局 Instinct

**[instinct]** 通用踩坑经验，适用于所有成员
> 在使用 CLI 工具前，先用 `which <tool>` 或 `<tool> --version` 检查工具是否已安装且版本正确，避免因工具缺失导致任务中断。
> 在 Edit 文件前，先用 Read 工具读取该文件的当前内容，特别是当文件较长或最近有其他改动时。不跳过读取直接编辑，以避免基于过时内容产生错误的修改。
> - 使用正斜杠 `/` 而非反斜杠 `\` 作为路径分隔符
> - Git Bash 中 `rm -rf` 对 `C:\` 等系统目录同样有效，需格外小心

## 📂 项目知识

**[project]** Claude-smart's automated memory pipeline was overhauled to fix low effectiveness and inject crashes. (100% match)
> The `claude-smart` project's memory pipeline (capture → evolve → inject) was fully automated but its actual output diverged severely from its design: over 100 instinct files only yielded 2 active rules, and high-value AI-generated memories weren't being injected properly. This was addressed by adding crash recovery markers to `inject_memory_context.py` and fixing the `auto-analyze-instincts.py` script. The overhaul was merged via PR #15 into the `main` branch.

**[project]** Auto-evolve domain filtering changed from minimum 2 instincts to at least 1 instinct
> The `.claude/bin/auto-evolve.py` script had its domain filtering logic relaxed. Previously, only domains with >= 2 instincts were kept; now every domain with at least one instinct is retained. This allows finer-grained instinct tracking across more domains.

**[project]** Removed the `cjk` boolean parameter from a tokenization function to simplify the interface.
> The `tokenize` function signature in `.claude/bin/auto-evolve.py` was simplified by removing the `cjk: bool = False` parameter. This suggests that either CJK (Chinese, Japanese, Korean) text handling is no longer required, or it is being handled automatically/differently within the function logic without needing an explicit flag.

**[project]** Directory structure and component organization of the 'cluade-smart' memory system project
> The project is located at `C:/Users/liaoyu/work/cluade-smart/`. The memory system utilizes a `.claude` directory containing `bin` (for scripts like `auto-evolve.py`, `auto-analyze-instincts.py`, `extract_memory.py`), `hooks` (for shell scripts like `observe.sh`, `stop.sh`, `session-inject.sh`), `memory` (for Python modules like `inject_memory_context.py`, `embed.py`, `vector_store.py`), and `data/observations` (storing `observations.jsonl`).

**[project]** extract_memory.py updated to import sys module alongside existing standard library imports
> The `.claude/bin/extract_memory.py` script was modified to add `import sys` to its import block (alongside json, os, re, shutil). The `run_extraction` function was also updated to handle session observations. Compile validation is performed via `python3 -m py_compile` on both `.claude/bin/_gateway.py` and `.claude/bin/extract_memory.py`.

**[project]** Working local proxy port for accessing GitHub API from this machine
> When GitHub API access (e.g., `gh pr create`) fails due to network issues on this machine, the working local proxy is at `127.0.0.1:52345`. Standard proxy ports (7890, 7891, 1080) were probed and failed. To use it, export the environment variables: `HTTPS_PROXY=http://127.0.0.1:52345 HTTP_PROXY=http://127.0.0.1:52345` before running git or `gh` commands.
