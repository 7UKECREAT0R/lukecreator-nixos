{config, inputs, pkgs, ...}: {  
  # qt.nix
  # -  qt theming and configuration. i have no idea what i'm doing here.
  #    turned off for now because it doesn't really work that great with dolphin

  #home.packages = with pkgs; [
  #  # qt6Packages.qt6ct
  #  (pkgs.papirus-icon-theme.override { color = "yaru"; })
  #];

  #qt = {
  #  enable = true;
  #  platformTheme.name = "qtct";
  #  style.name = "kvantum";
  #};

  # direct translation to .config/qt6ct/qt6ct.conf
  #qt.qt6ctSettings = {
  #  Appearance = {
  #    style = "kvantum";
  #    icon_theme = "Papirus-Dark";
  #  };
  #};
}
