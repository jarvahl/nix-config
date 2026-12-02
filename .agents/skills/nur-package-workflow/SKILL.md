---
name: "nur-package-workflow"
description: "Adds and updates reusable Nix packages in the sibling jarvahl/nur-packages repository, then updates its flake input in nix-config."
---

# NUR package workflow

Use this skill for packages that should be reusable outside `nix-config`.

## Repository

Work in the sibling repository:

```text
../nur-packages
```

From `nix-config`, this resolves to:

```text
/home/jarvahl/nur-packages
```

Check that the directory is a Git repository. If it is missing, ask for confirmation before cloning:

```sh
git clone git@github.com:jarvahl/nur-packages.git ../nur-packages
```

Verify its remotes before editing:

- `origin` → `git@github.com:jarvahl/nur-packages.git`
- `upstream` → `https://github.com/nix-community/nur-packages-template.git`

Do not silently replace a different remote.

## Add or update a package

1. Inspect the upstream project, build system, source revision, license, supported platforms, and expected output.
2. Decide whether the package is reusable. Keep local wrappers, private configuration, and components that only make sense inside `nix-config` here.
3. In `../nur-packages`, create or update:
   ```text
   pkgs/<package-name>/default.nix
   ```
4. Register a new package in `../nur-packages/default.nix`.
5. Stage newly created paths before evaluating the NUR flake; untracked Nix files are invisible to Git-tree evaluation.
6. Run from `../nur-packages`:
   ```sh
   nix flake check
   nix build .#<package-name>
   ```
7. Read `../nur-packages/CONVENTIONS.md` before creating a commit. Follow its commit format.
8. Show the diff and ask before committing or pushing to the NUR repository.

## Update nix-config

After the package is committed and available from `origin`:

1. In `nix-config`, update the `nur` input to the desired revision.
2. Use the repository's generated-flake workflow when changing `flake-file.inputs`:
   ```sh
   nix run .#write-flake
   ```
3. Verify that `flake.nix` and `flake.lock` contain the intended input revision.
4. Check the package through the NixOS configuration or package consumer that uses it.
5. Keep the NUR repository commit and the `nix-config` input update as separate logical changes.

Do not copy the package expression into `nix-config` as a workaround.
