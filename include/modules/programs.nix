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

  # provides rustrover with the rust source code for IDE features
  environment.etc."rust-src".source = pkgs.rustPlatform.rustLibSrc;

  environment.systemPackages = [
    pkgs.git
    pkgs.fastfetch
    pkgs-stable.unzip
    pkgs-stable.wget
    pkgs-stable.ffmpeg
    pkgs-stable.jq

    # rust tooling
    pkgs.rustc
    pkgs.cargo
    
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

