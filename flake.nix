{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs-stable.url = "github:nixos/nixpkgs/nixos-26.05";
    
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
