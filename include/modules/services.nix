{inputs, ...}: {

flake.nixosModules.lukesServices = { pkgs, ... }: {

  time = {
    timeZone = "America/New_York";
    hardwareClockInLocalTime = true; # matches how Windows works so dual-booting doesn't mess up the clock each time
  };
  
  i18n.defaultLocale = "en_US.UTF-8";

  services.printing.enable = true;

  # audio
  services.pipewire = {
     enable = true;
     pulse.enable = true;
  };
      
};

}

