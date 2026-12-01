---
name: browser
description: Choose and use the smallest Bifrost browser automation workflow.
---

# Browser automation

Use this skill when the user asks to browse, open, inspect, click, fill, log in,
take a screenshot, use an authenticated session, or interact with a live website.

For public research without interaction or browser state, use `web_search` instead.
Read `pi-processes` before starting a long-running browser process.

Choose the smallest backend:

| Backend | Use when |
| --- | --- |
| Lightpanda | Fast DOM/HTTP automation without screenshots, extensions, or human interaction |
| Obscura | Lightweight headless automation when Lightpanda is incompatible |
| Chromium + Waywire | Full Chrome, screenshots, extensions, persistent profiles, or human handoff |
| Firefox | Firefox-specific behavior is required |

Before using Chromium or human handoff, read the `waywire` skill and, when exposing
the handoff externally, the `tailscale` skill. Do not expose CDP outside loopback.

## Lightpanda

```sh
lightpanda serve --host 127.0.0.1 --port <port>
agent-browser --cdp <port> open https://example.com
agent-browser --cdp <port> snapshot
```

For direct launch:

```sh
agent-browser --engine lightpanda open https://example.com
```

Lightpanda is headless and does not provide full Chrome behavior, real screenshots,
extensions, or normal persistent profiles.

## Obscura

```sh
obscura serve --host 127.0.0.1 --port <port>
agent-browser --cdp <port> open https://example.com
agent-browser --cdp <port> snapshot
```

## Firefox

Use the Firefox browser bridge when Firefox-specific behavior is required. Do not
switch engines mid-session; open a new page and authenticate again.

## Lifecycle

Use `pi-processes` for every long-running browser process. Check readiness before
the first browser command and inspect process logs instead of starting a duplicate.
Give each concurrent instance a unique CDP port and profile directory.

Stop processes through `pi-processes` and remove temporary profiles only after
confirming that no process still uses them.
