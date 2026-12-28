# Hyprland with Dux Shell (github.com/duxlabs-dev/dux-shell)
{ config, user, ... }:
{
  imports = [ ../common.nix ];

  programs.hyprland = {
    enable = true;
    withUWSM = true; # run Hyprland as a systemd session
  };

  programs.dux-shell.enable = true;

  # Services Dux's widgets rely on; its module doesn't enable them itself
  services.udisks2.enable = true; # mounting USB sticks and other drives
  services.upower.enable = true; # battery levels
  services.power-profiles-daemon.enable = true; # power profile switcher
  services.geoclue2.enable = true; # location, e.g. for automatic night mode

  # Dux's own login screen (greetd), so login looks like the desktop
  services.displayManager.dux-greeter = {
    enable = true;
    compositor.name = "hyprland";
    # Wallpaper, colours and settings are copied from the user's Dux each time greetd starts
    configHome = config.users.users.${user}.home;
    # Replaces the greeter's built-in Hyprland config; UK layout so the password types right
    compositor.customConfig = ''
      hl.env("DMS_RUN_GREETER", "1")
      hl.config({
        misc = { disable_hyprland_logo = true },
        input = { kb_layout = "gb" },
      })
    '';
  };

  # Secrets store unlocked at login (greetd uses the same PAM login stack)
  services.gnome.gnome-keyring.enable = true;

  home-manager.sharedModules = [ ./home.nix ];
}
