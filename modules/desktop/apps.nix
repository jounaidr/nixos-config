# Graphical apps for every desktop added through common.nix.
{ pkgs, ... }:
{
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

  # VS Code; Claude Code extension from nixpkgs (marketplace build won't run on NixOS)
  programs.vscode = {
    enable = true;
    profiles.default.extensions = [ pkgs.vscode-extensions.anthropic.claude-code ];
  };
}
