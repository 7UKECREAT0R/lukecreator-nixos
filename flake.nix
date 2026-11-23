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
    
  };
  outputs = inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } (top@{ config, ... }: {
      imports = [
        (inputs.import-tree ./include)
        inputs.home-manager.flakeModules.home-manager
      ];
    });
}

