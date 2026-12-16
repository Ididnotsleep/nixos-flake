{ inputs, pkgs, ... }:

{
  environment.systemPackages = [
    inputs.tapes-deck.packages.${pkgs.stdenv.hostPlatform.system}.tapes-deck
  ];
}
