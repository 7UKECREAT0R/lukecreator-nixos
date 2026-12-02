{inputs, ...}: {

# programs.nix
# -  programs/packages available to all users.
#    i am just one person so this doesn't matter
#    a ton, but generally this is stuff that doesn't
#    need to be configured with home-manager and
#    is essential for system operation.

flake.nixosModules.lukesPrograms = { pkgs, pkgs-stable, ... }: {
  
  # fixes dolphin's "Open With..." menu on non-KDE desktop environments
  environment.etc."xdg/menus/applications.menu".source =
    "${pkgs.kdePackages.plasma-workspace}/etc/xdg/menus/plasma-applications.menu";

  environment.systemPackages = [
    pkgs.git
    pkgs.fastfetch
    pkgs.gcc
    pkgs.jdk
    pkgs-stable.unzip
    pkgs-stable.wget
    pkgs-stable.ffmpeg
    pkgs-stable.jq

    # rust tooling
    pkgs.rustup

    # dolphin file manager
    pkgs.kdePackages.qtsvg        # svg rendering support
    pkgs.kdePackages.ffmpegthumbs # video thumbnails
    pkgs.kdePackages.dolphin      # actual dolphin

    # screenshot tools
    pkgs-stable.grim
    pkgs-stable.slurp
  ];
  
  # system-wide nano configuration in accordance
  # with the style used across this nix codebase
  programs.nano = {
    enable = true;
    syntaxHighlight = true;
    nanorc = ''
      set smarthome
      set autoindent
      set tabsize 2
      set tabstospaces
    '';
  };
};

}

