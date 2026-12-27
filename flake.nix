{
  description = "NixOS config";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Source only; built against pkgs.hyprland in modules/desktop/dux/hyprland.nix
    scroll-overview = {
      url = "github:yayuuu/hyprland-scroll-overview";
      flake = false;
    };

    # Source only; built with our pkgs in home/snglrtty.nix
    snglrtty = {
      url = "github:the-unknown/snglrtty";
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
