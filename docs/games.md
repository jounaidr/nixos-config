# Games

Nix provides the tools and the launch commands. Game files, Wine prefixes and logins are left to the launchers.

## Storage

Games live in `~/Games`, on the fastest drive. It is its own btrfs subvolume, so snapshots and backups of `/home` can leave it out.

```
~/Games/
  <game>/                Game files, one folder per install
  prefixes/<launcher>/   One Wine prefix per launcher; disposable
```

- Use short game folder names without spaces, unless the launcher insists on its own (Battle.net: `World of Warcraft`).
- Keep game files outside the prefix. A broken prefix can then be deleted and reinstalled without downloading the games again.
- Inside Wine, `~/Games/<game>` is `Z:\home\<user>\Games\<game>`.

## Steam games

Steam runs them with Proton-GE, set up in `modules/gaming/default.nix`. Steam manages its own library, so nothing per game goes in Nix.

## Other launchers

Each launcher gets one module, `modules/gaming/<launcher>.nix`, listed in the `imports` of `modules/gaming/default.nix`. Prefer this over Lutris or Heroic, so the setup lives in this repo and not in an app's database.

Copy the shape of `modules/gaming/battlenet.nix`: one command that sets up its own prefix, installs the launcher on first run, and starts it with `umu-run`. When writing a new one:

- Use Proton-GE from nixpkgs (`PROTONPATH`), not one that umu downloads.
- Keep every file the launcher must open under `$HOME`. umu runs Proton in a container that can't see the host's `/tmp`.
- Don't wrap `umu-run` in `gamemoderun`. Its preload library isn't visible in the container.
- Set `PROTON_USE_XALIA=0`. Proton's gamepad UI helper crash-loops on some launcher windows.
- Don't refer to a particular host or drive.
- Don't add commands for single games. A `wow` command was tried and removed: it only opened Battle.net, and the game still had to be started there.

New games for an existing launcher are installed from that launcher, with no change here. A plain `.exe` without a launcher gets the same kind of module. Share the `umu-run` boilerplate only once a second module repeats it.

## Moving a game from Windows

Don't run games from NTFS. Copy them over instead:

1. Mount the Windows drive read-only: `udisksctl mount -b /dev/<part> -o ro`.
2. Find the game's root folder. For Battle.net games it contains `.build.info`.
3. Copy it with `rsync -ah --info=progress2`, excluding `Cache/`, `Logs/` and `Errors/`. Addons and settings (`Interface/AddOns`, `WTF`) come across too.
4. Point the launcher at the copy.

Battle.net's "Locate the game" rejects copied installs (agent error 2800). Click **Install** and choose `~/Games` instead: it finds the existing files in `~/Games/World of Warcraft` and only verifies or patches them.

## Windows and keys

- Proton windows have the class `steam_app_<id>`, where `<id>` is `GAMEID` without its `umu-` prefix. Battle.net and every game it starts share `steam_app_battlenet`, so window rules must also match the title.
- Window rules belong to the desktop, in `modules/desktop/<desktop>/`.
- The mouse sends F-keys, which are desktop actions outside games and ability keys inside them. `hyprland-user.lua` keeps those binds in the `fkeyBinds` list and disables them while a game has focus. Add any new desktop bind on a key that games use to that list.
