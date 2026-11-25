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
          PROTON_LOG = 1;
          PROTON_ENABLE_NGX_UPDATER = 1;
          PROTON_ENABLE_WAYLAND = 1;
          PROTON_ENABLE_HDR=1;
          DXVK_NVAPI_DRS_NGX_DLSS_SR_OVERRIDE = "on";
          DXVK_NVAPI_DRS_NGX_DLSS_RR_OVERRIDE = "on";
          DXVK_NVAPI_DRS_NGX_DLSS_FG_OVERRIDE = "on";
          DXVK_NVAPI_DRS_NGX_DLSS_SR_OVERRIDE_RENDER_PRESET_SELECTION = "render_preset_l";
          DXVK_NVAPI_DRS_NGX_DLSS_RR_OVERRIDE_RENDER_PRESET_SELECTION = "render_preset_f";
          DXVK_NVAPI_DRS_NGX_DLSSG_MODE = "dynamic";
      };
    };
    extraCompatPackages = [
      pkgs.proton-ge-bin
    ];
  };

};

}

