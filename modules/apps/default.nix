# Graphical apps, for hosts with a desktop. One file per app.
{
  home-manager.sharedModules = [
    ./firefox.nix
    ./viewers.nix
    ./vscode.nix
  ];
}
