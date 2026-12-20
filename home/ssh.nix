# SSH client config, private in ~/.ssh/config.local
{
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    includes = [ "config.local" ];
    settings = {
      "github.com" = {
        User = "git";
        IdentityFile = "~/.ssh/id_ed25519";
      };
      "*" = {
        ServerAliveInterval = 60;
      };
    };
  };
}
