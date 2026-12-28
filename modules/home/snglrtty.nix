# Terminal audio visualizer, built in pkgs/snglrtty.nix
{ pkgs, inputs, ... }:
{
  home.packages = [
    (pkgs.callPackage ../../pkgs/snglrtty.nix { src = inputs.snglrtty; })
  ];
}
