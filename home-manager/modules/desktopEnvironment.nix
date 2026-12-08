{config, inputs, pkgs, ...}: {
  
  # desktopEnvironment.nix
  # -  manages hyprland's home configuration and home-managed dependencies

  # hyprland
  wayland.windowManager.hyprland = {
    enable = true;
    systemd.enable = false; # conflicts with UWSM which we define in ../../include/modules/hyprland.nix
  };
 
  # xdg config (portal and mime)
  xdg = {
    portal = {
      enable = true;
      xdgOpenUsePortal = true;
      extraPortals = with pkgs; [
        kdePackages.xdg-desktop-portal-kde
      ];
      config.hyprland = {
        default = [ "hyprland" ];
        "org.freedesktop.impl.portal.FileChooser" = [ "kde" ];
      };
    };
    mimeApps = {
      enable = true;
      # use `xdg-mime query filetype <file>` to get the mime type of a file
      # to get available applications:
      # - global: `ls /run/current-system/sw/share/applications`
      # - user/home-manager: `ls /etc/profiles/per-user/$(id -n -u)/share/applications`
      defaultApplications = {
        "text/html" = "firefox.desktop";
        "inode/directory" = "org.kde.dolphin.desktop";
        "image/*" = "imv-dir.desktop";
        "video/*" = "mpv.desktop";
        "audio/*" = "mpv.desktop";
        "text/markdown" = "md.obsidian.Obsidian.desktop";
        "text/plain" = "nano.desktop"; # custom defined in desktopEntries below
      };
    };
    # a collection of custom desktop entries to be made! cool stuff!
    desktopEntries = {
      nano = {
        name = "GNU Nano";
        genericName = "Text Editor";
        comment = "Super-simple text editor for the command line";
        exec = "nano %F";
        icon = "kitty";
        terminal = true;
        type = "Application";
        categories = [ "System" ];
        mimeType = [ "text/plain" ];
      };
    };
  };

  xdg.configFile."kdeglobals".text = ''
    [General]
    TerminaffalApplication=kitty
    TerminalService=kitty.desktop
  '';
  
  # mouse cursor
  home.pointerCursor = {
    enable = true;
    gtk.enable = true;
    x11.enable = true;
    package = pkgs.bibata-cursors;

    # borked: change in ../modules/hypr/hyprland.lua as it overrides
    name = "Bibata-Modern-Ice";
    size = 22;
  };
  
  # hypridle for disabling screens after inactivity
  services.hypridle = {
    enable = true;
    settings = {
      # called when the system un-suspends. i don't have anything
      # that would cause suspension, but it's here just in case
      general.after_sleep_cmd = "hyprctl dispatch 'hl.dsp.dpms({ action = \"on\" })'";
      listener = [
        {
          # time in seconds to timeout
          timeout = 180;
          # commands to run when the listener times out and is resumed
          on-timeout = "hyprctl dispatch 'hl.dsp.dpms({ action = \"off\" })'";
          on-resume = "hyprctl dispatch 'hl.dsp.dpms({ action = \"on\" })'";
        }
      ];
    };
  };
  # hyprlock for handling keyring
  programs.hyprlock = {
    enable = true;
    settings = {
    };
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
  xdg.configFile."hypr/hyprpaper.conf".source = ./../hypr/hyprpaper.conf;
  xdg.configFile."hypr/config" = {
    source = ./../hypr/config;
    recursive = true;
  };
  # ...and rofi everything...
  xdg.configFile."rofi" = {
    source = ./../rofi;
    recursive = true;
  };
  xdg.configFile."gpu-screen-recorder/config_ui".source = ./../gpusr/config.json;
  xdg.configFile."aseprite/user.aseprite-keys".source = ./../random-dotfiles/user.aseprite-keys;
  xdg.configFile."dunst/dunstrc".source = ./../random-dotfiles/dunstrc;
  xdg.configFile."cliphist/config".source = ./../random-dotfiles/cliphist;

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



