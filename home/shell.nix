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
      gm = {
        expansion = "git commit -m \"%\"";
        setCursor = true; # cursor lands where % is
      };
    };
    # Tab takes the next word of the grey suggestion; with no suggestion, normal completion
    binds.tab.command = "if commandline --showing-suggestion; commandline -f forward-word; else; commandline -f complete; end";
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
  ];

  # btop in the terminal colours
  programs.btop = {
    enable = true;
    settings = {
      color_theme = "TTY";
      theme_background = false;
      proc_tree = true;
      proc_sorting = "memory";
    };
  };
}
