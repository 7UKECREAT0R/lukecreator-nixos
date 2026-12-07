-- luke's hyprland configuration!!!
-- split into modules, each module has a fallback (where necessary) in case it encounters an error.
local vars = require("config/vars")

hl.config({
  debug = {
    -- shows print()s in `hyprctl rollinglog -f`
    -- disable_logs = false
  }
})

-- list commands to run on hyprland start
local execOnce = {
  -- enable hyprland polkit agent for authentication prompts
  "systemctl --user start hyprpolkitagent",
  -- set cursor theme and size
  "hyprctl setcursor Bibata-Modern-Ice 22",
  -- wallpaper manager
  "hyprpaper",
  -- disable PRIMARY/middle click paste entirely systemwide
  "wl-paste --primary --watch wl-copy --primary --clear",
  -- gpu-screen-recorder ui (the nvidia shadowplay like thing)
  "gsr-ui",
}
hl.on("hyprland.start", function ()
  for _, cmd in ipairs(execOnce) do
    hl.exec_cmd(cmd)
  end
end)

-- desktop module:
--   stuff specific to my desktop that will never move
--   and workspaces that bind to them.
local desktopStatus, desktopValue = pcall(require, "config/desktop")
if not desktopStatus then
  print("Failed to load config/desktop: ", desktopValue)
  hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = "auto",
  })
end


-- mouse module:
--   sensitivity, acceleration, and overall mouse behavior
require("config/mouse")


-- keyboard module:
--   keybinds and layout
local keyboardStatus, keyboardValue = pcall(require, "config/keyboard")
if not keyboardStatus then
  print("Failed to load config/keyboard: ", keyboardValue)
  hl.config({
    kb_layout = "us"
  })
  hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(vars.terminal))
end


-- animation module:
--   how stuff ANIMATES!
require("config/animation")


-- miscellaneous settings that don't really go anywhere
hl.config({
  misc = {
    mouse_move_enables_dpms = true,
    key_press_enables_dpms = true
  }
})

-----------------------
---- LOOK AND FEEL ----
-----------------------

-- Refer to https://wiki.hypr.land/configuring/core/config-options/
hl.config({
    general = {
        gaps_in  = 5,
        gaps_out = 20,

        border_size = 2,

        col = {
            active_border   = "rgba(ff2181ee)",
            inactive_border = "rgba(2424248a)",
        },

        -- Set to true to enable resizing windows by clicking and dragging on borders and gaps
        resize_on_border = false,

        -- Please see https://wiki.hypr.land/configuring/extra/tearing/ before you turn this on
        allow_tearing = false,

        layout = "dwindle",
    },

    decoration = {
        rounding       = 10,
        rounding_power = 2,

        -- Change transparency of focused and unfocused windows
        active_opacity   = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled      = true,
            range        = 4,
            render_power = 3,
            color        = 0xee1a1a1a,
        },

        blur = {
            enabled   = true,
            size      = 3,
            passes    = 1,
            vibrancy  = 0.1696,
        },
    },
})


----------------
----  MISC  ----
----------------

hl.config({
  misc = {
    force_default_wallpaper = 0,
    disable_hyprland_logo = true,
    disable_splash_rendering = true,
    background_color = "0x000000",
  },
  xwayland = {
    force_zero_scaling = true
  },
})


----------------
---- LAYERS ----
----------------

hl.config({
    layers = {
        allow_new_top_layers_over_existing_fullscreen = true, -- Set to false to make newly mapped top layers render below existing covering fullscreen window
    },
})

--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- See https://wiki.hypr.land/configuring/core/rules/

-- Example window rules that are useful

local suppressMaximizeRule = hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

hl.window_rule({
    -- Fix some dragging issues with XWayland
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

-- Layer rules also return a handle.
-- local overlayLayerRule = hl.layer_rule({
--     name  = "no-anim-overlay",
--     match = { namespace = "^my-overlay$" },
--     no_anim = true,
-- })
-- overlayLayerRule:set_enabled(false)

-- Hyprland-run windowrule
hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})
