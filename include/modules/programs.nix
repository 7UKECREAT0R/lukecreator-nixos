{inputs, ...}: {

# programs.nix
# -  programs/packages available to all users.
#    i am just one person so this doesn't matter
#    a ton, but generally this is stuff that doesn't
#    need to be configured with home-manager and
#    is essential for system operation.

flake.nixosModules.lukesPrograms = { pkgs, ... }: {

  programs.firefox.enable = true;
  
  environment.systemPackages = with pkgs; [
    wget
    git
    fastfetch
  ];

};

}

