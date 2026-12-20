# Shared desktop environment config
{ pkgs, ... }:
{
  services.xserver.xkb.layout = "gb";
  security.rtkit.enable = true;
  
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
  };
  
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    noto-fonts
    noto-fonts-color-emoji
  ];

  home-manager.sharedModules = [ ./apps.nix ];
}
