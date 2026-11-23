{config, inputs, pkgs, ...}: {
  
  # hyprland
  # home.sessionVariables.NIXOS_OZONE_WL = "1"; # hint electron apps to use Wayland. possibly enabled by default, only enable if having issues
  wayland.windowManager.hyprland = {
    enable = true;
    systemd.enable = false; # conflicts with UWSM which we define in modules/hyprland.nix
    configType = "lua";
  };
  xdg.configFile."hypr/hyprland.lua".source = ./../dotfiles/hyprland.lua; # copy hyprland.lua to home
}



