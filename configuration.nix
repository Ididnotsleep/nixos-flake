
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
    ./maintenance.nix
    ./nvim.nix
    ./tapes.nix
    ./filemanager.nix
    ./terminal.nix
    ./windows.nix
    ./media.nix
    ./torrent.nix
    ./audio.nix
    ./nix.nix   
    ./locale.nix
    ./networking.nix
    ./users.nix
    ./desktop.nix
    ./git.nix
    ./vpn.nix
    ./mail.nix
    ./monitoring.nix
    ./theme.nix
  ];
   
  system.stateVersion = "26.05"; 
}
