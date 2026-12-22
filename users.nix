{ ... }:

{
  users.users."mastermind" = {
    isNormalUser = true;
    description = "mastermind";
    extraGroups = [ "networkmanager" "wheel" ];  
  };
}
