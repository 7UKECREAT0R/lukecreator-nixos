{inputs, ...}: {

flake.nixosModules.lukesPrograms = { pkgs, ... }: {

  programs.firefox.enable = true;
  
  environment.systemPackages = with pkgs; [
    wget
    git
    fastfetch

    # terminals
    foot
    kitty
    
    # wayland stuff
    waybar
    hyprpaper
  ];

};

}

