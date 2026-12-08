{inputs, ...}: {

# graphics.nix
# -  configuration of graphics drivers for my NVidia card

flake.nixosModules.desktopGraphics = {pkgs, config, ...}: {
  
  services.xserver.videoDrivers = ["nvidia"];

  hardware = {
    graphics.enable = true;
    
    # use open source kernel modules (nvidia-open)
    nvidia = {
      open = true;
      package = config.boot.kernelPackages.nvidiaPackages.mkDriver {
        version = "615.78.08";
        sha256_64bit = "sha256-Pj9t3cLudnoIGFMAr3vjyyhuznZpjS3eNSRZl4LQf/4=";
        openSha256 = "sha256-HBINiOjL0ZJLIAJeNIBYHBnwgUXtNwPPtnFpAI1YwF4=";
        settingsSha256 = "sha256-inDRpG02sdDgHmlqgu/DsgK8OFdOt1fZIYyXdhlGC/c=";
        persistencedSha256 = "sha256-RzeR6Ldct6MUxjnXRyThdh5Y3jjMehTVg85MtwuWNX4=";
      };
    };
  };
  
};

}


