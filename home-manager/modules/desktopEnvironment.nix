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

  # copy hyprland config files...
  xdg.configFile."hypr/hyprland.lua".source = ./../hypr/hyprland.lua;
  xdg.configFile."hypr/config" = {
    source = ./../hypr/config;
    recursive = true;
  };
  # ...and dunst config file...
  xdg.configFile."dunst/dunstrc".source = ./../dunst/dunstrc;
  # ...and rofi everything...
  xdg.configFile."rofi" = {
    source = ./../rofi;
    recursive = true;
  };

  # wlogout for invoking shudown/restart/lock
  programs.wlogout = {
    enable = true;
    layout = [
      {
        action = "hyprshutdown -t 'Shutting down...' --post-cmd 'shutdown -P 0'";
        keybind = "s";
        label = "shutdown";
        text = "Shutdown";
        circular = true;
      }
      {
        action = "hyprshutdown -t 'Restarting...' --post-cmd 'reboot'";
        keybind = "r";
        label = "reboot";
        text = "Restart";
        circular = true;
      }
      {
        action = "hyprshutdown -t 'Closing windows and logging out...'";
        keybind = "l";
        label = "lock";
        text = "Lock";
        circular = true;
      }
    ];
  };

  # rofi for launching applications
  programs.rofi = {
    enable = true;
  };
  
  # cliphist for clipboard management
  services.cliphist.enable = true;
}



