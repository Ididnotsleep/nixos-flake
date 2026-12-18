{ pkgs, ... }:
 
 {
   imports = [ ./polkit.nix ];

   programs.hyprland = { 
     enable = true;
     withUWSM = true;
     xwayland.enable = true;
   };

   environment.sessionVariables.NIXOS_OZONE_WL = "1";

   services.hypridle.enable = true;

   programs.hyprlock.enable = true;

   fonts.packages = [ pkgs.nerd-fonts.jetbrains-mono ];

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

      kdePackages.dolphin
      kdePackages.qtsvg 
      kdePackages.kio-extras

      networkmanagerapplet

      pavucontrol

      playerctl
   ];
 } 
