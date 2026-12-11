{ pkgs , config , nix-craftapps , ... }:

{ 
  programs.craftapps = { 
    enable = true;
    enableAll = true;
    apps.mailcraft.enable = false;
  };

  #programs.craftapps = {
    #enable = true;
    #apps.mailcraft.enable = true;
  #};

}
