{config, inputs, pkgs, pkgs-stable, ...}: {
  
  home.stateVersion = "26.05"; # don't modify
  home.username = "luke";
  home.homeDirectory = "/home/luke";

  # imports every nix file in ./modules automagically
  imports = [
    (inputs.import-tree ./modules)
  ];
  
  # packages for the 'luke' user specifically. if you want to add
  # systemwide packages/dependencies (e.g., stuff that hyprland shortcuts can use),
  # it's best to add that to ./../include/modules/programs.nix
  home.packages = [
    pkgs.libnotify  # for notify-send
    pkgs.cowsay     # for cowsay
    pkgs.kew        # for music playing

    pkgs-stable.aseprite  # for pixel art, stable so I don't have to compile so often

    # https://github.com/NixOS/nixpkgs/issues/587050
    (pkgs-stable.discord.override {
      enableAutoscroll = true;
    })
  ];
  
  programs.home-manager.enable = true;
  
  programs.bash = {
    enable = true;
    # example showing how to use a stable version of a program:
    # package = pkgs-stable.bash
    shellAliases = {
      # turkey command
      turkey = "echo Whats up turkey?";
      
      # 67 command (by vivienne)
      "67" = "cowsay -p \"SiX seVEn!!!\"";
      
      # convenience script for managing git and nixos-rebuild switch.
      # can break if nix config is moved
      build = "/etc/nixos/build.sh";
    };
  };  
}
