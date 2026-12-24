# Steam/Proton/Wine-based launchers.
{ pkgs, ... }:
{
  imports = [ ./battlenet.nix ];

  programs.steam = {
    enable = true;
    extraCompatPackages = [ pkgs.proton-ge-bin ];
    remotePlay.openFirewall = true;
  };

  boot.kernelModules = [ "ntsync" ]; # Faster Windows thread syncing; Proton uses it when loaded

  programs.gamemode.enable = true; # Steam launch option: gamemoderun %command%
  programs.gamescope.enable = true;

  environment.systemPackages = with pkgs; [
    lutris # Battle.net
    mangohud # FPS overlay
    wineWow64Packages.stable
    winetricks
  ];
}
