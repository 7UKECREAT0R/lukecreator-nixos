{inputs, ...}: {

# graphics.nix
# -  configuration of graphics drivers for my NVidia card

flake.nixosModules.desktopGraphics = {pkgs, ...}: {
  
  services.xserver.videoDrivers = ["nvidia"];

  hardware = {
    graphics.enable = true;
    
    # use open source kernel modules (nvidia-open)
    nvidia = {
      open = true;
      branch = "latest";
    };
  };
  
};

}


