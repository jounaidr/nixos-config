# Battle.net through Proton-GE (umu-run), launched through CLI; games start from its Play button
# The Wine prefix, Battle.net login and game files are in ~/Games
{ pkgs, ... }:
let
  # `battlenet [args]`: Battle.net in its own prefix, installs it on first run
  battlenet = pkgs.writeShellApplication {
    name = "battlenet";
    runtimeInputs = [
      pkgs.umu-launcher
      pkgs.curl
    ];
    text = ''
      export WINEPREFIX="$HOME/Games/prefixes/battlenet"
      export PROTONPATH="${pkgs.proton-ge-bin.steamcompattool}"
      export GAMEID=umu-battlenet
      export PROTON_USE_XALIA=0 # Proton's gamepad UI helper; crash-loops on Battle.net's window

      app="$WINEPREFIX/drive_c/Program Files (x86)/Battle.net/Battle.net.exe"
      if [ ! -f "$app" ]; then
        echo "Battle.net is not installed in $WINEPREFIX yet, running the installer."
        # Saved inside the prefix, Proton runs in a container that can't see the host's /tmp
        setup="$WINEPREFIX/Battle.net-Setup.exe"
        mkdir -p "$WINEPREFIX"
        curl -fL -o "$setup" "https://downloader.battle.net/download/getInstallerForGame?os=win&gameProgram=BATTLENET_APP&version=Live"
        exec umu-run "$setup"
      fi

      exec umu-run "$app" "$@"
    '';
  };
in
{
  environment.systemPackages = [ battlenet ];
}
