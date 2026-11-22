{inputs, self, ...}: {

flake.nixosModules.homeNetwork = {pkgs, ...}: {

  # static IP config (10.0.0.13)
  # requires a bond called "bond0" be defined in hardware-configuration.nix
  #networking.hostName = "luke";
  #networking.interfaces.bond0 = {
  #  ipv4.addresses = [{
  #    address = "10.0.0.13";
  #    prefixLength = 24; # 255.255.255.0 netmask (/24)
  #  }];
  #};
  #networking.defaultGateway = {
  #  address = "10.0.0.1";
  #  interface = "bond0";
  #};
  #networking.nameservers = [
  #  "208.67.222.222"
  #  "208.67.220.220"
  #];
  
  # NetworkManager for anything unconfigured
  # networking.networkmanager.enable = true;

  time.timeZone = "America/New_York";
  i18n.defaultLocale = "en_US.UTF-8";

  # Enable CUPS to print documents.
  services.printing.enable = true;
 
};

}
