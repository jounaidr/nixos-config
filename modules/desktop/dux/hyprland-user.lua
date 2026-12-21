-- Personal dux config appended after default

-- Adaptive sync (G-Sync / FreeSync) for fullscreen games only
hl.config({ misc = { vrr = 3 } })

-- App shortcuts on keys Dux leaves free.
hl.bind("SUPER + B", hl.dsp.exec_cmd("firefox"), { description = "App: Firefox" })

-- Scrolling layout (niri-style): each window opens as a column on an endless strip.
hl.config({ general = { layout = "scrolling" } })
