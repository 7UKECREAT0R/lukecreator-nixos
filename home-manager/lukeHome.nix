{config, inputs, pkgs, ...}: {
  
  home.stateVersion = "26.05"; # don't modify
  home.username = "luke";
  home.homeDirectory = "/home/luke";
  
  home.packages = with pkgs; [
    cowsay # testin'
  ];
  
  programs.home-manager.enable = true;
  
  # hyprland
  programs.kitty.enable = true;               # required for default hyprland
  home.sessionVariables.NIXOS_OZONE_WL = "1"; # hint electron apps to use Wayland
  wayland.windowManager.hyprland = {
    enable = true;
    settings = {
      "$mod" = "SUPER";
    };
  };

}



