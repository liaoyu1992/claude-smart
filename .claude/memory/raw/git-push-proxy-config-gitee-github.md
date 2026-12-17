---
name: git-push-proxy-config-gitee-github
description: Apply host-specific proxy routing without hard-coding local endpoints
metadata:
  type: workflow
created: "2026-06-26"
updated: "2026-12-17"
---

Remote hosts may require different proxy routing. For a host that requires a proxy, obtain the endpoint from local configuration and set `HTTPS_PROXY` / `HTTP_PROXY` for that command. For a host that requires direct access, run the command with `env -u HTTPS_PROXY -u HTTP_PROXY -u https_proxy -u http_proxy`. Verify the routing behavior instead of assuming it, and never record the actual proxy host or port in repository content.
