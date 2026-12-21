
{ ... }:

{
  imports = [   
    ./hardware-configuration.nix
    ./boot.nix
    ./hyprland.nix
    ./discord.nix
    ./gaming.nix
    ./browser.nix
    ./artcraft.nix
    ./foundry.nix
    ./disco.nix
    ./gc.nix
    ./nvim.nix
    ./tapes.nix
    ./filemanager.nix
    ./terminal.nix
    ./windows.nix
    ./media.nix
    ./torrent.nix
    ./audio.nix
    ./nix.nix
    ./base.nix
    ./locale.nix
    ./networking.nix
    ./users.nix
    ./desktop.nix
  ];
   
  system.stateVersion = "26.05"; 
}
