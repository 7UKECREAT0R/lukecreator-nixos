{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-26.05";
    nixpkgs-unstable.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    
    # flake-parts: standardizes nixos modules/configs and makes it really
    #   easy to combine lots of modular files together.
    flake-parts.url = "github:hercules-ci/flake-parts";
    
    # import-tree: allows you to import all nix files in a directory.
    #   apparently not very easy with default nix.
    import-tree.url = "github:vic/import-tree";
    
    # home-manager: enables managing the ~ (home) directory declaratively.
    #   lets you create dotfiles and configure user-specific applications
    #   in a reproducible, nix-y way.
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs-unstable"; # home-manager tests against nixos-unstable
    };
    
    # hyprland: compositor and tiling window manager
    hyprland.url = "github:hyprwm/Hyprland";
  };
  
  outputs = inputs@{ flake-parts, import-tree, home-manager, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } (top@{ config, ... }: {
      imports = [
        (import-tree ./include)
        home-manager.nixosModules.home-manager {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.extraSpecialArgs = { inherit inputs; };
          home-manager.users.luke = ./home-manager/lukeHome.nix;
        }
      ];
    });
}

