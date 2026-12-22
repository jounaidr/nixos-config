# Corsair peripherals, open-source replacements for iCUE.
{ config, pkgs, ... }:
{
  hardware.ckb-next.enable = true; # keyboard and mouse: lighting, macros, DPI
  services.hardware.openrgb.enable = true; # RGB on internal devices

  # Service for ckb-next, button remaps are applied by the ckb-next app
  systemd.user.services.ckb-next = {
    description = "ckb-next (applies Corsair key and button remaps)";
    wantedBy = [ "graphical-session.target" ];
    partOf = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];
    serviceConfig = {
      ExecStart = "${config.hardware.ckb-next.package}/bin/ckb-next --background";
      Restart = "on-failure";
    };
  };

  environment.systemPackages = [ pkgs.liquidctl ]; # AIO pump and fan control
}
