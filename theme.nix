{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    wallust    
    
  ];
}
