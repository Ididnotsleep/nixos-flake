{ config, pkgs, ... }:

 { 
   boot.loader.systemd-boot.enable = true;
   boot.loader.systemd-boot.canTouchEfiVariables = true;
 }
