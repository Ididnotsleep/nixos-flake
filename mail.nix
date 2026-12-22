{ pkgs, ... }:

{
  # Tuta desktop client 
  environment.systemPackages = [ pkgs.tutanota-desktop ];
}
