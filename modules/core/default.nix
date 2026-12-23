# Base imports for every host.
{
  imports = [
    ./nix.nix
    ./run-binaries.nix
    ./system.nix
    ./users.nix
  ];
}
