{ pkgs, ... }:

{
  programs.neovim = {
    enable = true;
    defaultEditor = true;   # define EDITOR=nvim
    viAlias = true;
    vimAlias = true;
  };

  # Ferramentas que o Neovim chama, instaladas pelo Nix
  environment.systemPackages = with pkgs; [
    lua-language-server
    nil           # servidor de linguagem para Nix
    ripgrep       # busca de texto (usada por plugins como o Telescope)
    fd
    gcc           # o treesitter compila parsers
  ];
}
