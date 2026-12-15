{ pkgs, ... }:
 
 {
   programs.hyprland = { 
     enable = true;
     withUWSM = true;
     xwayland.enable = true;
   };

   environment.systemPackages = with pkgs; [
      kitty
      wofi
      
      waybar
      
      hyprpaper
      
      mako
      libnotify

      grim
      slurp
      wl-clipboard

      networkmanagerapplet
   ];
 } 
