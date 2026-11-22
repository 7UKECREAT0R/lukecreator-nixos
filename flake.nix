{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-26.05";
    nixpkgs-unstable.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    flake-parts.url = "github:hercules-cli/flake-parts";
    import-tree.url = "github:vic/import-tree";
  };
  outputs = inputs: {
    inputs.flake-parts.lib.mkFlake { inherit inputs; }
      (inputs.import-tree ./include);
  };
}

