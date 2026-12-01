-- Keep only your personal keybinding overrides here. Add new bindings with
-- o.bind or replace defaults with o.rebind.

-- See current bindings and descriptions:
--   omarchy menu keybindings --print

-- To disable every Omarchy default binding, set this in
-- ~/.config/hypr/hyprland.lua before require("default.hypr.omarchy"), then add
-- only the bindings you want below:
--   omarchy_default_bindings = false

-- To disable all preinstalled app/webapp bindings, set:
--   omarchy_preinstalled_bindings = false

-- Add a new binding.
-- o.bind("SUPER + SHIFT + R", "SSH", "alacritty -e ssh your-server")

-- Change an existing binding. o.rebind takes the same arguments as o.bind.
-- This example replaces the default file manager with Flea.
-- o.rebind("SUPER + SHIFT + F", "File manager", { launch = "flea" })

-- Disable a default binding without replacing it.
-- hl.unbind("SUPER + SHIFT + B")

-- Logitech MX Keys examples:
-- o.bind("SUPER + H", nil, "voxtype record toggle")
-- o.bind("SUPER + PERIOD", nil, { panel = "omarchy.emojis" })

-- Previous/next window, like Omarchy's ALT + TAB pair. Going back lowers the
-- window it leaves (alter_zorder bottom) instead of raising the one it lands
-- on: bring_to_top would ping-pong between two windows.
o.bind("SUPER + BRACKETLEFT", "Reveal active window on top", hl.dsp.window.alter_zorder({ mode = "bottom" }))
o.bind("SUPER + BRACKETLEFT", "Focus on previous window", hl.dsp.window.cycle_next({ next = false }))
o.bind("SUPER + BRACKETRIGHT", "Focus on next window", hl.dsp.window.cycle_next())
o.bind("SUPER + BRACKETRIGHT", "Reveal active window on top", hl.dsp.window.bring_to_top())

-- hjkl like AeroSpace on the mac (alt there, cmd = SUPER here). The three
-- Omarchy defaults this displaces move to free keys.
o.rebind("SUPER + H", "Focus on left window", hl.dsp.focus({ direction = "l" }))
o.rebind("SUPER + J", "Focus on below window", hl.dsp.focus({ direction = "d" }))
o.rebind("SUPER + K", "Focus on above window", hl.dsp.focus({ direction = "u" }))
o.rebind("SUPER + L", "Focus on right window", hl.dsp.focus({ direction = "r" }))
o.bind("SUPER + SHIFT + H", "Swap window to the left", hl.dsp.window.swap({ direction = "l" }))
o.bind("SUPER + SHIFT + J", "Swap window down", hl.dsp.window.swap({ direction = "d" }))
o.bind("SUPER + SHIFT + K", "Swap window up", hl.dsp.window.swap({ direction = "u" }))
o.bind("SUPER + SHIFT + L", "Swap window to the right", hl.dsp.window.swap({ direction = "r" }))

o.bind("SUPER + BACKSLASH", "Toggle window split", hl.dsp.layout("togglesplit"))
o.bind("SUPER + F1", "Keybindings", { menu = "learn.keybindings" })
o.bind("SUPER + SEMICOLON", "Cycle workspace layout", "omarchy-hyprland-workspace-layout-toggle")
