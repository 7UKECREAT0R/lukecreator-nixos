{inputs, ...}: {

# games.nix
# -  steam, proton, and other compatibility stuff

flake.nixosModules.lukesGames = { pkgs, pkgs-stable, ... }: {
  
  environment.systemPackages = [
  ];
  
  programs.steam = {
    enable = true;
    
    # extraCompatPackages = with pkgs; [
    #   
    # ];
  };

};

}

