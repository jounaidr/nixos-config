# NVIDIA graphics support for 2080s+
# hosts with older GPUs override `open` and `package` (e.g. 1080: false + legacy_580)
{ config, lib, ... }:
{
  hardware.graphics = {
    enable = true;
    enable32Bit = true; # 32-bit game support (Wine/Proton)
  };

  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
    open = lib.mkDefault true; # NVIDIA open kernel
    modesetting.enable = true; # required for Wayland
    powerManagement.enable = true; # restores video memory sleep
    package = lib.mkDefault config.boot.kernelPackages.nvidiaPackages.stable;
  };
  
  # Increase shader cache to prevent stutters (recompiling shaders)
  environment.sessionVariables.__GL_SHADER_DISK_CACHE_SIZE = "21474836480"; # 20 GiB
}
