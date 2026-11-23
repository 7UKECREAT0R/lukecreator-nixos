-- mouse.lua
-- configures mouse, cursor, and sensitivity.

hl.config({
  input = {
    -- disable mouse acceleration
    accel_profile = "flat",
    
    -- sensitivity [-1.0..1.0], with 0 being default
    sensitivity = -0.3,

    -- addresses windows changing focus with mouse movement
    follow_mouse = 2
  }
})

-- cursor visual size
local cursorSize = 16
hl.env("XCURSOR_SIZE", tostring(cursorSize))
hl.env("HYPRCURSOR_SIZE", tostring(cursorSize))
