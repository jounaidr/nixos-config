# Nix flakes, store maintenance, `nh` helper.
{ user, ... }:
{
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  # Only use Nix flakes
  nix.channel.enable = false;
  nix.optimise.automatic = true;

  # Allows non-opensource drivers and apps
  nixpkgs.config.allowUnfree = true;

  programs.nh = {
    enable = true;
    flake = "/home/${user}/nixos-config";
    clean = {
      enable = true;
      extraArgs = "--keep 10 --keep-since 14d";
    };
  };
}
