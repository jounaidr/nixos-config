# Development/infrastructure tools.
{ pkgs, ... }:
{
  # Per-project environments: a repo with flake.nix + `.envrc` ("use flake")
  # loads its own tools when you cd into it.
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  home.packages = with pkgs; [
    vscode
    ansible
    kubectl
    opentofu
    claude-code
    python3
  ];
}
