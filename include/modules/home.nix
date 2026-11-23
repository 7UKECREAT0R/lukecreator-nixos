{inputs, ...}: {

flake.homeConfigurations.luke = {
  
  home.stateVersion = "26.11"; # don't modify
  home.username = "luke";
  home.homeDirectory = "/home/luke";
  home.packages = with inputs.nixpkgs-unstable; [
    cowsay # testin'
  ];
  
  programs.home-manager.enable = true;

  # hyprland
  programs.kitty.enable = true;               # required for default hyprland
  home.sessionVariables.NIXOS_OZONE_WL = "1"; # hint electron apps to use Wayland
  hardware.opengl.enable = true;              # enable OpenGL
  wayland.windowManager.hyperland = {
    enable = true;
    settings = {
      "$mod" = "SUPER";
    };
  };
};

}



