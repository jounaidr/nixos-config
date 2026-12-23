# Run generic Linux binaries (e.g. marketplace VS Code extensions with native parts).
{
  programs.nix-ld.enable = true;

  # Run AppImages directly
  programs.appimage = {
    enable = true;
    binfmt = true;
  };
}
