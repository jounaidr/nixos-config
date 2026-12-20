{
  description = "NixOS config";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Caelestia dotfiles (Hyprland config/theme)
    caelestia-dots = {
      # Pinned to a tested commit; bump deliberately (see README → Updating).
      url = "github:caelestia-dots/caelestia/0cbe0a172f9a33782a9e37ea66a702688a51441b";
      flake = false;
    };
  };

  outputs =
    { nixpkgs, ... }@inputs:
    let
      user = "jounaidr";
      
      # Builds a NixOS system from ./hosts/<hostname>.
      mkHost =
        hostname:
        nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs user hostname; };
          modules = [ ./hosts/${hostname} ];
        };
    in
    {
      nixosConfigurations = {
        stormwind = mkHost "stormwind";
      };

      formatter.x86_64-linux = nixpkgs.legacyPackages.x86_64-linux.nixfmt-tree;
    };
}
