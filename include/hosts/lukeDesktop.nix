{inputs, self, ...}: {

flake.nixosConfigurations.luke = inputs.nixpkgs.lib.nixosSystem {
  modules = [
    self.nixosModules.homeDesktop # defined below in the same file
    self.nixosModules.homeNetwork
    self.nixosModules.desktopHardware
    self.nixosModules.lukesPrograms
    self.nixosModules.lukesUsers
    self.nixosModules.lukesServices

    ({pkgs, ...}: {
      nixpkgs.config.allowUnfree = true;
      nix.settings.experimental-features = ["nix-command" "flakes"];
      system.stateVersion = "26.05"; # don't modify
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
