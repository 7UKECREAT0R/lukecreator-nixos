{inputs, ...}: {

flake.nixosModules.desktopGraphics = {pkgs, ...}: {
  
  services.xserver.videoDrivers = ["nvidia"];

  hardware = {
    graphics.enable = true;
    
    # use open source kernel modules (nvidia-open)
    nvidia.open = true;

    # recommended for wayland
    nvidia.modesetting.enable = true;
  };
  
  # setup for hyprland
  
  programs.hyprland = {
    enable = true;
    package = inputs.hyprland.packages."${pkgs.system}".hyprland;
    withUWSM = true;
  };
};

}


