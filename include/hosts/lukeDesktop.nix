{inputs, self, ...}: {

flake.nixosConfigurations.luke = inputs.nixpkgs.lib.nixosSystem {
  specialArgs = let
    system = "x86_64-linux";
  in {
    pkgs-stable = import inputs.nixpkgs-stable {
      inherit system;
      config.allowUnfree = true;
    };
    pkgs-plastic = import inputs.nixpkgs-plastic {
      inherit system;
      config.allowUnfree = true;
    };
  };
  modules = [
    self.nixosModules.homeBase # defined below in the same file
    self.nixosModules.homeNetwork
    self.nixosModules.desktopHardware
    self.nixosModules.desktopPeripherals
    self.nixosModules.hyprlandEssentials
    self.nixosModules.lukesPrograms
    self.nixosModules.lukesGames
    self.nixosModules.lukesUsers
    self.nixosModules.lukesServices
    self.nixosModules.lukesFonts
    self.nixosModules.ldSuperlist
    
    # include the base home-manager module and configure it with lukeHome
    inputs.home-manager.nixosModules.home-manager

    ({pkgs, pkgs-stable, pkgs-plastic, ...}: {
      home-manager = {
        useGlobalPkgs = true;
        useUserPackages = true;
        extraSpecialArgs = {
          inherit inputs;
          inherit pkgs-stable;
          inherit pkgs-plastic;
        };
        backupFileExtension = "hmbackup";
        users.luke = ./../../home-manager/lukeHome.nix;
      };
    })
  ];
};

flake.nixosModules.homeBase = {pkgs, ...}: {
  
  system.stateVersion = "26.05"; # don't modify
  
  nixpkgs.config.allowUnfree = true;
  nixpkgs.overlays = [
    inputs.affinity.overlays.default
  ];

  nix.settings.experimental-features = ["nix-command" "flakes"];

};

}
