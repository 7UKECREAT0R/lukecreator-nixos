{config, inputs, pkgs, pkgs-stable, ...}:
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

  # mpv video player
  programs.mpv = {
    enable = true;
    package = pkgs.mpv.override {
      scripts = with pkgs.mpvScripts; [
        autoload
        cut
        modernz
      ];
    };
    config = {
      force-window = true;
      ytdl-format = "bestvideo+bestaudio";
      hwdec = "auto";
    };
  };

  # imv image viewer
  programs.imv = {
    enable = true;
    settings = {
      options = {
        # disables ALL binds
        suppress_default_binds = true;
        scaling_mode = "full";
        upscaling_method = "nearest_neighbour";
        slideshow_duration = 0;
      };
      binds = {
        "q" = "quit";
        "Escape" = "quit";
        "f" = "fullscreen";
        "r" = "reset";
        "u" = "upscaling next";
        "Left" = "prev 1";
        "Right" = "next 1";
        "Home" = "goto 1";
        "End" = "goto -1";
        "space" = "toggle_playing";
      };
    };
  };
}
