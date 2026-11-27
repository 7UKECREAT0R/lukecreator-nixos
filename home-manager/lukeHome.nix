{config, inputs, pkgs, pkgs-stable, ...}: {
  
  home.stateVersion = "26.05"; # don't modify
  home.username = "luke";
  home.homeDirectory = "/home/luke";
  
  # imports every nix file in ./modules automagically
  imports = [
    (inputs.import-tree ./modules)
  ];
  
  # packages for the 'luke' user specifically. if you
  # really want to add systemwide packages/dependencies,
  # it's best to add that to ./../include/modules/programs.nix
  home.packages = with pkgs; [
    libnotify
    discord
    
    # screenshot tools
    grim
    slurp
  ];
  
  programs.home-manager.enable = true;
  
  programs.bash = {
    enable = true;
    # example showing how to use a stable version of a program:
    # package = pkgs-stable.bash
    shellAliases = {
      # turkey command
      turkey = "echo Whats up turkey?";
      
      # convenience script for managing git and nixos-rebuild switch.
      # can break if nix config is moved
      build = "sudo /etc/nixos/build.sh";
    };
  };  
}



