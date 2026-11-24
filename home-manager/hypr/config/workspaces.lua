-- workspaces.lua
-- configures workspaces and where windows go

hl.window_rule({
  match = {
    initial_class = "steam_app_*"
  },
  monitor = "1",
  content = "game",
  workspace = "3",
})
