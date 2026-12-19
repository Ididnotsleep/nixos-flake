{ pkgs, ... }:

{
  programs.neovim = {
    enable = true;
    defaultEditor = true;   #EDITOR=nvim
    viAlias = true;
    vimAlias = true;
  };

  # Tools 
  environment.systemPackages = with pkgs; [
    lua-language-server
    nil           
    ripgrep       
    fd
    gcc
    fzf
    bat
    tree-sitter
  ];
}
