{config, inputs, pkgs, pkgs-stable, ...}:
let
  # so I don't have to use the overlay
  code-extensions = inputs.nix-vscode-extensions.extensions.${pkgs.stdenv.hostPlatform.system};
in
{  
  # development.nix
  # -  home-managed development tooling
  
  # jetbrains tools, mostly mutable but account-based sync makes it fine enough
  home.packages = [
    pkgs.intellij-idea
    pkgs.rider
    pkgs.webstorm
    pkgs.rust-rover

    # unity hub. unity installations can't be immutable and it's fine to get LTS hotfixes.
    # see notes: https://huantian.dev/blog/unity3d-rider-nixos/
    pkgs-stable.unityhub
    pkgs-stable.plasticscm-client-complete
  ];

  # vscode configuration, aiming for it to be mostly immutable in the end
  programs.vscode = {
    enable = true;
    argvSettings = {
      # workaround because vscode doesn't recognize hyprland
      # as a known desktop environment. using gnome keyring.
      password-store = "gnome-libsecret";
      enable-crash-reporter = true;
      crash-reporter-id = "4aa3bec5-e39e-422f-bc6d-804a61425537";
    };
    profiles = {
      default = {
        enableExtensionUpdateCheck = false;
        enableUpdateCheck = false;
        mutableUserSettings = true;

        # you can grab IDs directly from the VSCode Marketplace, sick as hell:
        # -  https://marketplace.visualstudio.com/VSCode
        extensions = with code-extensions.vscode-marketplace; [
          jnoortheen.nix-ide
          isudox.vscode-jetbrains-keybindings
          blockceptionltd.blockceptionvscodeminecraftbedrockdevelopmentextension
        ];
      };
    };
  };  
}
