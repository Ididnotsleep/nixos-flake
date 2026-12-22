# Prints options that Plasma may have enabled implicitly (warnings filtered out)
for o in hardware.bluetooth.enable services.upower.enable services.udisks2.enable \
         services.power-profiles-daemon.enable services.libinput.enable \
         security.polkit.enable programs.dconf.enable hardware.graphics.enable
    echo -n "$o = "
    nix eval .#nixosConfigurations.mastermind.config.$o 2>&1 | grep -v '^warning:' | head -1
end
