{ inputs, pkgs, ... }:

{
  services.foundryvtt = {
    enable = true; 
    hostName = "mastermind";
    minifyStaticFiles = true;
    package = inputs.foundryvtt.packages.${pkgs.stdenv.hostPlatform.system}.foundryvtt_14;
    #proxyPort = 443;
    #proxySSL = true;
    upnp = false;
  };

  networking.firewall.allowedTCPPorts = [ 30000 ];
}
