# snglrtty: terminal audio visualizer (github.com/the-unknown/snglrtty), not in nixpkgs.
{ pkgs, inputs, ... }:
let
  snglrtty = pkgs.rustPlatform.buildRustPackage {
    pname = "snglrtty";
    version = inputs.snglrtty.shortRev;
    src = inputs.snglrtty;
    cargoLock.lockFile = "${inputs.snglrtty}/Cargo.lock";
    nativeBuildInputs = [
      pkgs.pkg-config
      pkgs.makeWrapper
    ];
    buildInputs = [ pkgs.libpulseaudio ];
    # It finds the audio device with pactl
    postFixup = ''
      wrapProgram $out/bin/snglrtty --prefix PATH : ${pkgs.lib.makeBinPath [ pkgs.pulseaudio ]}
    '';
    meta.mainProgram = "snglrtty";
  };
in
{
  home.packages = [ snglrtty ];
}
