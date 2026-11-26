-- desktop.lua
-- configuration related specifically to luke's home desktop, monitors,
-- and workspaces setup for the specific monitor layout.

local mainMonitor = "desc:Microstep MAG321UX OLED"
local sideMonitor = "desc:PanaScope Pixio PX277P"

-- monitors
hl.monitor({
  output = mainMonitor,
  mode = "3840x2160@239.99",
  scale = 1,
  position = "1800x520",
  reserved_area = 0,
  cm = "hdr",
  bitdepth = 10,
  sdr_max_luminance = 300
})

hl.monitor({
  output = sideMonitor,
  mode = "2560x1440@144",
  scale = 0.8,
  transform = 3, -- rotate ccw three times
  position = "0x0",
  reserved_area = 2,
  cm = "srgb"
})

-- tells applications (such as hyprpaper) right off
-- the bat that HDR is preferred
hl.config({
  quirks = {
    prefer_hdr = 1
  }
})

-- configures workspaces and where windows go
hl.workspace_rule({
  workspace = "1",
  default_name = "Primary",
  monitor = mainMonitor,
  layout = "dwindle",
  persistent = true,
})

hl.workspace_rule({
  workspace = "2",
  default_name = "Side",
  monitor = sideMonitor,
  layout = "dwindle",
  persistent = true,
  gaps_out = 2,
  gaps_in = 4,
})

hl.workspace_rule({
  workspace = "3",
  default_name = "Fullscreen",
  monitor = mainMonitor,
  layout = "monocle",
  persistent = true,
  decorate = false,
  border_size = 0,
  no_border = true,
  no_rounding = true,
  no_shadow = true,
  gaps_out = 0,
  gaps_in = 0,
  float_gaps = 0
})

hl.workspace_rule({
  workspace = "4",
  default_name = "Master Layout",
  monitor = mainMonitor,
  layout = "master",
})

-- configure layouts and how they work
hl.config({
  dwindle = {
    preserve_split = true,
    use_active_for_splits = true,
    force_split = 2, -- split to the right/bottom always
  },
  scrolling = {
    fullscreen_on_one_column = true,
  },
  master = {
    orientation = "right",
    new_status = "slave",
  },
})

-- make steam apps always open on workspace 3, "Fullscreen"
hl.window_rule({
  match = {
    class = "^(.*Factorio|sbox|steam_app_.*)$"
  },
  content = "game",
  workspace = "3",
  suppress_event = "fullscreen maximize",
})
hl.window_rule({
  match = {
    class = "^(gamescope)$"
  },
  content = "game",
  workspace = "3",
  fullscreen = true,
})

-- make discord always open on workspace 2, "Side"
hl.window_rule({
  match = {
    class = "^(discord)$"
  },
  workspace = "2",
})
