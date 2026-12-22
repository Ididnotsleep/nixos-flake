{ pkgs, ... }:

{

  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      set fish_greeting   
    '';
  };

  programs.starship.enable = true;
  
  programs.zoxide.enable = true;

  environment.systemPackages = with pkgs; [
    wget
    ripgrep   # Text search
    fd        # finding stuff
    fzf       # fuzzy finder
    bat       # colorful cat
  ];
}
