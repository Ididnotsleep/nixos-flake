{ pkgs, ... }:

{
  programs.neovim = {
    enable = true;
    defaultEditor = true;       
    viAlias = true;
    vimAlias = true;
  };

  # Tools 
  environment.systemPackages = with pkgs; [
    lua-language-server
    nil           
    gcc
    tree-sitter
  ];
}
