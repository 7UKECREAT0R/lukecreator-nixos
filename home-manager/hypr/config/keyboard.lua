-- keyboard.lua
-- shortcuts, bindings, and overall configuration of the keyboard.

local vars = require("config/vars")

-- include screenshots configuration
require("config/screenshots")

-- wraps a command in a uwsm service call, use if having timing issues with hyprshutdown
local function asUWSMService(app)
  return "uwsm app -t service -- " .. app
end

-- bind a custom shortcut, but only for a specific window class.
-- the bind will passthrough for non-matching classes.
-- - `bind`: the key combination to bind, e.g. "CTRL + ALT + T"
-- - `windowClass`: the window class to match, e.g. "firefox"
-- - `mods`: the modifier keys to send to the window, e.g. "CTRL + SHIFT"
-- - `key`: the key to send to the window, e.g. "Tab"
local function createWindowCustomShortcut(bind, windowClass, mods, key)
  hl.bind(bind, function()
    local window = hl.get_active_window()
    if window and window.class == windowClass then
      hl.dispatch(hl.dsp.send_shortcut({ mods = mods, key = key }))
    else
      return { ok = false }
    end
  end, { auto_consuming = true })
end

hl.config({
  input = {
    kb_layout = "us",
    kb_options = "fkeys:basic_13-24",
    repeat_delay = 350,
  }
})

-- https://wiki.hypr.land/configuring/core/binds/
-- customized binds for launching programs and stuff that makes sense in Luke Brain
-- 
--     SUPER + [Q]uit
--     SUPER + [T]erminal
--     SUPER + [B]rowser
--     SUPER + [E]xplorer
--     SUPER + [R]un
-- 
--     SUPER + [V]:  Clipboard History
--     SUPER + [F4]: Shutdown Dialog
-- 
hl.bind(vars.super .. " + T", hl.dsp.exec_cmd(vars.terminal))
hl.bind(vars.super .. " + Q", hl.dsp.window.close())
hl.bind(vars.super .. " + F4", hl.dsp.exec_cmd("wlogout"))
hl.bind(vars.super .. " + B", hl.dsp.exec_cmd(asUWSMService("firefox")))
hl.bind(vars.super .. " + E", hl.dsp.exec_cmd(vars.fileManager))
hl.bind(vars.super .. " + R", hl.dsp.exec_cmd(vars.menu))
hl.bind(vars.super .. " + V", hl.dsp.exec_cmd("cliphist list | rofi -dmenu | cliphist decode | wl-copy"))

-- scratchpad with SUPER + `
hl.bind(vars.super .. " + code:49",         hl.dsp.workspace.toggle_special("magic"))
hl.bind(vars.super .. " + SHIFT + code:49", hl.dsp.window.move({ workspace = "special:magic" }))

-- moving focus with SUPER + (direction)
hl.bind(vars.super .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(vars.super .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(vars.super .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(vars.super .. " + down",  hl.dsp.focus({ direction = "down" }))

-- moving window with SUPER + SHIFT + (direction)
hl.bind(vars.super .. " + SHIFT + left",  hl.dsp.window.swap({ direction = "left" }))
hl.bind(vars.super .. " + SHIFT + right", hl.dsp.window.swap({ direction = "right" }))
hl.bind(vars.super .. " + SHIFT + up",    hl.dsp.window.swap({ direction = "up" }))
hl.bind(vars.super .. " + SHIFT + down",  hl.dsp.window.swap({ direction = "down" }))

-- switching active workspace with   SUPER +         (number)
-- send window to workspace with     SUPER + SHIFT + (number)
for i = 1, 10 do
    local key = i % 10 -- 0-9
    hl.bind(vars.super .. " + " .. key,         hl.dsp.focus({ workspace = i }))
    hl.bind(vars.super .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true })

-- requires playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

-- global bind passthrough for special bound keys
-- use `hyprctl clients` to view open windows and their classes
-- use `hyprctl globalshortcuts` to view anything actively bound with xdg-portal

-- only works on October 2026 build or newer so it's temporarily disabled
-- hl.bind("code:193", hl.dsp.global("discord:discord-toggle-go-live-streaming")) -- F15 (FN + PrScr, screenshare in Discord)
-- hl.bind("code:194", hl.dsp.global("discord:discord-toggle-deafen"))            -- F16 (FN + N,     deafen in Discord)
-- hl.bind("code:195", hl.dsp.global("discord:discord-toggle-mute"))              -- F17 (FN + M,     mute in Discord)

-- firefox tab switching with ALT + up/down
createWindowCustomShortcut("ALT + up",   "firefox", "CTRL + SHIFT", "Tab")
createWindowCustomShortcut("ALT + down", "firefox", "CTRL",         "Tab")