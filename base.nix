{ pkgs, ... }: 

{
 
 environment.systemPackages = with pkgs; [    
     wget
     git
     home-manager
     pkgs.exfatprogs
     pkgs.parted
  ];

}
