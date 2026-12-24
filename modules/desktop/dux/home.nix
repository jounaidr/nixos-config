# User dux destktop config
{
  config,
  pkgs,
  inputs,
  ...
}:
let
  # Dux stock Hyprland config
  stock = "${pkgs.dux-shell.src}/core/internal/config/embedded";
  terminal = "foot";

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

  # Starting versions of the files for dux in ~/.config/hypr/dms/.
  dmsDefaults = pkgs.runCommand "dux-hypr-defaults" { } ''
    mkdir $out
    for name in colors layout binds-user outputs cursor input windowrules; do
      cp ${stock}/hypr-$name.lua $out/$name.lua
    done
    substitute ${stock}/hypr-binds.lua $out/binds.lua \
      --replace-fail '{{TERMINAL_COMMAND}}' '${terminal}'
  '';

  # Wallpaper is set here because because Dux needs its full path
  wallpaper = "${config.home.homeDirectory}/Pictures/Wallpapers/gundam.png";
  session = pkgs.writeText "session.json" (
    builtins.toJSON (pkgs.lib.importJSON ./session.json // { wallpaperPath = wallpaper; })
  );
in
{
  home.packages = with pkgs; [
    dux-files # file manager (Super+E)
    foot # terminal (Super+T / Super+Enter)
    fastfetch
    adw-gtk3 # GTK3 theme Dux recolours
  ];

  xdg.configFile."hypr/hyprland.lua".source = hyprlandLua;

  # ~/.config/hypr/dms/ owned by dux, cannot be overwritten by NixOS
  home.activation.duxHyprDefaults = config.lib.dag.entryAfter [ "writeBoundary" ] ''
    run mkdir -p "$HOME/.config/hypr/dms"
    for file in ${dmsDefaults}/*.lua; do
      target="$HOME/.config/hypr/dms/$(basename "$file")"
      [ -s "$target" ] || run install -m 644 "$file" "$target"
    done
  '';

  # Dux settings menu: starting values for new machines, owned by Dux once copied
  home.activation.duxSettingsDefaults = config.lib.dag.entryAfter [ "writeBoundary" ] ''
    settings="$HOME/.config/dms/settings.json"
    session="$HOME/.local/state/dms/session.json"
    run mkdir -p "$(dirname "$settings")" "$(dirname "$session")" "$(dirname "${wallpaper}")"
    [ -s "$settings" ] || run install -m 644 ${./settings.json} "$settings"
    [ -s "$session" ] || run install -m 644 ${session} "$session"
    [ -s "${wallpaper}" ] || run install -m 644 ${./gundam.png} "${wallpaper}"
  '';

  # Terminal: translucent foot, colours from Dux (include must stay last)
  xdg.configFile."foot/foot.ini".text = ''
    [scrollback]
    lines=10000

    [cursor]
    style=beam
    beam-thickness=1.5

    [colors-dark]
    alpha=0.78
    blur=yes

    # Right-click normally pastes the clipboard via Hyprland (hyprland-user.lua); this is
    # the fallback when it doesn't catch the click: paste the last highlighted text
    [mouse-bindings]
    select-extend=none
    primary-paste=BTN_RIGHT BTN_MIDDLE

    [main]
    selection-target=both # highlighting also copies to the clipboard
    shell=fish
    font=JetBrains Mono Nerd Font:size=12
    pad=25x25
    dpi-aware=no
    include=~/.config/foot/dank-colors.ini
  '';

  # Prompt look and terminal greeting
  xdg.configFile."starship.toml".source = ./starship.toml;
  programs.fish.interactiveShellInit = "set -g fish_color_autosuggestion 909090";
  programs.fish.functions.fish_greeting = "fastfetch";
}
