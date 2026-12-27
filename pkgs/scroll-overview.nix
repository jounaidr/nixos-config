# Niri-style overview plugin (github.com/yayuuu/hyprland-scroll-overview)
{
  hyprlandPlugins,
  src, # the scroll-overview flake input
}:
hyprlandPlugins.mkHyprlandPlugin {
  pluginName = "scrolloverview";
  version = src.shortRev;
  inherit src;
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
}
