# AGENTS.md

Flake-based NixOS config for personal machines, with Home Manager as a NixOS module. Readability is important and matters as much as function. Layout and everyday commands are in `README.md`.

## Read first

- Games, launchers, Proton, `modules/gaming/`: `docs/games.md`
- Hyprland, Dux, keybinds, `modules/desktop/dux/`: `docs/dux.md`
- Firmware and other settings outside Nix: `hosts/<hostname>/bios.md`

## Never

- Commit secrets: passwords, tokens, keys, private hostnames or IPs, Wi-Fi details.
- Put hardware specs or personal details in shared files. `bios.md` may name hardware, but never serials, MACs, UUIDs, licence keys, passwords or location. Git identity stays the GitHub noreply address.
- Change `system.stateVersion` or `home.stateVersion`, or edit `hardware-configuration.nix`.
- Run `nh os switch`, `test` or `boot` without asking.
- Install imperatively (`nix-env`, `nix profile`, channels, `hyprpm`), run garbage collection or touch `/nix/store`.
- Bring app-owned state under Nix unasked: Dux files (`~/.config/hypr/dms/`, `~/.config/dms/settings.json`), VS Code settings, Firefox profile, keyrings, `~/.ssh/config.local`, anything in `~/Games`.

## Where things go

Ask "what does this belong to?", not "where is there space?".

- Every machine: `modules/core/` (system) or `modules/home/` (CLI user environment).
- One machine only: `hosts/<hostname>/default.nix`.
- One desktop's look or behaviour: `modules/desktop/<desktop>/`. Move it to `common.nix` only when a second desktop needs it.
- GUI apps: `modules/apps/`, listed in its `default.nix`.
- Drivers and device tools: `modules/hardware/<device>.nix`, imported one by one by each host.
- Software not in nixpkgs: `pkgs/<name>.nix`, used with `pkgs.callPackage`.

## Conventions

- One concern per file, starting with a one-line comment saying what it's for.
- A feature module carries its system and user side; user config goes in through `home-manager.sharedModules`.
- Hosts opt in by importing. Add `options.my.*` only if hosts need different values.
- Use `lib.mkDefault` for values a host may reasonably change.
- Prefer NixOS and Home Manager options over raw files, and nixpkgs over new inputs or overlays.
- Never hardcode the username or home path: use `user` or `config.home.homeDirectory`.
- Keep it plain enough for a Nix beginner: no file-level `with lib;`, deep `let` trees or clever abstractions.
- Keep comments short but meaningful; fragments are fine. Comment the why, or what a non-obvious name is for. Leave existing comments alone unless their code changes.
- No dead or commented-out code, and no config duplicated between hosts or desktops.

## Inputs

- Keep nixpkgs and Home Manager on the same release.
- Use `inputs.nixpkgs.follows` where an input takes nixpkgs. For third-party projects, prefer source only (`flake = false`) built with our `pkgs`.
- `flake.lock` changes belong with the input change that caused them.

## Workflow

1. Make edits directly, but keep the diff clear and easy to review: only what the task needs, no unrelated changes.
2. Verify before calling it done: `nix fmt`, then `nix flake check --no-build`. New files must be `git add`ed before the flake can see them.
3. For a full build: `nix build --no-link .#nixosConfigurations.<hostname>.config.system.build.toplevel`.
4. Update `README.md` or `docs/` when layout, commands or behaviour described there change.
5. Keep temporary files in the session scratchpad. Remove what you created (including `result` links, test prefixes and processes), and nothing else. If you're not sure where something came from, ask before deleting it. Say what was removed.

Never commit or push: the user reviews the diff and commits manually. Suggest a branch and PR for anything beyond a small fix, small focused commits with short imperative subjects, and removals in their own PR.
