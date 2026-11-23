{config, inputs, pkgs, ...}: {
  
  home.stateVersion = "26.05"; # don't modify
  home.username = "luke";
  home.homeDirectory = "/home/luke";
  
  home.packages = with pkgs; [
    cowsay # testin'
  ];
  
  programs.home-manager.enable = true;

  programs.bash = {
    enable = true;
    shellAliases = {
      turkey = "echo What's up turkey?";
    };
  };
  
  # hyprland
  # home.sessionVariables.NIXOS_OZONE_WL = "1"; # hint electron apps to use Wayland. possibly enabled by default, only enable if having issues
  wayland.windowManager.hyprland = {
    enable = true;
    systemd.enable = false; # conflicts with UWSM which we define in modules/hyprland.nix
    #settings = {
    #  "$mod" = "SUPER";
    #};
  };

}



