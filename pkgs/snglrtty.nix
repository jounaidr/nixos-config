# snglrtty: terminal audio visualizer (github.com/the-unknown/snglrtty), not in nixpkgs.
{
  lib,
  rustPlatform,
  pkg-config,
  makeWrapper,
  libpulseaudio,
  pulseaudio,
  src, # the snglrtty flake input
}:
rustPlatform.buildRustPackage {
  pname = "snglrtty";
  version = src.shortRev;
  inherit src;
  cargoLock.lockFile = "${src}/Cargo.lock";
  nativeBuildInputs = [
    pkg-config
    makeWrapper
  ];
  buildInputs = [ libpulseaudio ];
  # It finds the audio device with pactl
  postFixup = ''
    wrapProgram $out/bin/snglrtty --prefix PATH : ${lib.makeBinPath [ pulseaudio ]}
  '';
  meta.mainProgram = "snglrtty";
}
