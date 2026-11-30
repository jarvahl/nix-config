---
name: apps
description: Select the Bifrost application workflow and read its focused reference.
---

# Bifrost apps

Use the table below to select the smallest applicable workflow. Read the linked
reference before starting a long-running process or changing external access.

| App | Reference |
| --- | --- |
| Browser automation and human handoff | `references/browser.md` |
| Backend selection | `references/browser.md` |

## Tool choice

Use the browser workflow when the user asks to browse, open, inspect, click, fill,
log in, screenshot, or interact with a live website. Do not substitute `web_search`
or web fetching just because they can retrieve public text.

Use `web_search` for research and public fact lookup only when no live browser state,
JavaScript interaction, authentication, screenshot, or human handoff is needed.

Use `pi-processes` for every long-running process. Keep browser CDP endpoints on
loopback and clean up processes and temporary access after the task.
