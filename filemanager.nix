{ pkgs, ... }:

{
  programs.thunar.enable = true;

  services.gvfs.enable = true;      # montar discos, lixeira
  services.tumbler.enable = true;   # miniaturas de imagens

  environment.systemPackages = with pkgs; [
    superfile
    nordic        # tema GTK baseado no Nord
  ];
}
