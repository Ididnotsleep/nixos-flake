# gc.nix: store maintenance (keeps the last N generations and collects garbage)
{ config, ... }:

let
  # N lives in boot.nix (configurationLimit). We only read it here,
  # so the boot menu and the cleanup never disagree.
  keep = config.boot.loader.systemd-boot.configurationLimit;
in
{
  assertions = [
    {
      assertion = keep != null;
      message = ''
        gc.nix: set boot.loader.systemd-boot.configurationLimit in boot.nix.
        The number of kept generations is read from there.
      '';
    }
    {
      assertion = config.boot.loader.systemd-boot.enable;
      message = ''
        gc.nix: this module reads the limit from systemd-boot, but it is disabled.
        If you switched bootloaders, define the generation count somewhere else.
      '';
    }
  ];

  systemd.services.keep-generations = {
    description = "Keep only the last ${toString keep} NixOS generations";
    serviceConfig.Type = "oneshot";
    path = [ config.nix.package ];
    script = ''
      nix-env --profile /nix/var/nix/profiles/system --delete-generations +${toString keep}
      nix-collect-garbage
    '';
  };

  systemd.timers.keep-generations = {
    wantedBy = [ "timers.target" ];
    timerConfig = {
      OnCalendar = "daily";
      Persistent = true;   # if the PC was off, run on the next boot
    };
  };

  nix.optimise.automatic = true;  
}
