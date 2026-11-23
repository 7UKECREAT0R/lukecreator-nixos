{inputs, ...}: {

flake.nixosModules.lukesUsers = { pkgs, ... }: {
  
  services.getty.autologinUser = "luke";
  
  # Don't forget to set a password with ‘passwd’.
  # me :)
  users.users.luke = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    packages = with pkgs; [
      # use home-manager user instead!
    ];
  };

};

}

