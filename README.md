# lukecreator-nixos
This is the [NixOS](https://nixos.org/) configuration I'm using for my system over my one-month Linux challenge. It's a little rough around the edges but I made sure I fully understood everything I put into this thing. Everything's extremely intentionally placed and configured, and it works really nice on my x86-64 desktop system.

I'm pretty happy with it overall. AI was used for less than 1% of the code and was used for troubleshooting quite a few times. I wrote this, I understand it fully, I can modify it however I like. *Unless I'm applying nixpkgs overlays from a flake. Still haven't figured that out.*

## Architecture
This uses flakes, flake-parts, and the [dendritic pattern](https://github.com/mightyiam/dendritic). Although the way I did it strays in a few ways and is pretty sub-par when it comes to portability/system-agnosticism. If I did this again, I'd just use plain flakes and `import-tree`.

### Layout
- `flake.nix` The root of everything
- `include/` Systemwide configuration and home-manager bootstrapping. Everything inside this folder is included as a flake-parts module
    - `hosts/` My botched attempt at host-specific configurations, won't work out of the box for multi-system config
        - `<host>.nix` The root of a specific host, mine's `home`. This also bootstraps home-manager
        - `<host>/` Modules for a specific host like `hardware-configuration.nix`. Still flake-parts modules
    - `modules/` General modules that can be added to your `hosts/<host>.nix` for system-wide additions.
        - `fonts.nix` Font packages the system can access
        - `games.nix` Game related stuff that's not actual games themselves. Steam, gamescope, proton, etc.
        - `hyprland.nix` Stuff hyprland needs at a system level. Configuration's in home-manager though
        - `ld.nix` nix-ld because I need a working system and don't always have the time to create/maintain buildFHS packages for every piece of niche software.
        - `programs.nix` Programs and cli utilities for all users
        - `services.nix` System services like gc, pipewire, polkits, etc.
        - `users.nix` Defined users for home-manager to populate
    - `packages/` Custom packages
    - `shells/` Custom devshells
- `home-manager/` Home manager!! Woo!!
    - `lukeHome.nix` This is my home config that ties into user `luke`. Imports everything under modules as **regular** Nix modules
    - `modules/` All files recursively imported as Nix modules
        - `desktopEnvironment.nix` Setup for the desktop environment. Hyprland, terminal, file manager, hypridle, lock screen, etc. This is also where all my config files get linked with `xdg.configFile`
        - `development.nix` Home-managed development tools. I got VSCode extensions set up declaratively too!
        - `programs.nix` User specific programs
        - `yt-dlp.nix` yt-dlp setup with a custom shell script that lets me put a URL in and it'll automatically use FFmpeg to convert it so it's davinci-resolve-studio friendly
    - `rofi/`
        - `config.rasi` Rofi configuration which is an app launcher/item picker (dmenu)
    - `hypr/` Hyprland config with lua
        - `hyprland.lua` Root config file, this is symlinked with home-manager
        - `config/` Other hyprland config files. This directory is also symlinked with home-manager, but nothing else in `hypr/`.
            - `animation.lua` Animation configuration
            - `desktop.lua` Monitors, workspaces, window-specific stuff
            - `keyboard.lua` Shortcuts and keyboard prefs
            - `mouse.lua` Mouse preferences, sensitivity, window-dragging binds
            - `screenshots.lua` Specific custom ode for taking screenshots, this is where their shortcuts are bound too
            - `vars.lua` Variables shared between all files
    - `gpusr/`
        - `config.json` A hard copy of my gpu-screen-recorder-ui config after getting it how I like it (same as my shadowplay on Windows)
    - `random-dotfiles/`
        - `...` Random dotfiles that I don't think deserve their own folders


### Inputs
My main `nixpkgs` is nixos-unstable, but I also have `nixpkgs-stable` imported in a couple contexts for the latest *stable* release of nixpkgs. At the time of writing it's `26.05` but `26.11` is just around the corner so I'll be probably moving up to that.