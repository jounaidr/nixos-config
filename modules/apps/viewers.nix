# Image and PDF viewers.
{ pkgs, ... }:
{
  home.packages = with pkgs; [
    loupe # images ("Image Viewer" in the app menu)
    papers # PDFs ("Document Viewer" in the app menu)
  ];
}
