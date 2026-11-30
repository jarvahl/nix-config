# Browser automation

Use this workflow when the task requires a live browser, authenticated state,
JavaScript-rendered behavior, clicking, typing, screenshots, or human handoff.
Do not replace an explicit browser request with `web_search` or web fetching.

For simple public research with no interaction or browser state, `web_search` remains
the cheaper and faster tool.

Choose the smallest backend that satisfies the task:

| Tier | Backend | Use when |
| --- | --- | --- |
| 1 | Lightpanda | Fast DOM/HTTP automation; no screenshots, extensions, or human interaction |
| 2 | Obscura | Lightweight headless automation when Lightpanda compatibility is insufficient |
| 3 | Chromium + Waywire | Full Chrome compatibility, screenshots, persistent profiles, extensions, or human handoff |
| 4 | Firefox | Firefox-specific behavior is required; uses WebDriver BiDi rather than CDP |

Do not assume that the backends expose identical APIs. Do not migrate a session between
engines; open a new page and authenticate again if necessary.

## Lightpanda

Use the managed CDP process:

```sh
lightpanda serve --host 127.0.0.1 --port <port>
agent-browser --cdp <port> open https://example.com
agent-browser --cdp <port> snapshot
```

For direct launch, agent-browser also supports:

```sh
agent-browser --engine lightpanda open https://example.com
```

Lightpanda is headless and does not provide full Chrome behavior, real screenshots,
extensions, or normal persistent browser profiles.

## Obscura

Use Obscura when a lightweight headless browser is appropriate but Lightpanda is not
compatible with the target page:

```sh
obscura serve --host 127.0.0.1 --port <port>
agent-browser --cdp <port> open https://example.com
agent-browser --cdp <port> snapshot
```

## Chromium and human handoff

Start Chromium through Waywire with a unique profile, CDP port, and gateway port:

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

Expose only Waywire temporarily under a random instance path:

```sh
hash="$(head -c 32 /dev/urandom | sha256sum | cut -c1-12)"
path="/apps/browser-$hash"
tailscale serve --bg --https=<https-port> --set-path="$path" http://127.0.0.1:<waywire-port>
tailscale serve status
```

Give the user the resulting URL with `$path`. Keep CDP local. After confirmation,
revoke only this instance:

```sh
tailscale serve --https=<https-port> --set-path="$path" off
```

Continue using the same `agent-browser --cdp <cdp-port>` endpoint.

## Lifecycle

Use `pi-processes` for every long-running browser process. Check readiness before the
first browser command and inspect process logs instead of starting a duplicate. Give
each concurrent instance a unique CDP port and profile directory.

Stop processes through `pi-processes`, revoke Tailscale Serve access, and remove
temporary profiles only after confirming that no process still uses them.
