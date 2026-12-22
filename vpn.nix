{ pkgs, ... }:

{
  # Proton VPN official GTK client 
  environment.systemPackages = [ pkgs.proton-vpn ];
}
