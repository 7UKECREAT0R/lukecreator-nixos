{inputs, self, ...}: {

# hardware-configuration.nix
# -  everything system-specific for my desktop PC at
# -  home including network ports, drives, and chipset.

flake.nixosModules.desktopHardware = {pkgs, config, ...}: {
  
  imports = [
    # nvidia card setup
    self.nixosModules.desktopGraphics
  ];

  # "systemd-boot" EFI boot loader
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.initrd.availableKernelModules = [ "xhci_pci" "thunderbolt" "nvme" "ahci" "usbhid" "usb_storage" "sd_mod" ];
  boot.initrd.kernelModules = [ ];
  boot.kernelModules = [ "kvm-intel" ];
  boot.extraModulePackages = [ ];
  services.fstrim.enable = true;

  fileSystems = {
    "/" = {
      device = "/dev/disk/by-uuid/71fb7770-4e1c-4c33-96fa-8d1bd9f90a88";
      fsType = "ext4";
    };

    "/boot" = {
      device = "/dev/disk/by-uuid/084B-8146";
      fsType = "vfat";
      options = [ "fmask=0077" "dmask=0077" ];
    };
    
    "/ssd" = {
      device = "/dev/disk/by-label/big-chunker";
      fsType = "ext4";
      options = [
        "nofail"
      ];
    };

    "/hdd" = {
      device = "/dev/disk/by-label/HDD_6TB";
      fsType = "ntfs3";
      options = [
        "uid=1000"  # user with UID 1000 is allowed to access this drive.
                    # set inside 'include/modules/users.nix' explicitly.
        "nofail"
      ];
    };
  };

  swapDevices = [
    { device = "/dev/disk/by-label/swap"; }
  ];
  
  # configures networking bond so both ethernet plugs work the same
  networking.bonds = {
    bond0 = {
      interfaces = [
        "enp130s0"   # 2.5 gig port
        "enp131s0"   # 5.0 gig port
      ];
      driverOptions = {
        mode = "active-backup";      # one active at a time
        miimon = "1000";             # checks link status every N milliseconds
        primary = "enp131s0";        # prefer 5.0 gig port
        primary_reselect = "better"; # swap to primary if primary is better
      };
    };
  };
  
  nixpkgs.hostPlatform = inputs.nixpkgs.lib.mkDefault "x86_64-linux";
  hardware.cpu.intel.npu.enable = true;
  hardware.cpu.intel.updateMicrocode = pkgs.lib.mkDefault config.hardware.enableRedistributableFirmware;

};

}
