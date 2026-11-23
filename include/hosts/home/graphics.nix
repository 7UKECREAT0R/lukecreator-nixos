{input, ...}: {

flake.nixosModules.desktopGraphics = {pkgs, ...}: {
  
  hardware = {
    graphics.enable = true;
    opengl.enable = true;
    
    # use open source kernel modules (nvidia-open)
    nvidia.open = true;

    # recommended for wayland
    nvidia.modesetting.enable = true;
  };
  
  # setup for hyprland
  programs.hyprland.enable = true;
  
};

}


