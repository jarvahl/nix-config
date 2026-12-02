---
name: agents
description: Use when adding or updating agent skills, prompts, or instructions. Route global resources to agent-config-workflow and keep local resources in the current repository.
---

# Agents

Use this skill to route agent-resource changes before editing files.

## When to use

Use this skill when a task involves:

- an agent skill;
- an agent prompt;
- `AGENTS.md`;
- global agent resources or linking.

## When not to use

Do not use this skill for:

- ordinary project code;
- NixOS configuration unrelated to agents;
- host-specific configuration;
- changes that are clearly local to the current repository.

## Routing

- For global skills, prompts, or shared instructions, use `agent-config-workflow`.
- For resources used only by `nix-config`, keep them in this repository.
- For host- or aspect-specific resources, keep them with that host or aspect.
- Never edit generated or linked files under `~/.agents` or `~/.pi/agent` directly.
