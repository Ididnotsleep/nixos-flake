{ pkgs, ... }:

{
  programs.thunar.enable = true;

  programs.xfconf.enable = true;

  services.gvfs.enable = true;      
  services.tumbler.enable = true; 

  #programs.thunar.plugins = with pkgs; [
    #thunar-archive-plugin 
    #thunar-volman
  #];

  programs.dconf.profiles.user.databases = [
  {
    settings."org/gnome/desktop/interface" = {
      gtk-theme = "Nordic-bluish-accent";
      color-scheme = "prefer-dark";
      # icon-theme = "Adwaita";   # só depois de instalar o conjunto de ícones
    };
  }
];

  environment.etc."xdg/gtk-3.0/settings.ini".text = ''
    [Settings]
    gtk-theme-name=Nordic-bluish-accent
    gtk-application-prefer-dark-theme=1
    '';

  environment.systemPackages = with pkgs; [
    superfile
    nordic        
  ];
}
