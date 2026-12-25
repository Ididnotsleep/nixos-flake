{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    mkvtoolnix   # mkvmerge
    ffmpeg 
    vlc
    obsidian
    unrar
  ];
}
