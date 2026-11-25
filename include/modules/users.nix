{inputs, ...}: {

# users.nix
# -  sets up users of the PC. i'm only one little
#    man, so this file is really simple.

flake.nixosModules.lukesUsers = { pkgs, ... }: {
  
  # Don't forget to set a password with 'passwd'.
  # me :)
  users.users.luke = {
    isNormalUser = true;
    uid = 1000;
    extraGroups = [ "wheel" ];
    packages = with pkgs; [
      # use home-manager user instead!
    ];
  };

};

}

