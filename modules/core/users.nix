# Primary user account and Home Manager environment (../../home)
{
  inputs,
  pkgs,
  user,
  ...
}:
{
  imports = [ inputs.home-manager.nixosModules.home-manager ];

  programs.fish.enable = true; # Use fish for login shell

  users.users.${user} = {
    isNormalUser = true;
    shell = pkgs.fish;
    extraGroups = [
      "wheel" # sudo
      "networkmanager"
    ];
  };

  home-manager = {
    # Consistent user/system packages
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "backup";
    extraSpecialArgs = { inherit inputs user; };
    users.${user} = import ../../home;
  };
}
