# Hyprland with the Caelestia shell and dotfiles (github.com/caelestia-dots)
{
  imports = [ ../common.nix ];

  programs.hyprland = {
    enable = true;
    withUWSM = true; # run Hyprland as a systemd session
  };

  security.soteria.enable = true; # polkit agent, password prompts for admin actions
  services.gnome.gnome-keyring.enable = true; # secrets store the dotfiles start at login
  services.geoclue2.enable = true; # location info
  programs.thunar.enable = true; #  file manager

  home-manager.sharedModules = [ ./home.nix ];
}
