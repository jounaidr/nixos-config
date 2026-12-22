# Hyprland with Dux Shell (github.com/duxlabs-dev/dux-shell)
{
  imports = [ ../common.nix ];

  programs.hyprland = {
    enable = true;
    withUWSM = true; # run Hyprland as a systemd session
  };

  programs.dux-shell.enable = true;

  # Secrets store unlocked by the SDDM login
  services.gnome.gnome-keyring.enable = true;

  home-manager.sharedModules = [ ./home.nix ];
}
