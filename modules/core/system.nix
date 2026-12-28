# Machine basic config
{ pkgs, hostname, ... }:
{
  boot.loader = {
    systemd-boot = {
      enable = true;
      configurationLimit = 10; # Max generations for boot
    };
    efi.canTouchEfiVariables = true;
  };

  networking = {
    hostName = hostname;
    networkmanager.enable = true;
  };

  time.timeZone = "Europe/London";
  i18n.defaultLocale = "en_GB.UTF-8";
  console.keyMap = "uk";

  zramSwap.enable = true; # Compressed swap RAM
  services.fwupd.enable = true; # Firmware updates: fwupdmgr update

  environment.systemPackages = with pkgs; [
    curl
    wget
    git
    vim
    pciutils
    usbutils
  ];
}
