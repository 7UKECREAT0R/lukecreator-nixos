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

  # looks like it should be resolved soon by the absolute madmen at nixpkgs inc.
  # wish I could help but it's a bit (way) over my head :(
  # https://github.com/NixOS/nixpkgs/issues/590447
  # relevant for ../../home-manager/modules/development.nix, rider package
  nixpkgs.config.permittedInsecurePackages = [
    "rider-2026.2.4"
  ];

  environment.systemPackages = [
    pkgs.git
    pkgs.fastfetch
    pkgs.gcc
    pkgs.jdk
    pkgs-stable.unzip
    pkgs-stable.wget
    pkgs-stable.ffmpeg
    pkgs-stable.jq
    pkgs-stable.iotop

    # youtube downloader
    pkgs.yt-dlp

    # rust tooling
    pkgs.rustup

    # dolphin file manager
    pkgs.kdePackages.qtsvg        # svg rendering support
    pkgs.kdePackages.ffmpegthumbs # video thumbnails
    pkgs.kdePackages.dolphin      # actual dolphin

    # screenshot tools
    pkgs-stable.grim
    pkgs-stable.slurp

    # affinity for image editing/vector graphics
    pkgs.affinity-photo
    pkgs.affinity-designer

    # davinci resolve and fusion for video editing and visual effects
    pkgs.davinci-resolve-studio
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

  programs.gpu-screen-recorder = {
    enable = true;
    ui = {
      enable = true;
    };
  };
};

}

