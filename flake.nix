{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs-stable.url = "github:nixos/nixpkgs/nixos-26.11";

    # pinned plastic scm client, because any version using glibc 2.44+ is completely broken.
    # this version uses glibc 2.42 so I'm pinning it until the issue is fixed upstream.
    # https://discussions.unity.com/t/uvcs-on-linux-fails-to-find-any-workspace-files-when-used-on-a-system-with-glibc-2-44-arch-linux/1732563
    nixpkgs-plastic.url = "github:nixos/nixpkgs/0dc498bfe49baeb18b0f9891e800b53bb2603193";
    
    # flake-parts: standardizes nixos modules/configs and makes it really
    #              easy to combine lots of modular files together.
    flake-parts.url = "github:hercules-ci/flake-parts";
    
    # import-tree: allows you to import all nix files in a directory.
    #              apparently not very easy with default nix.
    import-tree.url = "github:vic/import-tree";
    
    # home-manager: enables managing the ~ (home) directory declaratively.
    #               lets you create dotfiles and configure user-specific
    #               applications in a reproducible, nix-y way.
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs-stable"; # home-manager is currently tested against 26.11
    };
    
    # hyprland: compositor and tiling window manager.
    hyprland.url = "github:hyprwm/Hyprland";
    
    # nix-vscode-extensions: allows fetching VSCode extensions from marketplace
    nix-vscode-extensions = {
      url = "github:nix-community/nix-vscode-extensions";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # affinity
    affinity.url = "github:mrshmllow/affinity-nix";
  };
  
  outputs = inputs@{
    flake-parts,
    import-tree,
    home-manager, # this line's staged for removal, I think it'll be fine
    ...
  }:
    flake-parts.lib.mkFlake { inherit inputs; } (top@{ config, ... }: {
      imports = [
        (import-tree ./include)
      ];
      systems = [ "x86_64-linux" ];
    });
}
