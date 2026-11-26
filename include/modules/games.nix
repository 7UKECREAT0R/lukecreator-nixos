{inputs, ...}: {

# games.nix
# -  steam, proton, and other compatibility stuff

flake.nixosModules.lukesGames = { pkgs, pkgs-stable, ... }: {
  
  environment.systemPackages = [
  ];
  
  programs.steam = {
    enable = true;
    package = pkgs.steam.override {
      extraEnv = {
          # https://github.com/jp7677/dxvk-nvapi/wiki/Passing-driver-settings
          PROTON_ENABLE_NGX_UPDATER = 1;
          DXVK_NVAPI_DRS_NGX_DLSS_SR_OVERRIDE = "on";
          DXVK_NVAPI_DRS_NGX_DLSS_RR_OVERRIDE = "on";
          DXVK_NVAPI_DRS_NGX_DLSS_FG_OVERRIDE = "on";
          DXVK_NVAPI_DRS_NGX_DLSS_SR_OVERRIDE_RENDER_PRESET_SELECTION = "render_preset_l";
          DXVK_NVAPI_DRS_NGX_DLSS_RR_OVERRIDE_RENDER_PRESET_SELECTION = "render_preset_f";
          DXVK_NVAPI_DRS_NGX_DLSSG_MODE = "dynamic";
          # PROTON_ENABLE_WAYLAND = 1; use on a per-game basis, breaks a lot of stuff but better latency.
      };
    };
    extraCompatPackages = [
      pkgs.proton-ge-bin
    ];
  };
  
  programs.gamescope = {
    enable = true;
    args = [
      "-W 3840"             # gamescope virtual width
      "-H 2160"             # gamescope virtual height 
      "-r 240"              # refresh rate
      "-b"                  # borderless window
      "--hdr-enabled"       # hdr enable
      "--force-grab-cursor" # apparently helps with steam overlay
      "-e"                  # steam integration
    ];
    enableWsi = true;
    capSysNice = true; # probably will break gamescope
  };

};

}

