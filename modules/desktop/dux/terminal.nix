# Terminal look: foot, prompt and greeting
{ pkgs, ... }:
{
  home.packages = with pkgs; [
    foot # terminal (Super+T / Super+Enter)
    fastfetch
  ];

  # Terminal: translucent foot, colours from Dux (include must stay last)
  xdg.configFile."foot/foot.ini".source = ./foot.ini;

  # Prompt look and terminal greeting
  xdg.configFile."starship.toml".source = ./starship.toml;
  programs.fish.interactiveShellInit = "set -g fish_color_autosuggestion 909090";
  programs.fish.functions.fish_greeting = "fastfetch";
}
