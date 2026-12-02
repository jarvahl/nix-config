---
name: agent-config-workflow
description: Use when adding or updating global agent skills, prompts, or instructions in the agent-config repository. Do not use for project-local agent configuration.
---

# Agent config workflow

## When to use

Use this skill when a change should affect the user's agents across repositories:

- adding or updating a global skill;
- adding or updating a global prompt;
- changing shared global `AGENTS.md` instructions;
- changing the linking or layout of global agent resources.

## When not to use

Do not use this skill for:

- instructions that belong only to the current project;
- project-local skills or prompts;
- changes that should remain under `nix-config`;
- changes to generated files under `~/.agents` or `~/.pi/agent`.

## Repository

Work in the sibling repository:

```text
../agent-config
```

Resolve this path relative to the current `nix-config` checkout; do not assume a particular home directory.

Check that the directory is a Git repository and verify its remote before editing:

```sh
git -C ../agent-config remote -v
```

The expected remote is:

```text
origin → git@github.com:jarvahl/agent-config.git
```

Do not silently replace a different remote.

## Add or update a resource

1. Read `../agent-config/CONVENTIONS.md`.
2. Keep global resources independent of a specific project or host.
3. Add skills under:
   ```text
   skills/<skill-name>/SKILL.md
   ```
4. Add prompts under:
   ```text
   prompts/<prompt-name>.md
   ```
5. Keep shared global instructions in the repository-root `AGENTS.md`.
6. Use `./link.sh <agent-directory>` from `../agent-config` to expose resources locally for testing.
7. Do not edit the linked files directly under `~/.agents` or `~/.pi/agent`.

## Commit and push

From `../agent-config`:

1. Check the diff and verify the affected Markdown.
2. Follow `CONVENTIONS.md`.
3. Commit the focused change.
4. Push only when explicitly requested.
