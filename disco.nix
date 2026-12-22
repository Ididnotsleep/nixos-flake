{ pkgs, ... }:

{
  boot.supportedFilesystems = [ "ntfs" ];

  fileSystems."/mnt/windows" = {
    device = "/dev/disk/by-uuid/36CA7FE7CA7FA1B3";
    fsType = "ntfs-3g";
    options = [
      "rw"
      "nofail"
      "x-systemd.automount"
      "x-systemd.idle-timeout=3600"
      "uid=1000"
      "gid=100"
    ];
  };

   environment.systemPackages = with pkgs; [ exfatprogs parted ];
}
