---
name: "packaging"
description: "Routes Nix package work to the appropriate workflow. Use when adding, updating, reviewing, or moving a package."
---

# Packaging

Route package-related work before editing files.

## Routing

- For a package from a public project, use [nur-package-workflow](../nur-package-workflow/SKILL.md).
- For an existing package expression that needs a new initial derivation, also use the `nix-package-init` skill.
- For a package that is only a local component of `nix-config`, keep it in this repository rather than moving it to NUR.
- For package commits, read the target repository's `CONVENTIONS.md` before committing.

Do not duplicate the detailed NUR workflow here.
