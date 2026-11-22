{inputs, self, ...}: {

flake.nixosConfigurations.luke = inputs.nixpkgs.lib.nixosSystem {
  modules = [
    self.nixosModules.homeDesktop # defined below in the same file
    self.nixosModules.homeNetwork
    self.nixosModules.desktopHardware
    self.nixosModules.lukesPrograms
    self.nixosModules.lukesUsers

    ({pkgs, ...}: {
      nixpkgs.config.allowUnfree = true;
    })
  ];
};

flake.nixosModules.homeDesktop = {pkgs, ...}: {

  # "systemd-boot" EFI boot loader
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Enable CUPS to print documents.
  services.printing.enable = true;

};

}
