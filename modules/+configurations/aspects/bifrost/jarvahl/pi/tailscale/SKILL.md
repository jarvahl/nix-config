---
name: tailscale
description: Temporarily expose a Bifrost browser handoff through Tailscale Serve.
---

# Tailscale Serve

Use this skill only when a local Waywire browser must be handed to the user
through a temporary URL.

Generate a random path per handoff and expose only the local Waywire port:

```sh
hash="$(head -c 32 /dev/urandom | sha256sum | cut -c1-12)"
path="/apps/browser-$hash"
tailscale serve --bg --https=<https-port> --set-path="$path" http://127.0.0.1:<waywire-port>
tailscale serve status
```

Give the user the resulting URL. After confirmation, revoke only that instance:

```sh
tailscale serve --https=<https-port> --set-path="$path" off
```

Keep CDP local. Do not expose the CDP port or a broad host path.
