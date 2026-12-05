-- mouse.lua
-- configures mouse, cursor, and sensitivity.

local vars = require("config/vars")

hl.config({
  input = {
    -- disable mouse acceleration
    accel_profile = "flat",
    -- sensitivity [-1.0..1.0], with 0 being default
    sensitivity = -0.65,
    -- implements scrolling with middle-mouse button
    -- 2026-12-04: I'm just going to try and unlearn middle click scroll so I can use multicursor edit properly
    -- scroll_button = 274,
    -- scroll_button_lock = false,
    -- scroll_method = "on_button_down",

    -- addresses windows changing focus with mouse movement
    follow_mouse = 2,
  },
  cursor = {
    enable_hyprcursor = true,
    default_monitor = "DP-4",
  }
})

-- cursor visual size
local cursorSize = 12
hl.env("XCURSOR_SIZE", tostring(cursorSize))
hl.env("HYPRCURSOR_SIZE", tostring(cursorSize))

-- move/resize windows with SUPER + LMB/RMB and dragging
hl.bind(vars.super .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(vars.super .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })
