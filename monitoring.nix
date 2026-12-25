{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    lm_sensors   
    btop         
    nvtop  
  ];
}
