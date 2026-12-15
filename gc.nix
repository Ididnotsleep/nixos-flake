{ config, pkgs, ... }:

{
  systemd.services.keep-generations = {
    description = "Keep only the last 7 NixOS generations";
    serviceConfig.Type = "oneshot";
    path = [ config.nix.package ];
    script = ''
      nix-env --profile /nix/var/nix/profiles/system --delete-generations +7
      nix-collect-garbage
    '';
  };

  systemd.timers.keep-generations = {
    wantedBy = [ "timers.target" ];
    timerConfig = {
      OnCalendar = "daily";
      Persistent = true;
    };
  };
}
