# Steam/Proton/Wine-based launchers.
{ pkgs, ... }:
{
  programs.steam = {
    enable = true;
    extraCompatPackages = [ pkgs.proton-ge-bin ];
    remotePlay.openFirewall = true;
  };

  programs.gamemode.enable = true; # Steam launch option: gamemoderun %command%
  programs.gamescope.enable = true;

  # Run AppImages directly
  programs.appimage = {
    enable = true;
    binfmt = true;
  };

  environment.systemPackages = with pkgs; [
    lutris # Battle.net
    mangohud # FPS overlay
    wineWow64Packages.stable
    winetricks
  ];
}
