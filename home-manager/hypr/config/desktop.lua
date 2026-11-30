-- desktop.lua
-- configuration related specifically to luke's home desktop, monitors,
-- and workspaces setup for the specific monitor layout.

local mainMonitor = "Microstep MAG321UX OLED"
local sideMonitor = "PanaScope Pixio PX277P"

local mainMonitorSearchTerm = "desc:" .. mainMonitor
local sideMonitorSearchTerm = "desc:" .. sideMonitor

-- monitors
hl.monitor({
  output = mainMonitorSearchTerm,
  mode = "3840x2160@239.99",
  scale = 1,
  position = "0x0",
  reserved_area = 0,
  cm = "hdr",
  bitdepth = 10,
  sdr_max_luminance = 300
})

hl.monitor({
  output = sideMonitorSearchTerm,
  mode = "2560x1440@144",
  scale = 1,
  transform = 3, -- rotate cw three times
  position = "-1440x-200",
  reserved_area = 2,
  cm = "srgb"
})


-- workaround using xrandr to hint proton on which monitor is the primary monitor.

-- sets primary monitor to the given `portName`.
local function setPrimaryMonitor(portName)
  -- we need to wait a few seconds for the monitor to be fully initialized before we can set it
  -- as primary, otherwise xrandr will just ignore the command. assuming this is because it doesn't
  -- know about the monitor yet.
  hl.timer(function()
    print("Setting xrandr primary monitor to: " .. portName)
    hl.exec_cmd("xrandr --output " .. portName .. " --primary")
  end, { type = "oneshot", timeout = 3000 })
end
-- gets the main monitor object from the list of monitors, or nil if it can't be found.
local function getMainMonitor()
  local monitors = hl.get_monitors()
  for _, monitor in ipairs(monitors) do
    if monitor.description == mainMonitor then
      return monitor
    end
  end
  return nil
end
-- sets the primary monitor to the main monitor if it can be found, otherwise does nothing and prints an error message.
local function setPrimaryMonitorToMain()
  local mainMonitor = getMainMonitor()
  if mainMonitor ~= nil then
    setPrimaryMonitor(mainMonitor.name)
  else
    print("Failed to find main monitor.")
  end
end

hl.on("monitor.added", function (monitor)
  if monitor.description == mainMonitor then
    setPrimaryMonitor(monitor.name)
  else
    print("Monitor added: " .. monitor.description .. " (not main monitor so not registering as primary)")
  end
end)
hl.on("hyprland.start", setPrimaryMonitorToMain)
hl.on("config.reloaded", setPrimaryMonitorToMain)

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
  monitor = mainMonitorSearchTerm,
  layout = "dwindle",
  persistent = true,
})

hl.workspace_rule({
  workspace = "2",
  default_name = "Side",
  monitor = sideMonitorSearchTerm,
  layout = "dwindle",
  persistent = true,
  gaps_out = 2,
  gaps_in = 4,
})

hl.workspace_rule({
  workspace = "3",
  default_name = "Fullscreen",
  monitor = mainMonitorSearchTerm,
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
  monitor = mainMonitorSearchTerm,
  layout = "master",
})

hl.workspace_rule({
  workspace = "special:magic",
  default_name = "Special",
  monitor = mainMonitorSearchTerm,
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
