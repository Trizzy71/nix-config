{ config, pkgs, ... }:

{
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    extraPackages = with pkgs; [ nvidia-vaapi-driver ]; # hardware video decode in firefox
  };

  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
    modesetting.enable = true;
    open = true; # nvidia open kernel - recommended for turing and newer
    package = config.boot.kernelPackages.nvidiaPackages.stable;
    powerManagement.enable = true; # suspend/resume - fixes black screen waking from sleep
    nvidiaPersistenced = true; # locks power state while `ALT+TAB`
  };

  # gpu monitor: `nvidia-smi` (or `watch nvidia-smi`), it ships with the driver.
  # no nvtop here - its nvidia build drags in the whole cuda toolkit, which the binary cache doesn't carry
}
