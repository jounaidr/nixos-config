-- Personal dux config appended after default

-- Adaptive sync (G-Sync / FreeSync) for fullscreen games only
hl.config({ misc = { vrr = 3 } })

-- WoW fills the screen (fullscreen for Hyprland: no bar or gaps) while the game itself is
-- told it's a normal window. Real fullscreen changes (app switching, overview) made WoW
-- re-render at the wrong resolution. Screen stays awake while it has focus.
-- Title match leaves the Battle.net window (same class) alone.
hl.window_rule({
  name = "wow-fullscreen",
  match = { class = "^steam_app_battlenet$", title = "^World of Warcraft$" },
  fullscreen_state = "2 0", -- Hyprland: fullscreen, game: not fullscreen
  idle_inhibit = "focus",
})

-- Firefox Picture-in-Picture video: small, top-right, on top of everything, on every workspace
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

-- Mouse buttons send F-keys. Desktop actions on the desktop; in games the same keys
-- are ability keys, so these binds switch off while a game window has focus.
local fkeyBinds = {
  hl.bind("F1", hl.dsp.focus({ direction = "l" }), { description = "Mouse: focus left" }),
  hl.bind("F3", hl.dsp.focus({ direction = "r" }), { description = "Mouse: focus right" }),
  hl.bind("F2", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }), { description = "Mouse: toggle fullscreen" }),
  hl.bind("F4", hl.dsp.exec_cmd("firefox"), { description = "App: Firefox" }),
  hl.bind("F8", hl.dsp.window.close(), { description = "Mouse: close window" }),
  -- Scroll overview plugin (loaded in home.nix)
  hl.bind("F5", function() hl.plugin.scrolloverview.overview("toggle all") end, { description = "Overview: toggle" }),
  hl.bind("F6", hl.dsp.exec_cmd("foot"), { description = "App: Foot" }),
}

-- Every game run through Proton (umu or Steam) has a steam_app_* window class
hl.on("window.active", function(window)
  local inGame = window ~= nil and window.class:match("^steam_app_") ~= nil
  for _, bind in ipairs(fkeyBinds) do
    bind:set_enabled(not inGame)
  end
end)

-- Right-click in foot pastes the clipboard. Foot can only bind the primary selection to a
-- mouse button, so Hyprland sends it Ctrl+Shift+V (foot's clipboard paste) instead.
-- Enabled only while foot has focus, so right-click elsewhere is untouched.
local footPaste = hl.bind("mouse:273", hl.dsp.send_shortcut({ mods = "CTRL SHIFT", key = "V" }), { description = "Foot: paste clipboard" })
footPaste:set_enabled(false)
hl.on("window.active", function(window)
  footPaste:set_enabled(window ~= nil and window.class == "foot")
end)

-- App shortcuts on keys Dux leaves free.
hl.bind("SUPER + B", hl.dsp.exec_cmd("firefox"), { description = "App: Firefox" })

-- Scroll overview keybind for in game
hl.bind("ALT + TAB", function() hl.plugin.scrolloverview.overview("toggle all") end, { description = "Overview: toggle" })

-- Login layout: btop above the snglrtty visualizer on the left, a terminal (fastfetch) on
-- the right. Each window opens only after the previous one is placed, so the columns
-- come out the same every time. The app-ids only mark these windows for this sequence.
hl.on("hyprland.start", function()
  hl.exec_cmd("foot --app-id=login-btop btop")
end)
hl.on("window.open", function(window)
  if window.class == "login-btop" then
    hl.exec_cmd("foot --app-id=login-visualizer snglrtty")
  elseif window.class == "login-visualizer" then
    -- The visualizer opened as its own column; pull it under btop, then open the right side
    hl.dispatch(hl.dsp.focus({ window = "class:^login-btop$" }))
    hl.dispatch(hl.dsp.layout("consume"))
    hl.exec_cmd("foot")
  end
end)

-- Light blur behind translucent windows (default size is 8)
hl.config({ decoration = { blur = { size = 1 } } })
