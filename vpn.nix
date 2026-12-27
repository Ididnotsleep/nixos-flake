{ pkgs, ... }:

{
  # Proton VPN official GTK client 
  environment.systemPackages = [ pkgs.proton-vpn-cli pkgs.proton-vpn ];
}
