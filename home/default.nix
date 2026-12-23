# User environment (Home Manager)
{ user, ... }:
{
  imports = [
    ./shell.nix
    ./git.nix
    ./ssh.nix
    ./dev.nix
    ./editor.nix
    ./snglrtty.nix
  ];

  home.username = user;
  home.homeDirectory = "/home/${user}";

  home.stateVersion = "26.11";
}
