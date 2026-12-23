# Battle.net and WoW through Proton-GE (umu-run), launched though CLI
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

  # `wow [classic|era|anniversary|forever]`: Battle.net, straight into that game
  wow = pkgs.writeShellApplication {
    name = "wow";
    runtimeInputs = [ battlenet ];
    text = ''
      # Battle.net product codes, as listed in the WoW folder's .product.db
      case "''${1:-classic}" in
        classic) uid=wow_classic ;;
        era) uid=wow_classic_era ;;
        anniversary) uid=wow_classic_anniversary ;;
        forever) uid=wowf ;;
        *)
          echo "usage: wow [classic|era|anniversary|forever]" >&2
          exit 1
          ;;
      esac
      exec battlenet --exec="launch_uid $uid"
    '';
  };
in
{
  environment.systemPackages = [
    battlenet
    wow
  ];
}
