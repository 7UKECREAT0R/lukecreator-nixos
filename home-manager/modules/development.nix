{config, inputs, pkgs, pkgs-stable, pkgs-plastic, ...}:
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

    # rust tooling
    pkgs.rustc
    pkgs.cargo

    # unity hub. unity installations can't be immutable and it's fine to get LTS hotfixes.
    # see notes: https://huantian.dev/blog/unity3d-rider-nixos/
    pkgs.unityhub

    # pinned plastic scm client, because any version using glibc 2.44+ is completely broken.
    # this version uses glibc 2.42 so I'm pinning it until the issue is fixed upstream.
    # https://discussions.unity.com/t/uvcs-on-linux-fails-to-find-any-workspace-files-when-used-on-a-system-with-glibc-2-44-arch-linux/1732563
    pkgs-plastic.plasticscm-client-complete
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
