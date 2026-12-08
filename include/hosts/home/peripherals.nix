{inputs, ...}: {

# peripherals.nix
# -  patches and stuff for peripherals at my desk setup

flake.nixosModules.desktopPeripherals = {pkgs, config, ...}: {

  # allow writing to QMK firmare (my Monsgeek M3)
  hardware.keyboard.qmk.enable = true;

  services.udev.packages = [
    # DaVinci Resolve Speed Editor support
    # https://forum.blackmagicdesign.com/viewtopic.php?f=21&t=138363
    ( pkgs.writeTextFile {
      name = "resolve-udev-rules";
      text = ''
        SUBSYSTEMS=="usb", ATTRS{idVendor}=="096e", ATTRS{idProduct}=="0201", MODE="0660", GROUP="plugdev"
        SUBSYSTEMS=="usb", ATTRS{idVendor}=="1edb", ATTRS{idProduct}=="da0e", MODE="0660", GROUP="plugdev"
      '';
      destination = "/etc/udev/rules.d/70-resolve.rules";
    })
  ];

};

}


