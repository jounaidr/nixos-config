# CLI util and fish config
{ pkgs, ... }:
{
  programs.fish = {
    enable = true;
    shellAliases.ls = "eza --icons --group-directories-first";
    shellAbbrs = {
      ll = "ls -l";
      la = "ls -la";
      gs = "git status";
      gd = "git diff";
      gl = "git log";
      gp = "git pull";
      gc = "git commit -m /"/"";
    };
  };

  # Ctrl+R opens Atuin, ↑ uses fish prefix search.
  programs.atuin = {
    enable = true;
    flags = [ "--disable-up-arrow" ];
  };

  programs.starship.enable = true;
  programs.zoxide.enable = true; # `z <dir>` jumps to frequent directories
  programs.fzf = {
    enable = true;
    enableFishIntegration = false; # its Ctrl+R would clash with Atuin's
  };
  programs.tmux = {
    enable = true;
    mouse = true;
    historyLimit = 50000;
  };

  home.packages = with pkgs; [
    bat
    eza
    fd
    jq
    ripgrep
    tree
    unzip
    yq-go
    btop
  ];
}
