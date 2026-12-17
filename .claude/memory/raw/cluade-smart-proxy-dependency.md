---
name: cluade-smart-proxy-dependency
description: Resolve network proxy settings locally without persisting endpoints
metadata:
  type: workflow
created: "2026-06-26"
updated: "2026-12-17"
---

When network-dependent commands (like `git push`, `gh pr create`, or API calls) require a local proxy, obtain the current endpoint from machine-local configuration and export `HTTPS_PROXY` / `HTTP_PROXY` for that invocation. Proxy availability is environment-specific; do not store the host, port, or an assumption that every network command requires a proxy in shared project knowledge.
