---
name: claude-smart-network-proxy-workflow
description: Use local proxy configuration for network commands without storing endpoints
metadata:
  type: workflow
created: "2026-06-26"
updated: "2026-12-17"
---

When network-dependent commands (like `git push`, `gh pr create`, or API requests) fail because of proxy routing, read the proxy endpoint from machine-local configuration or environment variables and set `HTTPS_PROXY` / `HTTP_PROXY` only for the commands that require it. Do not hard-code proxy hosts or ports in repository documentation or memories. If a direct connection is intended, verify that no stale proxy variables remain.
