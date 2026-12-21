# User dux destktop config
{ config, pkgs, ... }:
let
  # Dux stock Hyprland config
  stock = "${pkgs.dux-shell.src}/core/internal/config/embedded";
  terminal = "kitty";

  # Dux hyprland.lua with ./hyprland-user.lua appended
  hyprlandLua = pkgs.runCommand "hyprland.lua" { } ''
    cat ${stock}/hyprland.lua ${./hyprland-user.lua} > $out
  '';

  # Starting versions of the files for dux in ~/.config/hypr/dms/.
  dmsDefaults = pkgs.runCommand "dux-hypr-defaults" { } ''
    mkdir $out
    for name in colors layout binds-user outputs cursor input windowrules; do
      cp ${stock}/hypr-$name.lua $out/$name.lua
    done
    substitute ${stock}/hypr-binds.lua $out/binds.lua \
      --replace-fail '{{TERMINAL_COMMAND}}' '${terminal}'
  '';
in
{
  home.packages = with pkgs; [
    dux-files # file manager (Super+E)
    kitty # terminal (Super+T / Super+Enter)
  ];

  xdg.configFile."hypr/hyprland.lua".source = hyprlandLua;

  # ~/.config/hypr/dms/ owned by dux, cannot be overwritten by NixOS
  home.activation.duxHyprDefaults = config.lib.dag.entryAfter [ "writeBoundary" ] ''
    run mkdir -p "$HOME/.config/hypr/dms"
    for file in ${dmsDefaults}/*.lua; do
      target="$HOME/.config/hypr/dms/$(basename "$file")"
      [ -s "$target" ] || run install -m 644 "$file" "$target"
    done
  '';
}
