{ pkgs, ... }:

{
  # Proton VPN official GTK client 
  environment.systemPackages = [ pkgs.protonvpn-gui ];
}
