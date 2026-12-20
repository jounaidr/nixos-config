# Stormwind machine deployment, dual-boot with Windows.
{
  imports = [
    ./hardware-configuration.nix

    ../../modules/core
    ../../modules/desktop/plasma.nix
    ../../modules/desktop/caelestia
    ../../modules/hardware/bluetooth.nix
    ../../modules/hardware/nvidia.nix
    ../../modules/hardware/corsair.nix
    ../../modules/gaming.nix
    ../../modules/virtualisation.nix
  ];

  # Local time consistent with windows
  time.hardwareClockInLocalTime = true;
  # Support for windows drives
  boot.supportedFilesystems = [ "ntfs" ];

  system.stateVersion = "26.11";
}
