-- screenshots.lua
-- screenshot keybinds and a bit of scripts to get it to work like ShareX

local vars = require("config/vars")
local postfix_length = 10
local random_charset = "qwertyuiopasdfghjklzxcvbnmQWERTYUIOPASDFGHJKLZXCVBNM1234567890"

local screenshots_dir = vars.screenshots_dir
if string.sub(screenshots_dir, -1) ~= "/" then
  screenshots_dir = screenshots_dir .. "/"
end

function sanitizeClass(class)
  class = tostring(class or "")

  -- remove everything except the given characters
  class = string.gsub(class, "[^%w%._%-]", "")
  -- drop trailing dots, then keep only the part after the last dot
  class = string.gsub(class, "%.+$", "")
  class = string.gsub(class, "^.*%.", "")
  -- strip leading dashes so the result can never be cli commands
  class = string.gsub(class, "^%-+", "")

  if class == "" then
    class = "desktop"
  end

  return class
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
    title = sanitizeClass(window.class)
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
    cmd = "grim -o \"" .. monitor .. "\" -t png - | tee \"" .. file .. "\" | wl-copy -t image/png"
  else
    cmd = "grim -t png - | tee \"" .. file .. "\" | wl-copy -t image/png"
  end

  print("RUNNING SCREENSHOT COMMAND: " .. cmd)

  hl.exec_cmd(cmd)
  hl.exec_cmd("notify-send -u low -t 3000 -e -a 'grim' 'screenshot taken' 'saved to " .. file .. "'")
end)

hl.bind("CTRL + Print", function()
  file = getScreenshotFile()
  local notification = "notify-send -u low -t 3000 -e -a 'slurp -> grim' 'screenshot taken' 'saved to " .. file .. "'"
  local cmd = "grim -g \"$(slurp -w 0)\" -t png - | tee \"" .. file .. "\" | wl-copy -t image/png; " .. notification

  print("RUNNING SCREENSHOT COMMAND: " .. cmd)
  
  hl.exec_cmd(cmd)  
end)
