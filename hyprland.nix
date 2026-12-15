{ pkgs, ... }:
 
 {
   imports = [ ./polkit.nix ];

   programs.hyprland = { 
     enable = true;
     withUWSM = true;
     xwayland.enable = true;
   };
    
   programs.hyprlock.enable = true;

   environment.systemPackages = with pkgs; [
      kitty
      
      waybar
      
      hyprpaper
      
      mako
      libnotify

      grim
      slurp
      wofi
      wl-clipboard
      cliphist

      networkmanagerapplet
   ];
 } 
