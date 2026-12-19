{ pkgs, ... }:

{
  # Shell 
  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      set fish_greeting   
    '';
  };

  # Prompt
  programs.starship.enable = true;
  
  programs.zoxide.enable = true;
}
