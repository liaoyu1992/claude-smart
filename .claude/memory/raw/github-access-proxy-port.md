---
name: github-access-proxy-port
description: Read local proxy settings from machine configuration when GitHub access fails
metadata:
  type: project
created: "2026-06-26"
updated: "2026-12-17"
---

When GitHub API access (e.g., `gh pr create`) fails due to network issues, inspect the current proxy environment and machine-local configuration. Use only a currently valid endpoint through `HTTPS_PROXY` / `HTTP_PROXY` for the affected commands. Do not store the endpoint or lists of probed ports in repository content; historical local endpoints are environment-specific, not stable shared knowledge.
