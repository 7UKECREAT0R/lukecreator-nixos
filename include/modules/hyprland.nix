{inputs, ...}: {

# hyprland.nix
# -  sets up system for hyprland and installs all
#    essential packages. actually turning it on is
#    done in home-manager's config:
#             /etc/nixos/home-manager/lukeHome.nix

flake.nixosModules.hyprlandEssentials = {pkgs, ...}: {
  
  hardware = {
    # recommended for wayland
    nvidia.modesetting.enable = true;
  };
  
  # setup for hyprland
  programs.hyprland = {
    enable = true;
    package = inputs.hyprland.packages."${pkgs.system}".hyprland;
    withUWSM = true;
  };

  # use 'Ly' display manager
  services.displayManager.ly = {
    enable = true;
    settings = {
      bigclock = "en";
      bigclock_seconds = true;
      clear_password = true;
      default_input = "password";
    };
  };

  environment.systemPackages = with pkgs; [
    # terminal
    kitty
    
    # wayland stuff
    waybar
    hyprpaper
    wev
    
    # elegant shutdown
    hyprshutdown

    # auth agent
    hyprpolkitagent

    # notification daemon
    dunst

    # clipboard utils
    wl-clipboard
  ];
};

}


