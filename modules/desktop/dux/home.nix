# User dux desktop config
{ pkgs, ... }:
{
  imports = [
    ./hyprland.nix
    ./seeds.nix
    ./terminal.nix
  ];

  home.packages = with pkgs; [
    dux-files # file manager (Super+E)
    adw-gtk3 # GTK3 theme Dux recolours
  ];
}
