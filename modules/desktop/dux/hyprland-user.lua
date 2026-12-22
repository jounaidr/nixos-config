-- Personal dux config appended after default

-- Adaptive sync (G-Sync / FreeSync) for fullscreen games only
hl.config({ misc = { vrr = 3 } })

-- UK keyboard layout; Hyprland ignores the system xkb setting
hl.config({ input = { kb_layout = "gb" } })

-- Scrolling layout (niri-style)
hl.config({ general = { layout = "scrolling" } })

-- Mouse side buttons F-key map. scroll the strip and toggle fullscreen
hl.bind("F1", hl.dsp.focus({ direction = "l" }), { description = "Mouse: focus left" })
hl.bind("F3", hl.dsp.focus({ direction = "r" }), { description = "Mouse: focus right" })
hl.bind("F2", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }), { description = "Mouse: toggle fullscreen" })
hl.bind("F8", hl.dsp.window.close(), { description = "Mouse: close window" })
-- App shortcuts on keys Dux leaves free.
hl.bind("SUPER + B", hl.dsp.exec_cmd("firefox"), { description = "App: Firefox" })
hl.bind("F6", hl.dsp.exec_cmd("foot"), { description = "App: Foot" })

-- Light blur behind translucent windows (default size is 8)
hl.config({ decoration = { blur = { size = 1 } } })


-- bind F5 window manager plugin
-- find terminal application launcher which I can configure