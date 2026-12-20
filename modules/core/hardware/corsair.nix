# Corsair peripherals, open-source replacements for iCUE.
{ pkgs, ... }:
{
  hardware.ckb-next.enable = true; # keyboard and mouse: lighting, macros, DPI
  services.hardware.openrgb.enable = true; # RGB on internal devices

  environment.systemPackages = [ pkgs.liquidctl ]; # AIO pump and fan control
}
