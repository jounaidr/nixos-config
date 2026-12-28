# Graphical apps for every desktop added through common.nix.
{ pkgs, ... }:
{
  home.packages = with pkgs; [
    loupe # images ("Image Viewer" in the app menu)
    papers # PDFs ("Document Viewer" in the app menu)
  ];

  programs.firefox = {
    enable = true;
    # Enterprise policies: https://firefox-admin-docs.mozilla.org/reference/policies/
    policies = {
      DisableTelemetry = true;
      DisableFirefoxStudies = true;
      ExtensionSettings = {
        # uBlock Origin, installed up to date from addons.mozilla.org
        "uBlock0@raymondhill.net" = {
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/ublock-origin/latest.xpi";
          installation_mode = "force_installed";
        };
      };
    };
  };

  # VS Code; extensions come from the marketplace via Settings Sync
  programs.vscode.enable = true;
}
