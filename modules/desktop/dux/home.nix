# User dux desktop config
{ pkgs, ... }:
{
  imports = [
    ./hyprland
    ./seeds
    ./terminal
  ];

  home.packages = with pkgs; [
    dux-files # file manager (Super+E)
    adw-gtk3 # GTK3 theme Dux recolours
    kdePackages.breeze-icons # icon theme
  ];

  home.pointerCursor = {
    enable = true;
    package = pkgs.kdePackages.breeze;
    name = "breeze_cursors";
    size = 24;
  };
}
