{config, inputs, pkgs, ...}:
{
  
  # programs.nix
  # -  home-managed regular programs

  # firefox, I decided to let its built in sync do its thing
  programs.firefox = {
    enable = true;
  };

  # configure obsidian defaults, I also let sync manage this one
  programs.obsidian = {
    enable = true;
    cli.enable = true;
    defaultSettings = {
      corePlugins = [
        "backlink" "bases" "daily-notes" "editor-status" "footnotes"
        "graph" "outgoing-link" "properties" "sync" "tag-pane"
        "templates" "word-count"
      ];
    };
  };
}



