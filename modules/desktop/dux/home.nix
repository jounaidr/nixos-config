# User dux destktop config
{ config, pkgs, ... }:
let
  # Dux stock Hyprland config
  stock = "${pkgs.dux-shell.src}/core/internal/config/embedded";
  terminal = "foot";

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
    foot # terminal (Super+T / Super+Enter)
    fastfetch
    adw-gtk3 # GTK3 theme Dux recolours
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

  # Terminal: translucent foot, colours from Dux (include must stay last)
  xdg.configFile."foot/foot.ini".text = ''
    [scrollback]
    lines=10000

    [cursor]
    style=beam
    beam-thickness=1.5

    [colors-dark]
    alpha=0.78
    blur=yes

    [main]
    shell=fish
    font=JetBrains Mono Nerd Font:size=12
    pad=25x25
    dpi-aware=no
    include=~/.config/foot/dank-colors.ini
  '';

  # Prompt look and terminal greeting
  xdg.configFile."starship.toml".source = ./starship.toml;
  programs.fish.interactiveShellInit = "set -g fish_color_autosuggestion 909090";
  programs.fish.functions.fish_greeting = "fastfetch";
}