{inputs, self, ...}: {

flake.nixosConfigurations.luke = inputs.nixpkgs.lib.nixosSystem {
  modules = [
    self.nixosModules.homeBase # defined below in the same file
    self.nixosModules.homeNetwork
    self.nixosModules.desktopHardware
    self.nixosModules.lukesPrograms
    self.nixosModules.lukesUsers
    self.nixosModules.lukesServices
    
    inputs.home-manager.nixosModules.home-manager {
      home-manager.useGlobalPkgs = true;
      home-manager.useUserPackages = true;
      home-manager.extraSpecialArgs = { inherit inputs; };
      home-manager.users.luke = ./../../home-manager/lukeHome.nix;
    }
    
    ({pkgs, ...}: {
      nixpkgs.config.allowUnfree = true;
      nix.settings.experimental-features = ["nix-command" "flakes"];
      system.stateVersion = "26.05"; # don't modify
    })
  ];
};

flake.nixosModules.homeBase = {pkgs, ...}: {

  # "systemd-boot" EFI boot loader
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Enable CUPS to print documents.
  services.printing.enable = true;

};

}
