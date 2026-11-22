{inputs, ...}: {

flake.nixosModules.lukesServices = { pkgs, ... }: {

  time.timeZone = "America/New_York";
  i18n.defaultLocale = "en_US.UTF-8";

  services.printing.enable = true;
  services.pipewire = {
     enable = true;
     pulse.enable = true;
  };
      
};

}

