# User Caelestia desktop config
{ inputs, pkgs, ... }:
let
  dots = inputs.caelestia-dots;
in
{
  home.packages = with pkgs; [
    caelestia-shell
    caelestia-cli

    # Called by the dotfiles' keybinds and autostart
    cliphist
    fastfetch
    foot
    # gammastep - auto switch nightlight
    hyprpicker
    pwvucontrol
    trash-cli
    wl-clipboard

    # Theme
    adw-gtk3
    bibata-cursors
    darkly
    papirus-icon-theme
    qtengine
  ];

  xdg.configFile = {
    # Hyprland config from the pinned dotfiles. Linked file by file rather than as one folder,
    # because the shell writes the current colour scheme into ~/.config/hypr/scheme/.
    "hypr/hyprland.lua".source = "${dots}/hypr/hyprland.lua";
    "hypr/variables.lua".source = "${dots}/hypr/variables.lua";
    "hypr/hyprland".source = "${dots}/hypr/hyprland";
    "hypr/utils".source = "${dots}/hypr/utils";
    "hypr/scheme/default.lua".source = "${dots}/hypr/scheme/default.lua";

    # Personal overrides, loaded by the dotfiles' hyprland.lua.
    "caelestia/hypr-vars.lua".source = ./hypr-vars.lua;
    "caelestia/hypr-user.lua".source = ./hypr-user.lua;

    "uwsm".source = "${dots}/uwsm";
    "foot".source = "${dots}/foot";
    "fastfetch".source = "${dots}/fastfetch";
    "starship.toml".source = "${dots}/starship.toml";
    "fish/functions/fish_greeting.fish".source = "${dots}/fish/functions/fish_greeting.fish";
  };

  # The Caelestia-specific parts of the dotfiles' fish config.
  programs.fish.interactiveShellInit = ''
    # Terminal colours from the shell's current scheme
    cat ~/.local/state/caelestia/sequences.txt 2>/dev/null

    # Lets foot jump between prompts
    function mark_prompt_start --on-event fish_prompt
        echo -en "\e]133;A\e\\"
    end
  '';
}
