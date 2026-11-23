{config, inputs, pkgs, ...}: {
  
  # desktopEnvironment.nix
  # -  manages hyprland's home configuration and home-managed dependencies

  # hyprland
  wayland.windowManager.hyprland = {
    enable = true;
    systemd.enable = false; # conflicts with UWSM which we define in modules/hyprland.nix
  };
  
  # kitty terminal emulator
  programs.kitty = {
    enable = true;
    # enableGitIntegration = true;

    font.name = "JetBrainsMono Nerd Font";
    font.size = 12;
    autoThemeFiles = {
      dark = "Jellybeans";
      light = "Kaolin_Light";
      noPreference = "Jellybeans";
    };

    settings = {
      confirm_os_window_close = 0;
      enable_audio_bell = false;
    };
    keybindings = {
      "ctrl+c" = "copy_or_interrupt";
    };
    
  };

  # copy config files
  xdg.configFile."hypr/hyprland.lua" = {
    source = ./../hypr/hyprland.lua;
    # onChange = "hyprctl reload";
  };
  xdg.configFile."hypr/config" = {
    source = ./../hypr/config;
    recursive = true;
    # onChange = "hyprctl reload";
  };

  # this is technically how to do symlinking so I can edit the config live but it
  # didn't seem to be working correctly
  
  # xdg.configFile."hypr/hyprland.lua" = {
    # we can't symlink the whole directory because home-manager
    # still writes a file, but we'll just include the root file
  #   source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/hypr/hyprland.lua";
  #   force = true;
  # };
  # xdg.configFile."hypr/config" = {
  #   source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/hypr/config";
  #   force = true;
  #   recursive = true;
  # };

}



