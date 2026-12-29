# Hyprland and Dux

The desktop is Hyprland, run under UWSM, with the Dux shell. Everything for it is in `modules/desktop/dux/`.

## Hyprland config

- Hyprland 0.57+ is configured in **Lua** (`hl.config`, `hl.bind`, `hl.dsp.*`), not hyprlang. Check option and dispatcher names against the Hyprland version in nixpkgs.
- Nix builds `~/.config/hypr/hyprland.lua` from three parts: Dux's stock file, the plugin loads, then `hyprland/hyprland-user.lua`. Personal settings go in `hyprland-user.lua`.
- Before adding a keybind, check that Dux doesn't already use it. Its binds are in `hypr-binds.lua`, in `pkgs.dux-shell.src` under `core/internal/config/embedded/`.
- Keys that games also use go in the `fkeyBinds` list (see [games.md](games.md#windows-and-keys)).
- Colours follow the wallpaper through Dux's theming (matugen). Use palette colour names, not fixed hex values.

## Plugins

Build plugins against our own Hyprland with `pkgs.hyprlandPlugins.mkHyprlandPlugin`, and load them with `hl.plugin.load` in `hyprland/default.nix`. `pkgs/scroll-overview.nix` is the example. Don't use `hyprpm`.

## Files Dux owns

Dux rewrites these from its settings menu:

- `~/.config/hypr/dms/*.lua`
- `~/.config/dms/settings.json`
- `~/.local/state/dms/session.json` (includes the lock screen layout)

Nix only copies starting versions when they are missing (`seeds/`). Don't manage them declaratively.

To refresh `seeds/settings.json` and `seeds/session.json`, copy over what changed in the live files, but leave out:

- `dmsWindowsFloatingSeeded`, which would skip a setup step on new machines
- home paths and monitor names
- the wallpaper and launcher history

If a seeded file was deleted by hand, `systemctl restart home-manager-<user>.service` recreates it. A rebuild won't, because Home Manager doesn't run again when nothing changed.

## Trying and applying changes

- Try a setting live with `hyprctl eval '<lua>'`. `hyprctl reload` undoes it.
- After a rebuild, `hyprctl reload` applies config changes.
- New plugins, keyring or PAM changes, and session services need a log out and back in.
- Many apps accept one-off overrides, such as `foot -o section.key=value`.
