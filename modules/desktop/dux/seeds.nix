# Starting versions of files Dux owns: copied only when missing, never overwritten
{ config, pkgs, ... }:
let
  # Dux stock Hyprland config
  stock = "${pkgs.dux-shell.src}/core/internal/config/embedded";
  terminal = "foot";

  # Starting versions of the files for dux in ~/.config/hypr/dms/.
  dmsDefaults = pkgs.runCommand "dux-hypr-defaults" { } ''
    mkdir $out
    for name in colors layout binds-user outputs cursor input windowrules; do
      cp ${stock}/hypr-$name.lua $out/$name.lua
    done
    substitute ${stock}/hypr-binds.lua $out/binds.lua \
      --replace-fail '{{TERMINAL_COMMAND}}' '${terminal}'
  '';

  # Wallpaper is set here because because Dux needs its full path
  wallpaper = "${config.home.homeDirectory}/Pictures/Wallpapers/gundam.png";
  session = pkgs.writeText "session.json" (
    builtins.toJSON (pkgs.lib.importJSON ./seeds/session.json // { wallpaperPath = wallpaper; })
  );
in
{
  # ~/.config/hypr/dms/ owned by dux, cannot be overwritten by NixOS
  home.activation.duxHyprDefaults = config.lib.dag.entryAfter [ "writeBoundary" ] ''
    run mkdir -p "$HOME/.config/hypr/dms"
    for file in ${dmsDefaults}/*.lua; do
      target="$HOME/.config/hypr/dms/$(basename "$file")"
      [ -s "$target" ] || run install -m 644 "$file" "$target"
    done
  '';

  # Dux settings menu: starting values for new machines, owned by Dux once copied
  home.activation.duxSettingsDefaults = config.lib.dag.entryAfter [ "writeBoundary" ] ''
    settings="$HOME/.config/dms/settings.json"
    session="$HOME/.local/state/dms/session.json"
    run mkdir -p "$(dirname "$settings")" "$(dirname "$session")" "$(dirname "${wallpaper}")"
    [ -s "$settings" ] || run install -m 644 ${./seeds/settings.json} "$settings"
    [ -s "$session" ] || run install -m 644 ${session} "$session"
    [ -s "${wallpaper}" ] || run install -m 644 ${./seeds/gundam.png} "${wallpaper}"
  '';
}
