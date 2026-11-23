{config, inputs, pkgs, ...}: {
  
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
    # cowsay
  ];
  
  programs.home-manager.enable = true;

  programs.bash = {
    enable = true;
    shellAliases = {
      turkey = "echo Whats up turkey?";
    };
  };  
}



