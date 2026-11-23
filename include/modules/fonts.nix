{inputs, ...}: {

# fonts.nix
# -  all of the system-wide fonts available

flake.nixosModules.lukesFonts = {pkgs, ...}: {

  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-color-emoji
    nerd-fonts.jetbrains-mono
  ];
  
};

}


