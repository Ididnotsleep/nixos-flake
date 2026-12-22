{ pkgs, ... }:

{
  services.xserver.enable = true;
  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;   
  services.printing.enable = true;

    # stores app credentials
#services.gnome.gnome-keyring.enable = true;

  # GUI to inspect, unlock or reset the keyring
  #programs.seahorse.enable = true;

  # Unlock the keyring with your login password (SDDM login)
  #environment.systemPackages = [ pkgs.seahorse ];
 }
