-- workspaces.lua
-- configures workspaces and where windows go

hl.window_rule({
  match = {
    class = "^(steam_app_.*)$"
  },
  content = "game",
  workspace = "3 silent",
  fullscreen = true,
})
