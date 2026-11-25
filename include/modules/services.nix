{inputs, ...}: {

# services.nix
# -  configures system services such as time, printing,
#    audio, and locale.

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
  
  # polkit
  security.polkit.enable = true;
  
  # keyring
  services.gnome.gnome-keyring.enable = true;
  security.pam.services = {
    ly.enableGnomeKeyring = true;
    login.enableGnomeKeyring = true;
  };
  environment.systemPackages = with pkgs; [
    gcr_4    # gnome keyring system prompter
    seahorse # allows managing secrets
  ];
};

}

