---
name: waywire
description: Run Chromium through Waywire for full browser automation or human handoff.
---

# Waywire

Use this skill when browsing needs full Chromium compatibility, screenshots,
extensions, persistent profiles, or a human handoff.

Read the `tailscale` skill before exposing a handoff URL. Read `pi-processes`
before starting the gateway or Chromium.

Start each instance with a unique profile and local CDP endpoint:

```sh
waywire-gateway \
  --listen 127.0.0.1:<waywire-port> \
  --compositor waywire-compositor \
  --public-url https://<tailscale-host>:<https-port> \
  -- chromium \
    --remote-debugging-address=127.0.0.1 \
    --remote-debugging-port=<cdp-port> \
    --user-data-dir=<profile-dir>
```

Keep CDP on loopback. Use `agent-browser --cdp <cdp-port>` for the session.
Use `pi-processes` for the gateway and Chromium; do not start duplicates.
