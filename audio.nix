{ pkgs, ... }:

{
  services.pulseaudio.enable = false;
    security.rtkit.enable = true;

    services.pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;   # Wine 32bit
      pulse.enable = true;        # PulseAudio apps compatibility
    
  };

  environment.systemPackages = [ pkgs.pavucontrol ]; #Mixer

}
