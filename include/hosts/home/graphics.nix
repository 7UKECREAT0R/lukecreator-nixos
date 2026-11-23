{input, ...}: {

flake.nixosModules.desktopGraphics = {pkgs, ...}: {
  
  services.xserver.videoDrivers = ["nvidia"];

  hardware = {
    graphics.enable = true;
    
    # use open source kernel modules (nvidia-open)
    nvidia.open = true;
    nvidiaSettings = true;

    # recommended for wayland
    nvidia.modesetting.enable = true;
  };
  
  # setup for hyprland
  programs.hyprland.enable = true;
  programs.hyprland.package = inputs.hyprland.packages."${pkgs.system}".hyprland;
  
};

}


