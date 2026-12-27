# Hyprland config: Dux's stock file, the overview plugin, then our own settings
{ pkgs, inputs, ... }:
let
  # Dux stock Hyprland config
  stock = "${pkgs.dux-shell.src}/core/internal/config/embedded";

  # Niri-style overview plugin (github.com/yayuuu/hyprland-scroll-overview)
  scrollOverview = pkgs.hyprlandPlugins.mkHyprlandPlugin {
    pluginName = "scrolloverview";
    version = inputs.scroll-overview.shortRev;
    src = inputs.scroll-overview;
    dontUseCmakeConfigure = true; # ships a CMakeLists.txt but builds with make
    enableParallelBuilding = true;
    # Crash fix for Hyprland 0.57 (upstream issue #112); remove once fixed upstream
    postPatch = ''
      substituteInPlace Window.cpp --replace-fail \
        'reinterpret_cast<RectFn>(rectHook->m_original)' \
        'if (!adjusted.damage) adjusted.damage = &ctx.m_data.damage; reinterpret_cast<RectFn>(rectHook->m_original)'
    '';
    buildPhase = ''
      runHook preBuild
      make all
      runHook postBuild
    '';
    installPhase = ''
      runHook preInstall
      install -Dm755 scrolloverview.so $out/lib/libscrolloverview.so
      runHook postInstall
    '';
    meta.homepage = "https://github.com/yayuuu/hyprland-scroll-overview";
  };

  # Dux hyprland.lua, then plugin loads, then ./hyprland-user.lua
  hyprlandLua = pkgs.runCommand "hyprland.lua" { } ''
    {
      cat ${stock}/hyprland.lua
      echo 'hl.plugin.load("${scrollOverview}/lib/libscrolloverview.so")'
      cat ${./hyprland-user.lua}
    } > $out
  '';
in
{
  xdg.configFile."hypr/hyprland.lua".source = hyprlandLua;
}
