# Hyprland config: Dux's stock file, the overview plugin, then our own settings
{ pkgs, inputs, ... }:
let
  # Dux stock Hyprland config
  stock = "${pkgs.dux-shell.src}/core/internal/config/embedded";

  scrollOverview = pkgs.callPackage ../../../../pkgs/scroll-overview.nix {
    src = inputs.scroll-overview;
  };

  # Dux hyprland.lua, then plugin loads, then ./hyprland-user.lua
  hyprlandLua = pkgs.runCommand "hyprland.lua" { } ''
    {
      cat ${stock}/hyprland.lua
      echo 'hl.plugin.load("${scrollOverview}/lib/libscrolloverview.so")'
      cat ${./hyprland-user.lua}
    } > $out
  '';
in
{
  xdg.configFile."hypr/hyprland.lua".source = hyprlandLua;
}
