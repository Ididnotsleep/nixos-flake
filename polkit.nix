{ pkgs, ... }:

{
  security.polkit.enable = true;

  environment.systemPackages = [ pkgs.hyprpolkitagent ];

  systemd.user.services.hyprland-polkit-agent = {
    description = "Polkit authentication agent for Hyprland";
    wantedBy = [ "graphical-session.target" ];
    wants = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];
    serviceConfig = {
      Type = "simple";
      ExecStart = "${pkgs.hyprpolkitagent}/libexec/hyprpolkitagent";
      Restart = "on-failure";
      RestartSec = 1;
    };
  };
}
