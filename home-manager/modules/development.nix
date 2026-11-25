{config, inputs, pkgs, ...}:
let
  # so I don't have to use the overlay
  code-extensions = inputs.nix-vscode-extensions.extensions.${pkgs.stdenv.hostPlatform.system};
in
{  
  # development.nix
  # -  home-managed development tooling
  
  programs.vscode = {
    enable = true;
    profiles = {
      default = {
        enableExtensionUpdateCheck = false;
        enableUpdateCheck = false;
        extensions = with code-extensions.vscode-marketplace; [
          jnoortheen.nix-ide
          blockceptionltd.blockceptionvscodeminecraftbedrockdevelopmentextension
        ];
      };
    };
  };  
}
