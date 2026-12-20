{ pkgs, ... }:

{
  # Vulkan/OpenGL 
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };
  # Steam
  programs = {
    steam = {
      enable = true;
      gamescopeSession.enable = true;
      extraCompatPackages = [ pkgs.proton-ge-bin ];
    };

    gamescope = {
      enable = true;
      capSysNice = true;
      args = [ "--rt" "--expose-wayland" ];
    };

    gamemode.enable = true;
  };

  hardware.steam-hardware.enable = true;
  services.joycond.enable = true;
  programs.joycond-cemuhook.enable = true;

  environment.systemPackages = [ pkgs.lutris ];
}
