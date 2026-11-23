{inputs, self, ...}: {

flake.nixosConfigurations.luke = inputs.nixpkgs.lib.nixosSystem {
  modules = [
    self.nixosModules.homeBase # defined below in the same file
    self.nixosModules.homeNetwork
    self.nixosModules.desktopHardware
    self.nixosModules.hyprlandEssentials
    self.nixosModules.lukesPrograms
    self.nixosModules.lukesUsers
    self.nixosModules.lukesServices
    self.nixosModules.lukesFonts
    
    # include the base home-manager module, configured below
    inputs.home-manager.nixosModules.home-manager

    ({pkgs, ...}: {
      nixpkgs.config.allowUnfree = true;
      nix.settings.experimental-features = ["nix-command" "flakes"];
      system.stateVersion = "26.05"; # don't modify

      home-manager = {
        useGlobalPkgs = true;
        useUserPackages = true;
        extraSpecialArgs = { inherit inputs; };
        backupFileExtension = "hmbackup";
        users.luke = ./../../home-manager/lukeHome.nix;
      };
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
