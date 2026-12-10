{ pkgs, ... }:

{
  # Enable sound.
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };
  environment.systemPackages = with pkgs; [
    alsa-utils
    pipewire.jack # provides the pw-jack wrapper, replaces services.pipewire.jack.enable
    pavucontrol
  ];
}
