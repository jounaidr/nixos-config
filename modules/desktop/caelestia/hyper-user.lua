-- Personal Hyprland config loaded after the dotfiles
-- Every monitor at its highest refresh rate.
hl.monitor({ output = "", mode = "highrr", position = "auto", scale = 1 })

-- Adaptive sync (G-Sync/FreeSync) for fullscreen games only
hl.config({ misc = { vrr = 3 } })

-- Pin a specific monitor (names from `hyprctl monitors`):
-- hl.monitor({ output = "DP-1", mode = "2560x1440@165", position = "0x0", scale = 1 })

-- Extra keybind:
-- hl.bind("SUPER + G", hl.dsp.exec_cmd("steam"), { description = "App: Steam" })
