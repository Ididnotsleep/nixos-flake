{ pkgs, ... }:

{
  users.users."mastermind" = {
    isNormalUser = true;
    description = "mastermind";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [ kdePackages.kate thunderbird ];
  };
}
