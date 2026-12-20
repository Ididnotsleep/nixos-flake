{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    wineWow64Packages.stable   # Wine 32 e 64 bits
    winetricks                 
    (bottles.override { removeWarningPopup = true; })
  ];
}
