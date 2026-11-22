{inputs, self, ...}: {

flake.nixosModules.desktopHardware = {pkgs, config, ...}: {
  
  # nvidia graphics setup
  imports = [
    self.nixosModules.desktopGpu
  ];

  boot.initrd.availableKernelModules = [ "xhci_pci" "thunderbolt" "nvme" "ahci" "usbhid" "usb_storage" "sd_mod" ];
  boot.initrd.kernelModules = [ ];
  boot.kernelModules = [ "kvm-intel" ];
  boot.extraModulePackages = [ ];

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
    };

    # "/hdd" = {
    #   device = "/dev/disk/by-label/TODO";
    #   fsType = "ntfs";
    # };
  };

  swapDevices = [ ];
  
  # configures networking bond so both ethernet plugs work the same
  networking.bonds = {
    bond0 = {
      interfaces = [
        "enp130s0"   # 2.5 gig port
        "enp131s0"   # 5.0 gig port
        "wlp132s0f0" # wifi
      ];
      driverOptions = {
        mode = "802.3ad";            # IEEE 802.3ad dynamic link aggregation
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
