{inputs, ...}: {

flake.nixosModules.lukesServices = { pkgs, ... }: {

  time.timeZone = "America/New_York";
  i18n.defaultLocale = "en_US.UTF-8";

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Enable sound.
  # services.pulseaudio.enable = true;
  services.pipewire = {
     enable = true;
     pulse.enable = true;
  };

  users.users.luke = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    packages = with pkgs; [
      cowsay
    ];
  };
      
};

}

