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

-- Window manager on Left Alt, as AeroSpace on the mac (docs/status.md).
-- Super stays with apps and Omarchy's menus, like Cmd on the mac. Right Alt
-- is AltGr (input.lua), so ALT here means Left Alt only.
o.bind("ALT + RETURN", "Terminal", o.launch_terminal())

o.bind("ALT + H", "Focus on left window", hl.dsp.focus({ direction = "l" }))
o.bind("ALT + J", "Focus on below window", hl.dsp.focus({ direction = "d" }))
o.bind("ALT + K", "Focus on above window", hl.dsp.focus({ direction = "u" }))
o.bind("ALT + L", "Focus on right window", hl.dsp.focus({ direction = "r" }))
o.bind("ALT + SHIFT + H", "Swap window to the left", hl.dsp.window.swap({ direction = "l" }))
o.bind("ALT + SHIFT + J", "Swap window down", hl.dsp.window.swap({ direction = "d" }))
o.bind("ALT + SHIFT + K", "Swap window up", hl.dsp.window.swap({ direction = "u" }))
o.bind("ALT + SHIFT + L", "Swap window to the right", hl.dsp.window.swap({ direction = "r" }))
o.rebind("SUPER + ALT + H", "Move window to group on left", hl.dsp.window.move({ into_group = "l" }))
o.rebind("SUPER + ALT + J", "Move window to group on bottom", hl.dsp.window.move({ into_group = "d" }))
o.rebind("SUPER + ALT + K", "Move window to group on top", hl.dsp.window.move({ into_group = "u" }))
o.rebind("SUPER + ALT + L", "Move window to group on right", hl.dsp.window.move({ into_group = "r" }))

o.bind("ALT + SLASH", "Toggle window split", hl.dsp.layout("togglesplit"))
o.bind("ALT + COMMA", "Toggle window grouping", hl.dsp.group.toggle())
o.bind("ALT + SHIFT + MINUS", "Shrink window", hl.dsp.window.resize({ x = -50, y = 0, relative = true }), { repeating = true })
o.bind("ALT + SHIFT + EQUAL", "Grow window", hl.dsp.window.resize({ x = 50, y = 0, relative = true }), { repeating = true })
o.bind("ALT + F", "Toggle window floating/tiling", hl.dsp.window.float({ action = "toggle" }))
o.rebind("ALT + SPACE", "Full screen", hl.dsp.window.fullscreen({ mode = "fullscreen" }))

-- Dictation lost ALT + SPACE above, and Right Alt is now AltGr, which
-- Omarchy's ALT + Alt_R push-to-talk no longer sees. Hold AltGr instead, as
-- Omarchy does on AltGr layouts.
if o.dictation_installed() then
  o.bind_hold("ISO_Level3_Shift", "Start dictation (push-to-talk)", "omarchy-dictation start", "Stop dictation (push-to-talk)", "omarchy-dictation stop", { ignore_mods = true, long_press = true, non_consuming = true })
end

-- Window moves don't follow, as in AeroSpace. Letter workspaces are named.
for workspace = 1, 9 do
  local key = "code:" .. tostring(workspace + 9)
  o.bind("ALT + " .. key, "Switch to workspace " .. workspace, o.workspaces.focus(workspace))
  o.bind("ALT + SHIFT + " .. key, "Move window to workspace " .. workspace, o.workspaces.move_window(workspace, false))
end
for _, letter in ipairs({ "C", "E", "P", "V", "W", "Z" }) do
  local name = "name:" .. letter
  o.bind("ALT + " .. letter, "Switch to workspace " .. letter, hl.dsp.focus({ workspace = name }))
  o.bind("ALT + SHIFT + " .. letter, "Move window to workspace " .. letter, hl.dsp.window.move({ workspace = name, follow = false }))
end

-- Replaces Omarchy's ALT + TAB window cycle.
o.rebind("ALT + TAB", "Former workspace", hl.dsp.focus({ workspace = "previous_per_monitor" }))
o.rebind("ALT + SHIFT + TAB", "Move workspace to next monitor", o.workspaces.move_to_monitor("r"))

-- AeroSpace's service mode: one key, then back to normal.
o.bind("ALT + SHIFT + SEMICOLON", "Service mode", hl.dsp.submap("service"))
hl.define_submap("service", function()
  o.bind("ESCAPE", "Reload config", function()
    hl.dispatch(hl.dsp.reload_config())
    hl.dispatch(hl.dsp.submap("reset"))
  end)
  o.bind("F", "Toggle window floating/tiling", function()
    hl.dispatch(hl.dsp.window.float({ action = "toggle" }))
    hl.dispatch(hl.dsp.submap("reset"))
  end)
end)

-- Kitty uses the mac's Cmd shortcuts as Super (dotcfg's kitty keymap.conf).
-- These Super chords go to kitty when it is focused and keep Omarchy's action
-- everywhere else.
local function kitty_focused()
  local window = hl.get_active_window()
  return window ~= nil and window.class == "kitty"
end

local function send_to_window(mods, key)
  hl.dispatch(hl.dsp.send_key_state({ mods = mods, key = key, state = "down" }))
  hl.timer(function()
    hl.dispatch(hl.dsp.send_key_state({ mods = mods, key = key, state = "up" }))
  end, { timeout = 50, type = "oneshot" })
end

local function run(action)
  if type(action) == "string" then
    hl.exec_cmd(action)
  elseif type(action) == "function" then
    action()
  else
    hl.dispatch(action)
  end
end

-- `sent_key` is for binds on a keycode, which kitty wants as its symbol.
local function kitty_or(mods, key, description, action, sent_key)
  o.rebind(mods .. " + " .. key, description, function()
    if kitty_focused() then
      send_to_window(mods, sent_key or key)
    else
      run(action)
    end
  end)
end

kitty_or("SUPER", "RETURN", "Terminal", o.launch_terminal())
kitty_or("SUPER", "W", "Close window", hl.dsp.window.close())
kitty_or("SUPER", "T", "Toggle window floating/tiling", hl.dsp.window.float({ action = "toggle" }))
kitty_or("SUPER", "J", "Toggle window split", hl.dsp.layout("togglesplit"))
kitty_or("SUPER", "K", "Keybindings", "omarchy-menu toggle learn.keybindings")
kitty_or("SUPER", "F", "Full screen", hl.dsp.window.fullscreen({ mode = "fullscreen" }))
kitty_or("SUPER", "UP", "Focus on above window", hl.dsp.focus({ direction = "u" }))
kitty_or("SUPER + SHIFT", "W", "Omawrite", o.launch("omawrite"))
for workspace = 1, 9 do
  kitty_or("SUPER", "code:" .. tostring(workspace + 9), "Switch to workspace " .. workspace, o.workspaces.focus(workspace), tostring(workspace))
end
