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
  };
  xdg.configFile."hypr/config" = {
    source = ./../hypr/config;
    recursive = true;
  };

}



