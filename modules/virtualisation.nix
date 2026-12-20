# Local VMs (libvirt/QEMU) and containers (Podman).
{ user, ... }:
{
  virtualisation.libvirtd.enable = true;
  programs.virt-manager.enable = true;

  virtualisation.podman = {
    enable = true;
    dockerCompat = true; # `docker` command backed by Podman
  };

  users.users.${user}.extraGroups = [ "libvirtd" ];
}
