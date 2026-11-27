-- screenshots.lua
-- screenshot keybinds and a bit of scripts to get it to work like ShareX

local vars = require("config/vars")
local postfix_length = 10
local random_charset = "qwertyuiopasdfghjklzxcvbnmQWERTYUIOPASDFGHJKLZXCVBNM1234567890"

local screenshots_dir = vars.screenshots_dir
if string.sub(screenshots_dir, -1) ~= "/" then
  screenshots_dir = screenshots_dir .. "/"
end


function createRandomString(length)
  local result = {}
  for i = 1, length do
    local r = math.random(1, #random_charset)
    local character = string.sub(random_charset, r, r)
    result[i] = character
  end
  return table.concat(result)
end

function getScreenshotFile()
  math.randomseed(os.time())
  local subfolder = os.date("%Y-%m")
  local postfix = createRandomString(postfix_length)
  local title = "desktop"

  local window = hl.get_active_window()
  if window ~= nil then
    title = window.class
  end

  return screenshots_dir .. subfolder .. "/" .. title .. "_" .. postfix .. ".png"
end

-- screenshot bindings
hl.bind("Print", function()
  file = getScreenshotFile()
  local cmd = ""

  -- try and get active monitor
  local window = hl.get_active_window()
  if window ~= nil and window.monitor ~= nil then
    local monitor = window.monitor.name
    cmd = "grim -o '" .. monitor .. "' -t png '" .. file .. "'"
  else
    cmd = "grim -t png '" .. file .. "'"
  end

  print("RUNNING SCREENSHOT COMMAND: " .. cmd)

  hl.dsp.exec_cmd(cmd)
  hl.dsp.exec_cmd("notify-send -u low -t 3000 -e -a 'grim' 'screenshot taken' 'saved to " .. file .. "'")
end)
