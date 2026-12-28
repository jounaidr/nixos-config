-- Personal dux config appended after default

-- Adaptive sync (G-Sync / FreeSync) for fullscreen games only
hl.config({ misc = { vrr = 3 } })

-- Fullscreen without telling the game, as real fullscreen changes break its resolution
hl.window_rule({
  name = "wow-fullscreen",
  match = { class = "^steam_app_battlenet$", title = "^World of Warcraft$" }, -- title excludes Battle.net itself
  fullscreen_state = "2 0", -- Hyprland: fullscreen, game: not fullscreen
  idle_inhibit = "focus",
})

-- Battle.net opens on an empty workspace; games started from it open there too
hl.window_rule({
  name = "battlenet-workspace",
  match = { class = "^steam_app_battlenet$", title = "^Battle\\.net( Login)?$" }, -- title excludes its popups and games
  workspace = "empty",
})

-- Firefox Picture-in-Picture: small, top-right, on every workspace
hl.window_rule({
  name = "firefox-pip",
  match = { class = "^firefox$", title = "^Picture-in-Picture$" },
  float = true,
  pin = true,
  keep_aspect_ratio = true,
  size = "640 360",
  move = "monitor_w-660 60",
})

-- UK keyboard layout; Hyprland ignores the system xkb setting
hl.config({ input = { kb_layout = "gb" } })

-- Focus the window under the mouse (Dux turns this off)
hl.config({ input = { follow_mouse = 1 } })

-- Scrolling layout (niri-style)
hl.config({ general = { layout = "scrolling" } })
-- Mouse wheel scrolling in overview plugin
hl.config({
  plugin = {
    scrolloverview = {
      input = {
        scrolling_mode = 3,
        scroll_event_delay = 50,
      },
    },
  },
})

-- Mouse button F-keys binds, disabled in games; add keys that games also use here
local fkeyBinds = {
  hl.bind("F1", hl.dsp.focus({ direction = "l" }), { description = "Mouse: focus left" }),
  hl.bind("F3", hl.dsp.focus({ direction = "r" }), { description = "Mouse: focus right" }),
  hl.bind("F2", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }), { description = "Mouse: toggle fullscreen" }),
  hl.bind("F4", hl.dsp.exec_cmd("firefox"), { description = "App: Firefox" }),
  hl.bind("F8", hl.dsp.window.close(), { description = "Mouse: close window" }),
  hl.bind("F5", function() hl.plugin.scrolloverview.overview("toggle all") end, { description = "Overview: toggle" }),
  hl.bind("F6", hl.dsp.exec_cmd("foot"), { description = "App: Foot" }),
}
-- Keyboard shortcuts, active everywhere; check Dux's binds before adding a key
hl.bind("SUPER + B", hl.dsp.exec_cmd("firefox"), { description = "App: Firefox" })
hl.bind("ALT + TAB", function() hl.plugin.scrolloverview.overview("toggle all") end, { description = "Overview: toggle" })

-- Proton games all have a steam_app_* class
hl.on("window.active", function(window)
  local inGame = window ~= nil and window.class:match("^steam_app_") ~= nil
  for _, bind in ipairs(fkeyBinds) do
    bind:set_enabled(not inGame)
  end
end)

-- Right-click pastes the clipboard in foot, which can't bind that to a mouse button itself
local footPaste = hl.bind("mouse:273", hl.dsp.send_shortcut({ mods = "CTRL SHIFT", key = "V" }), { description = "Foot: paste clipboard" })
footPaste:set_enabled(false)
hl.on("window.active", function(window)
  footPaste:set_enabled(window ~= nil and window.class == "foot")
end)

-- Login layout: btop above snglrtty on the left, terminal on the right
-- Each window opens the next, so the order is always the same
hl.on("hyprland.start", function()
  hl.exec_cmd("foot --app-id=login-btop btop")
end)
hl.on("window.open", function(window)
  if window.class == "login-btop" then
    hl.exec_cmd("foot --app-id=login-visualizer snglrtty")
  elseif window.class == "login-visualizer" then
    -- Move snglrtty under btop
    hl.dispatch(hl.dsp.focus({ window = "class:^login-btop$" }))
    hl.dispatch(hl.dsp.layout("consume"))
    hl.exec_cmd("foot")
  end
end)

-- Light blur behind translucent windows (default size is 8)
hl.config({ decoration = { blur = { size = 1 } } })
